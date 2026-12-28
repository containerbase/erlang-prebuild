#-------------------------
# renovate rebuild trigger
# https://github.com/erlang/otp/releases
#-------------------------

# makes lint happy
FROM scratch

# EOL: 2027-05
# renovate: datasource=docker depName=erlang
ENV ERLANG_VERSION=27.3.4.21

# EOL: 2028-05
# renovate: datasource=docker depName=erlang
ENV ERLANG_VERSION=28.5.0.11

# EOL: 2029-05
# renovate: datasource=docker depName=erlang
ENV ERLANG_VERSION=29.2.1
