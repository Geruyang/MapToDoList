import SwiftUI

/// Free-use information and a migration path for customers of earlier releases.
struct SubscriptionView: View {
    var body: some View {
        List {
            Section {
                Label("Free to use", systemImage: "checkmark.seal")
                    .font(.headline).accessibilityIdentifier("access.free")
                Text("All Waypoint features are free. No subscription or trial is required.")
                Text("Optional AI planning uses your own API key. Third-party providers may charge fees separately.")
            }
            Section("Previous subscriptions") {
                Text("If you subscribed to an earlier version, review or cancel your subscription in your Apple account. Updating or deleting the app does not cancel it.")
                Link("Manage or cancel previous subscription", destination: URL(string: "https://apps.apple.com/account/subscriptions")!)
                    .accessibilityIdentifier("subscription.manage")
            }
            Section {
                Link("隐私政策", destination: AppLinks.privacy)
                Link("使用条款", destination: AppLinks.terms)
            }
        }
        .navigationTitle("Free access")
    }
}
