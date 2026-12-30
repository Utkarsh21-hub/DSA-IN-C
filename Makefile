CC = gcc
BASE_FLAGS = -std=c17 -Wall -Wextra -g
SAN_FLAGS = -O1 -fno-omit-frame-pointer -fsanitize=address,undefined

san:
	$(CC) $(BASE_FLAGS) $(SAN_FLAGS) $(FILE) -o bin_san
	./bin_san

vg:
	$(CC) $(BASE_FLAGS) $(FILE) -o bin_vg
	valgrind --leak-check=full --show-leak-kinds=all --track-origins=yes ./bin_vg

clean:
	rm -f bin_san bin_vg