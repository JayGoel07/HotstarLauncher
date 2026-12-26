import Foundation
import UIKit

enum HotstarDestination: String, CaseIterable, Identifiable {
    case home
    case search
    case movies
    case shows
    case sports

    var id: String { rawValue }

    var title: String {
        switch self {
        case .home:
            return "Hotstar Home"
        case .search:
            return "Search"
        case .movies:
            return "Movies"
        case .shows:
            return "Shows"
        case .sports:
            return "Sports"
        }
    }

    var systemImage: String {
        switch self {
        case .home:
            return "house.fill"
        case .search:
            return "magnifyingglass"
        case .movies:
            return "film.fill"
        case .shows:
            return "tv.fill"
        case .sports:
            return "trophy.fill"
        }
    }

    var path: String {
        switch self {
        case .home:
            return "/in"
        case .search:
            return "/in/search"
        case .movies:
            return "/in/movies"
        case .shows:
            return "/in/tv"
        case .sports:
            return "/in/sports"
        }
    }
}

final class HotstarLinkService {
    private let baseURL = URL(string: "https://www.hotstar.com")!

    func url(for destination: HotstarDestination) -> URL {
        URL(string: destination.path, relativeTo: baseURL)!.absoluteURL
    }

    func open(_ destination: HotstarDestination, completion: @escaping (Bool) -> Void) {
        open(url(for: destination), completion: completion)
    }

    func open(_ url: URL, completion: @escaping (Bool) -> Void) {
        UIApplication.shared.open(url, options: [:], completionHandler: completion)
    }
}
