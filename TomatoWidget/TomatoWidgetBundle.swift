import WidgetKit
import SwiftUI

@main
struct TomatoWidgetBundle: WidgetBundle {
    var body: some Widget {
        // 只保留灵动岛组件
        TomatoWidgetLiveActivity()
        
        // 删除了 TomatoWidget() 和 TomatoWidgetControl()
        // 因为它们需要 iOS 17/18，且我们暂时不需要
    }
}
