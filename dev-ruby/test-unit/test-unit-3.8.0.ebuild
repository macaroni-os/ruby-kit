# Distributed under the terms of the GNU General Public License v2
# Autogen by MARK Devkit

EAPI=7
USE_RUBY="ruby3+"
RUBY_FAKEGEM_EXTRADOC="README.md doc-install/text/*.md"
RUBY_FAKEGEM_GEMSPEC="${PN}.gemspec"
inherit ruby-fakegem

DESCRIPTION="test-unit"
HOMEPAGE="https://github.com/test-unit/test-unit"
SRC_URI="https://api.github.com/repos/test-unit/test-unit/tarball/refs/tags/3.8.0 -> test-unit-3.8.0-91ce43c.tar.gz"
LICENSE="|| ( Ruby GPL-2 ) PSF-2"
SLOT="2"
KEYWORDS="*"
IUSE="doc"
RDEPEND="dev-ruby/power_assert
"
post_src_unpack() {
	if [ ! -d "${S}/all/${P}" ] ; then
		mv "${WORKDIR}"/all/test-unit-test-unit-* "${S}"/all/"${P}" || die
	fi
}

all_ruby_prepare() {
	mv doc doc-install || die "moving doc directory out of the way failed"

	sed -e 's:_relative ": "./:' -i ${RUBY_FAKEGEM_GEMSPEC} || die
}

all_ruby_install() {
	all_fakegem_install
}


# vim: filetype=ebuild
