# rm -rf feeds/packages/devel/gn
# cp -rf feeds/smallpackage/gn feeds/packages/devel/gn

# rm -rf feeds/packages/net/chinadns-ng
# cp -rf feeds/smallpackage/chinadns-ng feeds/packages/net/chinadns-ng

# 替换banner
git clone https://github.com/KK2018gh/cloudbuild_settings.git feeds/settings

rm -rf package/base-files/files/etc/banner
cp -rf feeds/settings/immortal/banner package/base-files/files/etc/banner

# rm -rf feeds/packages/libs/libffi/Makefile
# cp -rf feeds/settings/libffi/Makefile feeds/packages/libs/libffi/Makefile
# rm -rf package/libs/libffi/Makefile
# cp -rf feeds/settings/libffi/Makefile package/libs/libffi/Makefile

# 替换OpenClash
git clone --depth 1 https://github.com/vernesong/OpenClash feeds/openclash
rm -rf feeds/luci/applications/luci-app-openclash
cp -rf feeds/openclash/luci-app-openclash feeds/luci/applications/luci-app-openclash

# 添加 Meta 内核
curl -L -o clash-linux-amd64-compatible.tar.gz "https://github.com/vernesong/OpenClash/raw/core/dev/meta/clash-linux-amd64-compatible.tar.gz"
tar -xzf clash-linux-amd64-compatible.tar.gz >/dev/null 2>&1
# tar -xzf clash-linux-amd64-compatible.tar.gz -C package/luci-app-openclash/files/etc/openclash/core >/dev/null 2>&1
mv clash clash_meta >/dev/null 2>&1
chmod +x clash_meta >/dev/null 2>&1
# mkdir -p package/luci-app-openclash/files/etc/openclash/core
mkdir -p files/etc/openclash/core
cp clash_meta files/etc/openclash/core/
# cp clash_meta package/luci-app-openclash/files/etc/openclash/core
rm -rf clash-linux-amd64-compatible.tar.gz >/dev/null 2>&1
rm -rf clash_meta >/dev/null 2>&1

# 更新golang
# git clone https://github.com/coolsnowwolf/packages feeds/lean_packages
# rm -rf feeds/packages/lang/golang
# cp -rf feeds/lean_packages/lang/golang feeds/packages/lang/golang
# rm -rf feeds/lean_packages

# 替换homeproxy v大自用版
# git clone https://github.com/VIKINGYFY/homeproxy.git feeds/homeproxy
# rm -rf feeds/luci/applications/luci-app-homeproxy
# cp -rf feeds/homeproxy feeds/luci/applications/luci-app-homeproxy

# 替换SSR Plus
git clone --depth=1 https://github.com/fw876/helloworld.git feeds/helloworld
cp -rf feeds/helloworld/shadowsocks-libev feeds/packages/net/shadowsocks-libev
cp -rf feeds/helloworld/shadowsocksr-libev feeds/packages/net/shadowsocksr-libev
rm -rf feeds/luci/applications/luci-app-ssr-plus
cp -rf feeds/helloworld/luci-app-ssr-plus feeds/luci/applications/luci-app-ssr-plus

# 替换passwall
git clone https://github.com/Openwrt-Passwall/openwrt-passwall feeds/passwall
rm -rf feeds/luci/applications/luci-app-passwall
cp -rf feeds/passwall/luci-app-passwall feeds/luci/applications/luci-app-passwall

# passwall-packages
# git clone https://github.com/kenzok8/small-package.git feeds/smallpackage
git clone https://github.com/Openwrt-Passwall/openwrt-passwall-packages feeds/passwall-packages

rm -rf feeds/packages/net/chinadns-ng
cp -rf feeds/passwall-packages/chinadns-ng feeds/packages/net/chinadns-ng

rm -rf feeds/packages/net/dns2socks
cp -rf feeds/passwall-packages/dns2socks feeds/packages/net/dns2socks

rm -rf feeds/packages/net/ipt2socks
cp -rf feeds/passwall-packages/ipt2socks feeds/packages/net/ipt2socks

rm -rf feeds/packages/net/microsocks
cp -rf feeds/passwall-packages/microsocks feeds/packages/net/microsocks

rm -rf feeds/packages/net/sing-box
cp -rf feeds/passwall-packages/sing-box feeds/packages/net/sing-box

rm -rf feeds/packages/net/hysteria
cp -rf feeds/passwall-packages/hysteria feeds/packages/net/hysteria

# rm -rf feeds/packages/net/v2ray-geodata
# cp -rf feeds/smallpackage/v2ray-geodata feeds/packages/net/v2ray-geodata

rm -rf feeds/packages/net/geoview
cp -rf feeds/passwall-packages/geoview feeds/packages/net/geoview
# cp -rf feeds/smallpackage/v2ray-geoview feeds/packages/net/v2ray-geoview
# cp -rf feeds/smallpackage/v2ray-geoview feeds/packages/geoview

rm -rf feeds/packages/net/tcping
cp -rf feeds/passwall-packages/tcping feeds/packages/net/tcping
 
# rm -rf feeds/packages/net/xray-core
# cp -rf feeds/passwall-packages/xray-core feeds/packages/net/xray-core

# fullcone补丁
# git clone https://github.com/coolsnowwolf/lede.git feeds/lean
# rm -rf package/network/utils/fullconenat-nft
# cp -rf feeds/lean/package/network/services/fullconenat-nft package/network/utils/fullconenat-nft

# rm -rf feeds/packages/net/miniupnpd
# cp -rf feeds/smallpackage/miniupnpd feeds/packages/net/miniupnpd

# sed -i 's/libpcre/libpcre2/g'  feeds/smallpackage/shadowsocksr-libev/Makefile
# sed -i 's/libpcre/libpcre2/g'  feeds/smallpackage/shadowsocks-libev/Makefile

sed -i 's/192.168.1.1/192.168.6.51/g' package/base-files/files/bin/config_generate
