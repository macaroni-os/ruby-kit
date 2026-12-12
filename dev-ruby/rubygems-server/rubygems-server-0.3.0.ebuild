# Distributed under the terms of the GNU General Public License v2
# Autogen by MARK Devkit

EAPI=7
USE_RUBY="ruby3+"
RUBY_FAKEGEM_EXTRADOC="README.md LICENSE.txt"
RUBY_FAKEGEM_GEMSPEC="${PN}.gemspec"
inherit ruby-fakegem systemd

DESCRIPTION="Gem::Server for RubyGems"
HOMEPAGE="https://github.com/rubygems/rubygems-server"
SRC_URI="https://rubygems.org/downloads/rubygems-server-0.3.0.gem -> rubygems-server-0.3.0.gem"
LICENSE="MIT"
SLOT="0"
KEYWORDS="*"
IUSE="systemd"
RDEPEND="dev-ruby/webrick
	virtual/rubygems
"
all_ruby_prepare() {
	sed -e 's:_relative ": "./:' \
		-e 's/__dir__/"."/' \
		-i ${RUBY_FAKEGEM_GEMSPEC} || die
}

all_ruby_install() {
	all_fakegem_install
	dodoc README.md LICENSE.txt

	if use systemd; then
		systemd_dounit "${FILESDIR}/gem_server.service"
	else
		newinitd "${FILESDIR}/init.d-gem_server2" gem_server
		newconfd "${FILESDIR}/conf.d-gem_server" gem_server
	fi
}


# vim: filetype=ebuild
