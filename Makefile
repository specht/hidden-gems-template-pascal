ifeq ($(OS),Windows_NT)
    TARGET = bot.exe
    RM = del /Q
else
    TARGET = bot
    RM = rm -f
endif

SRC = bot.pas

$(TARGET): $(SRC)
	fpc $(SRC)

clean:
	$(RM) $(TARGET)

