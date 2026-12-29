import AppKit
import SwiftUI

struct NotchGuideView: View {
    let onClose: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 12) {
                Image(systemName: "rectangle.topthird.inset.filled")
                    .font(.system(size: 30))
                    .foregroundStyle(.indigo)
                VStack(alignment: .leading, spacing: 2) {
                    Text("NotchApp — Умная чёлка MacBook")
                        .font(.title2.bold())
                    Text("Центр управления прямо в вырезе экрана MacBook")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }

            Divider()

            VStack(alignment: .leading, spacing: 10) {
                row("cursorarrow.click.2", .indigo, "Как открыть панель",
                    "Наведи курсор на чёлку вверху экрана (или нажми ⌃⌥N) — панель плавно раскроется. Esc закрывает панель.")
                row("music.note.list", .pink, "Музыка, буфер обмена и заметки",
                    "Управляй текущим треком, открывай историю буфера обмена, быстрые заметки, переводчик и ИИ-помощника. Клавиши ⌘1…⌘0 быстро переключают вкладки.")
                row("server.rack", .teal, "Мониторинг и инструменты",
                    "Следи за серверами, интернетом, загрузкой Mac, используй зеркало камеры, пипетку цвета, суфлёр и прилипание окон.")
                row("eye.slash.fill", .green, "Невидимость на записи экрана",
                    "Чёлка автоматически скрыта при демонстрации и записи экрана — никто не увидит твои заметки и суфлёр.")
            }

            Spacer()

            HStack {
                Text("Справка всегда доступна через иконку NotchApp в строке меню → «Инструкция…».")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Spacer()
                Button("Понятно") { onClose() }
                    .buttonStyle(.borderedProminent)
                    .keyboardShortcut(.defaultAction)
            }
        }
        .padding(20)
        .frame(width: 500, height: 395)
    }

    private func row(_ icon: String, _ color: Color, _ title: String, _ text: String) -> some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: icon).font(.title3).foregroundStyle(color).frame(width: 24)
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.callout.weight(.semibold))
                Text(text).font(.caption).foregroundStyle(.secondary).fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}

final class NotchGuideController {
    static let shared = NotchGuideController()
    private var window: NSWindow?
    private let shownKey = "didShowNotchGuideV1"

    func showIfFirstLaunch() {
        guard !UserDefaults.standard.bool(forKey: shownKey) else { return }
        UserDefaults.standard.set(true, forKey: shownKey)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) { self.show() }
    }

    func show() {
        if window == nil {
            let view = NotchGuideView { [weak self] in self?.window?.close() }
            let w = NSWindow(contentViewController: NSHostingController(rootView: view))
            w.title = "NotchApp — Инструкция"
            w.styleMask = [.titled, .closable]
            w.isReleasedWhenClosed = false
            window = w
        }
        NSApp.activate(ignoringOtherApps: true)
        window?.center()
        window?.makeKeyAndOrderFront(nil)
    }
}
