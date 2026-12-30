#
# titan
#
TITAN_VER = 2.05

TITAN_DEPS     = $(D)/bootstrap
TITAN_DEPS    += $(KERNEL)
TITAN_DEPS    += $(D)/libopenthreads
TITAN_DEPS    += $(D)/system-tools
TITAN_DEPS    += $(D)/module_init_tools
TITAN_DEPS    += $(LIRC)
TITAN_DEPS    += $(D)/libpng
TITAN_DEPS    += $(D)/freetype
TITAN_DEPS    += $(D)/libjpeg
TITAN_DEPS    += $(D)/zlib
TITAN_DEPS    += $(D)/openssl
TITAN_DEPS    += $(D)/timezone
TITAN_DEPS    += $(D)/tools-titan-tools
TITAN_DEPS    += $(D)/libcurl
#needed for volume adjustment 
TITAN_DEPS    += $(D)/alsa_utils
TITAN_DEPS    += $(D)/alsa_lib
TITAN_DEPS    += $(D)/titan-e2iplayer-deps
TITAN_DEPS    += $(D)/titan-fbread
TITAN_DEPS    += $(D)/titan-plugin-emus-oscam
TITAN_DEPS    += $(D)/dmxcsa
TITAN_DEPS    += $(D)/libdvbcsa

T_CPPFLAGS    += -DSH4
#T_CPPFLAGS    += -DSH4NEW
T_CPPFLAGS    += -DSSLNEW
T_CPPFLAGS    += -DDDTBUILD
T_CPPFLAGS    += -DDVDPLAYER 
T_CPPFLAGS    += -DCAMSUPP
T_LINKFLAGS    = -lm -lpthread -ldl -lpng -lfreetype -ldreamdvd -ljpeg -lz -lmmeimage -lipkg

ifeq ($(MEDIAFW), eplayer3)
#T_CONFIG_OPTS += --enable-eplayer3
#TITAN_DEPS    += $(D)/tools-exteplayer3
TITAN_DEPS    += $(D)/titan-libeplayer3
endif

ifeq ($(MEDIAFW), gstreamer)
TITAN_DEPS    += $(D)/gstreamer $(D)/gst_plugins_base $(D)/gst_plugins_multibox_dvbmediasink
TITAN_DEPS    += $(D)/gst_plugins_good $(D)/gst_plugins_bad $(D)/gst_plugins_ugly
TITAN_DEPS_   += $(D)/gstreamer $(D)/gst_plugins_base $(D)/gst_plugins_multibox_dvbmediasink
TITAN_DEPS    += $(D)/gst_plugins_good $(D)/gst_plugins_bad $(D)/gst_plugins_ugly
endif

ifeq ($(MEDIAFW), gst-eplayer3-dual)
#TITAN_DEPS    += $(D)/tools-exteplayer3
TITAN_DEPS    += $(D)/gstreamer $(D)/gst_plugins_base $(D)/gst_plugins_multibox_dvbmediasink
TITAN_DEPS    += $(D)/gst_plugins_good $(D)/gst_plugins_bad $(D)/gst_plugins_ugly
TITAN_DEPS    += $(D)/titan-libeplayer3

T_CPPFLAGS    += -DEPLAYER3
T_CPPFLAGS    += -DEXTEPLAYER3
T_CPPFLAGS    += -DEPLAYER4
T_CPPFLAGS    += -DEXTGST
T_CPPFLAGS    += -I$(TARGET_DIR)/usr/include/gstreamer-1.0
T_CPPFLAGS    += -I$(TARGET_DIR)/usr/include/glib-2.0
T_CPPFLAGS    += -I$(TARGET_DIR)/usr/include/libxml2
T_CPPFLAGS    += -I$(TARGET_DIR)/usr/lib/glib-2.0/include
#T_CPPFLAGS    += -I$(TOOLS_DIR)/exteplayer3/include
T_CPPFLAGS    += -I$(SOURCE_DIR)/svn/titan/libeplayer3/include
T_LINKFLAGS   += -lssl -leplayer3 -lcrypto -lcurl -lglib-2.0 -lgobject-2.0 -lgio-2.0 -lgstreamer-1.0
#T_LINKFLAGS   = -lglib-2.0 -lgobject-2.0 -lxml2 -lgstreamer-1.0 -leplayer3 -lpthread -ldl -lm -lz -lpng -lfreetype -ldreamdvd -ljpeg -lssl -lcrypto -lcurl -lipkg -lmmeimage
endif

TITAN_DEPS    += $(LOCAL_TITAN_DEPS)

ifeq ($(IMAGE), titan-wlandriver)
TITAN_DEPS    += $(D)/wpa_supplicant $(D)/wireless_tools
endif

ifeq ($(EXTERNAL_LCD), graphlcd)
T_CONFIG_OPTS += --with-graphlcd
TITAN_DEPS    += $(D)/graphlcd
endif

ifeq ($(EXTERNAL_LCD), lcd4linux)
T_CONFIG_OPTS += --with-lcd4linux
TITAN_DEPS    += $(D)/lcd4linux
endif

ifeq ($(EXTERNAL_LCD), both)
T_CONFIG_OPTS += --with-graphlcd
TITAN_DEPS    += $(D)/graphlcd
T_CONFIG_OPTS += --with-lcd4linux
TITAN_DEPS    += $(D)/lcd4linux
endif

T_CONFIG_OPTS +=$(LOCAL_TITAN_BUILD_OPTIONS)

T_CPPFLAGS    += -DSH4
#T_CPPFLAGS    += -DSH4NEW
T_CPPFLAGS    += -DSSLNEW
T_CPPFLAGS    += -DDDTBUILD
T_CPPFLAGS    += -DDVDPLAYER 
T_CPPFLAGS    += -DCAMSUPP
T_LINKFLAGS    += -lssl -lcrypto -lcurl -lm -lpthread -ldl -lpng -lfreetype -ldreamdvd -ljpeg -lz -lmmeimage -lipkg

ifeq ($(MEDIAFW), eplayer3)
T_CPPFLAGS    += -DEPLAYER3
T_CPPFLAGS    += -DEXTEPLAYER3
#T_CPPFLAGS    += -I$(TOOLS_DIR)/exteplayer3/include
T_CPPFLAGS    += -I$(SOURCE_DIR)/svn/titan/libeplayer3/include
T_LINKFLAGS   += -leplayer3
endif

ifeq ($(MEDIAFW), gstreamer)
T_CPPFLAGS    += -DEPLAYER4
T_CPPFLAGS    += -I$(TARGET_DIR)/usr/include/gstreamer-1.0
T_CPPFLAGS    += -I$(TARGET_DIR)/usr/include/glib-2.0
T_CPPFLAGS    += -I$(TARGET_DIR)/usr/include/libxml2
T_CPPFLAGS    += -I$(TARGET_DIR)/usr/lib/glib-2.0/include
T_LINKFLAGS   += -lglib-2.0 -lgobject-2.0 -lgio-2.0 -lgstreamer-1.0
endif

