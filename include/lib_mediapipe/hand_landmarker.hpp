#pragma once

#include <iostream>
#include <string.h>

class HandLandmarkerDisp
{
private:
  std::string detectModelPath_;
  std::string landmarkModelPath_;

public:
  HandLandmarkerDisp(std::string root_path);
  int runHandLandmark();
};