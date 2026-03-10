#include <stdio.h>
#include <string.h>

int main(int argc, char *argv[]) {
	if (argc > 1 && strcmp(argv[1], "--version") == 0) {
		printf("byte-count 0.1\n");
		return 0;
	}

	if (argc < 2) {
		printf("usage: byte-count <file>\n");
		return 1;
	}

	FILE *file = fopen(argv[1], "rb");
	if (!file) {
		printf("could not open %s\n", argv[1]);
		return 1;
	}

	size_t total = 0;

	char buffer[4096];
	size_t bytes_read;
	while ((bytes_read = fread(buffer, 1, sizeof(buffer), file)) > 0) {
		total += bytes_read;
	}
	fclose(file);

	printf("%zu\n", total);

	return 0;
}
