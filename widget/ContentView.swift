//
//  ContentView.swift
//  widget
//
//  Created by 湯川昇平 on 2026/03/03.
//

import SwiftUI

struct ContentView: View {
    private let xURL = "https://x.com/Perk_sh"
    private let linkedInURL = "https://www.linkedin.com/in/shohei-yukawa-498b00226/"

    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                QRCodeBlockView(
                    title: "X",
                    imageName: "QR_X",
                    url: xURL
                )
                QRCodeBlockView(
                    title: "LinkedIn",
                    imageName: "QR_LinkedIn",
                    url: linkedInURL
                )
            }
            .padding(.vertical, 24)
            .padding(.horizontal, 20)
        }
        .background(Color(uiColor: .systemGroupedBackground))
    }
}

// MARK: - QR Code Block (reusable for main app and widget)

struct QRCodeBlockView: View {
    let title: String
    let imageName: String
    let url: String

    var body: some View {
        VStack(spacing: 12) {
            Text(title)
                .font(.headline)
                .foregroundStyle(.primary)
            Image(imageName)
                .resizable()
                .scaledToFit()
                .frame(maxWidth: 240, maxHeight: 240)
                .clipShape(RoundedRectangle(cornerRadius: 12))
            Text(url)
                .font(.caption)
                .foregroundStyle(.secondary)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
        }
        .padding(20)
        .frame(maxWidth: .infinity)
        .background(Color(uiColor: .secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

#Preview {
    ContentView()
}
