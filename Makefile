ifeq ($(OS),Windows_NT)
    TARGET = bot.exe
    RM = del /Q
    OPTIONS = -FuC:/tools/freepascal/units/i386-win32/fcl-base -FuC:/tools/freepascal/units/i386-win32/fcl-json -FuC:/tools/freepascal/units/i386-win32/rtl-objpas
else
    TARGET = bot
    RM = rm -f
    OPTIONS =
endif

SRC = bot.pas

$(TARGET): $(SRC)
	fpc $(OPTIONS) $(SRC)

clean:
	$(RM) $(TARGET)

