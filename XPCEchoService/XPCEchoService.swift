//
//  XPCEchoService.swift
//  XPCEchoService
//
//  Created by Itsuki on 2025/09/30.
//

import Foundation

/// This object implements the protocol which we have defined. It provides the actual behavior for the service. It is 'exported' by the service to make it available to the process hosting the service over an NSXPCConnection.
class XPCEchoService: NSObject, XPCEchoServiceProtocol {
    private let jsonDecoder = JSONDecoder()
    
    func echoMessageContentOrError(message: Data, with reply: @escaping (String?, NSError?) -> Void) {
        do {
           let decoded = try jsonDecoder.decode(ProtocolMessageRequest.self, from: message)
            reply(decoded.content, nil)
        } catch (_) {
            reply(nil, .init(.failToDecode))
        }
    }

}