ifeq ($(MEDIAFW), gst-explayer3-dual)
T_CPPFLAGS    += -DEPLAYER3
T_CPPFLAGS    += -DEXTEPLAYER3
T_CPPFLAGS    += -DEPLAYER4
T_CPPFLAGS    += -DEXTGST
T_CPPFLAGS    += -I$(TARGET_DIR)/usr/include/gstreamer-1.0
T_CPPFLAGS    += -I$(TARGET_DIR)/usr/include/glib-2.0
T_CPPFLAGS    += -I$(TARGET_DIR)/usr/include/libxml2
T_CPPFLAGS    += -I$(TARGET_DIR)/usr/lib/glib-2.0/include
#T_CPPFLAGS    += -I$(TOOLS_DIR)/exteplayer3/include
T_CPPFLAGS    += -I$(SOURCE_DIR)/svn/titan/libeplayer3/include
T_LINKFLAGS   += -leplayer3 -lglib-2.0 -lgobject-2.0 -lgio-2.0 -lgstreamer-1.0

T_CPPFLAGS    += -I$(TARGET_DIR)/usr/include/openssl
T_CPPFLAGS    += -I$(TARGET_DIR)/usr/include/curl
T_CPPFLAGS    += -I$(TARGET_DIR)/usr/include/openssl
T_CPPFLAGS    += -I$(SOURCE_DIR)/svn/titan/libeplayer3/include
T_CPPFLAGS    += -I$(SOURCE_DIR)/svn/titan/libdreamdvd
T_CPPFLAGS    += -I$(SOURCE_DIR)/svn/titan/include
T_CPPFLAGS    += -I$(SOURCE_DIR)/svn/titan

T_CPPFLAGS    += -I$(TARGET_DIR)/usr/lib/gstreamer-1.0/include

endif

T_CPPFLAGS    += -Wno-unused-but-set-variable
T_CPPFLAGS    += -I$(DRIVER_DIR)/include
T_CPPFLAGS    += -I$(TARGET_DIR)/usr/include
T_CPPFLAGS    += -I$(TARGET_DIR)/usr/include/freetype2
T_CPPFLAGS    += -I$(TARGET_DIR)/usr/include/openssl
T_CPPFLAGS    += -I$(TARGET_DIR)/usr/include/libpng16
T_CPPFLAGS    += -I$(TARGET_DIR)/usr/include/dreamdvd
T_CPPFLAGS    += -I$(TARGET_DIR)/usr/include/libipkg
T_CPPFLAGS    += -I$(KERNEL_DIR)/include
T_CPPFLAGS    += -I$(DRIVER_DIR)/bpamem
T_CPPFLAGS    += -I$(TOOLS_DIR)
T_CPPFLAGS    += -I$(TOOLS_DIR)/libmme_image
T_CPPFLAGS    += -L$(TARGET_DIR)/usr/lib
T_CPPFLAGS    += -I$(TARGET_DIR)/usr/include/python
T_CPPFLAGS    += -L$(SOURCE_DIR)/svn/titan/libipkg
T_CPPFLAGS    += -I$(SOURCE_DIR)/svn/titan/libdreamdvd

T_CPPFLAGS    += $(LOCAL_TITAN_CPPFLAGS)
T_CPPFLAGS    += $(PLATFORM_CPPFLAGS)

#
# yaud-titan
#
yaud-titan: yaud-none $(TITAN_DEPS) $(D)/titan $(D)/titan_release
	$(TUXBOX_YAUD_CUSTOMIZE)
	@echo "***************************************************************"
	@echo -e "\033[01;32m"
	@echo " Build of Titan for $(BOXTYPE) successfully completed."
	@echo -e "\033[00m"
	@echo "***************************************************************"
	@touch $(D)/build_complete

#
# yaud-titan-plugins
#
yaud-titan-plugins: yaud-none $(D)/titan $(D)/titan-plugins $(D)/titan_release
	$(TUXBOX_YAUD_CUSTOMIZE)
	@echo "***************************************************************************"
	@echo -e "\033[01;32m"
	@echo " Build of Titan with plugins for $(BOXTYPE) successfully completed."
	@echo -e "\033[00m"
	@echo "***************************************************************************"
	@touch $(D)/build_complete

#
# titan
#
REPO_TITAN=http://svn.dyndns.tv/svn/
TITAN_PATCH  = build-titan/titan-$(TITAN_VER).patch
TITAN_PATCH += build-titan/titan-$(TITAN_VER)_model.patch
TITAN_PATCH += build-titan/titan-$(TITAN_VER)_icon.patch
ifeq ($(MEDIAFW), $(filter $(MEDIAFW), eplayer3 gst-explayer3))
TITAN_PATCH += build-titan/titan-$(TITAN_VER)_exteplayer3.patch
endif

$(D)/titan.do_prepare: $(D)/bootstrap
	REPO=$(REPO_TITAN); \
	HEAD="master"; \
	rm -rf $(SOURCE_DIR)/svn; \
	rm -rf $(SOURCE_DIR)/svn.org; \
	echo clear; \
	echo "Starting Titan build"; \
	echo "===================="; \
	echo; \
	echo "Repository : "$$REPO; \
	[ -d "$(ARCHIVE)/titan.svn/svn" ] || \
	(rm -rf $(ARCHIVE)/titan.svn; mkdir -p $(ARCHIVE)/titan.svn; \
	cd $(ARCHIVE)/titan.svn; \
	echo -n "Retrieving Titan svn..."; \
	svn checkout --ignore-externals --username=buildbin --password=buildbin $(REPO_TITAN); \
	echo " done.";); \
	[ -d "$(ARCHIVE)/titan.svn/svn" ] && \
	(cd $(ARCHIVE)/titan.svn/svn; \
	echo -n "Updating archived Titan svn..."; \
	svn update --ignore-externals --username=buildbin --password=buildbin -q || true; \
	echo " done.";); \
	mkdir -p $(SOURCE_DIR); \
	echo -n "Copying local svn content to build environment..."; \
	cp -ra $(ARCHIVE)/titan.svn/svn $(SOURCE_DIR)/svn; \
	echo " done."; \
	cp -ra $(SOURCE_DIR)/svn $(SOURCE_DIR)/svn.org; \
	set -e; cd $(SOURCE_DIR)/svn/titan; \
	echo >> Makefile.am; \
#	echo "Applying Titan patches..."; \
#	$(call apply_patches, $(TITAN_PATCH)); \
	cd $(SOURCE_DIR)/svn/titan; \
#	cp ./libeplayer3/Makefile.am.sh4 ./libeplayer3/Makefile.am; \
	cp ./titan/Makefile.am.4.3 ./titan/Makefile.am; \
	echo >> Makefile.am; \
	echo "titan_LDADD = $(T_LINKFLAGS)" >> ./titan/Makefile.am; \
#	cp ../../default/Makefile.am .; \
#	cp ../../default/configure.ac .; \
#	cp ./acinclude.m4_off ./acinclude.m4; \
#	cp ../../default/acinclude.m4 .; \
	echo BOXTYPE = $(BOXTYPE); \
	echo BOXMODEL = $(BOXMODEL); \
	echo MACHINE_BRAND = $(MACHINE_BRAND); \
	echo MACHINE_NAME = $(MACHINE_NAME); \
