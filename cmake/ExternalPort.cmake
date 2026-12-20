include_guard(GLOBAL)
include(FetchContent)

function(external_port_source name local_source url sha256 output)
    if(local_source)
        set(${output} "${local_source}" PARENT_SCOPE)
        return()
    endif()

    FetchContent_Declare(${name}
        URL "${url}"
        URL_HASH "SHA256=${sha256}"
        DOWNLOAD_DIR "${EXTERNAL_BUILD_ROOT}/${name}"
        SOURCE_SUBDIR ca2-fetch-only)
    FetchContent_MakeAvailable(${name})
    set(${output} "${${name}_SOURCE_DIR}" PARENT_SCOPE)
endfunction()
