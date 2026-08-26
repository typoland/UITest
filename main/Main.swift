@_cdecl("app_main")
func app_main() {
    // Panel bring-up. On the ESP32-C6-LCD-1.9 this is the UILVGL driver's own
    // weak default (Sources/UILVGL/Panel/lcd_bridge.c): SPI + ST7789 +
    // esp_lvgl_port. Drop a lcd_bridge.c into this folder to use a different
    // display -- the linker prefers yours.
    lcd_bridge_init()

    // Builds the view tree and re-runs it after every @State change.
    UI.mount(ContentView())
    print("UILVGL mounted: \(UI.screenWidth.text)x\(UI.screenHeight.text)")

    // app_main may return -- the LVGL task keeps the screen alive and the
    // mounted root (with its @State) lives in UI's globals -- but staying
    // parked here leaves somewhere obvious to add periodic work.
    while true { delayMiliseconds(1000) }
}
