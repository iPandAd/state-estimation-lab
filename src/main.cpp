#include <Eigen/Dense>

#include <fmt/color.h>
#include <fmt/core.h>
#include <fmt/ranges.h>

int main() {
    Eigen::Vector3d x(1.0, 2.0, 3.0);
    Eigen::Matrix3d A;
    A << 2.0, 0.0, 0.0, 0.0, 3.0, 0.0, 0.0, 0.0, 4.0;

    const Eigen::Vector3d y = A * x;
    fmt::print(fg(fmt::color::green), "Eigen version: {}.{}.{}\n", EIGEN_WORLD_VERSION,
               EIGEN_MAJOR_VERSION, EIGEN_MINOR_VERSION);
    fmt::print(fg(fmt::color::green), "A * x = [{}]\n", fmt::join(y, ", "));
}
