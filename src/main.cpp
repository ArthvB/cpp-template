#include "calculator.hpp"

#include <iostream>

int main()
{
  Calculator calculator;

  int a = 10;
  int b = 20;

  int result = calculator.add(a, b);

  std::cout << "Resultat : " << result << std::endl;

  return 0;
}