# Distributed under the terms of the GNU General Public License v2
# Autogen by MARK Devkit

EAPI=7
USE_RUBY="ruby3+"
RUBY_FAKEGEM_BINWRAP=""
RUBY_FAKEGEM_EXTENSIONS=(ext/psych/extconf.rb)
RUBY_FAKEGEM_EXTRADOC="README.md"
inherit ruby-fakegem

DESCRIPTION="A libyaml wrapper for Ruby "
HOMEPAGE="https://github.com/ruby/psych"
SRC_URI="https://rubygems.org/downloads/psych-5.5.3.gem -> psych-5.5.3.gem"
LICENSE="BSD-2"
SLOT="0"
KEYWORDS="*"
BDEPEND=">=dev-libs/libyaml-0.2.5
"
RDEPEND="dev-ruby/stringio
	>=dev-libs/libyaml-0.2.5
"

# vim: filetype=ebuild
