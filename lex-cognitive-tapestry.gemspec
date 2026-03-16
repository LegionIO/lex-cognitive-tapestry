# frozen_string_literal: true

require_relative 'lib/legion/extensions/cognitive_tapestry/version'

Gem::Specification.new do |spec|
  spec.name          = 'lex-cognitive-tapestry'
  spec.version       = Legion::Extensions::CognitiveTapestry::VERSION
  spec.authors       = ['Esity']
  spec.email         = ['matthewdiverson@gmail.com']
  spec.license       = 'MIT'

  spec.summary       = 'Cognitive tapestry LEX — weaving threads of experience into narrative fabric'
  spec.description   = 'Models narrative construction through thread-weaving. Individual threads ' \
                       '(experiences, beliefs, memories, emotions, narratives) are woven into coherent ' \
                       'tapestry fabric. Threads can fray, be reinforced, or create new patterns when ' \
                       'they intersect.'
  spec.homepage      = 'https://github.com/LegionIO/lex-cognitive-tapestry'

  spec.required_ruby_version = '>= 3.4'

  spec.metadata['homepage_uri']          = spec.homepage
  spec.metadata['source_code_uri']       = spec.homepage
  spec.metadata['documentation_uri']     = "#{spec.homepage}#readme"
  spec.metadata['changelog_uri']         = "#{spec.homepage}/blob/main/CHANGELOG.md"
  spec.metadata['bug_tracker_uri']       = "#{spec.homepage}/issues"
  spec.metadata['rubygems_mfa_required'] = 'true'

  spec.files = Dir.chdir(__dir__) do
    `git ls-files -z`.split("\x0").reject { |f| f.match(%r{\A(test|spec|features)/}) }
  end

  spec.require_paths = ['lib']
  spec.add_development_dependency 'legion-gaia'
end
