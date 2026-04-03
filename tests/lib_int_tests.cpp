#include <cassert>

#include "lib2/lib_int.hpp"

void test_lib_int() {
  Lib2 str;
  str.setInt(10);
  assert(str.getInt() == 10);
}

int main() {
  test_lib_int();
  return 0;
}