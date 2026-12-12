# Distributed under the terms of the GNU General Public License v2
# Autogen by MARK Devkit

EAPI=7
USE_RUBY="ruby3+"
RUBY_FAKEGEM_EXTRADOC="README.md CHANGELOG.md"
RUBY_FAKEGEM_BINDIR="exe"
inherit ruby-fakegem

DESCRIPTION="Manage your Ruby application's gem dependencies"
HOMEPAGE="https://github.com/rubygems/rubygems"
SRC_URI="https://rubygems.org/downloads/bundler-2.7.2.gem -> bundler-2.7.2.gem"
LICENSE="MIT"
SLOT="2"
KEYWORDS="*"
IUSE="-doc"
RDEPEND="dev-vcs/git
	!<dev-ruby/bundler-1.17.3-r1:0
	virtual/rubygems
"

# vim: filetype=ebuild
