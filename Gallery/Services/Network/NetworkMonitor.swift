//
//  NetworkMonitor.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import Foundation
import Network
import Observation

@Observable
final class NetworkMonitor {
    static let shared = NetworkMonitor()

    private(set) var isConnected = true

    @ObservationIgnored private let monitor = NWPathMonitor()
    @ObservationIgnored private let queue = DispatchQueue(label: Constants.queueLabel)
    @ObservationIgnored private var offlineConfirmationTask: Task<Void, Never>?
    @ObservationIgnored private var reconnectionTask: Task<Void, Never>?

    init() {
        monitor.pathUpdateHandler = { @Sendable [weak self] path in
            let isSatisfied = path.status == .satisfied
            Task { @MainActor [weak self] in
                self?.handlePathChange(isSatisfied: isSatisfied)
            }
        }
        monitor.start(queue: queue)
    }

    func reportConnectionSuccess() {
        setOnline()
    }

    func reportConnectionFailure() {
        setOffline()
    }

    private func handlePathChange(isSatisfied: Bool) {
        if isSatisfied {
            setOnline()
        } else {
            confirmOffline()
        }
    }

    private func confirmOffline() {
        offlineConfirmationTask?.cancel()
        offlineConfirmationTask = Task { [weak self] in
            try? await Task.sleep(for: .seconds(Constants.offlineGracePeriod))
            guard let self, !Task.isCancelled else { return }

            let isReachable = await isServerReachable()
            guard !Task.isCancelled, !isReachable else { return }
            setOffline()
        }
    }

    private func setOnline() {
        offlineConfirmationTask?.cancel()
        offlineConfirmationTask = nil
        reconnectionTask?.cancel()
        reconnectionTask = nil

        guard !isConnected else { return }
        isConnected = true
    }

    private func setOffline() {
        offlineConfirmationTask?.cancel()
        offlineConfirmationTask = nil

        if isConnected {
            isConnected = false
        }
        startWatchingForReconnection()
    }

    private func startWatchingForReconnection() {
        guard reconnectionTask == nil else { return }

        reconnectionTask = Task { [weak self] in
            while !Task.isCancelled {
                try? await Task.sleep(for: .seconds(Constants.reconnectCheckInterval))
                guard let self, !Task.isCancelled else { return }

                if await isServerReachable() {
                    setOnline()
                    return
                }
            }
        }
    }

    private func isServerReachable() async -> Bool {
        guard let url = URL(string: Constants.reachabilityURL) else { return false }

        var request = URLRequest(
            url: url,
            cachePolicy: .reloadIgnoringLocalCacheData,
            timeoutInterval: Constants.reachabilityTimeout
        )
        request.httpMethod = Constants.headMethod

        do {
            let (_, response) = try await URLSession.shared.data(for: request)
            return response is HTTPURLResponse
        } catch {
            return false
        }
    }
}

private enum Constants {
    static let queueLabel = "com.company.Gallery.NetworkMonitor"
    static let reachabilityURL = "https://picsum.photos/v2/list?limit=1"
    static let headMethod = "HEAD"
    static let reachabilityTimeout: TimeInterval = 5
    static let offlineGracePeriod: Double = 1
    static let reconnectCheckInterval: Double = 3
}
