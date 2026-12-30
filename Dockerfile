FROM pytorch/pytorch:2.9.1-cuda12.8-cudnn9-runtime

ENV PIP_NO_CACHE_DIR=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1 \
    SETUPTOOLS_SCM_PRETEND_VERSION=0.0.0 \
    MPLBACKEND=Agg

RUN apt-get update && apt-get install -y --no-install-recommends \
      libx11-6 libxext6 libxrender1 libxft2 libxss1 tk \
      gcc \
    && rm -rf /var/lib/apt/lists/*

# No .git in the build context, so pretend-version keeps setuptools-scm from failing.
COPY . /opt/nam

RUN python -m pip install /opt/nam

# Training resolves data.json paths relative to the working dir; the project is mounted here.
WORKDIR /work
