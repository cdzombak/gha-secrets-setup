#!/usr/bin/env bash
set -euo pipefail

if [ -z "$FORMULA_VERSION_NO_V" ]; then
  echo "missing FORMULA_VERSION_NO_V"
  exit 1
fi
if [ -z "$FORMULA_TGZ_SHA256" ]; then
  echo "missing FORMULA_TGZ_SHA256"
  exit 1
fi

cat <<EOF
# typed: true
# frozen_string_literal: true

# This file was automatically generated. DO NOT EDIT.
class GhaSecretsSetup < Formula
  desc "GitHub Actions secrets setup tool"
  homepage "https://github.com/cdzombak/gha-secrets-setup"
  url "https://github.com/cdzombak/gha-secrets-setup/releases/download/v${FORMULA_VERSION_NO_V}/gha-secrets-setup-${FORMULA_VERSION_NO_V}-all.tar.gz"
  sha256 "${FORMULA_TGZ_SHA256}"
  license "MIT"

  depends_on "gh"
  depends_on "git"

  def install
    bin.install "gha-secrets-setup"
  end

  test do
    assert_match("${FORMULA_VERSION_NO_V}", shell_output("#{bin}/gha-secrets-setup --version 2>&1", 1))
  end
end
EOF
