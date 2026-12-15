import SwiftUI

struct ContentView: View {
    var body: some View {
        WebView(url: URL(string: "https://www.max.com")!)
            .edgesIgnoringSafeArea(.all)
            // กำหนดขนาดขั้นต่ำให้เป็น 16:9 พอดี (1120 / 16 * 9 = 630)
            .frame(minWidth: 1120, minHeight: 630)
            .background(Color.black)
            // ล็อคสัดส่วนหน้าต่างเวลาใช้เมาส์ดึงย่อ/ขยาย
            .onAppear {
                DispatchQueue.main.async {
                    if let window = NSApplication.shared.windows.first {
                        window.contentAspectRatio = NSSize(width: 16, height: 9)
                    }
                }
            }
    }
}
