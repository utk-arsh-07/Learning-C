CC = gcc
CFLAGS = -Wall -Wextra -Werror -std=c11 -Iinclude

SRC = src/math_utils.c
TEST = tests/test_math_utils.c
BIN = build/test_runner

test:
	mkdir -p build
	$(CC) $(CFLAGS) $(SRC) $(TEST) -o $(BIN)
	./$(BIN)

clean:
	rm -rf build
