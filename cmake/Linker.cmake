macro(vksjit_configure_linker project_name)
  set(vksjit_USER_LINKER_OPTION
      "DEFAULT"
      CACHE STRING "Linker to be used")
  set(vksjit_USER_LINKER_OPTION_VALUES
      "DEFAULT"
      "SYSTEM"
      "LLD"
      "GOLD"
      "BFD"
      "MOLD"
      "SOLD"
      "APPLE_CLASSIC"
      "MSVC")
  set_property(CACHE vksjit_USER_LINKER_OPTION PROPERTY STRINGS ${vksjit_USER_LINKER_OPTION_VALUES})
  list(
    FIND
    vksjit_USER_LINKER_OPTION_VALUES
    ${vksjit_USER_LINKER_OPTION}
    vksjit_USER_LINKER_OPTION_INDEX)

  if(${vksjit_USER_LINKER_OPTION_INDEX} EQUAL -1)
    message(
      STATUS
        "Using custom linker: '${vksjit_USER_LINKER_OPTION}', explicitly supported entries are ${vksjit_USER_LINKER_OPTION_VALUES}"
    )
  endif()

  set_target_properties(${project_name} PROPERTIES LINKER_TYPE "${vksjit_USER_LINKER_OPTION}")
endmacro()
