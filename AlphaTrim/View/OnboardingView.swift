//
//  OnboardingView.swift
//  AlphaTrim
//
//  Created by Tufan Cakir on 12.07.26.
//

import SwiftUI

struct OnboardingView: View {
    let onFinish: () -> Void
    @State private var selection = 0

    private var pages: [OnboardingPage] {
        [
            OnboardingPage(
                systemImage: "wand.and.sparkles",
                title: "onboarding.page.remove.title".localizedJSON,
                message: "onboarding.page.remove.message".localizedJSON,
                bullets: [
                    "onboarding.page.remove.bullet.1".localizedJSON,
                    "onboarding.page.remove.bullet.2".localizedJSON,
                ]
            ),
            OnboardingPage(
                systemImage: "paintpalette.fill",
                title: "onboarding.page.background.title".localizedJSON,
                message: "onboarding.page.background.message".localizedJSON,
                bullets: [
                    "onboarding.page.background.bullet.1".localizedJSON,
                    "onboarding.page.background.bullet.2".localizedJSON,
                ]
            ),
            OnboardingPage(
                systemImage: "square.on.circle",
                title: "onboarding.page.edit.title".localizedJSON,
                message: "onboarding.page.edit.message".localizedJSON,
                bullets: [
                    "onboarding.page.edit.bullet.1".localizedJSON,
                    "onboarding.page.edit.bullet.2".localizedJSON,
                ]
            ),
            OnboardingPage(
                systemImage: "square.and.arrow.up",
                title: "onboarding.page.export.title".localizedJSON,
                message: "onboarding.page.export.message".localizedJSON,
                bullets: [
                    "onboarding.page.export.bullet.1".localizedJSON,
                    "onboarding.page.export.bullet.2".localizedJSON,
                ]
            ),
        ]
    }

    private var isLastPage: Bool {
        selection == pages.count - 1
    }

    var body: some View {
        NavigationStack {
            TabView(selection: $selection) {
                ForEach(pages.indices, id: \.self) { index in
                    OnboardingPageView(page: pages[index])
                        .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .safeAreaInset(edge: .bottom) {
                bottomBar
            }
            .navigationTitle("onboarding.title".localizedJSON)
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private var bottomBar: some View {
        VStack(spacing: 14) {
            ProgressView(
                value: Double(selection + 1),
                total: Double(pages.count)
            )
            .progressViewStyle(.linear)

            HStack(spacing: 12) {
                Button("onboarding.action.back".localizedJSON) {
                    withAnimation {
                        selection = max(selection - 1, 0)
                    }
                }
                .buttonStyle(.bordered)
                .disabled(selection == 0)

                Button {
                    if isLastPage {
                        onFinish()
                    } else {
                        withAnimation {
                            selection += 1
                        }
                    }
                } label: {
                    Label(
                        isLastPage
                            ? "onboarding.action.start".localizedJSON
                            : "onboarding.action.next".localizedJSON,
                        systemImage: isLastPage
                            ? "checkmark.circle.fill"
                            : "arrow.right.circle.fill"
                    )
                    .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
            }
        }
        .padding(18)
        .background(.regularMaterial)
    }
}

private struct OnboardingPage: Identifiable {
    let id = UUID()
    let systemImage: String
    let title: String
    let message: String
    let bullets: [String]
}

private struct OnboardingPageView: View {
    let page: OnboardingPage

    var body: some View {
        ScrollView {
            VStack(spacing: 22) {
                Image(systemName: page.systemImage)
                    .font(.system(size: 54, weight: .semibold))
                    .foregroundStyle(.tint)
                    .frame(width: 104, height: 104)
                    .background(
                        Color(.secondarySystemGroupedBackground),
                        in: RoundedRectangle(cornerRadius: 22)
                    )

                VStack(spacing: 10) {
                    Text(page.title)
                        .font(.title2.bold())
                        .multilineTextAlignment(.center)
                    Text(page.message)
                        .font(.body)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                        .lineSpacing(3)
                }

                VStack(alignment: .leading, spacing: 12) {
                    ForEach(page.bullets, id: \.self) { bullet in
                        Label(bullet, systemImage: "checkmark.circle.fill")
                            .font(.callout)
                            .foregroundStyle(.primary)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(16)
                .background(
                    Color(.secondarySystemGroupedBackground),
                    in: RoundedRectangle(cornerRadius: 8)
                )
            }
            .padding(24)
            .padding(.bottom, 110)
        }
        .background(Color(.systemGroupedBackground))
    }
}

#Preview {
    OnboardingView {}
}
