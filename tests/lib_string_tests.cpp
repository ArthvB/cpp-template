#include <cassert>

#include "lib1/lib_string.hpp"

void test_lib_string() {
  Lib1 str;
  str.setStr("test");
  assert(str.getStr() == "test");
}

int main() {
  test_lib_string();
  return 0;
}