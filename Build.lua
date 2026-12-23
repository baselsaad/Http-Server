-- workspace
workspace "Http"
	architecture "x64"
	startproject "HttpServer"
	configurations { "Debug", "Release" }
	
outputdir = "%{cfg.buildcfg}_%{cfg.system}"
ProjectRoot = os.getcwd()
Library = {}

-- Server Project 
project "HttpServer"
	kind "StaticLib"
	language "C++"
	cppdialect "C++23"
	staticruntime "on"

	-- Final binaries go to: bin/Debug-windows-x86_64/MyApp/
    targetdir ("Binaries/" .. outputdir .. "/%{prj.name}")
    -- Intermediate files go to: bin-int/Debug-windows-x86_64/MyApp/
    objdir ("Intermediate/" .. outputdir .. "/%{prj.name}")

	pchheader "pch.h"
	pchsource "HttpServer/src/pch.cpp"

	files { "HttpServer/src/**.hpp","HttpServer/src/**.cpp", "HttpServer/src/**.h", "HttpServer/src/**.c" }

	defines
	{
		"_CRT_SECURE_NO_WARNINGS",
		"PROJECT_ROOT=\"" .. ProjectRoot .. "\""
	}

	includedirs
	{
		"%{wks.location}/HttpServer/src",
	}

	links 
	{ 
		-- "GLFW",
		-- "ImGui",
		-- "Optick",
		-- "%{Library.Vulkan}",
	}

	defines
	{
		--"GLEW_STATIC",
		--"PLATFORM_WINDOWS",
	}

   filter { "configurations:Debug" }
      defines { "DEBUG" }
      symbols "On"

   filter { "configurations:Release" }
      defines { "NDEBUG" }
      optimize "On"
		
-- Client Project
project "HttpClient"
	kind "ConsoleApp"
	language "C++"
	cppdialect "C++23"
	staticruntime "on"

	-- Final binaries go to: bin/Debug-windows-x86_64/MyApp/
    targetdir ("Binaries/" .. outputdir .. "/%{prj.name}")
    -- Intermediate files go to: bin-int/Debug-windows-x86_64/MyApp/
    objdir ("Intermediate/" .. outputdir .. "/%{prj.name}")

	files { "HttpClient/src/**.hpp","HttpClient/src/**.cpp", "HttpClient/src/**.h", "HttpClient/src/**.c" }

	defines
	{
		"_CRT_SECURE_NO_WARNINGS",
		"PROJECT_ROOT=\"" .. ProjectRoot .. "\""
	}

	links
	{
		"HttpServer"
	}

	includedirs
	{
		"%{wks.location}/HttpClient/src",
	}

	filter { "configurations:Debug" }
      defines { "DEBUG" }
      symbols "On"

   filter { "configurations:Release" }
      defines { "NDEBUG" }
      optimize "On"


	  -- Clean
newaction {
    trigger = "clean",
    description = "Remove all binaries and intermediate binaries, and vs files.",
    execute = function()

        print("Removing binaries")
        os.rmdir("./Binaries")

        print("Removing intermediate binaries")
        os.rmdir("./Intermediate")

        print("Removing project files")
        os.rmdir("./.vs")

        print("Removing Profiler files")
        os.rmdir("./Profiler")

        os.remove("**.sln")
        os.remove("**.vcxproj")
        os.remove("**.vcxproj.filters")
        os.remove("**.vcxproj.user")
        print("Done")
    end
}