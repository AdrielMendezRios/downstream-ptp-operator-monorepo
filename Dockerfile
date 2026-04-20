FROM quay.io/redhat-user-workloads/ocp-art-tenant/art-images:golang-builder-v1.24.13-202603271447.p2.g04d2cd5.el9 AS builder

# Start Konflux-specific steps
ENV ART_BUILD_ENGINE=konflux
ENV ART_BUILD_DEPS_METHOD=cachi2
ENV ART_BUILD_NETWORK=open
RUN go clean -cache || true
ENV ART_BUILD_DEPS_MODE=default
USER 0
RUN mkdir -p /tmp/art/yum_temp; mv /etc/yum.repos.d/*.repo /tmp/art/yum_temp/ || true
COPY .oit/art-unsigned.repo /etc/yum.repos.d/
RUN curl https://certs.corp.redhat.com/certs/Current-IT-Root-CAs.pem
ADD https://certs.corp.redhat.com/certs/Current-IT-Root-CAs.pem /tmp/art
# End Konflux-specific steps
ENV __doozer=update BUILD_RELEASE=202604201804.p2.g9d17847.assembly.test.el9 BUILD_VERSION=v4.21.0 OS_GIT_MAJOR=4 OS_GIT_MINOR=21 OS_GIT_PATCH=0 OS_GIT_TREE_STATE=clean OS_GIT_VERSION=4.21.0-202604201804.p2.g9d17847.assembly.test.el9 SOURCE_GIT_TREE_STATE=clean __doozer_group=openshift-4.21 __doozer_key=linuxptp-daemon-mono __doozer_uuid_tag=ose-ptp-rhel9-mono-v4.21.0-20260420.180705 __doozer_version=v4.21.0 
ENV __doozer=merge OS_GIT_COMMIT=9d17847 OS_GIT_VERSION=4.21.0-202604201804.p2.g9d17847.assembly.test.el9-9d17847 SOURCE_DATE_EPOCH=1775054631 SOURCE_GIT_COMMIT=9d178471874d12f7f5f997ec32dc186f57305f1e SOURCE_GIT_TAG=9d1784718 SOURCE_GIT_URL=https://github.com/redhat-cne/downstream-ptp-operator-monorepo 
WORKDIR /go/src/github.com/openshift/linuxptp-daemon
WORKDIR /go/src/github.com/k8snetworkplumbingwg/linuxptp-daemon
COPY . .
RUN make clean && make

FROM quay.io/redhat-user-workloads/ocp-art-tenant/art-images@sha256:4426dd1793ea67200c20fed1fc5423425a2d20e0c22cf626abc1e2a6d01365f9

# Start Konflux-specific steps
ENV ART_BUILD_ENGINE=konflux
ENV ART_BUILD_DEPS_METHOD=cachi2
ENV ART_BUILD_NETWORK=open
RUN go clean -cache || true
ENV ART_BUILD_DEPS_MODE=default
USER 0
RUN mkdir -p /tmp/art/yum_temp; mv /etc/yum.repos.d/*.repo /tmp/art/yum_temp/ || true
COPY .oit/art-unsigned.repo /etc/yum.repos.d/
RUN curl https://certs.corp.redhat.com/certs/Current-IT-Root-CAs.pem
ADD https://certs.corp.redhat.com/certs/Current-IT-Root-CAs.pem /tmp/art
# End Konflux-specific steps
ENV __doozer=update BUILD_RELEASE=202604201804.p2.g9d17847.assembly.test.el9 BUILD_VERSION=v4.21.0 OS_GIT_MAJOR=4 OS_GIT_MINOR=21 OS_GIT_PATCH=0 OS_GIT_TREE_STATE=clean OS_GIT_VERSION=4.21.0-202604201804.p2.g9d17847.assembly.test.el9 SOURCE_GIT_TREE_STATE=clean __doozer_group=openshift-4.21 __doozer_key=linuxptp-daemon-mono __doozer_uuid_tag=ose-ptp-rhel9-mono-v4.21.0-20260420.180705 __doozer_version=v4.21.0 
ENV __doozer=merge OS_GIT_COMMIT=9d17847 OS_GIT_VERSION=4.21.0-202604201804.p2.g9d17847.assembly.test.el9-9d17847 SOURCE_DATE_EPOCH=1775054631 SOURCE_GIT_COMMIT=9d178471874d12f7f5f997ec32dc186f57305f1e SOURCE_GIT_TAG=9d1784718 SOURCE_GIT_URL=https://github.com/redhat-cne/downstream-ptp-operator-monorepo 

RUN yum -y update && yum -y update glibc && yum --setopt=skip_missing_names_on_install=False -y \
  install \
  pciutils \
  linuxptp \
  ethtool \
  hwdata \
  synce4l \
  iproute \
  procps-ng \
  chrony \
  gpsd-minimal \
  gpsd-minimal-clients \
  && yum clean all

# Create symlinks for executables to match references
RUN ln -s /usr/bin/gpspipe /usr/local/bin/gpspipe
RUN ln -s /usr/sbin/gpsd /usr/local/sbin/gpsd
RUN ln -s /usr/bin/ubxtool /usr/local/bin/ubxtool

COPY --from=builder /go/src/github.com/k8snetworkplumbingwg/linuxptp-daemon/bin/ptp /usr/local/bin/
COPY ./extra/leap-seconds.list /usr/share/zoneinfo/leap-seconds.list

CMD ["/usr/local/bin/ptp"]

# Start Konflux-specific steps
USER 0
RUN rm -f /etc/yum.repos.d/art-* && mv /tmp/art/yum_temp/* /etc/yum.repos.d/ || true
RUN rm -rf /tmp/art

# End Konflux-specific steps

LABEL \
        name="openshift/ose-ptp-rhel9-mono" \
        vendor="Red Hat, Inc." \
        cpe="cpe:/a:redhat:openshift:4.21::el9" \
        com.redhat.component="ose-linuxptp-daemon-mono-container" \
        io.openshift.maintainer.project="OCPBUGS" \
        io.openshift.maintainer.component="Unknown" \
        version="v4.21.0" \
        release="202604201804.p2.g9d17847.assembly.test.el9" \
        io.openshift.build.commit.id="9d178471874d12f7f5f997ec32dc186f57305f1e" \
        io.openshift.build.source-location="https://github.com/redhat-cne/downstream-ptp-operator-monorepo" \
        io.openshift.build.commit.url="https://github.com/redhat-cne/downstream-ptp-operator-monorepo/commit/9d178471874d12f7f5f997ec32dc186f57305f1e" \
        io.k8s.description="Empty" \
        io.k8s.display-name="Empty" \
        io.openshift.tags="Empty" \
        description="Empty" \
        summary="Empty"

