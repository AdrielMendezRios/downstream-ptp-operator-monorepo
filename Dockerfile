FROM quay.io/redhat-user-workloads/ocp-art-tenant/art-images:golang-builder-v1.24.13-202603271447.p2.g04d2cd5.el9 AS builder

# Start Konflux-specific steps
ENV ART_BUILD_ENGINE=konflux
ENV ART_BUILD_DEPS_METHOD=cachi2
ENV ART_BUILD_NETWORK=hermetic
RUN go clean -cache || true
ENV ART_BUILD_DEPS_MODE=default
# End Konflux-specific steps
ENV __doozer=update BUILD_RELEASE=202604210656.p2.g9d17847.assembly.test.el9 BUILD_VERSION=v4.21.0 OS_GIT_MAJOR=4 OS_GIT_MINOR=21 OS_GIT_PATCH=0 OS_GIT_TREE_STATE=clean OS_GIT_VERSION=4.21.0-202604210656.p2.g9d17847.assembly.test.el9 SOURCE_GIT_TREE_STATE=clean __doozer_group=openshift-4.21 __doozer_key=cloud-event-proxy __doozer_uuid_tag=ose-cloud-event-proxy-rhel9-v4.21.0-20260421.065654 __doozer_version=v4.21.0 
ENV __doozer=merge OS_GIT_COMMIT=9d17847 OS_GIT_VERSION=4.21.0-202604210656.p2.g9d17847.assembly.test.el9-9d17847 SOURCE_DATE_EPOCH=1775054631 SOURCE_GIT_COMMIT=9d178471874d12f7f5f997ec32dc186f57305f1e SOURCE_GIT_TAG=9d1784718 SOURCE_GIT_URL=https://github.com/redhat-cne/downstream-ptp-operator-monorepo 
ENV GO111MODULE=off
ENV CGO_ENABLED=1
ENV COMMON_GO_ARGS=-race
ENV GOOS=linux
ENV GOPATH=/go

WORKDIR /go/src/github.com/redhat-cne/cloud-event-proxy
COPY . .

RUN hack/build-go.sh

FROM quay.io/redhat-user-workloads/ocp-art-tenant/art-images@sha256:4426dd1793ea67200c20fed1fc5423425a2d20e0c22cf626abc1e2a6d01365f9 AS bin

# Start Konflux-specific steps
ENV ART_BUILD_ENGINE=konflux
ENV ART_BUILD_DEPS_METHOD=cachi2
ENV ART_BUILD_NETWORK=hermetic
RUN go clean -cache || true
ENV ART_BUILD_DEPS_MODE=default
# End Konflux-specific steps
ENV __doozer=update BUILD_RELEASE=202604210656.p2.g9d17847.assembly.test.el9 BUILD_VERSION=v4.21.0 OS_GIT_MAJOR=4 OS_GIT_MINOR=21 OS_GIT_PATCH=0 OS_GIT_TREE_STATE=clean OS_GIT_VERSION=4.21.0-202604210656.p2.g9d17847.assembly.test.el9 SOURCE_GIT_TREE_STATE=clean __doozer_group=openshift-4.21 __doozer_key=cloud-event-proxy __doozer_uuid_tag=ose-cloud-event-proxy-rhel9-v4.21.0-20260421.065654 __doozer_version=v4.21.0 
ENV __doozer=merge OS_GIT_COMMIT=9d17847 OS_GIT_VERSION=4.21.0-202604210656.p2.g9d17847.assembly.test.el9-9d17847 SOURCE_DATE_EPOCH=1775054631 SOURCE_GIT_COMMIT=9d178471874d12f7f5f997ec32dc186f57305f1e SOURCE_GIT_TAG=9d1784718 SOURCE_GIT_URL=https://github.com/redhat-cne/downstream-ptp-operator-monorepo 
COPY --from=builder /go/src/github.com/redhat-cne/cloud-event-proxy/build/cloud-event-proxy /
COPY --from=builder /go/src/github.com/redhat-cne/cloud-event-proxy/plugins/*.so /plugins/


ENTRYPOINT ["./cloud-event-proxy"]

LABEL \
        io.k8s.display-name="Cloud Event Proxy" \
        io.k8s.description="This is a component of OpenShift Container Platform and provides a side car to handle cloud events." \
        io.openshift.tags="openshift" \
        maintainer="Aneesh Puttur <aputtur@redhat.com>" \
        name="openshift/ose-cloud-event-proxy-rhel9" \
        vendor="Red Hat, Inc." \
        cpe="cpe:/a:redhat:openshift:4.21::el9" \
        com.redhat.component="cloud-event-proxy-container" \
        io.openshift.maintainer.project="OCPBUGS" \
        io.openshift.maintainer.component="Cloud Native Events / Cloud Event Proxy" \
        version="v4.21.0" \
        release="202604210656.p2.g9d17847.assembly.test.el9" \
        io.openshift.build.commit.id="9d178471874d12f7f5f997ec32dc186f57305f1e" \
        io.openshift.build.source-location="https://github.com/redhat-cne/downstream-ptp-operator-monorepo" \
        io.openshift.build.commit.url="https://github.com/redhat-cne/downstream-ptp-operator-monorepo/commit/9d178471874d12f7f5f997ec32dc186f57305f1e" \
        description="Empty" \
        summary="Empty"

