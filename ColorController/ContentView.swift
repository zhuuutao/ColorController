import SwiftUI
import AppKit

struct ContentView: View {
    // 初始颜色：#FF8C00 -> H: 33°, S: 100%, B: 100%
    @State private var hue: CGFloat = 33 / 360
    @State private var saturation: CGFloat = 1.0
    @State private var brightness: CGFloat = 1.0
    
    // 调节步长
    private let step: CGFloat = 0.05

    var body: some View {
        ZStack {
            // 背景颜色填充全屏
            Color(nsColor: NSColor(calibratedHue: hue, saturation: saturation, brightness: brightness, alpha: 1.0))
                .ignoresSafeArea()
        }
        // 背景监听键盘事件
        .background(
            KeyEventHandling(onKeyDown: { keyCode in
                handleKeyEvent(keyCode: keyCode)
            })
        )
    }

    private func handleKeyEvent(keyCode: UInt16) {
        switch keyCode {
        case 126: // 上方向键
            brightness = min(brightness + step, 1.0)
        case 125: // 下方向键
            brightness = max(brightness - step, 0.0)
        case 123: // 左方向键
            saturation = max(saturation - step, 0.0)
        case 124: // 右方向键
            saturation = min(saturation + step, 1.0)
        case 49:  // 空格键
            hue = 33 / 360
            saturation = 1.0
            brightness = 1.0
        default:
            break
        }
    }
}

// 辅助组件：用于在 SwiftUI 中捕获键盘原始事件
struct KeyEventHandling: NSViewRepresentable {
    let onKeyDown: (UInt16) -> Void

    class KeyView: NSView {
        var onKeyDown: ((UInt16) -> Void)?

        override var acceptsFirstResponder: Bool { true }

        override func keyDown(with event: NSEvent) {
            onKeyDown?(event.keyCode)
        }
    }

    func makeNSView(context: Context) -> KeyView {
        let view = KeyView()
        view.onKeyDown = onKeyDown
        DispatchQueue.main.async {
            view.window?.makeFirstResponder(view)
        }
        return view
    }

    func updateNSView(_ nsView: KeyView, context: Context) {}
}
