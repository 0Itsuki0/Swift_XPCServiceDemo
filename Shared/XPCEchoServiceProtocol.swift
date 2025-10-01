//
//  XPCEchoServiceProtocol.swift
//  XPCEchoService
//
//  Created by Itsuki on 2025/09/30.
//

import Foundation

/// The protocol that this service will vend as its API. This protocol will also need to be visible to the process hosting the service.
@objc protocol XPCEchoServiceProtocol {
    
    // parameters need to conform to NSSecureCoding
    // message: Json data of ProtocolMessageRequest. It can also be JSON string instead
    func echoMessageContentOrError(message: Data, with reply: @escaping (String?, NSError?) -> Void)
    
}

/*
 To use the service from an application or other process, use NSXPCConnection to establish a connection to the service by doing something like this:

     connectionToService = NSXPCConnection(serviceName: "itsuki.enjoy.XPCEchoService")
     connectionToService.remoteObjectInterface = NSXPCInterface(with: (any XPCEchoServiceProtocol).self)
     connectionToService.resume()

 Once you have a connection to the service, you can use it like this:

     if let proxy = connectionToService.remoteObjectProxy as? XPCEchoServiceProtocol {
         proxy.performCalculation(firstNumber: 23, secondNumber: 19) { result in
             NSLog("Result of calculation is: \(result)")
         }
     }

 And, when you are finished with the service, clean up the connection like this:

     connectionToService.invalidate()
*/
