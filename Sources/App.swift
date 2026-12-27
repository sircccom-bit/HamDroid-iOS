import SwiftUI
import WebKit
import CoreLocation

@main
struct HamDroidApp: App {
    var body: some Scene {
        WindowGroup {
            Web().background(Color(red: 0.06, green: 0.09, blue: 0.13).ignoresSafeArea())
        }
    }
}

struct Web: UIViewRepresentable {
    final class Coordinator { let location = CLLocationManager() }
    func makeCoordinator() -> Coordinator { Coordinator() }
    func makeUIView(context: Context) -> WKWebView {
        context.coordinator.location.requestWhenInUseAuthorization()
        let view = WKWebView()
        view.isOpaque = false
        view.backgroundColor = .clear
        if let url = Bundle.main.url(forResource: "index", withExtension: "html"),
           let html = try? String(contentsOf: url, encoding: .utf8) {
            view.loadHTMLString(html, baseURL: URL(string: "https://localhost/"))
        }
        return view
    }
    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
