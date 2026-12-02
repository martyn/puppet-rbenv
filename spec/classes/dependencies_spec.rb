require 'spec_helper'

describe 'rbenv::dependencies' do
  let(:title) { 'rbenv::dependencies' }

  context 'current Debian' do
    let(:facts) { {:os => { 'family' => 'Debian', 'distro' => { 'codename' => 'bookworm' } }} }
    it { should contain_package('libreadline-dev').with_ensure('installed') }
    it { should contain_package('git').with_name('git') }
    it { should include_class('rbenv::dependencies::ubuntu') }
  end

  context 'RedHat' do
    let(:facts) { {:os => { 'family' => 'RedHat' }} }
    it { should include_class('rbenv::dependencies::centos') }
  end

  context 'Suse' do
    let(:facts) { {:os => { 'family' => 'Suse' }} }
    it { should include_class('rbenv::dependencies::suse') }
  end

  context 'Amazon Linux' do
    let(:facts) { {:os => { 'family' => 'Linux' }} }
    it { should include_class('rbenv::dependencies::centos') }
  end
end
