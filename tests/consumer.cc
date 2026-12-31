#include <sodium.h>

int main() {
  if (sodium_init() < 0 || sodium_library_version_major() != 26) return 1;
  unsigned char data[2] = {};
  return sodium_hex2bin(data, 2, "1234", 4, nullptr, nullptr, nullptr) != 0 ||
         data[0] != 0x12 || data[1] != 0x34;
}
