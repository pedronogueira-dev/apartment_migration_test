require_relative "lib/shared_logic/version"

Gem::Specification.new do |spec|
  spec.name        = "shared_logic"
  spec.version     = SharedLogic::VERSION
  spec.files       = Dir["lib/**/*.rb"]
  spec.require_paths = ["lib"]
  spec.authors     = ["Pedro Nogueira"]
  spec.summary     = "A gem containing shared logic for demo packs"
  spec.add_dependency "activesupport"
end