#	sed "s/ufs912/aa/g" -i $(SOURCE_DIR)/titan/acinclude.m4 
	echo; \
	$(TOUCH)

$(SOURCE_DIR)/svn/titan/titan/config.status: $(D)/titan.do_prepare
	$(SILENT)cd $(SOURCE_DIR)/svn/titan/titan; \
		echo "Configuring titan..."; \
		./autogen.sh $(SILENT_OPT); \
		$(BUILDENV) \
		./configure $(SILENT_CONFIGURE) \
			--build=$(BUILD) \
			--host=$(TARGET) \
			$(T_CONFIG_OPTS) \
			--datadir=/usr/local/share \
			--libdir=/usr/lib \
			--bindir=/usr/local/bin \
			--prefix=/usr \
			--sysconfdir=/etc \
			--with-boxtype=$(BOXMODEL) \
			--with-boxmodel=$(BOXTYPE) \
			--enable-multicom324 \
			$(TITAN_OPT_OPTION) \
			PKG_CONFIG=$(PKG_CONFIG) \
			CPPFLAGS="$(T_CPPFLAGS)"

$(D)/titan.do_compile: $(SOURCE_DIR)/svn/titan/titan/config.status
	$(SILENT)cd $(SOURCE_DIR)/svn/titan/titan; \
		$(MAKE) all
	@touch $@

$(D)/titan: $(D)/titan.do_prepare $(D)/titan-libipkg $(D)/titan-libdreamdvd $(D)/titan.do_compile
	$(MAKE) -C $(SOURCE_DIR)/svn/titan/titan install DESTDIR=$(TARGET_DIR)
	@echo -n "Stripping..."
	$(SILENT)if [ -e $(TARGET_DIR)/usr/bin/titan ]; then \
		$(TARGET)-strip $(TARGET_DIR)/usr/bin/titan; \
	fi
	$(SILENT)if [ -e $(TARGET_DIR)/usr/local/bin/titan ]; then \
		$(TARGET)-strip $(TARGET_DIR)/usr/local/bin/titan; \
	fi
	$(SILENT)echo " done."
	$(SILENT)echo
	$(TOUCH)

$(D)/titan-clean:
	rm -f $(D)/titan
	rm -f $(D)/titan.do_compile
	cd $(SOURCE_DIR)/svn/titan/titan; \
		$(MAKE) clean

$(D)/titan-distclean:
	rm -f $(D)/titan
	rm -f $(D)/titan.do_compile
	rm -f $(D)/titan.do_prepare
	rm -rf $(SOURCE_DIR)/svn

$(D)/titan-plugins-clean: titan-clean
	$(SILENT)rm -f $(D)/titan-plugins
	cd $(SOURCE_DIR)/svn/titan/plugins; \
		$(MAKE) clean

$(D)/titan-plugins-distclean: $(D)/titan-distclean
	$(SILENT)rm -f $(D)/titan-plugins

#
# titan-plugins
#
#TITAN_PLUGINS_PATCH = build-titan/titan-$(TITAN_VER)_plugins.patch
$(SOURCE_DIR)/svn/titan/plugins/config.status: $(D)/titan.do_prepare
	$(SILENT)cd $(SOURCE_DIR)/svn/titan/plugins; \
		echo "Configuring titan-plugins..."; \
		ln -s $(SOURCE_DIR)/plugins $(SOURCE_DIR)/svn/titan/plugins; \
		./autogen.sh $(SILENT_OPT); \
		pwd; \
		$(call apply_patches, $(TITAN_PLUGINS_PATCH)); \
		$(BUILDENV) \
		./configure $(SILENT_CONFIGURE) \
			--build=$(BUILD) \
			--host=$(TARGET) \
			--datadir=/usr/local/share \
			--libdir=/usr/lib \
			--bindir=/usr/local/bin \
			--prefix=/usr \
			--sysconfdir=/etc \
			--enable-multicom324 \
			$(TITAN_OPT_OPTION) \
			PKG_CONFIG=$(PKG_CONFIG) \
			CPPFLAGS="$(T_CPPFLAGS)"

$(D)/titan-plugins.do_compile: $(SOURCE_DIR)/svn/titan/plugins/config.status
	$(SILENT)cd $(SOURCE_DIR)/titan/plugins; \
		$(MAKE) all
	@touch $@
		ln -s $(SOURCE_DIR)/svn/titan/plugins $(SOURCE_DIR)/svn/titan/titan/plugins; 

$(D)/titan-plugins: $(D)/titan.do_prepare $(D)/python
	$(START_BUILD)
	$(SILENT)cd $(SOURCE_DIR)/svn/titan/plugins; \
		cp ./network/networkbrowser/netlib/Makefile.sh4 ./network/networkbrowser/netlib/Makefile; \
		echo "Configuring titan-plugins..."; \
		aclocal $(ACLOCAL_FLAGS); \
		libtoolize --automake -f -c; \
		autoconf; \
		autoheader; \
		automake --add-missing; \
		$(call apply_patches, $(TITAN_PLUGINS_PATCH)); \
		$(BUILDENV) \
		./configure $(SILENT_CONFIGURE) \
			--build=$(BUILD) \
			--host=$(TARGET) \
			--datadir=/usr/local/share \
			--libdir=/var/usr/local/share/titan/plugins \
			--bindir=/usr/local/bin \
			--prefix=/usr \
			--sysconfdir=/etc \
			--enable-multicom324 \
			$(TITAN_OPT_OPTION) \
			PKG_CONFIG=$(PKG_CONFIG) \
			CPPFLAGS="$(T_CPPFLAGS)" \
			; \
		$(MAKE) -C $(SOURCE_DIR)/titan/plugins
		cd $(SOURCE_DIR)/titan/titan; \
		../plugins/inst.sh $(TARGET) $(TARGET_DIR);
	$(SILENT)echo
	$(TOUCH)

#
# titan-libipkg
#
TITAN_LIBIPKG_PATCH =
$(D)/titan-libipkg: $(D)/titan.do_prepare
	$(START_BUILD)
	$(SILENT)cd $(SOURCE_DIR)/svn/titan/libipkg; \
	aclocal $(ACLOCAL_FLAGS); \
	libtoolize --automake -f -c; \
	autoconf; \
	autoheader; \
	automake --add-missing; \
	$(call apply_patches, $(TITAN_LIBIPKG_PATCH)); \
	./configure $(SILENT_CONFIGURE) \
		--build=$(BUILD) \
		--host=$(TARGET) \
		--datadir=/usr/local/share \
		--libdir=/usr/lib \
		--bindir=/usr/local/bin \
		--prefix=/usr \
		--sysconfdir=/etc \
		$(TITAN_OPT_OPTION) \
		PKG_CONFIG=$(PKG_CONFIG) \
		CPPFLAGS="$(T_CPPFLAGS)" \
		; \
		$(MAKE) all; \
		$(MAKE) install DESTDIR=$(TARGET_DIR)
		cp $(SOURCE_DIR)/svn/titan/libipkg/libipkg.pc $(TARGET_LIB_DIR)/pkgconfig
		$(REWRITE_PKGCONF) $(PKG_CONFIG_PATH)/libipkg.pc
	$(TOUCH)

