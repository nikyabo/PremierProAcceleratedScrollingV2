#SingleInstance Force
SetWorkingDir A_ScriptDir
Persistent  ; Keeps script running automatically

; Initial configuration
global alt_scroll_delay := 3
global alt_min_multiplier := 1.8
global alt_max_multiplier := 6.5
global timeout := 400
global tooltips := 1
global smooth_scroll := 1
global normal_scroll := 0
global acceleration_curve := 0.85

; Runtime variables
global alt_distance := 0
global alt_vmax := 1.0
global accumulated_scroll := 0.0
global multiplier := 0.0

; Create GUI
MyGui := Gui("+AlwaysOnTop +Resize", "Premiere Pro Accelerated Scrolling")
MyGui.OnEvent("Close", GuiClose)
MyGui.OnEvent("Escape", GuiClose)
MyGui.SetFont("s9", "Segoe UI")

; Settings GroupBox
MyGui.AddGroupBox("x10 y10 w400 h420", "Premiere-Style Scroll Settings")

; Scroll Behavior Section
MyGui.AddText("x20 y35 w380", "Scroll Behavior:")
ddl := MyGui.AddDropDownList("x20 y55 w120 AltSubmit Choose" (smooth_scroll ? 1 : 2), ["Pixel-Perfect", "Standard"])
ddl.OnEvent("Change", InstantUpdate)
MyGui.AddText("x150 y55 w240 h35 cGray", "Pixel-Perfect: Timeline precision (smooth scrolling for detailed work)`nStandard: Clip browsing (stepped scrolling for quick navigation)")

; Scroll Delay Section
MyGui.AddText("x20 y100 w380", "Scroll Interval (ms):")
MyGui.AddText("x20 y120 w370 h35 cGray", "Time between scroll packets. Lower values create smoother scrolling`nRange: 1-15ms (3ms recommended for optimal balance)")
sldDelay := MyGui.AddSlider("x20 y160 w380 Range1-15 AltSubmit", alt_scroll_delay)
sldDelay.OnEvent("Change", InstantUpdate)

; Min Multiplier Section
MyGui.AddText("x20 y190 w380", "Base Sensitivity:")
MyGui.AddText("x20 y210 w370 h35 cGray", "Initial scroll strength (1.0 = native Windows scrolling)`nRange: 0.5-3.0 (1.8 recommended for precise control)")
sldMin := MyGui.AddSlider("x20 y250 w380 Range5-30 AltSubmit", Floor(alt_min_multiplier*10))
sldMin.OnEvent("Change", InstantUpdate)

; Max Multiplier Section
MyGui.AddText("x20 y280 w380", "Peak Sensitivity:")
MyGui.AddText("x20 y300 w370 h35 cGray", "Maximum accelerated strength for rapid navigation`nRange: 2.0-15.0 (6.5 recommended for balanced speed)")
sldMax := MyGui.AddSlider("x20 y340 w380 Range20-150 AltSubmit", Floor(alt_max_multiplier*10))
sldMax.OnEvent("Change", InstantUpdate)

; Scroll Options
cbNormal := MyGui.AddCheckbox("x20 y380 Checked" normal_scroll, "Apply to normal scroll (without Alt key)")
cbNormal.OnEvent("Click", InstantUpdate)
cbTooltips := MyGui.AddCheckbox("x250 y380 Checked" tooltips, "Show speed multiplier")
cbTooltips.OnEvent("Click", InstantUpdate)

; Presets GroupBox
MyGui.AddGroupBox("x10 y440 w400 h120", "Professional Presets")

; Preset Buttons
MyGui.AddButton("x20 y460 w70", "Timeline").OnEvent("Click", Preset1)
MyGui.AddButton("x100 y460 w70", "Audio").OnEvent("Click", Preset2)
MyGui.AddButton("x180 y460 w70", "Cutting").OnEvent("Click", Preset3)
MyGui.AddButton("x260 y460 w70", "Review").OnEvent("Click", Preset4)
MyGui.AddButton("x340 y460 w70", "Speed").OnEvent("Click", Preset5)

; Sensitivity Level Buttons
MyGui.AddText("x20 y495 w380", "Sensitivity Levels:")
MyGui.AddButton("x20 y515 w70", "Level 1").OnEvent("Click", Level1)
MyGui.AddButton("x100 y515 w70", "Level 2").OnEvent("Click", Level2)
MyGui.AddButton("x180 y515 w70", "Level 3").OnEvent("Click", Level3)
MyGui.AddButton("x260 y515 w70", "Level 4").OnEvent("Click", Level4)
MyGui.AddButton("x340 y515 w70", "Level 5").OnEvent("Click", Level5)

; Status bar
sbStatus := MyGui.AddText("x10 y540 w400", "")
UpdateStatusBar()

; Tray Menu Configuration
A_TrayMenu.Delete()
A_TrayMenu.Add("Open Settings", ShowGUI)
A_TrayMenu.Add("Suspend Script", ToggleSuspend)
A_TrayMenu.Add("Exit", ExitScript)
A_TrayMenu.Default := "Open Settings"
A_TrayMenu.ToolTip := "Premiere Pro Accelerated Scrolling"

MyGui.Show("w420 h580")

; Preset configurations
Preset1(*) {
    SetPreset(4, 1.2, 2.0, 0)
}

Preset2(*) {
    SetPreset(2, 2.5, 8.0, 1)
}

Preset3(*) {
    SetPreset(3, 1.8, 6.5, 0)
}

Preset4(*) {
    SetPreset(5, 1.8, 3.5, 0)
}

