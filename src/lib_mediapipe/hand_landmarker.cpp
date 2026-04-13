#include "lib_mediapipe/hand_landmarker.hpp"

#include "hand_landmark.h"

using namespace cv;
using namespace mpp;
using namespace std;

HandLandmarkerDisp::HandLandmarkerDisp(std::string root_path)
{
  detectModelPath_   = root_path + "hand_detector/models/palm_detection_full.mnn";
  landmarkModelPath_ = root_path + "hand_landmarker/models/hand_landmark_full.mnn";
}

int HandLandmarkerDisp::runHandLandmark()
{
  HandLandmarker landmarker(detectModelPath_, landmarkModelPath_, 2);
  std::vector<BoxKp3> boxOut = {};
  VideoCapture cap(0);

  if (!cap.isOpened())
  {
    std::cout << "Failed to open video!" << std::endl;
    return 1;
  }
  Mat iframe, frame;
  cap >> iframe;
  if (iframe.empty())
  {
    std::cout << "Failed to open video!" << std::endl;
    return 1;
  }
  resize(iframe, frame, Size(1920, 1080));

  TickMeter t;
  while (1)
  {
    t.reset();
    cap >> iframe;
    if (iframe.empty())
    {
      break;
    }
    // Keep aspect ratio and fit into 1920x1080
    float scale    = std::min(1920.0f / iframe.cols, 1080.0f / iframe.rows);
    int new_width  = static_cast<int>(iframe.cols * scale);
    int new_height = static_cast<int>(iframe.rows * scale);
    Mat temp(1080, 1920, iframe.type(), Scalar(0, 0, 0));
    resize(iframe, frame, Size(new_width, new_height));
    frame.copyTo(temp(Rect((1920 - new_width) / 2, (1080 - new_height) / 2, new_width, new_height)));
    frame = temp;

    t.start();
    landmarker.runVideo(frame, boxOut); // video mode, use hand tracking for speeding up.
    t.stop();

    std::string scoreText = "time = " + std::to_string(t.getTimeMilli()) + " ms";
    putText(frame, scoreText, cv::Point(10, 100), 2, 1, cv::Scalar(0, 255, 0));

    for (int i = 0; i < boxOut.size(); i++)
    {
      drawConnection(frame, boxOut[i].points, kHandConnections, frame.cols, frame.rows);
    }

    imshow("img", frame);
    if (waitKey(1) == 27)
    {
      break;
    }
  }
  return 0;
}
