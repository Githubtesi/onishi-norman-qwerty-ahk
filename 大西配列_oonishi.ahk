; =========================================================
;  QWERTY / 大西 2モード切替
;  AutoHotkey v2.0.19 用
; =========================================================

SendMode "Input"
SetWorkingDir(A_ScriptDir)

global layoutMode := 0 ; 0=QWERTY, 1=大西

ExecuteToggle() {
    global layoutMode
    layoutMode := Mod(layoutMode + 1, 2)

    if (layoutMode = 1)
        ShowModernMsg("大西配列", "🈶")
    else
        ShowModernMsg("QWERTY配列", "🔤")
}

^!Space:: ExecuteToggle()

; ---------------------------------------------------------
; q + w 同時押し
; ---------------------------------------------------------
$q:: {
    if KeyWait("w", "D T0.075") {
        SendInput "{vkF3}"
        KeyWait("w")
        Send("{Backspace}")
    } else {
        Send("q")
    }
}

; ---------------------------------------------------------
; モダン通知
; ---------------------------------------------------------
ShowModernMsg(text, icon := "") {
    monitorW := A_ScreenWidth
    monitorH := A_ScreenHeight
    g := Gui("+AlwaysOnTop -Caption +ToolWindow")
    g.BackColor := "202020"
    g.Add("Text", "x20 y15 cWhite", icon)
    g.Add("Text", "x60 y15 w250 cWhite", text)
    g.Show("NoActivate x" monitorW - 320 " y" monitorH - 120 " AutoSize")
    Loop 10 {
        WinSetTransparent(25 * A_Index, "ahk_id " g.Hwnd)
        Sleep 20
    }
    SetTimer(() => g.Destroy(), -1500)
}

; =========================================================
; 大西配列
; =========================================================
#HotIf (layoutMode = 1) && !(GetKeyState("Ctrl","P") || GetKeyState("Alt","P"))

sc079 & Space:: Send("{Enter}")
sc079 & sc07B:: Send("{Backspace}")

sc079 & k:: Send("{Down}")
sc079 & i:: Send("{Up}")
sc079 & j:: Send("{Left}")
sc079 & l:: Send("{Right}")
sc079 & h:: Send("{Home}")
sc079 & sc027:: Send("{End}")    ; sc027 = 「;」キー（JIS）

sc07B:: return                     ; 変換キー単独では何もしない
sc07B & v:: Send("#v")             ; 変換 + v → Win + V（クリップボード履歴）

-::/
w::l
e::u
r::,
t::.
y::Send("{_}")
u::w
i::r
o::y
a::e
s::i
d::a
f::o
g::f
h::k
j::t
k::n
l::s
sc027::h
b::-
n::g
m::d
,::m
.::j
/::b

#HotIf
