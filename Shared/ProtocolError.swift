//
//  CustomError.swift
//  XPCServiceDemo
//
//  Created by Itsuki on 2025/10/01.
//

import Foundation

enum ProtocolError: Int, Error {
    case failToDecode
    
    init?(_ nsError: NSError) {
        guard nsError.domain == .customErrorDomain else {
            return nil
        }
        guard let error = ProtocolError(rawValue: nsError.code) else {
            return nil
        }
        self = error
    }
}

extension String {
    static let customErrorDomain = "com.itsuki.CustomError"
}

extension NSError {
    convenience init(_ customError: ProtocolError) {
        self.init(domain: .customErrorDomain, code: customError.rawValue)
    }
}
