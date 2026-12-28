// Minimal stand-in for ATL's <atlbase.h>.
//
// flutter_local_notifications_windows only needs the CW2A string conversion
// helper. The real header ships with the optional "C++ ATL" Visual Studio
// component; this shim is put on the include path only when that component is
// not installed (see windows/CMakeLists.txt).
#pragma once

#include <windows.h>

#include <string>

class CW2A {
 public:
  explicit CW2A(const wchar_t* text, UINT code_page = CP_ACP) {
    if (text == nullptr) return;
    const int size =
        ::WideCharToMultiByte(code_page, 0, text, -1, nullptr, 0, nullptr, nullptr);
    if (size <= 1) return;
    value_.resize(static_cast<size_t>(size));
    ::WideCharToMultiByte(code_page, 0, text, -1, value_.data(), size, nullptr,
                          nullptr);
    value_.resize(static_cast<size_t>(size) - 1);
  }

  operator const char*() const { return value_.c_str(); }

 private:
  std::string value_;
};
