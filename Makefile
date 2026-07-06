TOP = hello

build log:
	@mkdir -p $@
	@echo "*" > $@/.gitignore

build/$(TOP): build $(TOP).c
	@gcc -o build/$(TOP) $(TOP).c

run: build/$(TOP)
	@./build/$(TOP)

.PHONY: run
run: build/$(TOP) log
	@./build/$(TOP) &> log/$(TOP).log

.PHONY: clean
clean:
	@rm -rf build log

.PHONY: all
all: 
	@make -s clean
	@$(foreach bhuu, $(shell find -name "*.c" | sed "s/.*\.///g"), make -s run TOP=$(bluu);)

