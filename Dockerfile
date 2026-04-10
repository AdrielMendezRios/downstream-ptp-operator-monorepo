FROM quay.io/redhat-user-workloads/ocp-art-tenant/art-images:golang-builder-v1.24.13-202603271447.p2.g04d2cd5.el9 AS builder

# Start Konflux-specific steps
ENV ART_BUILD_ENGINE=konflux
ENV ART_BUILD_DEPS_METHOD=cachi2
ENV ART_BUILD_NETWORK=hermetic
RUN go clean -cache || true
ENV ART_BUILD_DEPS_MODE=default
# End Konflux-specific steps
ENV __doozer=update BUILD_RELEASE=202604100123.p2.g9d17847.assembly.test.el9 BUILD_VERSION=v4.21.0 OS_GIT_MAJOR=4 OS_GIT_MINOR=21 OS_GIT_PATCH=0 OS_GIT_TREE_STATE=clean OS_GIT_VERSION=4.21.0-202604100123.p2.g9d17847.assembly.test.el9 SOURCE_GIT_TREE_STATE=clean __doozer_group=openshift-4.21 __doozer_key=ptp-operator-mono __doozer_uuid_tag=ose-ptp-rhel9-operator-mono-v4.21.0-20260410.012414 __doozer_version=v4.21.0 
ENV __doozer=merge OS_GIT_COMMIT=9d17847 OS_GIT_VERSION=4.21.0-202604100123.p2.g9d17847.assembly.test.el9-9d17847 SOURCE_DATE_EPOCH=1775054631 SOURCE_GIT_COMMIT=9d178471874d12f7f5f997ec32dc186f57305f1e SOURCE_GIT_TAG=9d1784718 SOURCE_GIT_URL=https://github.com/redhat-cne/downstream-ptp-operator-monorepo 
WORKDIR /go/src/github.com/k8snetworkplumbingwg/ptp-operator
COPY . .
ENV GO111MODULE=auto
RUN make

FROM quay.io/redhat-user-workloads/ocp-art-tenant/art-images@sha256:09ad612862d1f072a626e5cf5ca12a65fddeb298facd8bef3c764a3be022817c

# Start Konflux-specific steps
ENV ART_BUILD_ENGINE=konflux
ENV ART_BUILD_DEPS_METHOD=cachi2
ENV ART_BUILD_NETWORK=hermetic
RUN go clean -cache || true
ENV ART_BUILD_DEPS_MODE=default
# End Konflux-specific steps
ENV __doozer=update BUILD_RELEASE=202604100123.p2.g9d17847.assembly.test.el9 BUILD_VERSION=v4.21.0 OS_GIT_MAJOR=4 OS_GIT_MINOR=21 OS_GIT_PATCH=0 OS_GIT_TREE_STATE=clean OS_GIT_VERSION=4.21.0-202604100123.p2.g9d17847.assembly.test.el9 SOURCE_GIT_TREE_STATE=clean __doozer_group=openshift-4.21 __doozer_key=ptp-operator-mono __doozer_uuid_tag=ose-ptp-rhel9-operator-mono-v4.21.0-20260410.012414 __doozer_version=v4.21.0 
ENV __doozer=merge OS_GIT_COMMIT=9d17847 OS_GIT_VERSION=4.21.0-202604100123.p2.g9d17847.assembly.test.el9-9d17847 SOURCE_DATE_EPOCH=1775054631 SOURCE_GIT_COMMIT=9d178471874d12f7f5f997ec32dc186f57305f1e SOURCE_GIT_TAG=9d1784718 SOURCE_GIT_URL=https://github.com/redhat-cne/downstream-ptp-operator-monorepo 
COPY --from=builder /go/src/github.com/k8snetworkplumbingwg/ptp-operator/build/_output/bin/ptp-operator /usr/local/bin/
COPY --from=builder /go/src/github.com/k8snetworkplumbingwg/ptp-operator/manifests /manifests
COPY bindata /bindata


ENTRYPOINT ["/usr/local/bin/ptp-operator"]

LABEL \
        io.k8s.display-name="OpenShift ptp-operator" \
        io.k8s.description="This is a component that manages cluster PTP configuration." \
        io.openshift.tags="openshift,ptp" \
        com.redhat.delivery.appregistry="False" \
        maintainer="PTP Dev Team <ptp-dev@redhat.com>" \
        summary="Operator that manages PTP (Precision Time Protocol) configuration on an openshift cluster (monorepo build)" \
        name="openshift/ose-ptp-rhel9-operator-mono" \
        vendor="Red Hat, Inc." \
        cpe="cpe:/a:redhat:openshift:4.21::el9" \
        com.redhat.component="ose-ptp-operator-mono-container" \
        io.openshift.maintainer.project="OCPBUGS" \
        io.openshift.maintainer.component="Unknown" \
        version="v4.21.0" \
        release="202604100123.p2.g9d17847.assembly.test.el9" \
        io.openshift.build.commit.id="9d178471874d12f7f5f997ec32dc186f57305f1e" \
        io.openshift.build.source-location="https://github.com/redhat-cne/downstream-ptp-operator-monorepo" \
        io.openshift.build.commit.url="https://github.com/redhat-cne/downstream-ptp-operator-monorepo/commit/9d178471874d12f7f5f997ec32dc186f57305f1e" \
        description="Empty"

