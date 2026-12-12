# Distributed under the terms of the GNU General Public License v2
# Autogen by MARK Devkit

EAPI=7
USE_RUBY="ruby3+"
inherit ruby-fakegem prefix

DESCRIPTION="Library packaging and distribution for Ruby."
HOMEPAGE="https://rubygems.org/ https://github.com/rubygems/rubygems"
SRC_URI="https://api.github.com/repos/ruby/rubygems/tarball/refs/tags/v3.7.2 -> rubygems-3.7.2-b463ced.tar.gz"
LICENSE="GPL-2 || ( Ruby MIT )"
SLOT="0"
KEYWORDS="*"
RDEPEND="virtual/ruby-ssl
"
DEPEND="virtual/ruby-ssl
"
post_src_unpack() {
	if [ ! -d "${S}/all/${P}" ] ; then
		mv "${WORKDIR}"/all/*-rubygems-* "${S}"/all/"${P}" || die
	fi
}

all_ruby_prepare() {
	# Remove unpackaged automatiek from Rakefile which stops it from working
	sed -i -e '/automatiek/ s:^:#:' -e '/Automatiek/,/^end/ s:^:#:' Rakefile || die

	mkdir -p lib/rubygems/defaults || die
	cp "${FILESDIR}/gentoo-defaults-5.rb" lib/rubygems/defaults/operating_system.rb || die

	eprefixify lib/rubygems/defaults/operating_system.rb

	if [ -d "${S}/exe" ]; then
		export BIN_EXE_DIR=exe
	else
		export BIN_EXE_DIR=bin
	fi
}

each_ruby_compile() {
	# Not really a build but...
	sed -i -e 's:#!.*:#!'"${RUBY}"':' $BIN_EXE_DIR/gem || die
}

each_ruby_install() {
	# Unset RUBYOPT to avoid interferences, bug #158455 et. al.
	unset RUBYOPT
	export RUBYLIB="$(pwd)/lib${RUBYLIB+:${RUBYLIB}}"

	pushd lib &>/dev/null
	doruby -r *
	popd &>/dev/null

	local sld=$(ruby_rbconfig_value 'sitelibdir')
	insinto "${sld}"  # bug #320813
	newbin $BIN_EXE_DIR/gem $(basename ${RUBY} | sed -e 's:ruby:gem:')
}

all_ruby_install() {
	dodoc CHANGELOG.md README.md
}

pkg_postinst() {
	if [[ ! -n $(readlink "${ROOT}"/usr/bin/gem) ]] ; then
		eselect ruby set $(eselect --brief --colour=no ruby show | head -n1)
	fi

	ewarn
	ewarn "To switch between available Ruby profiles, execute as root:"
	ewarn "\teselect ruby set ruby(26|27|30|31|...)"
	ewarn
}


# vim: filetype=ebuild
