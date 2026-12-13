# Distributed under the terms of the GNU General Public License v2
# Autogen by MARK Devkit

EAPI=7
USE_RUBY="ruby3+"
RUBY3_TARGETS="ruby31 ruby33 ruby34"
inherit ruby-ng

DESCRIPTION="Virtual ebuild for the Ruby OpenSSL bindings"
SLOT="0"
KEYWORDS="*"
RDEPEND="ruby_targets_ruby31? ( dev-lang/ruby:3.1[ssl] )
	ruby_targets_ruby33? ( dev-lang/ruby:3.3[ssl] )
	ruby_targets_ruby34? ( dev-lang/ruby:3.4[ssl] )
"

# vim: filetype=ebuild
