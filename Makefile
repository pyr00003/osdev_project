ASM=nasm

SRC_DIR=source
BUILD_DIR=build

# .PHONY just defines targets that dont actually produce any new files
# do make on the directory the Makefile is to make os binary
.PHONY: clean

$(BUILD_DIR)/main_floppy.img: $(BUILD_DIR)/main.bin
	cp $(BUILD_DIR)/main.bin $(BUILD_DIR)/main_floppy.img
	truncate -s 1440k $(BUILD_DIR)/main_floppy.img

$(BUILD_DIR)/main.bin: $(SRC_DIR)/sourcefile.asm
	$(ASM) $(SRC_DIR)/sourcefile.asm -f bin -o $(BUILD_DIR)/main.bin

# wha
# make files are command line commands
# its like uh so 
# output: dependencies
#	rules to make output from dependenies
# to run, u do make in the same directory as the project
# u can run specific makefile targets like clean below with `make clean`
clean:
	rm $(BUILD_DIR)/main_floppy.img $(BUILD_DIR)/main.bin