# Compiler to use
CXX = clang++
# Compiler flags
CXXFLAGS = -std=c++17 -Wall

# --- SFML Paths ---
# Get the SFML prefix from brew
SFML_PREFIX = $(shell brew --prefix sfml@3)
# Set Include Paths
INCLUDES = -I$(SFML_PREFIX)/include
# Set Library Paths
LIB_PATHS = -L$(SFML_PREFIX)/lib
# Set Libraries to link
LIBS = -lsfml-graphics -lsfml-window -lsfml-system

# --- Project Files ---
# The name of your final executable
TARGET = my_app
# All your .cpp source files
SOURCES = main.cpp

# --- Build Rules ---

# This is the default rule. It runs when you just type "make"
all: $(TARGET)

# Rule to link the program
$(TARGET): $(SOURCES)
	$(CXX) $(CXXFLAGS) $(SOURCES) -o $(TARGET) $(INCLUDES) $(LIB_PATHS) $(LIBS)

# Rule to clean up build files
clean:
	rm -f $(TARGET)


