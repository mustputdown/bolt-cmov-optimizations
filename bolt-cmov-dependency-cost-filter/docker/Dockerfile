FROM ubuntu:26.04@sha256:d66b366dac61b575bee2aef07e9c26e8070096fbe84a3d4d3eb0da069b5d76db
RUN apt-get update && apt-get install -y --no-install-recommends python3 libstdc++6 zlib1g binutils gcc libc6-dev && rm -rf /var/lib/apt/lists/*
WORKDIR /opt/cmov
COPY bin/ bin/
COPY workloads/ workloads/
COPY profiles/ profiles/
COPY scripts/ scripts/
COPY patches/ patches/
COPY LICENSE* ./
COPY provenance.json ./
COPY README.md DELIVERY-NOTES.md ./
COPY docs/ docs/
RUN chmod +x bin/* workloads/probe4/probe workloads/probe16/probe workloads/sqlite/sqlite3 workloads/tablegen/llvm-tblgen && ln -s llvm-bolt bin/perf2bolt && bin/llvm-bolt --version
ENV PATH="/opt/cmov/bin:${PATH}"
ENTRYPOINT ["python3", "/opt/cmov/scripts/benchmark.py"]
CMD ["--output", "/tmp/cmov-results", "--suite", "micro", "--rounds", "3"]
