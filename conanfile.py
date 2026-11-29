from conan import ConanFile
from conan.tools.cmake import cmake_layout


class StateEstimationLabConan(ConanFile):
    name = "state-estimation-lab"
    version = "0.1.0"
    settings = "os", "compiler", "build_type", "arch"
    generators = "CMakeToolchain", "CMakeDeps"

    def requirements(self):
        self.requires("eigen/3.4.1")
        self.requires("fmt/12.2.1")

    def layout(self):
        cmake_layout(self)