#
# titan-libdreamdvd
#
TITAN_LIBDREAMDVD_PATCH =
$(D)/titan-libdreamdvd: $(D)/titan.do_prepare $(D)/libdvdnav $(D)/libdvdcss
	$(START_BUILD)
	$(SILENT)export PATH=$(hostprefix)/bin:$(PATH); \
	cd $(SOURCE_DIR)/svn/titan/libdreamdvd; \
		if [ ! -d m4 ]; then mkdir m4; fi; \
		./autogen.sh; \
		libtoolize --force; \
		aclocal -I $(TARGET_DIR)/usr/share/aclocal; \
		autoconf; \
		automake --foreign --add-missing; \
		$(call apply_patches, $(TITAN_LIBDREAMDVD_PATCH)); \
		$(BUILDENV) \
		./configure $(SILENT_CONFIGURE) \
			--build=$(BUILD) \
			--host=$(TARGET) \
			--prefix=/usr \
		; \
		$(MAKE) all; \
		$(MAKE) install DESTDIR=$(TARGET_DIR)
	cp $(SOURCE_DIR)/svn/titan/libdreamdvd/ddvdlib.h $(TARGET_INCLUDE_DIR)
	cp $(SOURCE_DIR)/svn/titan/libdreamdvd/libdreamdvd.pc $(PKG_CONFIG_PATH)
	$(REWRITE_PKGCONF) $(PKG_CONFIG_PATH)/libdreamdvd.pc
	$(TOUCH)

#
# titan-infobox
#
$(D)/titan-infobox: $(D)/titan.do_prepare $(D)/freetype $(D)/libpng $(D)/libjpeg $(D)/zlib
	$(START_BUILD)
	$(SILENT)export PATH=$(hostprefix)/bin:$(PATH); \
	cd $(SOURCE_DIR)/svn/tools/infobox; \
		if [ ! -d m4 ]; then mkdir m4; fi; \
		$(call apply_patches, $(TITAN_LIBDREAMDVD_PATCH)); \
		$(TARGET)-gcc -Os -c infobox.c -DSH4 -I$(TARGET_DIR)/usr/include -I$(TARGET_DIR)/usr/include/freetype2 -o infobox.o; \
		$(TARGET)-gcc -Os -c readpng.c -DSH4 -I$(TARGET_DIR)/usr/include -I$(TARGET_DIR)/usr/include/libpng16 -o readpng.o; \
		$(TARGET)-gcc -Os -DSH4 $(TARGET_CFLAGS) $(TARGET_LDFLAGS) readpng.o infobox.o -ljpeg -lpng -lfreetype -lz -o infobox
	cp $(SOURCE_DIR)/svn/tools/infobox/infobox $(TARGET_DIR)/sbin/infobox
	$(TOUCH)

L_CPPFLAGS    += -I$(TARGET_DIR)/usr/include

#
# titan-libeplayer3
#
$(D)/titan-libeplayer3: $(D)/bootstrap $(D)/ffmpeg $(D)/titan.do_prepare
	$(START_BUILD)
	cd $(SOURCE_DIR)/svn/titan/libeplayer3; \
		if [ ! -d m4 ]; then mkdir m4; fi; \
		./autogen.sh $(SILENT_OPT); \
		$(BUILDENV); \
		$(CONFIGURE) \
			--prefix= \
			PKG_CONFIG=$(PKG_CONFIG) \
			CPPFLAGS="$(L_CPPFLAGS)" \
		; \
		$(MAKE); \
		$(MAKE) install DESTDIR=$(TARGET_DIR)
	$(TOUCH)


$(D)/titan-libeplayer3-clean:
#	rm -f $(D)/titan.do_compile
#	rm -f $(D)/titan.do_prepare
	rm -f $(D)/titan_libeplayer3
	rm -f $(D)/titan_libeplayer3.do_compile
	rm -f $(D)/titan/libeplayer3/.libs
	cd $(SOURCE_DIR)/svn/titan/libeplayer3; \
		$(MAKE) clean

$(D)/titan-libeplayer3-distclean:
	rm -f $(D)/titan
	rm -f $(D)/titan.do_compile
	rm -f $(D)/titan.do_prepare
	rm -f $(D)/titan_libeplayer3
	rm -f $(D)/titan_libeplayer3.do_compile
	rm -f $(D)/svn/titan/libeplayer3/.libs
	rm -rf $(SOURCE_DIR)/svn/titan
	rm -rf $(SOURCE_DIR)/svn/titan.org

#
# titan-e2iplayer-deps (hlsdl, exteplayer3png, e2ipow, cmdwrap, lsdir, f4mdump)
#
E2IPLAYER_DEPS_REPO = https://github.com/oe-mirrors/e2iplayer-deps

