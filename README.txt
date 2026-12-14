image-server
============

A server that should work with images and apply some filters to them

Linux development (Debian/Ubuntu)
---------------------------------
Install the build tools:
  sudo apt-get update
  sudo apt-get install cmake g++ make

From the repository root, build and start the server:
  cmake -S . -B build -DCMAKE_BUILD_TYPE=Debug
  cmake --build build
  ./build/main

Open http://localhost:8080/ and stop the server with Ctrl-C.