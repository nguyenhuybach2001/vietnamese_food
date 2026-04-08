import WidgetKit
import SwiftUI

// MARK: - Data Model
struct WidgetData {
    let solarDate: String
    let lunarDate: String
    let lunarYear: String
    let temperature: String
    let locationName: String
}

// MARK: - Timeline Provider
struct Provider: TimelineProvider {
    let appGroupId = "group.com.bach.vietnamesefood"
    
    func placeholder(in context: Context) -> SimpleEntry {
        SimpleEntry(date: Date(), data: WidgetData(
            solarDate: "07/04/2026",
            lunarDate: "10/03",
            lunarYear: "2026",
            temperature: "28°C",
            locationName: "Hà Nội"
        ))
    }
    
    func getSnapshot(in context: Context, completion: @escaping (SimpleEntry) -> ()) {
        let entry = SimpleEntry(date: Date(), data: loadData())
        completion(entry)
    }
    
    func getTimeline(in context: Context, completion: @escaping (Timeline<SimpleEntry>) -> ()) {
        let entry = SimpleEntry(date: Date(), data: loadData())
        // Cập nhật mỗi 30 phút
        let nextUpdate = Calendar.current.date(byAdding: .minute, value: 30, to: Date())!
        let timeline = Timeline(entries: [entry], policy: .after(nextUpdate))
        completion(timeline)
    }
    
    private func loadData() -> WidgetData {
        let userDefaults = UserDefaults(suiteName: appGroupId)
        
        return WidgetData(
            solarDate: userDefaults?.string(forKey: "solar_date") ?? "--/--/----",
            lunarDate: userDefaults?.string(forKey: "lunar_date") ?? "--/--",
            lunarYear: userDefaults?.string(forKey: "lunar_year") ?? "----",
            temperature: userDefaults?.string(forKey: "temperature") ?? "--°C",
            locationName: userDefaults?.string(forKey: "location_name") ?? "Việt Nam"
        )
    }
}

// MARK: - Timeline Entry
struct SimpleEntry: TimelineEntry {
    let date: Date
    let data: WidgetData
}

// MARK: - Widget View
struct VietnameseFoodWidgetEntryView: View {
    var entry: Provider.Entry
    
    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 1.0, green: 0.42, blue: 0.21),  // #FF6B35
                    Color(red: 0.83, green: 0.18, blue: 0.18)  // #D32F2F
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            
            VStack(alignment: .leading, spacing: 6) {
                // Ngày dương lịch
                Text(entry.data.solarDate)
                    .font(.system(size: 22, weight: .bold))
                    .foregroundColor(.white)
                
                // Ngày âm lịch
                HStack(spacing: 4) {
                    Text("ÂL:")
                        .font(.system(size: 12))
                        .foregroundColor(.white.opacity(0.7))
                    
                    Text(entry.data.lunarDate)
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(.white)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(Color.white.opacity(0.2))
                        .cornerRadius(8)
                }
                
                // Divider
                Rectangle()
                    .fill(Color.white.opacity(0.25))
                    .frame(width: 40, height: 1)
                    .padding(.vertical, 2)
                
                // Nhiệt độ & Vị trí
                HStack(spacing: 4) {
                    Text(entry.data.temperature)
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.white)
                    
                    Text("•")
                        .foregroundColor(.white.opacity(0.5))
                    
                    Text(entry.data.locationName)
                        .font(.system(size: 12))
                        .foregroundColor(.white.opacity(0.7))
                        .lineLimit(1)
                }
            }
            .padding(16)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
        }
    }
}

// MARK: - Widget Configuration
struct VietnameseFoodWidget: Widget {
    let kind: String = "VietnameseFoodWidget"
    
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { entry in
            if #available(iOS 17.0, *) {
                VietnameseFoodWidgetEntryView(entry: entry)
                    .containerBackground(.clear, for: .widget)
            } else {
                VietnameseFoodWidgetEntryView(entry: entry)
            }
        }
        .configurationDisplayName("Lịch Việt Nam")
        .description("Ngày âm lịch, dương lịch và nhiệt độ hiện tại")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}

// MARK: - Preview
@available(iOS 17.0, *)
#Preview(as: .systemSmall) {
    VietnameseFoodWidget()
} timeline: {
    SimpleEntry(date: .now, data: WidgetData(
        solarDate: "07/04/2026",
        lunarDate: "10/03",
        lunarYear: "2026",
        temperature: "28°C",
        locationName: "Hà Nội"
    ))
}
