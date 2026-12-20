
# luci-app-accesscontrol
# git clone https://github.com/coolsnowwolf/luci.git feeds/lean_luci
# rm -rf feeds/luci/applications/luci-app-accesscontrol
# cp -rf feeds/lean_luci/applications/luci-app-accesscontrol /feeds/luci/applications/luci-app-accesscontrol

# 替换banner
git clone https://github.com/KK2018gh/cloudbuild_settings.git feeds/settings

rm -rf package/base-files/files/etc/banner
cp -rf feeds/settings/ImmortalWRT/banner package/base-files/files/etc/banner

# rm -rf package/base-files/files/bin/config_generate
# cp -rf feeds/settings/ImmortalWRT/config_generate package/base-files/files/bin/config_generate

# rm -rf feeds/packages/libs/libffi/Makefile
# cp -rf feeds/settings/libffi/Makefile feeds/packages/libs/libffi/Makefile

# 替换rtp2httpd
# git clone https://github.com/stackia/rtp2httpd.git feeds/rtp2httpd

#  rm -rf feeds/packages/net/rtp2httpd
# cp -rf feeds/rtp2httpd/openwrt-support/rtp2httpd feeds/packages/net/rtp2httpd

# rm -rf feeds/luci/applications/luci-app-rtp2httpd
# cp -rf feeds/rtp2httpd/openwrt-support/luci-app-rtp2httpd feeds/luci/applications/luci-app-rtp2httpd

# 替换OpenClash
git clone --depth 1 https://github.com/vernesong/OpenClash feeds/openclash
rm -rf feeds/luci/applications/luci-app-openclash
cp -rf feeds/openclash/luci-app-openclash feeds/luci/applications/luci-app-openclash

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
# git clone --depth=1 https://github.com/fw876/helloworld.git feeds/helloworld
# cp -rf feeds/helloworld/shadowsocks-libev feeds/packages/net/shadowsocks-libev
# cp -rf feeds/helloworld/shadowsocksr-libev feeds/packages/net/shadowsocksr-libev
# rm -rf feeds/luci/applications/luci-app-ssr-plus
# cp -rf feeds/helloworld/luci-app-ssr-plus feeds/luci/applications/luci-app-ssr-plus

# 替换passwall
git clone https://github.com/Openwrt-Passwall/openwrt-passwall feeds/passwall
rm -rf feeds/luci/applications/luci-app-passwall
cp -rf feeds/passwall/luci-app-passwall feeds/luci/applications/luci-app-passwall

# smallpackage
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
 
rm -rf feeds/packages/net/xray-core
cp -rf feeds/passwall-packages/xray-core feeds/packages/net/xray-core

# fullcone补丁
# git clone https://github.com/coolsnowwolf/lede.git feeds/lean
# rm -rf package/network/utils/fullconenat-nft
# cp -rf feeds/lean/package/network/services/fullconenat-nft package/network/utils/fullconenat-nft

# rm -rf feeds/packages/net/miniupnpd
# cp -rf feeds/lean_packages/net/miniupnpd feeds/packages/net/miniupnpd

# sed -i 's/libpcre/libpcre2/g'  feeds/smallpackage/shadowsocksr-libev/Makefile
# sed -i 's/libpcre/libpcre2/g'  feeds/smallpackage/shadowsocks-libev/Makefile

# sed -i 's/192.168.1.1/192.168.6.51/g' package/base-files/files/bin/config_generate
