# Distributed under the terms of the GNU General Public License v2
# Autogen by MARK Devkit

EAPI=7
USE_RUBY="ruby3+"
RUBY_FAKEGEM_BINWRAP=""
RUBY_FAKEGEM_EXTRADOC="README.md doc/reline/face.md"
RUBY_FAKEGEM_GEMSPEC="${PN}.gemspec"
inherit ruby-fakegem

DESCRIPTION="The compatible library with the API of Ruby's stdlib 'readline', GNU Readline and Editline by pure Ruby implementation."
HOMEPAGE="https://github.com/ruby/reline"
SRC_URI="https://api.github.com/repos/ruby/reline/tarball/refs/tags/v0.7.0 -> reline-0.7.0-841ab2f.tar.gz"
LICENSE="BSD-3"
SLOT="0"
KEYWORDS="*"
RDEPEND="dev-ruby/io-console
"
post_src_unpack() {
	if [ ! -d "${S}/all/${P}" ] ; then
					mv "${WORKDIR}"/all/ruby-reline-* "${S}"/all/"${P}" || die
	fi
}

all_ruby_prepare() {
	sed -e "s:_relative ':'./:" \
		-i ${RUBY_FAKEGEM_GEMSPEC} || die
}


# vim: filetype=ebuild
