terraform {
  required_providers {
    coder = {
      source = "coder/coder"
    }
    docker = {
      source = "kreuzwerker/docker"
    }
  }
}

provider "docker" {
  host = null
}

data "coder_provisioner" "me" {}
data "coder_workspace" "me" {}
data "coder_workspace_owner" "me" {}

resource "coder_agent" "main" {
  arch = data.coder_provisioner.me.arch
  os   = "linux"

  startup_script = <<-EOT
    set -euo pipefail
    if [ ! -f "$HOME/.bootstrap_done" ]; then
      mkdir -p "$HOME/work"
      git clone https://github.com/microsoft/vscode-powershell.git "$HOME/work/vscode-powershell" || true
      if command -v code-server >/dev/null 2>&1; then
        code-server --install-extension ms-vscode.powershell --force || true
        code-server --install-extension ms-dotnettools.csharp --force || true
      fi
      echo '{"folders":[{"path":"./vscode-powershell"}]}' > "$HOME/work/dev.code-workspace"
      touch "$HOME/.bootstrap_done"
    fi
  EOT

  env = {
    GIT_AUTHOR_NAME     = coalesce(data.coder_workspace_owner.me.full_name, data.coder_workspace_owner.me.name)
    GIT_AUTHOR_EMAIL    = data.coder_workspace_owner.me.email
    GIT_COMMITTER_NAME  = coalesce(data.coder_workspace_owner.me.full_name, data.coder_workspace_owner.me.name)
    GIT_COMMITTER_EMAIL = data.coder_workspace_owner.me.email
  }
}
