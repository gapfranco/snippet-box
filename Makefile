
# Variáveis de Configuração
BINARY_NAME=snippet
SRC_PATH=./cmd/web
OUT_DIR=./dist

# Comandos principais
.PHONY: all clean windows linux darwin

all: windows linux darwin ## Compila para todas as plataformas

## Compilação para Windows (amd64)
windows:
	@echo "Construindo para Windows..."
	@mkdir -p $(OUT_DIR)
	GOOS=windows GOARCH=amd64 go build -o $(OUT_DIR)/$(BINARY_NAME).exe $(SRC_PATH)

## Compilação para Linux (amd64)
linux:
	@echo "Construindo para Linux..."
	@mkdir -p $(OUT_DIR)
	GOOS=linux GOARCH=amd64 go build -o $(OUT_DIR)/$(BINARY_NAME)_linux $(SRC_PATH)

## Compilação para macOS (Darwin amd64/arm64)
darwin:
	@echo "Construindo para macOS..."
	@mkdir -p $(OUT_DIR)
	GOOS=darwin GOARCH=amd64 go build -o $(OUT_DIR)/$(BINARY_NAME)_mac $(SRC_PATH)

## Limpa a pasta de builds
clean:
	@echo "Limpando arquivos..."
	rm -rf $(OUT_DIR)