Preset5(*) {
    SetPreset(1, 3.0, 12.0, 1)
}

; Sensitivity Level handlers
SetSensitivityLevel(minMult, maxMult) {
    global
    sldMin.Value := Floor(minMult*10)
    sldMax.Value := Floor(maxMult*10)
    InstantUpdate()
}

Level1(*) {
    SetSensitivityLevel(1.2, 2.0)
}

Level2(*) {
    SetSensitivityLevel(1.8, 3.5)
}

Level3(*) {
    SetSensitivityLevel(1.8, 6.5)
}

Level4(*) {
    SetSensitivityLevel(2.5, 8.0)
}

Level5(*) {
    SetSensitivityLevel(3.0, 12.0)
}

SetPreset(delay, minMult, maxMult, mode) {
    global
    sldDelay.Value := delay
    sldMin.Value := Floor(minMult*10)
    sldMax.Value := Floor(maxMult*10)
    ddl.Value := mode + 1  ; mode 0 = Pixel-Perfect (item 1), 1 = Standard (item 2)
    InstantUpdate()
}

; Real-time update handler
InstantUpdate(*) {
    global
    alt_scroll_delay := sldDelay.Value
    alt_min_multiplier := sldMin.Value/10
    alt_max_multiplier := sldMax.Value/10
    tooltips := cbTooltips.Value
    ; Item 1 is Pixel-Perfect, the smooth mode; item 2 is Standard, the stepped one.
    ; This used to be ddl.Value - 1, which ran the opposite mode to the one chosen.
    smooth_scroll := (ddl.Value = 1) ? 1 : 0
    normal_scroll := cbNormal.Value
    UpdateStatusBar()
}

; Window activation check
IsPremiereActive() {
    return WinActive("ahk_exe Adobe Premiere Pro.exe")
}

; Hotkey context - Only enable in Premiere Pro
#HotIf IsPremiereActive()
    ; Normal scroll handling
    #HotIf IsPremiereActive() && normal_scroll
        WheelUp::HandleScroll("Up", false)
        WheelDown::HandleScroll("Down", false)
    #HotIf

    ; Alt+scroll handling
    !WheelUp::HandleScroll("Up", true)
    !WheelDown::HandleScroll("Down", true)
#HotIf

HandleScroll(direction, isAlt) {
    global
    Critical
    static priorKey := ""
    t := A_TimeSincePriorHotkey
    currentKey := isAlt ? "!Wheel" direction : "Wheel" direction
    
    if (A_PriorHotkey = currentKey && t < timeout) {
        alt_distance++
        
        ; Acceleration physics
        v := (t < 100 && t > 1) ? (250.0/(t**acceleration_curve)) : 1.0
        
        ; Velocity tracking
        alt_vmax := (v > alt_vmax) 
            ? (alt_vmax*0.7 + v*0.3) 
            : (alt_vmax*0.95 + v*0.05)
        
        ; Dynamic multiplier
        multiplier := alt_min_multiplier + (alt_vmax - 1.0) * (alt_max_multiplier - alt_min_multiplier)/4.2
        multiplier := smooth_scroll ? multiplier : Round(multiplier, 1)
        
        if (tooltips)
            SetTimer(ShowQuickToolTip, -1)
        
        if (smooth_scroll) {
            accumulated_scroll += multiplier
            full_scrolls := Floor(accumulated_scroll)
            if (full_scrolls >= 1) {
                Loop full_scrolls {
                    SendInput(isAlt ? "!{Wheel" direction "}" : "{Wheel" direction "}")
                    Sleep(alt_scroll_delay)
                }
                accumulated_scroll -= full_scrolls
            }
        } else {
            steps := Floor(multiplier)
            remainder := multiplier - steps
            
            Loop steps {
                SendInput(isAlt ? "!{Wheel" direction "}" : "{Wheel" direction "}")
                Sleep(alt_scroll_delay)
            }
            
            rand := Random(0.0, 1.0)
            if (rand < remainder) {
                SendInput(isAlt ? "!{Wheel" direction "}" : "{Wheel" direction "}")
                Sleep(alt_scroll_delay)
            }
        }
    }
    else {
        alt_distance := 0
        alt_vmax := 1.0
        accumulated_scroll := 0.0
        
        multiplier := alt_min_multiplier
        Loop Floor(multiplier) {
            SendInput(isAlt ? "!{Wheel" direction "}" : "{Wheel" direction "}")
            Sleep(alt_scroll_delay)
        }
    }
    priorKey := currentKey
}

ShowQuickToolTip() {
    ToolTip("×" Round(multiplier, 1))
    SetTimer(RemoveToolTip, -timeout)
}

RemoveToolTip() {
    ToolTip()
}

UpdateStatusBar() {
    global
    status_text := Format(
        "Current: Delay={1}ms | Base={2}x | Peak={3}x | Mode={4}",
        alt_scroll_delay,
        Round(alt_min_multiplier, 1),
        Round(alt_max_multiplier, 1),
        smooth_scroll ? "Pixel-Perfect" : "Standard"
    )
    sbStatus.Text := status_text
}

; System tray handlers
ShowGUI(*) {
    MyGui.Show()
}

ToggleSuspend(*) {
    Suspend(-1)
    A_TrayMenu.ToggleCheck("Suspend Script")
    UpdateStatusBar()
}

ExitScript(*) {
    ExitApp()
}

GuiClose(*) {
    MyGui.Hide()
}

#HotIf
Hotkey "#WheelUp", (*) => Suspend(-1)
Hotkey "#WheelDown", ExitApp