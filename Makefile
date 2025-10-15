CXX = g++
CXXFLAGS = -Wall -O2
TARGET = main
LIB = libcalculator.a
OBJS = main.o calculator.o

all: $(TARGET)

$(LIB): calculator.o
	ar rcs $(LIB) calculator.o

$(TARGET): $(OBJS)
	$(CXX) $(CXXFLAGS) -o $(TARGET) $(OBJS)

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

clean:
	rm -f $(OBJS) $(TARGET) $(LIB)
