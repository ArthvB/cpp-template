#include "lib2/lib_int.hpp"
#include "lib_mediapipe/hand_landmarker.hpp"
#include "opencv2/opencv.hpp"

std::string root_path = "../external/mediapipe_cmake/";

int main()
{
  int instruction;
  std::cin >> instruction;

  if (instruction == 1)
  {
    HandLandmarkerDisp hand_land_disp(root_path);
    hand_land_disp.runHandLandmark();
  }
  else
  {
    std::cout << "Not implemented yet" << std::endl;
  }
  return 0;
}
