import ActivityKit
import WidgetKit
import SwiftUI

struct TomatoWidgetLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: TomatoAttributes.self) { context in
            // ==============================
            // 🔒 1. 锁屏界面 UI (Lock Screen)
            // ==============================
            HStack(spacing: 15) {
                // 左侧：状态图标和文字
                VStack(alignment: .leading, spacing: 4) {
                    HStack {
                        Image(systemName: context.state.modeName.contains("专注") ? "flame.fill" : "cup.and.saucer.fill")
                            .foregroundColor(context.state.modeName.contains("专注") ? Color(red: 1.0, green: 0.37, blue: 0.43) : Color(red: 0.26, green: 0.90, blue: 0.58))
                        Text(context.attributes.taskName)
                            .font(.headline)
                            .foregroundColor(.white) // 纯白标题
                    }
                    Text(context.state.modeName)
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.8)) // 浅白副标题
                }
                
                Spacer()
                
                // 右侧：巨大的倒计时
                Text(timerInterval: Date()...Date().addingTimeInterval(Double(context.state.timeRemaining)), countsDown: true)
                    .font(.system(size: 36, weight: .black, design: .rounded)) // 加粗字体
                    .foregroundColor(.white) // 🔥 改为纯白色，对比度最高
                    .shadow(color: .black.opacity(0.5), radius: 2, x: 0, y: 2) // 增加阴影，更立体
            }
            .padding()
            .activityBackgroundTint(Color.black.opacity(0.85)) // 加深背景
            .activitySystemActionForegroundColor(Color.white)

        } dynamicIsland: { context in
            // ==============================
            // 🏝️ 2. 灵动岛 UI (Dynamic Island)
            // ==============================
            DynamicIsland {
                // 展开状态 (Expanded)
                DynamicIslandExpandedRegion(.leading) {
                    Label(context.state.modeName, systemImage: "timer")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.9))
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text(timerInterval: Date()...Date().addingTimeInterval(Double(context.state.timeRemaining)), countsDown: true)
                        .font(.title2)
                        .fontWeight(.heavy) // 加粗
                        .foregroundColor(Color(red: 1.0, green: 0.37, blue: 0.43))
                }
                DynamicIslandExpandedRegion(.bottom) {
                    ProgressView(value: context.state.progress)
                        .tint(Color(red: 1.0, green: 0.37, blue: 0.43))
                        .padding(.horizontal)
                }
            } compactLeading: {
                // 收起状态 (左)
                Image(systemName: "flame.fill")
                    .foregroundColor(Color(red: 1.0, green: 0.37, blue: 0.43))
            } compactTrailing: {
                // 收起状态 (右) - 保持醒目颜色
                Text(timerInterval: Date()...Date().addingTimeInterval(Double(context.state.timeRemaining)), countsDown: true)
                    .font(.system(size: 14, weight: .bold, design: .rounded))
                    .frame(width: 42)
                    .foregroundColor(Color(red: 1.0, green: 0.37, blue: 0.43))
            } minimal: {
                Image(systemName: "timer")
                    .foregroundColor(Color(red: 1.0, green: 0.37, blue: 0.43))
            }
        }
    }
}
