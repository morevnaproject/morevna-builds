DEPS="glibmm-2.58.1"
DEPS_NATIVE="libtool-2.4.6"

PK_DIRNAME="synfig"
PK_URL="https://github.com/synfig/$PK_DIRNAME.git"
PK_GIT_CHECKOUT="origin/testing"
if [ ! -z "$PACKAGE_OVERRIDE" ] && [ "$PACKAGE_OVERRIDE" == "synfigstudio" ] && [ ! -z "$PACKAGE_OVERRIDE_REPO_URL" ]; then
    PK_URL="$PACKAGE_OVERRIDE_REPO_URL"
    PK_GIT_CHECKOUT=""
fi
PK_LICENSE_FILES="ETL/AUTHORS ETL/README"

source $INCLUDE_SCRIPT_DIR/inc-pkall-git.sh

pkbuild() {
    if [ -d "$BUILD_PACKET_DIR/$PK_DIRNAME/ETL" ]; then
		cd "$BUILD_PACKET_DIR/$PK_DIRNAME/ETL" || return 1
		if ! check_packet_function $NAME build.configure; then
			autoreconf --install --force || return 1
			./configure \
			 --host=$HOST \
			 --prefix=$INSTALL_PACKET_DIR \
			 --sysconfdir=$INSTALL_PACKET_DIR/etc \
			 $PK_CONFIGURE_OPTIONS \
			 || return 1
			set_done $NAME build.configure
		fi
		make -j${THREADS} || return 1
	fi
}

pkinstall() {
	if [ -d "$BUILD_PACKET_DIR/$PK_DIRNAME/ETL" ]; then
		cd "$BUILD_PACKET_DIR/$PK_DIRNAME/ETL"
		if ! make install; then
			return 1
		fi
	else
		# hack to make license step work
		mkdir "$BUILD_PACKET_DIR/$PK_DIRNAME/ETL"
		cp "$BUILD_PACKET_DIR/$PK_DIRNAME/synfig-core/AUTHORS" "$BUILD_PACKET_DIR/$PK_DIRNAME/ETL/AUTHORS"
		cp "$BUILD_PACKET_DIR/$PK_DIRNAME/synfig-core/README" "$BUILD_PACKET_DIR/$PK_DIRNAME/ETL/README"
	fi
}
