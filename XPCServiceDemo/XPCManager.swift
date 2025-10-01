//
//  XPCManager.swift
//  XPCServiceDemo
//
//  Created by Itsuki on 2025/10/01.
//

import SwiftUI

@Observable
class XPCManager {
    enum ManagerError: Error {
        case failToGetProxy
    }
    
    // serviceName: bundle identifier of the XPC service target
    private let connection = NSXPCConnection(serviceName: "itsuki.enjoy.XPCEchoService")
    private let jsonEncoder = JSONEncoder()
    
    init() {
        connection.remoteObjectInterface = NSXPCInterface(with: XPCEchoServiceProtocol.self)
        // Connections start in an inactive state.
        // You must call activate() on a connection before it can send or receive any messages.
        connection.activate()
    }
    
    deinit {
        connection.invalidate()
    }
    
    
    func sendMessage(message: ProtocolMessageRequest) async throws -> String {
        let data = try jsonEncoder.encode(message)

        return try await sendData(data)
    }
    
    // for demoing error handling
    func sendInvalidMessage() async throws -> String {
        let data = Data()
        return try await sendData(data)
    }
    
    
    private func sendData(_ data: Data) async throws -> String {
        guard let proxy = connection.remoteObjectProxy as? XPCEchoServiceProtocol else {
            throw ManagerError.failToGetProxy
        }
        let echoedMessage: String = try await withCheckedThrowingContinuation({ continuation in
            proxy.echoMessageContentOrError(message: data, with: { content, error in
                if let error {
                    if let customError = ProtocolError(error) {
                        continuation.resume(throwing: customError)
                    } else {
                        continuation.resume(throwing: error)
                    }
                }
                if let content {
                    continuation.resume(returning: content)
                }
            })
        })
        
        return echoedMessage
    }
}
