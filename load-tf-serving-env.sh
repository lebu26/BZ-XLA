#!/usr/bin/env bash

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
  echo "This script is meant to be sourced: source load-tf-serving-env.sh" >&2
  exit 1
fi

_tf_serving_env_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

export TF_SERVING_WORKSPACE="${_tf_serving_env_dir}/serving"
export TF_TENSORFLOW_WORKSPACE="${_tf_serving_env_dir}/tensorflow"
export TF_SERVING_BOOST_ROOT="${TF_SERVING_WORKSPACE}/dist/org_boost"

export MAMBA_ROOT_PREFIX="${HOME}/.local/mamba-root"
export MAMBA_EXE="${HOME}/.local/micromamba/bin/micromamba"
export TF_SERVING_ENV_NAME="serving"
export TF_SERVING_ENV_PREFIX="${MAMBA_ROOT_PREFIX}/envs/${TF_SERVING_ENV_NAME}"

export TF_PYTHON_VERSION="3.9"
export PYTHON_BIN_PATH="${TF_SERVING_ENV_PREFIX}/bin/python"

export BAZEL_BIN="/usr/bin/bazel"
export TF_SERVING_BAZEL_OUTPUT_ROOT="${TF_SERVING_WORKSPACE}/output"

export PATH="${HOME}/.local/micromamba/bin:${TF_SERVING_ENV_PREFIX}/bin:${PATH}"

unset _tf_serving_env_dir