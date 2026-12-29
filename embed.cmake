set(out "// Genere par CMake, ne pas modifier\n")
foreach(pair
    "kLintsec|fonts/Lintsec.ttf"
    "kBlackOps|fonts/BlackOpsOne-Regular.ttf"
    "kKnob|img/MetalicKnobBlue.png"
    "kBackground|img/new_preamp_800_v6.png")
  string(REPLACE "|" ";" pair "${pair}")
  list(GET pair 0 sym)
  list(GET pair 1 file)
  file(READ "${CMAKE_CURRENT_LIST_DIR}/../FMR_Library/${file}" hex HEX)
  string(REGEX REPLACE "([0-9a-f][0-9a-f])" "0x\\1," bytes "${hex}")
  string(APPEND out "static const unsigned char ${sym}[] = {${bytes}};\n")
endforeach()
file(WRITE "${CMAKE_CURRENT_BINARY_DIR}/mac_assets.h" "${out}")