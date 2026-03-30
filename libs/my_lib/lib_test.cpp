#include "lib_test.hpp"

void LibTest::Foo(int x) { x_ = x; }

int LibTest::getX() { return x_; }
