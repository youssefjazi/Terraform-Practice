config {
  format = "compact"
}

# ==============================================================================
# 1. FILE & DIRECTORY STRUCTURE RULES
# ==============================================================================

# Forces your module to strictly follow HashiCorp's Standard Module Structure.
# It checks if your files are split correctly (main.tf, variables.tf, outputs.tf, etc.)
rule "terraform_standard_module_structure" {
  enabled = true
}

# ==============================================================================
# 2. NAMING CONVENTIONS
# ==============================================================================

# Strictly enforces consistent naming formats across all your resources.
# This prevents mixed camelCase, dashes, or erratic casing in your code.
rule "terraform_naming_convention" {
  enabled = true
  
  # Enforces snake_case for everything (e.g., resource_name, my_variable)
  variable { format = "snake_case" }
  locals   { format = "snake_case" }
  output   { format = "snake_case" }
  resource { format = "snake_case" }
  module   { format = "snake_case" }
}

# ==============================================================================
# 3. CODE CLEANLINESS RULES
# ==============================================================================

# Disallow any variables, data sources, or locals that are declared but never used.
# Keeps your variables.tf completely free of dead code.
rule "terraform_unused_declarations" {
  enabled = true
}

# Enforces using '#' for comments. Disallows double slashes '//'.
# Standardizes the visual look of your documentation.
rule "terraform_comment_syntax" {
  enabled = true
}

# Ensures you always pin a version (e.g., ref=v1.2.0) when importing external modules.
# Avoids chaotic, unpinned dependencies.
rule "terraform_module_pinned_source" {
  enabled = true
}

# ==============================================================================
# 4. STRICT DOCUMENTATION REQUIREMENTS
# ==============================================================================

# Disallows declaring variables without a "description" block.
# Structurally forces self-documenting variables.
rule "terraform_documented_variables" {
  enabled = true
}

# Disallows declaring outputs without a "description" block.
rule "terraform_documented_outputs" {
  enabled = true
}

# Disallows raw variables without a defined type constraint (e.g., must say type = string).
# Prevents messy, unpredictable typing schemas.
rule "terraform_typed_variables" {
  enabled = true
}
