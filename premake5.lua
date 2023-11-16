-- premake5.lua
workspace "everything"
   configurations { "Debug", "Release" }

project "tier0"
   kind "SharedLib"
   language "CC++"
   targetdir "bin/%{cfg.buildcfg}"

   files { "**.h", "**.c" }

   filter "configurations:Debug"
      defines { "_DEBUG", "_WINDOWS", "_USRDLL", "TIER0_DLL_EXPORT", "_WIN32", "_CRT_SECURE_NO_WARNINGS", "%(PreprocessorDefinitions)" }
      symbols "On"

   filter "configurations:Release"
      defines { "NDEBUG" }
      optimize "On"