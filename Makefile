JAVAC = javac
JAVA = java

SRC = com/craftinginterpreters/lox
TOOL_SRC = com/craftinginterpreters/tool
MAIN = com.craftinginterpreters.lox.Lox

SOURCES = $(wildcard $(SRC)/*.java) $(wildcard $(TOOL_SRC)/*.java)

BIN = out

build:
	mkdir -p $(BIN)
	$(JAVAC) -d $(BIN) $(SOURCES)

run: build
	$(JAVA) -cp $(BIN) $(MAIN)

gen: build
	$(JAVA) -cp $(BIN) com.craftinginterpreters.tool.GenerateAst /home/nikolay/dev/crafting_interpreters/jlox/com/craftinginterpreters/lox

clean:
	rm -rf $(BIN)