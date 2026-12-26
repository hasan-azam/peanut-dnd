# Strict warnings, treated as errors, for our own targets only.
# PRIVATE keeps these flags from reaching projects that link to us.
function(peanut_enable_warnings target)
    if(MSVC)
        target_compile_options(${target} PRIVATE /W4 /WX /permissive-)
    else()
        target_compile_options(
            ${target} PRIVATE -Wall -Wextra -Wpedantic -Wconversion -Wshadow -Werror
        )
    endif()
endfunction()
