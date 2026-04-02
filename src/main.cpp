#include "lib1/lib_string.hpp"
#include "lib2/lib_int.hpp"

int main() {
  Lib1 string;
  string.setStr("Hello");

  Lib2 integer;
  integer.setInt(10);

  std::cout << string.getStr() + " " + std::to_string(integer.getInt()) + " !"
            << std::endl;

  return 0;
}
