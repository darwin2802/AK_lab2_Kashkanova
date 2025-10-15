cmake_minimum_required(VERSION 3.15)
project(CalculatorProject)

set(CMAKE_CXX_STANDARD 17)

# Створення бібліотеки
add_library(calculator STATIC calculator.cpp calculator.h)

# Створення виконуваного файлу
add_executable(main main.cpp)

# Лінкування бібліотеки
target_link_libraries(main PRIVATE calculator)
