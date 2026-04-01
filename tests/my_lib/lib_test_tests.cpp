#include <assert.h>

#include "my_lib/lib_test.hpp"

int basic_test() {
  LibTest lib_test;
  lib_test.setX(10);
  assert(lib_test.getX() == 10);
}

int main() {
  basic_test();
  return 0;
}