# Run from the source root. Ask CMake which targets actually exist.
cmake_minimum_required(VERSION 3.19)
find_program(ninja NAMES ninja)
if(ninja)
  set(build build_ninja)
  set(generator -G Ninja)
else()
  set(build build)
endif()

set(api "${build}/.cmake/api/v1")
file(WRITE "${api}/query/codemodel-v2" "")
execute_process(COMMAND "${CMAKE_COMMAND}" -S . -B "${build}" ${generator}
                        -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
                COMMAND_ERROR_IS_FATAL ANY)
if(EXISTS "${build}/compile_commands.json")
  execute_process(COMMAND "${CMAKE_COMMAND}" -E copy_if_different
                          "${build}/compile_commands.json" .
                  COMMAND_ERROR_IS_FATAL ANY)
endif()
execute_process(COMMAND "${CMAKE_COMMAND}" --build "${build}"
                COMMAND_ERROR_IS_FATAL ANY)

# A custom run target is optional. Do not hide errors from an existing target.
file(GLOB candidates "${api}/reply/target-run-*.json")
foreach(candidate IN LISTS candidates)
  file(READ "${candidate}" data)
  string(JSON name GET "${data}" name)
  if(name STREQUAL "run")
    execute_process(COMMAND "${CMAKE_COMMAND}" --build "${build}" --target run
                    COMMAND_ERROR_IS_FATAL ANY)
    break()
  endif()
endforeach()
