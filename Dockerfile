FROM srsp/ansible:2.22.1 AS build

# Go preserves .gopclntab and build-id notes when ELF debug info and symtab are stripped.
RUN curl -1sLf 'https://artifacts-cli.infisical.com/setup.deb.sh' | bash && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends binutils infisical && \
    strip --strip-all /usr/bin/infisical

FROM srsp/ansible:2.22.1

# infisical is a static Go binary; the package adds only shell completions and a man page.
COPY --from=build /usr/bin/infisical /usr/bin/infisical
RUN infisical --version

CMD ["/bin/sh"]
