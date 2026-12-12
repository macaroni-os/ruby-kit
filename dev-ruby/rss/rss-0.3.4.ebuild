# Distributed under the terms of the GNU General Public License v2
# Autogen by MARK Devkit

EAPI=7
USE_RUBY="ruby3+"
RUBY_FAKEGEM_EXTRADOC="NEWS.md README.md"
RUBY_FAKEGEM_GEMSPEC="${PN}.gemspec"
inherit ruby-fakegem

DESCRIPTION="RSS reading and writing"
HOMEPAGE="https://github.com/ruby/rss"
SRC_URI="https://api.github.com/repos/ruby/rss/tarball/refs/tags/0.3.4 -> rss-0.3.4-7881718.tar.gz"
LICENSE="BSD-2"
SLOT="0"
KEYWORDS="*"
RDEPEND="dev-ruby/rexml
"
post_src_unpack() {
	if [ ! -d "${S}/all/${P}" ] ; then
					mv "${WORKDIR}"/all/ruby-rss-* "${S}"/all/"${P}" || die
	fi
}

all_ruby_prepare() {
	sed -i -e '/bundler/,/^helper.install/ s:^:#:' Rakefile || die
	sed -i -e 's:_relative ": "./:' ${RUBY_FAKEGEM_GEMSPEC} || die
}


# vim: filetype=ebuild
