# Distributed under the terms of the GNU General Public License v2
# Autogen by MARK Devkit

EAPI=7
USE_RUBY="ruby3+"
RUBY_FAKEGEM_BINWRAP=""
RUBY_FAKEGEM_EXTRADOC="README.md"
RUBY_FAKEGEM_GEMSPEC="${PN}.gemspec"
inherit ruby-fakegem

DESCRIPTION="Provides telnet client functionality."
HOMEPAGE="https://github.com/ruby/net-telnet"
SRC_URI="https://api.github.com/repos/ruby/net-telnet/tarball/refs/tags/v0.2.0 -> net-telnet-0.2.0-8a900c1.tar.gz"
LICENSE="|| ( Ruby-BSD BSD-2 )"
SLOT="1"
KEYWORDS="*"
post_src_unpack() {
	if [ ! -d "${S}/all/${P}" ] ; then
		mv "${WORKDIR}"/all/ruby-net-telnet-* "${S}"/all/"${P}" || die
	fi
}

all_ruby_prepare() {
	sed -i -e 's/git ls-files -z/find * -print0/' ${RUBY_FAKEGEM_GEMSPEC} || die

	sed -i -e '/bundler/ s:^:#:' Rakefile || die
}


# vim: filetype=ebuild
