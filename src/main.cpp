#include <iostream>
#include <string>
#include <vector>

#include "libs/my_lib"

using namespace std;

int main() {
  vector<string> msg{"Hello", "C++",     "World",
                     "from",  "VS Code", "and the C++ extension!"};

  for (const string &word : msg) {
    cout << word << " ";
  }
  cout << endl;

  return 0;
}
