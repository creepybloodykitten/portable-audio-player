IMAGE_NAME := licheervnano-builder # docker image
BOARD      := sg2002_licheervnano_sd # board name 
BSP_DIR    := $(CURDIR)

.PHONY: setup apply save build shell

# Один раз на новой машине: скачать SDK + собрать Docker-образ
setup:
	./scripts/fetch_sdk.sh
	docker build -t $(IMAGE_NAME) sdk/host/ubuntu

# Подменить файлы в sdk/ на файлы из overlay/
apply:
	./scripts/apply_overlay.sh

# Забрать изменённые файлы из sdk/ в overlay/ (после menuconfig)
save:
	./scripts/save_overlay.sh

# Полная сборка .img в Docker
build: apply
	mkdir -p out
	docker run --rm -t \ 
		-v "$(BSP_DIR)/sdk:/workspace" \
		-v "$(BSP_DIR)/out:/out" \
		-w /workspace \
		$(IMAGE_NAME) /bin/bash -ec '\
			git config --global --add safe.directory /workspace && \
			source build/cvisetup.sh && \
			defconfig $(BOARD) && \
			build_all && \
			cp -v /workspace/install/soc_$(BOARD)/images/*.img /out/ \
		'

# Ручной вход в контейнер (для отладки, частичной сборки или menuconfig)
shell: apply
	docker run --rm -it \
		-v "$(BSP_DIR)/sdk:/workspace" \
		-v "$(BSP_DIR)/out:/out" \
		-w /workspace \
		$(IMAGE_NAME) /bin/bash
