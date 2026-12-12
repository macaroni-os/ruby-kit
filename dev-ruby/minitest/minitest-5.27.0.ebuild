# Distributed under the terms of the GNU General Public License v2
# Autogen by MARK Devkit

EAPI=7
USE_RUBY="ruby3+"
RUBY_FAKEGEM_DOCDIR="doc"
RUBY_FAKEGEM_EXTRADOC="History.rdoc README.rdoc"
inherit ruby-fakegem

DESCRIPTION="minitest provides a complete suite of testing facilities supporting TDD, BDD, mocking, and benchmarking"
HOMEPAGE="https://github.com/seattlerb/minitest"
SRC_URI="https://rubygems.org/downloads/minitest-5.27.0.gem -> minitest-5.27.0.gem"
LICENSE="MIT"
SLOT="5"
KEYWORDS="*"
IUSE="doc"

# vim: filetype=ebuild
