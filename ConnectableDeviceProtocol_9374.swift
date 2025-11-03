import Foundation

protocol ConnectableDevice {
    var isConnected: Bool { get }
    var deviceName: String { get }
    
    func connect() throws
    func disconnect()
    func sendData(_ data: Data) throws
    func receiveData() throws -> Data
}

// Ejemplo de error que puede lanzar el protocolo
enum DeviceConnectionError: Error {
    case connectionFailed
    case notConnected
    case transmissionError
}