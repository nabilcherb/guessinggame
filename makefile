SHELL := /bin/bash
BUILD_DATE := $(shell date '+%Y-%m-%d %H:%M:%S %Z')
LINE_COUNT := $(shell wc -l < guessinggame.sh | tr -d ' ')

.PHONY: all clean FORCE

all: README.md

README.md: guessinggame.sh makefile FORCE
	@printf '# Guessing Game\n\n' > README.md
	@printf 'This project is a Bash guessing game. The user repeatedly guesses how many regular files are in the current directory until the answer is correct.\n\n' >> README.md
	@printf '## Project information\n\n' >> README.md
	@printf -- '- **Date and time `make` was executed:** %s\n' '$(BUILD_DATE)' >> README.md
	@printf -- '- **Number of lines in `guessinggame.sh`:** %s\n\n' '$(LINE_COUNT)' >> README.md
	@printf '## How to run\n\n' >> README.md
	@printf 'Run the script from this directory with:\n\n' >> README.md
	@printf '```bash\nbash guessinggame.sh\n```\n' >> README.md

FORCE:

clean:
	rm -f README.md
