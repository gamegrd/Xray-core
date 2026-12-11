.PHONY: armv8 android linux osx auto down

build = $(shell pwd)/build
all: armv8 android linux

install:
	cp $(build)/linux/xray ../../xray/

mipsle:
	mkdir -p $(build)/openwrt
	GOOS=linux GOARCH=mipsle GOMIPS=softfloat CGO_ENABLED=0   go build -o $(build)/openwrt/xray -trimpath -ldflags "-s -w -buildid=" ./main
	cp $(build)/openwrt/xray ../../xwrt/
	upx ../../xwrt/xray

armv8:
	mkdir -p $(build)/openwrt
	GOOS=linux GOARCH=arm64 go build -o $(build)/openwrt/xray -trimpath -ldflags "-s -w -buildid=" ./main
	cp $(build)/openwrt/xray ../../xwrt/
	upx ../../xwrt/xray

linux:
	mkdir -p $(build)/linux
	GOOS=linux GOARCH=amd64 CGO_ENABLED=0   go build -o $(build)/linux/xray -trimpath -ldflags "-s -w -buildid=" ./main
	cp $(build)/linux/xray ../../xray/
	upx ../../xray/xray

armlinux:
	mkdir -p $(build)/linux
	GOOS=linux GOARCH=arm64 CGO_ENABLED=0   go build -o $(build)/arm/xray -trimpath -ldflags "-s -w -buildid=" ./main

android:
	mkdir -p $(build)
	GOOS=linux GOARCH=arm64 CGO_ENABLED=0   go build -o $(build)/android/xray -trimpath -ldflags "-s -w -buildid=" ./main
	cp $(build)/android/xray ../../xandroid/
	upx ../../xandroid/xray

windows:
	mkdir -p $(build)/windows
	GOOS=windows GOARCH=amd64 CGO_ENABLED=0   go build -o $(build)/windows/xray.exe -trimpath -ldflags "-s -w -buildid=" ./main
	upx $(build)/windows/xray.exe

osx:
	mkdir -p $(build)/osx
	GOOS=darwin CGO_ENABLED=0   go build -o $(build)/osx/xray -trimpath -ldflags "-s -w -buildid=" ./main
	cp $(build)/osx/xray ../../xray/

auto:
	mkdir -p $(build)
	./user-package.sh linux 386 nosource noconf codename=happyday

down:
	mkdir -p $(build)
	echo ">>> Download latest geoip.dat"
	curl -L -o geoip.dat https://github.com/Loyalsoldier/v2ray-rules-dat/releases/latest/download/geoip.dat
	curl -L -o geosite.dat https://github.com/Loyalsoldier/v2ray-rules-dat/releases/latest/download/geosite.dat
