#include <gtest/gtest.h>

#include "calculator.hpp"

TEST(CalculatorTest, AddsPositiveNumbers)
{
  Calculator calculator;

  EXPECT_EQ(calculator.add(2, 3), 5);
}

TEST(CalculatorTest, AddsNegativeNumbers)
{
  Calculator calculator;

  EXPECT_EQ(calculator.add(-4, -6), -10);
}

TEST(CalculatorTest, AddsZero)
{
  Calculator calculator;

  EXPECT_EQ(calculator.add(7, 0), 7);
  EXPECT_EQ(calculator.add(0, 0), 0);
}