$(D)/titan-e2iplayer-deps: $(D)/bootstrap $(D)/libcurl $(D)/openssl $(D)/libpng $(D)/zlib
	$(START_BUILD)
	$(SILENT)export PATH=$(hostprefix)/bin:$(PATH); \
	rm -rf $(BUILD_TMP)/e2iplayer-deps; \
	[ -d "$(ARCHIVE)/e2iplayer-deps.git" ] || \
		git clone --depth 1 $(E2IPLAYER_DEPS_REPO) $(ARCHIVE)/e2iplayer-deps.git; \
	(cd $(ARCHIVE)/e2iplayer-deps.git && git pull -q || true); \
	cp -ra $(ARCHIVE)/e2iplayer-deps.git $(BUILD_TMP)/e2iplayer-deps; \
	set -e; \
		E2I_CFLAGS="-std=gnu99 -Os -D_GNU_SOURCE $(TARGET_CFLAGS) -I$(TARGET_DIR)/usr/include -I$(TARGET_DIR)/usr/include/libpng16"; \
		E2I_CXXFLAGS="-std=gnu++11 -include memory -Os -D_GNU_SOURCE $(TARGET_CFLAGS) -I$(TARGET_DIR)/usr/include"; \
		E2I_LDFLAGS="$(TARGET_LDFLAGS) -L$(TARGET_DIR)/usr/lib -L$(TARGET_DIR)/lib -Wl,-rpath,/usr/lib -Wl,-rpath-link,$(TARGET_DIR)/usr/lib -lrt"; \
		mkdir -p $(TARGET_DIR)/usr/bin $(TARGET_DIR)/usr/lib; \
		\
		cd $(BUILD_TMP)/e2iplayer-deps/hlsdl; \
		$(TARGET)-gcc $$E2I_CFLAGS -Isrc src/*.c $$E2I_LDFLAGS -lcurl -lcrypto -lz -lpthread -lm -o $(TARGET_DIR)/usr/bin/hlsdl; \
		$(TARGET)-strip $(TARGET_DIR)/usr/bin/hlsdl; \
		\
		cd $(BUILD_TMP)/e2iplayer-deps/exteplayer3png; \
		$(TARGET)-gcc $$E2I_CFLAGS -fPIC -shared -I. -Isrc $$(find . -maxdepth 2 -name "*.c") $$E2I_LDFLAGS -lpng -lz -lm -o $(TARGET_DIR)/usr/lib/exteplayer3png.so; \
		$(TARGET)-strip --strip-unneeded $(TARGET_DIR)/usr/lib/exteplayer3png.so; \
		\
		cd $(BUILD_TMP)/e2iplayer-deps/e2ipow; \
		$(TARGET)-gcc $$E2I_CFLAGS -I. -Isrc $$(find . -maxdepth 2 -name "*.c") $$E2I_LDFLAGS -lcrypto -lpthread -lm -o $(TARGET_DIR)/usr/bin/e2ipow; \
		$(TARGET)-strip $(TARGET_DIR)/usr/bin/e2ipow; \
		\
		cd $(BUILD_TMP)/e2iplayer-deps/cmdwrap; \
		$(TARGET)-gcc $$E2I_CFLAGS -I. -Isrc $$(find . -maxdepth 2 -name "*.c") $$E2I_LDFLAGS -o $(TARGET_DIR)/usr/bin/cmdwrap; \
		$(TARGET)-strip $(TARGET_DIR)/usr/bin/cmdwrap; \
		\
		cd $(BUILD_TMP)/e2iplayer-deps/lsdir; \
		$(TARGET)-gcc $$E2I_CFLAGS -I. -Isrc $$(find . -maxdepth 2 -name "*.c") $$E2I_LDFLAGS -o $(TARGET_DIR)/usr/bin/lsdir; \
		$(TARGET)-strip $(TARGET_DIR)/usr/bin/lsdir; \
		\
		cd $(BUILD_TMP)/e2iplayer-deps/f4mdump; \
		for f in $$(find . -maxdepth 3 -name "*.c"); do \
			$(TARGET)-gcc $$E2I_CFLAGS -DUSE_OPENSSL -I. -Iinc -Isrc -Iext -Iext/librtmp -c "$$f" -o "$${f%.c}.o"; \
		done; \
		for f in $$(find . -maxdepth 3 -name "*.cpp"); do \
			$(TARGET)-g++ $$E2I_CXXFLAGS -DUSE_OPENSSL -I. -Iinc -Isrc -Iext -Iext/librtmp -c "$$f" -o "$${f%.cpp}.o"; \
		done; \
		$(TARGET)-g++ $$(find . -maxdepth 3 -name "*.o") $$E2I_LDFLAGS -lssl -lcrypto -lz -lpthread -lm -o $(TARGET_DIR)/usr/bin/f4mdump; \
		$(TARGET)-strip $(TARGET_DIR)/usr/bin/f4mdump
	$(SILENT)rm -rf $(BUILD_TMP)/e2iplayer-deps
	$(TOUCH)


$(D)/titan-e2iplayer-deps-clean:
	rm -f $(D)/titan-e2iplayer-deps
	rm -f $(TARGET_DIR)/usr/bin/hlsdl
	rm -f $(TARGET_DIR)/usr/lib/exteplayer3png.so
	rm -f $(TARGET_DIR)/usr/bin/e2ipow
	rm -f $(TARGET_DIR)/usr/bin/cmdwrap
	rm -f $(TARGET_DIR)/usr/bin/lsdir
	rm -f $(TARGET_DIR)/usr/bin/f4mdump


#
# titan-fbread (Samsung SPF USB display driver)
#
$(D)/titan-fbread: $(D)/bootstrap $(D)/libusb $(D)/libjpeg $(D)/libpng $(D)/zlib $(D)/titan.do_prepare
	$(START_BUILD)
	$(SILENT)export PATH=$(hostprefix)/bin:$(PATH); \
	set -e; \
	mkdir -p $(TARGET_DIR)/sbin; \
	$(TARGET)-gcc -Os -DSH4 -Wall $(TARGET_CFLAGS) \
		-I$(TARGET_DIR)/usr/include \
		-I$(TARGET_DIR)/usr/include/libusb-1.0 \
		-I$(TARGET_DIR)/usr/include/libpng16 \
		$(TARGET_LDFLAGS) -L$(TARGET_DIR)/usr/lib -L$(TARGET_DIR)/lib \
		-Wl,-rpath,/usr/lib -Wl,-rpath-link,$(TARGET_DIR)/usr/lib \
		$(SOURCE_DIR)/svn/tools/fbread/fbread.c \
		-o $(TARGET_DIR)/sbin/fbread \
		-lusb-1.0 -ljpeg -lpng -lz -lpthread; \
	$(TARGET)-strip $(TARGET_DIR)/sbin/fbread
	$(TOUCH)

$(D)/titan-fbread-clean:
	rm -f $(D)/titan-fbread
	rm -f $(TARGET_DIR)/sbin/fbread

#
# titan-plugin-emus-oscam
#
OSCAM_GIT_REPO = https://git.streamboard.tv/common/oscam.git
OSCAM_SVN_REPO = http://svn.dyndns.tv/svn/ipk/source.arm
#	sed -i 's|dvbcsa_bs_decrypt(key_data\[connid\].key\[oddeven\], tsbbatch, 184);|dvbcsa_bs_decrypt(key_data[connid].key[oddeven], tsbbatch, 184); static int dbg_cnt=0; if (tsbbatch[0].data \&\& (dbg_cnt++ % 500 == 0)) { cs_log("[RELAY-DEC] conn=%d oddeven=%d len=%d data=%02X %02X %02X %02X %02X %02X %02X %02X", connid, oddeven, tsbbatch[0].len, tsbbatch[0].data[0], tsbbatch[0].data[1], tsbbatch[0].data[2], tsbbatch[0].data[3], tsbbatch[0].data[4], tsbbatch[0].data[5], tsbbatch[0].data[6], tsbbatch[0].data[7]); }|' $(BUILD_TMP)/titan-oscam/git/module-streamrelay.c; \


#debug
#	sed -i 's|if(dvbapi_ioctl(ca_fd\[i\], CA_SET_DESCR, \&ca_descr) < 0)|if (!chk_ctab_ex(demux[demux_id].ECMpids[pid].CAID, \&cfg.stream_relay_ctab) \&\& dvbapi_ioctl(ca_fd[i], CA_SET_DESCR, \&ca_descr) < 0)|' $(BUILD_TMP)/titan-oscam/git/module-dvbapi.c; \
#	python3 -c 'f="$(BUILD_TMP)/titan-oscam/git/module-streamrelay.c"; s=open(f).read(); c="static void write_cw(ECM_REQUEST *er, int32_t connid)"; nc="static uint8_t active_oe[STREAM_SERVER_MAX_CONNECTIONS]; static int rel_dbg=0;\nstatic void detect_oe_from_pes(int32_t connid, const uint8_t *p, uint16_t l){ if(l<6||!key_data[connid].key[EVEN]||!key_data[connid].key[ODD])return; uint8_t t0[184],t1[184]; struct dvbcsa_bs_batch_s b0[2]={{t0,l},{NULL,0}},b1[2]={{t1,l},{NULL,0}}; memcpy(t0,p,l); memcpy(t1,p,l); dvbcsa_bs_decrypt(key_data[connid].key[EVEN],b0,184); dvbcsa_bs_decrypt(key_data[connid].key[ODD],b1,184); static int dbg=0; if(rel_dbg){dbg=0;rel_dbg=0;} if(dbg++<5){cs_log(\"[RELAY-VID] conn=%d len=%d IN=%02X%02X%02X%02X EVEN=%02X%02X%02X%02X ODD=%02X%02X%02X%02X\",connid,l,p[0],p[1],p[2],p[3],t0[0],t0[1],t0[2],t0[3],t1[0],t1[1],t1[2],t1[3]);} if(t0[0]==0&&t0[1]==0&&t0[2]==1){active_oe[connid]=EVEN;} else if(t1[0]==0&&t1[1]==0&&t1[2]==1){active_oe[connid]=ODD;} }\n"+c; l="\t\tif ((tsHeader & 0xC0) == 0)\n\t\t\t{ continue; }"; nl="\t\tuint16_t cur_pid=(tsHeader & 0x1FFF00)>>8; if(cur_pid==0x0000||cur_pid==data->pmt_pid||cur_pid==data->ecm_pid||cur_pid==0x0014||cur_pid==0x1FFF){continue;} if((tsHeader & 0xC0)==0){ if(cur_pid==data->pcr_pid&&(tsHeader & 0x400000)&&(packetSize-offset)>=6){detect_oe_from_pes(data->connid,&stream_buf[i+offset],packetSize-offset);} tsHeader|=(active_oe[data->connid]==ODD?0xC0:0x80); }"; assert c in s and l in s; s=s.replace(c,nc,1).replace(l,nl,1).replace("get_ecm_mode(er);","get_ecm_mode(er); rel_dbg=1;",1); open(f,"w").write(s); print("RELAY-VID PATCHED OK")'; \
#$(D)/libdvbcsa
$(D)/titan-plugin-emus-oscam: $(D)/bootstrap $(D)/openssl $(D)/libusb $(D)/titan.do_prepare
	$(START_BUILD)
	$(SILENT)rm -rf $(BUILD_TMP)/titan-oscam
	$(SILENT)set -e; \
	CROSS_BIN="$(CROSS_DIR)/bin"; \
	[ -d "$$CROSS_BIN" ] || CROSS_BIN="$(buildprefix)/tufsbox/cross/bin"; \
	[ -d "$$CROSS_BIN" ] || CROSS_BIN="$(CURDIR)/tufsbox/cross/bin"; \
	export PATH=$$CROSS_BIN:$(hostprefix)/bin:$(PATH); \
	rm -rf $(BUILD_TMP)/titan-oscam; \
	mkdir -p $(BUILD_TMP)/titan-oscam; \
	\
	[ -d "$(ARCHIVE)/oscam.git" ] || \
		git clone $(OSCAM_GIT_REPO) $(ARCHIVE)/oscam.git; \
	(cd $(ARCHIVE)/oscam.git && git pull -q || true); \
	cp -ra $(ARCHIVE)/oscam.git $(BUILD_TMP)/titan-oscam/git; \
	sed -i 's|^//#define MODULE_SCAM 1|#define MODULE_SCAM 1|' $(BUILD_TMP)/titan-oscam/git/config.h; \
	sed -i 's|^//#define MODULE_STREAMRELAY 1|#define MODULE_STREAMRELAY 1|' $(BUILD_TMP)/titan-oscam/git/config.h; \
	sed -i 's|^CONFIG_MODULE_SCAM=n|#CONFIG_MODULE_SCAM=y|' $(BUILD_TMP)/titan-oscam/git/config.sh; \
	sed -i 's|^CONFIG_MODULE_STREAMRELAY=n|#CONFIG_MODULE_STREAMRELAY=y|' $(BUILD_TMP)/titan-oscam/git/config.sh; \
	EXTRA_DBG_FLAGS="-O2"; \
#	if [ "$(OPTIMIZATIONS)" = "debug" ]; then \
#		EXTRA_DBG_FLAGS="-g -O2"; \
#		python3 -c 'f="$(BUILD_TMP)/titan-oscam/git/module-streamrelay.c"; s=open(f).read(); c="static void write_cw(ECM_REQUEST *er, int32_t connid)"; nc="static uint8_t active_oe[STREAM_SERVER_MAX_CONNECTIONS]; static int rel_dbg=0;\nstatic void detect_oe_from_pes(int32_t connid, const uint8_t *p, uint16_t l){ if(l<6||!key_data[connid].key[EVEN]||!key_data[connid].key[ODD])return; uint8_t t0[184],t1[184]; struct dvbcsa_bs_batch_s b0[2]={{t0,l},{NULL,0}},b1[2]={{t1,l},{NULL,0}}; memcpy(t0,p,l); memcpy(t1,p,l); dvbcsa_bs_decrypt(key_data[connid].key[EVEN],b0,184); dvbcsa_bs_decrypt(key_data[connid].key[ODD],b1,184); static int dbg=0; if(rel_dbg){dbg=0;rel_dbg=0;} if(dbg++<5){cs_log(\"[RELAY-VID] conn=%d len=%d IN=%02X%02X%02X%02X EVEN=%02X%02X%02X%02X ODD=%02X%02X%02X%02X\",connid,l,p[0],p[1],p[2],p[3],t0[0],t0[1],t0[2],t0[3],t1[0],t1[1],t1[2],t1[3]);} if(t0[0]==0&&t0[1]==0&&t0[2]==1){if(active_oe[connid]!=EVEN)cs_log(\"[RELAY] switch -> EVEN\");active_oe[connid]=EVEN;} else if(t1[0]==0&&t1[1]==0&&t1[2]==1){if(active_oe[connid]!=ODD)cs_log(\"[RELAY] switch -> ODD\");active_oe[connid]=ODD;} }\n"+c; l="\t\tif ((tsHeader & 0xC0) == 0)\n\t\t\t{ continue; }"; nl="\t\tuint16_t cur_pid=(tsHeader & 0x1FFF00)>>8; if(cur_pid==0x0000||cur_pid==data->pmt_pid||cur_pid==data->ecm_pid||cur_pid==0x0014||cur_pid==0x1FFF){continue;} if((tsHeader & 0xC0)==0){ if(cur_pid==data->pcr_pid&&(tsHeader & 0x400000)&&(packetSize-offset)>=6){detect_oe_from_pes(data->connid,&stream_buf[i+offset],packetSize-offset);} tsHeader|=(active_oe[data->connid]==ODD?0xC0:0x80); }"; assert c in s and l in s; open(f,"w").write(s.replace(c,nc,1).replace(l,nl,1).replace("get_ecm_mode(er);","get_ecm_mode(er);rel_dbg=1;",1)); print("RELAY-VID DEBUG OK")'; \
#		python3 -c 'f="$(BUILD_TMP)/titan-oscam/git/module-streamrelay.c"; s=open(f).read(); c="static void write_cw(ECM_REQUEST *er, int32_t connid)"; nc="static uint8_t active_oe[STREAM_SERVER_MAX_CONNECTIONS];\nstatic void detect_oe_from_pes(int32_t connid, const uint8_t *p, uint16_t l){ if(l<6||!key_data[connid].key[EVEN]||!key_data[connid].key[ODD])return; uint8_t t0[184],t1[184]; struct dvbcsa_bs_batch_s b0[2]={{t0,l},{NULL,0}},b1[2]={{t1,l},{NULL,0}}; memcpy(t0,p,l); memcpy(t1,p,l); dvbcsa_bs_decrypt(key_data[connid].key[EVEN],b0,184); dvbcsa_bs_decrypt(key_data[connid].key[ODD],b1,184); if(t0[0]==0&&t0[1]==0&&t0[2]==1){active_oe[connid]=EVEN;} else if(t1[0]==0&&t1[1]==0&&t1[2]==1){active_oe[connid]=ODD;} }\n"+c; l="\t\tif ((tsHeader & 0xC0) == 0)\n\t\t\t{ continue; }"; nl="\t\tuint16_t cur_pid=(tsHeader & 0x1FFF00)>>8; if(cur_pid==0x0000||cur_pid==data->pmt_pid||cur_pid==data->ecm_pid||cur_pid==0x0014||cur_pid==0x1FFF){continue;} if((tsHeader & 0xC0)==0){ if(cur_pid==data->pcr_pid&&(tsHeader & 0x400000)&&(packetSize-offset)>=6){detect_oe_from_pes(data->connid,&stream_buf[i+offset],packetSize-offset);} tsHeader|=(active_oe[data->connid]==ODD?0xC0:0x80); }"; assert c in s and l in s; s=s.replace(c,nc,1).replace(l,nl,1); open(f,"w").write(s); print("RELAY-VID PATCHED OK")'; \
#	else \
#		python3 -c 'f="$(BUILD_TMP)/titan-oscam/git/module-streamrelay.c"; s=open(f).read(); c="static void write_cw(ECM_REQUEST *er, int32_t connid)"; nc="static uint8_t active_oe[STREAM_SERVER_MAX_CONNECTIONS];\nstatic void detect_oe_from_pes(int32_t connid, const uint8_t *p, uint16_t l){ if(l<6||!key_data[connid].key[EVEN]||!key_data[connid].key[ODD])return; uint8_t t0[184],t1[184]; struct dvbcsa_bs_batch_s b0[2]={{t0,l},{NULL,0}},b1[2]={{t1,l},{NULL,0}}; memcpy(t0,p,l); memcpy(t1,p,l); dvbcsa_bs_decrypt(key_data[connid].key[EVEN],b0,184); dvbcsa_bs_decrypt(key_data[connid].key[ODD],b1,184); if(t0[0]==0&&t0[1]==0&&t0[2]==1){if(active_oe[connid]!=EVEN)cs_log(\"[RELAY] switch -> EVEN\");active_oe[connid]=EVEN;} else if(t1[0]==0&&t1[1]==0&&t1[2]==1){if(active_oe[connid]!=ODD)cs_log(\"[RELAY] switch -> ODD\");active_oe[connid]=ODD;} }\n"+c; l="\t\tif ((tsHeader & 0xC0) == 0)\n\t\t\t{ continue; }"; nl="\t\tuint16_t cur_pid=(tsHeader & 0x1FFF00)>>8; if(cur_pid==0x0000||cur_pid==data->pmt_pid||cur_pid==data->ecm_pid||cur_pid==0x0014||cur_pid==0x1FFF){continue;} if((tsHeader & 0xC0)==0){ if(cur_pid==data->pcr_pid&&(tsHeader & 0x400000)&&(packetSize-offset)>=6){detect_oe_from_pes(data->connid,&stream_buf[i+offset],packetSize-offset);} tsHeader|=(active_oe[data->connid]==ODD?0xC0:0x80); }"; assert c in s and l in s; open(f,"w").write(s.replace(c,nc,1).replace(l,nl,1)); print("RELAY-VID SH4 OK")'; \
#		python3 -c 'f="$(BUILD_TMP)/titan-oscam/git/module-streamrelay.c"; s=open(f).read(); c="static void write_cw(ECM_REQUEST *er, int32_t connid)"; nc="static uint8_t active_oe[STREAM_SERVER_MAX_CONNECTIONS]; static int rel_dbg=0;\nstatic void detect_oe_from_pes(int32_t connid, const uint8_t *p, uint16_t l){ if(l<6||!key_data[connid].key[EVEN]||!key_data[connid].key[ODD])return; uint8_t t0[184],t1[184]; struct dvbcsa_bs_batch_s b0[2]={{t0,l},{NULL,0}},b1[2]={{t1,l},{NULL,0}}; memcpy(t0,p,l); memcpy(t1,p,l); dvbcsa_bs_decrypt(key_data[connid].key[EVEN],b0,184); dvbcsa_bs_decrypt(key_data[connid].key[ODD],b1,184); static int dbg=0; if(rel_dbg){dbg=0;rel_dbg=0;} if(dbg++<5){cs_log(\"[RELAY-VID] conn=%d len=%d IN=%02X%02X%02X%02X EVEN=%02X%02X%02X%02X ODD=%02X%02X%02X%02X\",connid,l,p[0],p[1],p[2],p[3],t0[0],t0[1],t0[2],t0[3],t1[0],t1[1],t1[2],t1[3]);} if(t0[0]==0&&t0[1]==0&&t0[2]==1){active_oe[connid]=EVEN;} else if(t1[0]==0&&t1[1]==0&&t1[2]==1){active_oe[connid]=ODD;} }\n"+c; l="\t\tif ((tsHeader & 0xC0) == 0)\n\t\t\t{ continue; }"; nl="\t\tuint16_t cur_pid=(tsHeader & 0x1FFF00)>>8; if(cur_pid==0x0000||cur_pid==data->pmt_pid||cur_pid==data->ecm_pid||cur_pid==0x0014||cur_pid==0x1FFF){continue;} if((tsHeader & 0xC0)==0){ if(cur_pid==data->pcr_pid&&(tsHeader & 0x400000)&&(packetSize-offset)>=6){detect_oe_from_pes(data->connid,&stream_buf[i+offset],packetSize-offset);} tsHeader|=(active_oe[data->connid]==ODD?0xC0:0x80); }"; assert c in s and l in s; s=s.replace(c,nc,1).replace(l,nl,1).replace("get_ecm_mode(er);","get_ecm_mode(er); rel_dbg=1;",1); open(f,"w").write(s); print("RELAY-VID PATCHED OK")'; \
#	fi; \
	\
	svn checkout --ignore-externals --username=public --password=public $(OSCAM_SVN_REPO)/emus_oscam $(BUILD_TMP)/titan-oscam/emus_oscam -q || true; \
	\
	mkdir -p $(BUILD_TMP)/titan-oscam/build; \
	cd $(BUILD_TMP)/titan-oscam/build; \
	SYSROOT_DIR="$(TARGET_DIR)"; \
	[ -z "$$SYSROOT_DIR" ] && SYSROOT_DIR="$(targetprefix)"; \
	cmake ../git \
		-DCMAKE_SYSTEM_NAME=Linux \
		-DCMAKE_SYSTEM_PROCESSOR=sh4 \
		-DCMAKE_C_COMPILER=$$CROSS_BIN/$(TARGET)-gcc \
		-DCMAKE_CXX_COMPILER=$$CROSS_BIN/$(TARGET)-g++ \
		-DCMAKE_FIND_ROOT_PATH=$$SYSROOT_DIR \
		-DCMAKE_PREFIX_PATH=$$SYSROOT_DIR/usr \
		-DCMAKE_FIND_ROOT_PATH_MODE_PROGRAM=NEVER \
		-DCMAKE_FIND_ROOT_PATH_MODE_LIBRARY=ONLY \
		-DCMAKE_FIND_ROOT_PATH_MODE_INCLUDE=ONLY \
		-DCMAKE_C_FLAGS="-I$$SYSROOT_DIR/usr/include -I$$SYSROOT_DIR/usr/include/libusb-1.0 -DDVBCSA_KEY_ECM=1 -D__LITTLE_ENDIAN__=1 -D__SH4__=1 $$EXTRA_DBG_FLAGS" \
		-DCMAKE_EXE_LINKER_FLAGS="-L$$SYSROOT_DIR/usr/lib -L$$SYSROOT_DIR/lib -ldvbcsa -lssl -lcrypto -lusb-1.0 -lpthread -ldl -lrt" \
		-DOPENSSL_ROOT_DIR=$$SYSROOT_DIR/usr \
		-DOPENSSL_INCLUDE_DIR=$$SYSROOT_DIR/usr/include \
		-DWEBIF=1 \
		-DWEBIF_LIVELOG=1 \
		-DWEBIF_JQUERY=1 \
		-DTOUCH=0 \
		-DLCDSUPPORT=0 \
		-DLEDSUPPORT=0 \
		-DWITH_SSL=1 \
		-DWITH_STAPI=0 \
		-DWITH_EXTENDED_CW=1 \
		-DHAVE_LIBUSB=1 \
		-DSTATIC_LIBUSB=0 \
		-DMODULE_CONSTCW=1 \
		-DMODULE_STREAMRELAY=1 \
		-DHAVE_LIBDVBCSA=0 \
	; \
	find . -name "link.txt" -exec sed -i "s|-lusb-1.0|-L$$SYSROOT_DIR/usr/lib -lusb-1.0|g" {} +; \
	sed -i "s|$$| -L$$SYSROOT_DIR/usr/lib -ldvbcsa -ldl|" CMakeFiles/oscam.dir/link.txt; \
	$(MAKE); \
	\
	TPK_OSCAM="$$SYSROOT_DIR/tpk/oscam"; \
	rm -rf $$TPK_OSCAM; \
	install -d $$TPK_OSCAM/_path_/bin $$TPK_OSCAM/_path_; \
	install -m 0755 $(BUILD_TMP)/titan-oscam/build/oscam $$TPK_OSCAM/_path_/bin/oscam; \
	if [ "$(OPTIMIZATIONS)" != "kerneldebug" ] && [ "$(OPTIMIZATIONS)" != "debug" ]; then \
		$$CROSS_BIN/$(TARGET)-strip $$TPK_OSCAM/_path_/bin/oscam; \
	fi; \
	\
	if [ -d "$(BUILD_TMP)/titan-oscam/emus_oscam/_path_/keys" ]; then \
		cp -a $(BUILD_TMP)/titan-oscam/emus_oscam/_path_/keys $$TPK_OSCAM/_path_/; \
		if [ -f "$$TPK_OSCAM/_path_/keys/oscam.conf.oscam" ]; then \
			sed -i 's|^stream_source_port[[:space:]]*=.*|stream_source_port            = 22222\nstream_relay_buffer_time      = 300|' $$TPK_OSCAM/_path_/keys/oscam.conf.oscam; \
			sed -i 's|^pmt_mode[[:space:]]*=.*|pmt_mode                      = 4|' $$TPK_OSCAM/_path_/keys/oscam.conf.oscam; \
			sed -i 's|^boxtype[[:space:]]*=.*|boxtype                       = duckbox|' $$TPK_OSCAM/_path_/keys/oscam.conf.oscam; \
		fi; \
	fi; \
	if [ -d "$(BUILD_TMP)/titan-oscam/emus_oscam/_path_/etc" ]; then \
		cp -a $(BUILD_TMP)/titan-oscam/emus_oscam/_path_/etc $$TPK_OSCAM/_path_/; \
	fi; \
	\
	offset="1103"; \
	revision=$$(git -C $(BUILD_TMP)/titan-oscam/git rev-list --no-merges --count HEAD); \
	SVNVERSION=$$(expr $$offset + $$revision); \
	mkdir -p $$TPK_OSCAM/CONTROL; \
	if [ -d "$(BUILD_TMP)/titan-oscam/emus_oscam/CONTROL" ]; then \
		cp -a $(BUILD_TMP)/titan-oscam/emus_oscam/CONTROL/* $$TPK_OSCAM/CONTROL/; \
	fi; \
	for s in preinst postinst prerm postrm; do \
		[ -f "$(BUILD_TMP)/titan-oscam/emus_oscam/$$s" ] && cp -a "$(BUILD_TMP)/titan-oscam/emus_oscam/$$s" $$TPK_OSCAM/CONTROL/; \
		[ -f "$$TPK_OSCAM/CONTROL/$$s" ] && chmod 0755 "$$TPK_OSCAM/CONTROL/$$s"; \
	done; \
	if [ -f "$$TPK_OSCAM/CONTROL/control" ]; then \
		DESC_EXTRA=""; \
		case "$(BOXTYPE)" in \
			ufs910|ufs922|ufc960) DESC_EXTRA=" needs libpack" ;; \
		esac; \
		sed -i "s|Description:.*|Description: Latest Version $$SVNVERSION of OScam$$DESC_EXTRA|" $$TPK_OSCAM/CONTROL/control; \
		sed -i "s|Showname:.*|Showname: Oscam $$SVNVERSION|" $$TPK_OSCAM/CONTROL/control; \
		sed -i "s|Architecture:.*|Architecture: sh4|" $$TPK_OSCAM/CONTROL/control; \
	fi
#	$(SILENT)rm -rf $(BUILD_TMP)/titan-oscam
	$(TOUCH)

$(D)/titan-plugin-emus-oscam-clean:
	rm -f $(D)/titan-plugin-emus-oscam
	rm -f $(TARGET_DIR)/bin/oscam
