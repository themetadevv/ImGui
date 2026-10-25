project "imgui"
	kind "StaticLib"
	language "C++"
    cppdialect "C++23"
	systemversion "latest"
	staticruntime "Off" 

	targetdir ("bin/build/%{cfg.system}_%{cfg.buildcfg}")
    objdir ("bin/intermediates/%{cfg.system}")

	-- add files to be compiled
	files
	{
		"*.h",
		"*.cpp"
	}

	filter "configurations:Debug"
		runtime "Debug"
		symbols "on"
		optimize "off"

	filter "configurations:Release"
		runtime "Release"
		symbols "off"
		optimize "on"
