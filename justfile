default:
    @just --list

# Create the venv and install ansible plus galaxy content
setup:
    python3 -c 'import ensurepip' 2>/dev/null || sudo apt install -y python3-venv
    python3 -m venv .venv
    .venv/bin/pip install --upgrade pip -r requirements.txt
    .venv/bin/ansible-galaxy collection install -r requirements.yml -p galaxy_collections
    .venv/bin/ansible-galaxy role install -r requirements.yml -p galaxy_roles

# Dry run with diffs
check:
    .venv/bin/ansible-playbook site.yml --check --diff --ask-become-pass

# Apply the playbook
apply:
    .venv/bin/ansible-playbook site.yml --ask-become-pass
