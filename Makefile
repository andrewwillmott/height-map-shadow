ifeq ($(origin CXX), default) # gmake defaults this to g++ instead of c++
	CXX = c++
endif
CXXFLAGS ?= -std=c++11
OPTS ?= -O2

hms: HeightMapShadow.* HeightMapShadowTest.cpp Makefile
	$(CXX) $(CXXFLAGS) $(OPTS) -o $@ HeightMapShadow.cpp HeightMapShadowTest.cpp

clean:
	$(RM) hms