# Distributed under the terms of the GNU General Public License v2
# Autogen by MARK Devkit

EAPI=7
USE_RUBY="ruby3+"
RUBY_FAKEGEM_EXTRADOC="README.md"
RUBY_FAKEGEM_BINWRAP=""
RUBY_FAKEGEM_GEMSPEC="${PN}.gemspec"
inherit ruby-fakegem

DESCRIPTION="This library provides functionality for retrieving email via POP3, the Post Office Protocol version 3. For details of POP3"
HOMEPAGE="https://github.com/ruby/net-pop"
SRC_URI="https://api.github.com/repos/ruby/net-pop/tarball/refs/tags/v0.1.2 -> net-pop-0.1.2-0ed5794.tar.gz"
LICENSE="|| ( Ruby BSD-2 )"
SLOT="0"
KEYWORDS="*"
post_src_unpack() {
	if [ ! -d "${S}/all/${P}" ] ; then
		mv "${WORKDIR}"/all/ruby-net-pop-* "${S}"/all/"${P}" || die
	fi
}

all_ruby_prepare() {
	sed -e 's/__dir__/"."/' \
		-e 's/__FILE__/"'${RUBY_FAKEGEM_GEMSPEC}'"/' \
		-e 's/git ls-files -z/find * -print0/' \
		-i ${RUBY_FAKEGEM_GEMSPEC} || die
}


# vim: filetype=ebuild
