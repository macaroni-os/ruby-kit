# Distributed under the terms of the GNU General Public License v2
# Autogen by MARK Devkit

EAPI=7
USE_RUBY="ruby3+"
RUBY_FAKEGEM_EXTRADOC="README.md"
RUBY_FAKEGEM_BINWRAP=""
RUBY_FAKEGEM_GEMSPEC="${PN}.gemspec"
inherit ruby-fakegem

DESCRIPTION="An implementation of Matrix and Vector classes"
HOMEPAGE="https://github.com/ruby/matrix"
SRC_URI="https://api.github.com/repos/ruby/matrix/tarball/refs/tags/v0.4.3 -> matrix-0.4.3-de06454.tar.gz"
LICENSE="|| ( Ruby BSD-2 )"
SLOT="0"
KEYWORDS="*"
post_src_unpack() {
	if [ ! -d "${S}/all/${P}" ] ; then
		mv "${WORKDIR}"/all/ruby-matrix-* "${S}"/all/"${P}" || die
	fi
}

all_ruby_prepare() {
	sed -e 's:require_relative ":require "./:' \
		-i ${RUBY_FAKEGEM_GEMSPEC} || die
}


# vim: filetype=ebuild
