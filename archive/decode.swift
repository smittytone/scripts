func deCode(_ code: String) -> [UInt8]? {
    
    let hex = code.hasPrefix("U+") ? code.dropFirst(2) : code[...]
    guard !hex.isEmpty,
          hex.utf8.allSatisfy({
              (0x30...0x39).contains($0) ||
              (0x41...0x46).contains($0) ||
              (0x61...0x66).contains($0)
          }),
          let value = UInt32(hex, radix: 16),
          let scalar = Unicode.Scalar(value) else {
        return nil
    }

    return Array(String(scalar).utf8)
}


func deCode(_ code: String) -> String {
    
    let hex = code.hasPrefix("U+") ? code.dropFirst(2) : code[...]
    guard !hex.isEmpty,
          hex.utf8.allSatisfy({
              (0x30...0x39).contains($0) ||
              (0x41...0x46).contains($0) ||
              (0x61...0x66).contains($0)
          }),
          let value = UInt32(hex, radix: 16),
          let scalar = Unicode.Scalar(value) else {
        return nil
    }

    return String(scalar)
}
