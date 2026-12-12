# Distributed under the terms of the GNU General Public License v2
# Autogen by MARK Devkit

EAPI=7
USE_RUBY="ruby3+"
RUBY_FAKEGEM_BINWRAP=""
RUBY_FAKEGEM_EXTRADOC="README.md"
RUBY_FAKEGEM_GEMSPEC="${PN}.gemspec"
inherit ruby-fakegem

DESCRIPTION="The Ruby standard library package 'xmlrpc'"
HOMEPAGE="https://github.com/ruby/xmlrpc"
SRC_URI="https://api.github.com/repos/ruby/xmlrpc/tarball/refs/tags/v0.3.6 -> xmlrpc-0.3.6-cddd8b2.tar.gz"
LICENSE="|| ( Ruby-BSD BSD-2 )"
SLOT="0"
KEYWORDS="*"
RDEPEND="dev-ruby/webrick
"
post_src_unpack() {
	if [ ! -d "${S}/all/${P}" ] ; then
		mv "${WORKDIR}"/all/ruby-xmlrpc-* "${S}"/all/"${P}" || die
	fi
}

all_ruby_prepare() {
	sed -i -e '/bundler/ s:^:#:' Rakefile || die

	# Avoid dependency on git
	sed -i -e 's/git ls-files -z/find * -print0/' ${RUBY_FAKEGEM_GEMSPEC} || die
}


# vim: filetype=ebuild
