import Foundation

/// Deep links take the form `codec://<rawValue>`, e.g. `codec://nato`.
extension AppScreen {
    static let urlScheme = "codec"

    var url: URL {
        URL(string: "\(Self.urlScheme)://\(rawValue)")!
    }

    init?(url: URL) {
        guard url.scheme?.lowercased() == Self.urlScheme,
              let host = url.host(),
              let screen = AppScreen(rawValue: host.lowercased())
        else { return nil }
        self = screen
    }
}
