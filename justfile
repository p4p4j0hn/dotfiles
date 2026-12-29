default:
    @just --list

# Create the venv and install ansible plus galaxy content
setup:
    python3 -m venv .venv
    .venv/bin/pip install --upgrade pip ansible==15.1.0
    .venv/bin/ansible-galaxy collection install -r requirements.yml -p galaxy_collections
    .venv/bin/ansible-galaxy role install -r requirements.yml -p galaxy_roles

# Dry run with diffs
check:
    .venv/bin/ansible-playbook site.yml --check --diff --ask-become-pass

# Apply the playbook
apply:
    .venv/bin/ansible-playbook site.yml --ask-become-pass
