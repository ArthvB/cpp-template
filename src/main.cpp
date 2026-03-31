#include <iostream>

#include "my_lib/lib_test.hpp"

int main() {
  LibTest test;
  test.setX(10);

  std::cout << "Hello world " + std::to_string(test.getX()) + " !" << std::endl;

  return 0;
}
