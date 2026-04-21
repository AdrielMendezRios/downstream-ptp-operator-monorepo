FROM scratch
COPY ./manifests /manifests
COPY ./metadata /metadata
LABEL io.k8s.display-name='OpenShift ptp-operator'
LABEL io.k8s.description='This is a component that manages cluster PTP configuration.'
LABEL io.openshift.tags=openshift,ptp
LABEL com.redhat.delivery.appregistry=''
LABEL maintainer='PTP Dev Team <ptp-dev@redhat.com>'
LABEL summary='Operator that manages PTP (Precision Time Protocol) configuration on an openshift cluster'
LABEL name=openshift/ose-ptp-operator-bundle
LABEL vendor='Red Hat, Inc.'
LABEL cpe=cpe:/a:redhat:openshift:4.22::el9
LABEL com.redhat.component=ose-ptp-operator-metadata-container
LABEL io.openshift.maintainer.project=OCPBUGS
LABEL io.openshift.maintainer.component='Networking / ptp'
LABEL version=v4.22.0.202604211433.p2.g8081c94.assembly.test.el9
LABEL release=1
LABEL io.openshift.build.commit.id=8081c940a3c0469b463b9c71012dd70c67b44032
LABEL io.openshift.build.source-location=https://github.com/redhat-cne/downstream-ptp-operator-monorepo
LABEL io.openshift.build.commit.url=https://github.com/redhat-cne/downstream-ptp-operator-monorepo/commit/8081c940a3c0469b463b9c71012dd70c67b44032
LABEL description=Empty
LABEL com.redhat.delivery.operator.bundle=true
LABEL com.redhat.openshift.versions==v4.22
LABEL operators.operatorframework.io.bundle.channel.default.v1=stable
LABEL operators.operatorframework.io.bundle.channels.v1=stable
LABEL operators.operatorframework.io.bundle.manifests.v1=manifests/
LABEL operators.operatorframework.io.bundle.mediatype.v1=registry+v1
LABEL operators.operatorframework.io.bundle.metadata.v1=metadata/
LABEL operators.operatorframework.io.bundle.package.v1=ptp-operator
LABEL distribution-scope=public
LABEL url='https://access.redhat.com/containers/#/registry.access.redhat.com/openshift/ose-ptp-operator-bundle/images/v4.22.0.202604211433.p2.g8081c94.assembly.test.el9-1'
