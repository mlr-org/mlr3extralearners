# Pinned python requirements for testing the python-based (reticulate) learners.
# Each group gets its own virtualenv named "mlr3extralearners-<group>" so that
# conflicting requirements never meet in one environment.
# Tests activate an environment by pointing RETICULATE_PYTHON to its python binary
# inside a fresh callr session, see run_py_test() in tests/testthat/helper.R.
# The runtime requirements of the learners stay unpinned on purpose,
# these pins only define the currently supported (i.e., tested) versions.
# This file must stay self-contained (base R plus reticulate),
# because the CI workflow sources it without loading the package.
python_requirements = list(
  fastai = list(
    python = "3.12",
    packages = c(
      "IPython",
      "torch==2.13.0",
      "torchvision==0.28.0",
      "fastai==2.8.7",
      "fastcore==1.14.5",
      # with fastcore 1.14.5, pip resolves fasttransform 0.0.2,
      # which calls a plum method that plum-dispatch 2.11.0 removed
      "plum-dispatch==2.10.1",
      "pydicom",
      "kornia"
    )
  ),
  tabpfn = list(
    python = "3.12",
    packages = c(
      "torch==2.13.0",
      "tabpfn==8.1.0",
      # tabpfn imports sklearn.utils._dataframe.is_pandas_df, which was removed in scikit-learn 1.10.0
      "scikit-learn==1.9.0"
    )
  ),
  tabfm = list(
    python = "3.12",
    packages = c(
      "torch==2.13.0",
      "tabfm[pytorch]==1.0.1",
      # safetensors is required by the pytorch backend to load the weights but is not declared by tabfm[pytorch]
      "safetensors"
    )
  ),
  limix = list(
    python = "3.12",
    packages = c(
      "torch==2.13.0",
      # LimiX is not released on PyPI, so the pin is a commit of the GitHub repository
      "LimiX @ git+https://github.com/limix-ldm-ai/LimiX@db592af4a2f6f97ae20d9bf5fe56facdc00d7441",
      # huggingface_hub is used to download the weights but is not declared by LimiX
      "huggingface_hub==2.4.0",
      # triton is imported by LimiX but is only installed with the cuda wheels of torch
      "triton==3.9.0"
    )
  ),
  botorch = list(
    python = "3.12",
    packages = c(
      "torch==2.13.0",
      "botorch==0.18.1",
      "gpytorch==1.15.2",
      "numpyro==0.21.0",
      "jax==0.11.0",
      "jaxlib==0.11.0"
    )
  ),
  linearboost = list(
    python = "3.12",
    packages = c(
      "linearboost==0.3.1",
      "scikit-learn==1.9.1"
    )
  ),
  prismboost = list(
    python = "3.12",
    packages = c(
      "prismboost==0.7.0",
      "scikit-learn==1.9.1"
    )
  )
)

# Creates one virtualenv per requirement group under reticulate::virtualenv_root().
# With cpu_torch = TRUE (default), the cpu-only torch wheels are installed on linux,
# which are much smaller than the default cuda wheels and sufficient for testing.
install_python_test_envs = function(groups = names(python_requirements), cpu_torch = TRUE) {
  stopifnot(all(groups %in% names(python_requirements)))
  for (group in groups) {
    req = python_requirements[[group]]
    envname = paste0("mlr3extralearners-", group)
    packages = req$packages
    pip_options = character()
    if (cpu_torch && identical(Sys.info()[["sysname"]], "Linux")) {
      packages = sub("^(torch|torchvision)==(.+)$", "\\1==\\2+cpu", packages)
      pip_options = c("--extra-index-url", "https://download.pytorch.org/whl/cpu")
    }
    if (!reticulate::virtualenv_exists(envname)) {
      reticulate::virtualenv_create(envname, version = req$python)
    }
    reticulate::virtualenv_install(envname, packages = packages, pip_options = pip_options)
  }
  invisible(NULL)
}
