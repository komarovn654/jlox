JAVAC = javac
JAVA = java

SRC = com/craftinginterpreters/lox
MAIN = com.craftinginterpreters.lox.Lox

SOURCES = $(wildcard $(SRC)/*.java)

BIN = out

build:
	mkdir -p $(BIN)
	$(JAVAC) -d $(BIN) $(SOURCES)

run: build
	$(JAVA) -cp $(BIN) $(MAIN)

clean:
	rm -rf $(BIN)