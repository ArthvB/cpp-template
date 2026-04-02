#pragma once

#include <iostream>
#include <string.h>

class Lib1 {
private:
  std::string str_;

public:
  void setStr(std::string str);
  std::string getStr();
};