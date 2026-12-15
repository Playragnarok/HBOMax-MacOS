import SwiftUI

@main
struct HBOMaxApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        // กำหนดขนาดหน้าต่างเริ่มต้นที่ 1120x630 (สัดส่วน 16:9)
        .defaultSize(width: 1120, height: 630)
        // ให้หน้าต่างยืดหยุ่นตามเนื้อหาภายใน
        .windowResizability(.contentSize)
    }
}
