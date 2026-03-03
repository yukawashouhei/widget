//
//  QRWidget.swift
//  WidgetQR
//
//  X / LinkedIn QR codes widget for home screen.
//

import WidgetKit
import SwiftUI

// MARK: - Timeline

struct QRWidgetEntry: TimelineEntry {
    let date: Date
}

struct QRWidgetProvider: TimelineProvider {
    func placeholder(in context: Context) -> QRWidgetEntry {
        QRWidgetEntry(date: Date())
    }

    func getSnapshot(in context: Context, completion: @escaping (QRWidgetEntry) -> Void) {
        completion(QRWidgetEntry(date: Date()))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<QRWidgetEntry>) -> Void) {
        let entry = QRWidgetEntry(date: Date())
        let timeline = Timeline(entries: [entry], policy: .never)
        completion(timeline)
    }
}

// MARK: - Views

struct QRWidgetEntryView: View {
    var entry: QRWidgetEntry
    @Environment(\.widgetFamily) var family

    var body: some View {
        switch family {
        case .systemSmall:
            smallView
        case .systemMedium:
            mediumView
        default:
            mediumView
        }
    }

    private var smallView: some View {
        VStack(spacing: 8) {
            Image("QR_X")
                .resizable()
                .scaledToFit()
            Text("X @Perk_sh")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(8)
        .containerBackground(.fill.tertiary, for: .widget)
    }

    private var mediumView: some View {
        HStack(spacing: 16) {
            VStack(spacing: 6) {
                Image("QR_X")
                    .resizable()
                    .scaledToFit()
                Text("X")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity)
            VStack(spacing: 6) {
                Image("QR_LinkedIn")
                    .resizable()
                    .scaledToFit()
                Text("LinkedIn")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity)
        }
        .padding(12)
        .containerBackground(.fill.tertiary, for: .widget)
    }
}

// MARK: - Widget

struct QRWidget: Widget {
    let kind: String = "QRWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: QRWidgetProvider()) { entry in
            QRWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("QRコード")
        .description("X と LinkedIn のQRコードを表示します。")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}

#Preview(as: .systemSmall) {
    QRWidget()
} timeline: {
    QRWidgetEntry(date: .now)
}

#Preview(as: .systemMedium) {
    QRWidget()
} timeline: {
    QRWidgetEntry(date: .now)
}
