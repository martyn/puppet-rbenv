require 'rspec-puppet'

RSpec.configure do |c|
  c.module_path = File.expand_path(File.join(__FILE__, '..', 'fixtures', 'modules'))
  c.default_facts = { :os => { 'family' => 'Debian', 'distro' => { 'codename' => 'bookworm' } } }
  c.manifest = File.expand_path('fixtures/manifests/site.pp', __dir__)
end
