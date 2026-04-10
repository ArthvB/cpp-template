#include "hand_landmark.h"
#include "lib1/lib_string.hpp"
#include "lib2/lib_int.hpp"
#include "opencv2/opencv.hpp"

using namespace cv;
using namespace mpp;
using namespace std;

void draw(const Mat &img, const std::vector<BoxKp3> &box)
{
  int w = img.cols;
  int h = img.rows;

  for (int i = 0; i < box.size(); i++)
  {
    cv::Point2f center = Point2f(box[i].points[0].x * w, box[i].points[0].y * h);
    drawRotateRect(img, box[i].rect, box[i].radians, center);

    for (int k = 0; k < box[i].points.size(); k++)
    {
      std::string scoreText = std::to_string(k);
      auto p                = Point2f(box[i].points[k].x * w, box[i].points[k].y * h);
      circle(img, p, 2, Scalar(255, 0, 255), 3);
    }
  }
}

std::string root_path      = "../external/mediapipe_cmake/";
std::string test_data_path = root_path + "data/";

int main()
{
  Lib1 string;
  string.setStr("Hello");

  Lib2 integer;
  integer.setInt(10);

  std::cout << string.getStr() + " " + std::to_string(integer.getInt()) + " !" << std::endl;

  std::string detect_model_path   = root_path + "hand_detector/models/palm_detection_full.mnn";
  std::string landmark_model_path = root_path + "hand_landmarker/models/hand_landmark_full.mnn";
  HandLandmarker landmarker(detect_model_path, landmark_model_path, 2);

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
  // Mat frame_orig, frame;
  while (1)
  {
    t.reset();
    cap >> iframe;
    if (iframe.empty())
      break;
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

    draw(frame, boxOut);
    imshow("img", frame);
    if (waitKey(1) == 27)
      break;
  }

  return 0;
}
