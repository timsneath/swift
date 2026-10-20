// RUN: %target-typecheck-verify-swift
// REQUIRES: OS=windows-msvc

import WinSDK

let _: DWORD = HANDLE_FLAG_INHERIT
let _: DWORD = INFINITE
let _: DWORD = INVALID_FILE_ATTRIBUTES
let _: UINT = QS_MOUSE
let _: DWORD = STARTF_USESTDHANDLES
let _: DWORD = STD_ERROR_HANDLE
let _: DWORD = STD_INPUT_HANDLE
let _: DWORD = STD_OUTPUT_HANDLE
let _: CInt = CW_USEDEFAULT

// Constant groups whose types come from Win32 metadata.
let _: UINT = WM_CREATE
let _: UINT = WM_KEYDOWN
let _: UINT = DT_CENTER | DT_VCENTER | DT_SINGLELINE
let _: UINT = CS_HREDRAW | CS_VREDRAW
let _: UINT = MB_ICONINFORMATION
let _: INT = SW_SHOWNORMAL
let _: WORD = VK_RETURN

func windowProc(_ uMsg: UINT) {
  switch uMsg {
  case WM_CREATE, WM_PAINT, WM_DESTROY: break
  default: break
  }
}

func show(_ hwnd: HWND) {
  ShowWindow(hwnd, SW_SHOWNORMAL)
}
