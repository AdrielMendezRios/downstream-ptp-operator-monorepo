FROM quay.io/redhat-user-workloads/ocp-art-tenant/art-images:golang-builder-v1.25.8-202604081723.p2.gf28329a.el9 AS builder

# Start Konflux-specific steps
ENV ART_BUILD_ENGINE=konflux
ENV ART_BUILD_DEPS_METHOD=cachi2
ENV ART_BUILD_NETWORK=hermetic
RUN go clean -cache || true
ENV ART_BUILD_DEPS_MODE=default
# End Konflux-specific steps
ENV __doozer=update BUILD_RELEASE=202604211415.p2.g8081c94.assembly.test.el9 BUILD_VERSION=v4.22.0 OS_GIT_MAJOR=4 OS_GIT_MINOR=22 OS_GIT_PATCH=0 OS_GIT_TREE_STATE=clean OS_GIT_VERSION=4.22.0-202604211415.p2.g8081c94.assembly.test.el9 SOURCE_GIT_TREE_STATE=clean __doozer_group=openshift-4.22 __doozer_key=ptp-operator-must-gather __doozer_uuid_tag=ptp-must-gather-rhel9-v4.22.0-20260421.141553 __doozer_version=v4.22.0 
ENV __doozer=merge OS_GIT_COMMIT=8081c94 OS_GIT_VERSION=4.22.0-202604211415.p2.g8081c94.assembly.test.el9-8081c94 SOURCE_DATE_EPOCH=1775054655 SOURCE_GIT_COMMIT=8081c940a3c0469b463b9c71012dd70c67b44032 SOURCE_GIT_TAG=8081c940a SOURCE_GIT_URL=https://github.com/redhat-cne/downstream-ptp-operator-monorepo 
WORKDIR /go/src/github.com/k8snetworkplumbingwg/ptp-operator/must-gather
COPY . .

FROM quay.io/redhat-user-workloads/ocp-art-tenant/art-images@sha256:4494e4d542b4dec92d4a86f53e2d89878d9c0310462660f20266afa97fbf69e9

# Start Konflux-specific steps
ENV ART_BUILD_ENGINE=konflux
ENV ART_BUILD_DEPS_METHOD=cachi2
ENV ART_BUILD_NETWORK=hermetic
RUN go clean -cache || true
ENV ART_BUILD_DEPS_MODE=default
# End Konflux-specific steps
ENV __doozer=update BUILD_RELEASE=202604211415.p2.g8081c94.assembly.test.el9 BUILD_VERSION=v4.22.0 OS_GIT_MAJOR=4 OS_GIT_MINOR=22 OS_GIT_PATCH=0 OS_GIT_TREE_STATE=clean OS_GIT_VERSION=4.22.0-202604211415.p2.g8081c94.assembly.test.el9 SOURCE_GIT_TREE_STATE=clean __doozer_group=openshift-4.22 __doozer_key=ptp-operator-must-gather __doozer_uuid_tag=ptp-must-gather-rhel9-v4.22.0-20260421.141553 __doozer_version=v4.22.0 
ENV __doozer=merge OS_GIT_COMMIT=8081c94 OS_GIT_VERSION=4.22.0-202604211415.p2.g8081c94.assembly.test.el9-8081c94 SOURCE_DATE_EPOCH=1775054655 SOURCE_GIT_COMMIT=8081c940a3c0469b463b9c71012dd70c67b44032 SOURCE_GIT_TAG=8081c940a SOURCE_GIT_URL=https://github.com/redhat-cne/downstream-ptp-operator-monorepo 
COPY --from=builder /go/src/github.com/k8snetworkplumbingwg/ptp-operator/must-gather/collection-scripts/* /usr/bin/
RUN chmod +x /usr/bin/gather

ENTRYPOINT /usr/bin/gather

LABEL \
        io.k8s.display-name="ptp-operator-must-gather" \
        io.k8s.description="This is a PTP must-gather image that collectes PTP operator related resources." \
        name="openshift/ptp-must-gather-rhel9" \
        vendor="Red Hat, Inc." \
        cpe="cpe:/a:redhat:openshift:4.22::el9" \
        com.redhat.component="ptp-operator-must-gather-container" \
        io.openshift.maintainer.project="OCPBUGS" \
        io.openshift.maintainer.component="Networking / ptp" \
        version="v4.22.0" \
        release="202604211415.p2.g8081c94.assembly.test.el9" \
        io.openshift.build.commit.id="8081c940a3c0469b463b9c71012dd70c67b44032" \
        io.openshift.build.source-location="https://github.com/redhat-cne/downstream-ptp-operator-monorepo" \
        io.openshift.build.commit.url="https://github.com/redhat-cne/downstream-ptp-operator-monorepo/commit/8081c940a3c0469b463b9c71012dd70c67b44032" \
        io.openshift.tags="Empty" \
        description="Empty" \
        summary="Empty"

