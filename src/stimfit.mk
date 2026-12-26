# This file is part of MXE.
# See index.html for further information.

PKG             := stimfit
$(PKG)_IGNORE   := 
$(PKG)_WEBSITE  := https://github.com/neurodroid/
$(PKG)_VERSION  := 0.17.6windows
$(PKG)_CHECKSUM := c6a4a8d81c78fbff2c03ae6b59693932338855c2b26e3f7600c1b6a51f716ae0
$(PKG)_SUBDIR   := stimfit-$($(PKG)_VERSION)
$(PKG)_FILE     := stimfit-$($(PKG)_VERSION).tar.gz
$(PKG)_URL      := https://github.com/neurodroid/stimfit/archive/refs/tags/v$($(PKG)_VERSION).tar.gz
$(PKG)_DEPS     := cc biosig wxwidgets hdf5 fftw levmar openblas lapack

#define $(PKG)_UPDATE
#    $(WGET) -q -O- 'https://github.com/neurodroid/stimfit/tags' | \
#    $(SED) -n 's_.*<a href="/neurodroid/stimfit/tags/\(0.[0-9\.]*\.*).tar.gz" rel="nofollow">.*_\1_ip' \
#    head -1
#endef

define $(PKG)_BUILD_STATIC

    # rm -rf '$(1)' && git clone ~/src/stimfit '$(1)'

    # rm -rf '$(1)' && rsync -av ~/src/stimfit/ '$(1)'

    cd '$(1)' && autoreconf -fi &&  \
       ./configure CXXFLAGS="-std=gnu++17 -DwxDEBUG_LEVEL=0 -DNDEBUG " \
               --disable-python --with-biosig \
               --with-hdf5-prefix=$(PREFIX)/$(TARGET) \
               --with-wx-config=$(PREFIX)/$(TARGET)/bin/wx-config \
               --with-sysroot=$(PREFIX)/$(TARGET)/bin \
               --host='$(TARGET)' \
               --build="`config.guess`" \
               --prefix='$(PREFIX)/$(TARGET)' \
               --enable-static \
               --disable-shared

    CXX='$(PREFIX)/bin/$(TARGET)-g++' \
       CC='$(PREFIX)/bin/$(TARGET)-gcc' \
       PKGCONF='$(PREFIX)/bin/$(TARGET)-pkg-config' \
       WXCONF='$(PREFIX)/$(TARGET)/bin/wx-config' \
       CROSS='$(PREFIX)/$(TARGET)/bin/' \
       $(MAKE) -C '$(1)' -f Makefile.static -j '$(JOBS)'

    $(INSTALL) '$(1)/stimfit.exe' '$(PREFIX)/$(TARGET)/bin/'
#       echo        $(PKG_CMAKE_OPTS)


##  new cmake build system
#    '$(TARGET)-cmake' -S '$(SOURCE_DIR)' -B '$(BUILD_DIR)' \
#	   -DCMAKE_WITH_PYTHON=0 \
#	   -DSTF_ENABLE_PYTHON=0 \
# 	   -DBUILD_TESTING=OFF -DSTF_BUILD_TESTS=OFF \
#        $(PKG_CMAKE_OPTS)

#    '$(TARGET)-cmake' --build '$(BUILD_DIR)' --parallel '$(JOBS)' --verbose

#    '$(TARGET)-cmake' --install '$(BUILD_DIR)'

#    '$(TARGET)-cmake' --install build/linux-lite --parallel '$(JOBS)' --verbose

#    '$(TARGET)-cmake' --install '$(BUILD_DIR)'


##  Step 1
#	mkdir -p build/linux-lite
#
#	$(TARGET)-cmake '$(SOURCE_DIR)'  \
#	  "-DCMAKE_BUILD_TYPE=Release" \
#	   -DCMAKE_WITH_PYTHON=0 \
#	   -B "build/linux-lite" \
# 	   -DCMAKE_INSTALL_PREFIX="$(PREFIX)/$(TARGET)" \
#	   $(PKG_CMAKE_OPTS)


##  Step 2
#	$(TARGET)-cmake --trace --build "build/linux-lite"

##  Step 3
#	$(TARGET)-cmake --trace --install "build/linux-lite" --prefix "$(PREFIX)/$(TARGET)"




endef

