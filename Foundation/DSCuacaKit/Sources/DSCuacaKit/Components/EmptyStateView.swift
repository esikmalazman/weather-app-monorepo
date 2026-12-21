import SwiftUI

/// A centered message with an icon, used for empty, failed or blocked states.
/// Pass `onRefresh` to let the user pull down to refresh.
public struct EmptyStateView<Actions: View>: View {
    private let systemImage: String
    private let title: String
    private let message: String?
    private let onRefresh: (() async -> Void)?
    private let actions: Actions

    public init(
        systemImage: String,
        title: String,
        message: String? = nil,
        onRefresh: (() async -> Void)? = nil,
        @ViewBuilder actions: () -> Actions
    ) {
        self.systemImage = systemImage
        self.title = title
        self.message = message
        self.onRefresh = onRefresh
        self.actions = actions()
    }

    public var body: some View {
        if let onRefresh {
            // The scroll view only gives the pull gesture something to attach to.
            ScrollView {
                content.containerRelativeFrame(.vertical)
            }
            .refreshable { await onRefresh() }
        } else {
            content
        }
    }

    private var content: some View {
        ContentUnavailableView {
            Label(title, systemImage: systemImage)
        } description: {
            if let message {
                Text(message)
            }
        } actions: {
            actions
        }
    }
}

extension EmptyStateView where Actions == EmptyView {
    public init(
        systemImage: String,
        title: String,
        message: String? = nil,
        onRefresh: (() async -> Void)? = nil
    ) {
        self.init(systemImage: systemImage, title: title, message: message, onRefresh: onRefresh) {
            EmptyView()
        }
    }
}
