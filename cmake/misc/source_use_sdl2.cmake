#=============================================================================
# source_use_sdl2.cmake
#
# Link library with SDL2 (platform-dependent)
#=============================================================================

include_guard( GLOBAL )

set( _INTERNAL_SDL2_DIR "${THIRDPARTYDIR}/SDL2" )

function( target_use_sdl2 target )

	set(
		_INTERNAL_SDL2_FILES

		"${_INTERNAL_SDL2_DIR}/begin_code.h"
		"${_INTERNAL_SDL2_DIR}/close_code.h"
		"${_INTERNAL_SDL2_DIR}/SDL.h"
		"${_INTERNAL_SDL2_DIR}/SDL_assert.h"
		"${_INTERNAL_SDL2_DIR}/SDL_atomic.h"
		"${_INTERNAL_SDL2_DIR}/SDL_audio.h"
		"${_INTERNAL_SDL2_DIR}/SDL_bits.h"
		"${_INTERNAL_SDL2_DIR}/SDL_blendmode.h"
		"${_INTERNAL_SDL2_DIR}/SDL_clipboard.h"
		"${_INTERNAL_SDL2_DIR}/SDL_config.h"
		"${_INTERNAL_SDL2_DIR}/SDL_config_android.h"
		"${_INTERNAL_SDL2_DIR}/SDL_config_emscripten.h"
		"${_INTERNAL_SDL2_DIR}/SDL_config_iphoneos.h"
		"${_INTERNAL_SDL2_DIR}/SDL_config_macosx.h"
		"${_INTERNAL_SDL2_DIR}/SDL_config_minimal.h"
		"${_INTERNAL_SDL2_DIR}/SDL_config_ngage.h"
		"${_INTERNAL_SDL2_DIR}/SDL_config_os2.h"
		"${_INTERNAL_SDL2_DIR}/SDL_config_pandora.h"
		"${_INTERNAL_SDL2_DIR}/SDL_config_windows.h"
		"${_INTERNAL_SDL2_DIR}/SDL_config_wingdk.h"
		"${_INTERNAL_SDL2_DIR}/SDL_config_winrt.h"
		"${_INTERNAL_SDL2_DIR}/SDL_config_xbox.h"
		"${_INTERNAL_SDL2_DIR}/SDL_copying.h"
		"${_INTERNAL_SDL2_DIR}/SDL_cpuinfo.h"
		"${_INTERNAL_SDL2_DIR}/SDL_egl.h"
		"${_INTERNAL_SDL2_DIR}/SDL_endian.h"
		"${_INTERNAL_SDL2_DIR}/SDL_error.h"
		"${_INTERNAL_SDL2_DIR}/SDL_events.h"
		"${_INTERNAL_SDL2_DIR}/SDL_filesystem.h"
		"${_INTERNAL_SDL2_DIR}/SDL_gamecontroller.h"
		"${_INTERNAL_SDL2_DIR}/SDL_gesture.h"
		"${_INTERNAL_SDL2_DIR}/SDL_guid.h"
		"${_INTERNAL_SDL2_DIR}/SDL_haptic.h"
		"${_INTERNAL_SDL2_DIR}/SDL_hidapi.h"
		"${_INTERNAL_SDL2_DIR}/SDL_hints.h"
		"${_INTERNAL_SDL2_DIR}/SDL_joystick.h"
		"${_INTERNAL_SDL2_DIR}/SDL_keyboard.h"
		"${_INTERNAL_SDL2_DIR}/SDL_keycode.h"
		"${_INTERNAL_SDL2_DIR}/SDL_loadso.h"
		"${_INTERNAL_SDL2_DIR}/SDL_locale.h"
		"${_INTERNAL_SDL2_DIR}/SDL_log.h"
		"${_INTERNAL_SDL2_DIR}/SDL_main.h"
		"${_INTERNAL_SDL2_DIR}/SDL_messagebox.h"
		"${_INTERNAL_SDL2_DIR}/SDL_metal.h"
		"${_INTERNAL_SDL2_DIR}/SDL_misc.h"
		"${_INTERNAL_SDL2_DIR}/SDL_mouse.h"
		"${_INTERNAL_SDL2_DIR}/SDL_mutex.h"
		"${_INTERNAL_SDL2_DIR}/SDL_name.h"
		"${_INTERNAL_SDL2_DIR}/SDL_opengl.h"
		"${_INTERNAL_SDL2_DIR}/SDL_opengl_glext.h"
		"${_INTERNAL_SDL2_DIR}/SDL_opengles.h"
		"${_INTERNAL_SDL2_DIR}/SDL_opengles2.h"
		"${_INTERNAL_SDL2_DIR}/SDL_opengles2_gl2.h"
		"${_INTERNAL_SDL2_DIR}/SDL_opengles2_gl2ext.h"
		"${_INTERNAL_SDL2_DIR}/SDL_opengles2_gl2platform.h"
		"${_INTERNAL_SDL2_DIR}/SDL_opengles2_khrplatform.h"
		"${_INTERNAL_SDL2_DIR}/SDL_pixels.h"
		"${_INTERNAL_SDL2_DIR}/SDL_platform.h"
		"${_INTERNAL_SDL2_DIR}/SDL_power.h"
		"${_INTERNAL_SDL2_DIR}/SDL_quit.h"
		"${_INTERNAL_SDL2_DIR}/SDL_rect.h"
		"${_INTERNAL_SDL2_DIR}/SDL_render.h"
		"${_INTERNAL_SDL2_DIR}/SDL_revision.h"
		"${_INTERNAL_SDL2_DIR}/SDL_rwops.h"
		"${_INTERNAL_SDL2_DIR}/SDL_scancode.h"
		"${_INTERNAL_SDL2_DIR}/SDL_sensor.h"
		"${_INTERNAL_SDL2_DIR}/SDL_shape.h"
		"${_INTERNAL_SDL2_DIR}/SDL_stdinc.h"
		"${_INTERNAL_SDL2_DIR}/SDL_surface.h"
		"${_INTERNAL_SDL2_DIR}/SDL_system.h"
		"${_INTERNAL_SDL2_DIR}/SDL_syswm.h"
		"${_INTERNAL_SDL2_DIR}/SDL_test.h"
		"${_INTERNAL_SDL2_DIR}/SDL_test_assert.h"
		"${_INTERNAL_SDL2_DIR}/SDL_test_common.h"
		"${_INTERNAL_SDL2_DIR}/SDL_test_compare.h"
		"${_INTERNAL_SDL2_DIR}/SDL_test_crc32.h"
		"${_INTERNAL_SDL2_DIR}/SDL_test_font.h"
		"${_INTERNAL_SDL2_DIR}/SDL_test_fuzzer.h"
		"${_INTERNAL_SDL2_DIR}/SDL_test_harness.h"
		"${_INTERNAL_SDL2_DIR}/SDL_test_images.h"
		"${_INTERNAL_SDL2_DIR}/SDL_test_log.h"
		"${_INTERNAL_SDL2_DIR}/SDL_test_md5.h"
		"${_INTERNAL_SDL2_DIR}/SDL_test_memory.h"
		"${_INTERNAL_SDL2_DIR}/SDL_test_random.h"
		"${_INTERNAL_SDL2_DIR}/SDL_thread.h"
		"${_INTERNAL_SDL2_DIR}/SDL_timer.h"
		"${_INTERNAL_SDL2_DIR}/SDL_touch.h"
		"${_INTERNAL_SDL2_DIR}/SDL_types.h"
		"${_INTERNAL_SDL2_DIR}/SDL_version.h"
		"${_INTERNAL_SDL2_DIR}/SDL_video.h"
		"${_INTERNAL_SDL2_DIR}/SDL_vulkan.h"
	)

	target_sources(
		${target} PRIVATE

		${_INTERNAL_SDL2_FILES}
	)

	source_group(
		"SDL2"
		FILES
		${_INTERNAL_SDL2_FILES}
	)

	target_include_directories(
		${target} PRIVATE

		"${THIRDPARTYDIR}/SDL2"
	)

	target_link_libraries(
		${target} PRIVATE

		# linux32/linux64 osx32/osx64
		"$<${IS_POSIX}:${LIBPUBLIC}/libSDL2${IMPLIB_EXT}>"

		# win32/win64
		"$<${IS_WINDOWS}:${LIBPUBLIC}/SDL2${IMPLIB_EXT}>"
	)

endfunction()
