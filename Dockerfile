FROM quay.io/redhat-user-workloads/ocp-art-tenant/art-images:golang-builder-v1.24.13-202603271447.p2.g04d2cd5.el9 AS builder

# Start Konflux-specific steps
ENV ART_BUILD_ENGINE=konflux
ENV ART_BUILD_DEPS_METHOD=cachi2
ENV ART_BUILD_NETWORK=hermetic
RUN go clean -cache || true
ENV ART_BUILD_DEPS_MODE=default
# End Konflux-specific steps
ENV __doozer=update BUILD_RELEASE=202604092344.p2.g9d17847.assembly.test.el9 BUILD_VERSION=v4.21.0 OS_GIT_MAJOR=4 OS_GIT_MINOR=21 OS_GIT_PATCH=0 OS_GIT_TREE_STATE=clean OS_GIT_VERSION=4.21.0-202604092344.p2.g9d17847.assembly.test.el9 SOURCE_GIT_TREE_STATE=clean __doozer_group=openshift-4.21 __doozer_key=ptp-operator-must-gather-mono __doozer_uuid_tag=ptp-must-gather-rhel9-mono-v4.21.0-20260409.234510 __doozer_version=v4.21.0 
ENV __doozer=merge OS_GIT_COMMIT=9d17847 OS_GIT_VERSION=4.21.0-202604092344.p2.g9d17847.assembly.test.el9-9d17847 SOURCE_DATE_EPOCH=1775054631 SOURCE_GIT_COMMIT=9d178471874d12f7f5f997ec32dc186f57305f1e SOURCE_GIT_TAG=9d1784718 SOURCE_GIT_URL=https://github.com/redhat-cne/downstream-ptp-operator-monorepo 
WORKDIR /go/src/github.com/k8snetworkplumbingwg/ptp-operator/must-gather
COPY . .

FROM quay.io/redhat-user-workloads/ocp-art-tenant/art-images@sha256:5a0a220df43a49798545781b3d9fdf4b1c36eced2cbe720ca26ed14284e493dd

# Start Konflux-specific steps
ENV ART_BUILD_ENGINE=konflux
ENV ART_BUILD_DEPS_METHOD=cachi2
ENV ART_BUILD_NETWORK=hermetic
RUN go clean -cache || true
ENV ART_BUILD_DEPS_MODE=default
# End Konflux-specific steps
ENV __doozer=update BUILD_RELEASE=202604092344.p2.g9d17847.assembly.test.el9 BUILD_VERSION=v4.21.0 OS_GIT_MAJOR=4 OS_GIT_MINOR=21 OS_GIT_PATCH=0 OS_GIT_TREE_STATE=clean OS_GIT_VERSION=4.21.0-202604092344.p2.g9d17847.assembly.test.el9 SOURCE_GIT_TREE_STATE=clean __doozer_group=openshift-4.21 __doozer_key=ptp-operator-must-gather-mono __doozer_uuid_tag=ptp-must-gather-rhel9-mono-v4.21.0-20260409.234510 __doozer_version=v4.21.0 
ENV __doozer=merge OS_GIT_COMMIT=9d17847 OS_GIT_VERSION=4.21.0-202604092344.p2.g9d17847.assembly.test.el9-9d17847 SOURCE_DATE_EPOCH=1775054631 SOURCE_GIT_COMMIT=9d178471874d12f7f5f997ec32dc186f57305f1e SOURCE_GIT_TAG=9d1784718 SOURCE_GIT_URL=https://github.com/redhat-cne/downstream-ptp-operator-monorepo 
COPY --from=builder /go/src/github.com/k8snetworkplumbingwg/ptp-operator/must-gather/collection-scripts/* /usr/bin/
RUN chmod +x /usr/bin/gather

ENTRYPOINT /usr/bin/gather

LABEL \
        io.k8s.display-name="ptp-operator-must-gather" \
        io.k8s.description="This is a PTP must-gather image that collectes PTP operator related resources." \
        name="openshift/ptp-must-gather-rhel9-mono" \
        vendor="Red Hat, Inc." \
        cpe="cpe:/a:redhat:openshift:4.21::el9" \
        com.redhat.component="ptp-operator-must-gather-mono-container" \
        io.openshift.maintainer.project="OCPBUGS" \
        io.openshift.maintainer.component="Unknown" \
        version="v4.21.0" \
        release="202604092344.p2.g9d17847.assembly.test.el9" \
        io.openshift.build.commit.id="9d178471874d12f7f5f997ec32dc186f57305f1e" \
        io.openshift.build.source-location="https://github.com/redhat-cne/downstream-ptp-operator-monorepo" \
        io.openshift.build.commit.url="https://github.com/redhat-cne/downstream-ptp-operator-monorepo/commit/9d178471874d12f7f5f997ec32dc186f57305f1e" \
        io.openshift.tags="Empty" \
        description="Empty" \
        summary="Empty"

