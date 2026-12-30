{
  apiVersionOverrides: {
    // String to override apiVersion of autoscaling rendered by this helm chart
    //
    // Default: `""`
    withAutoscaling(autoscaling): { apiVersionOverrides+: { autoscaling: autoscaling } },
    // String to override apiVersion of GKE resources rendered by this helm chart
    //
    // Default: `""`
    withCloudgoogle(cloudgoogle): { apiVersionOverrides+: { cloudgoogle: cloudgoogle } },
    // String to override apiVersion of monitoring CRDs (ServiceMonitor) rendered by this helm chart
    //
    // Default: `""`
    withMonitoring(monitoring): { apiVersionOverrides+: { monitoring: monitoring } },
  },
  artifactRepository: {
    // Archive the main container logs as an artifact
    //
    // Default: `false`
    withArchiveLogs(archiveLogs): { artifactRepository+: { archiveLogs: archiveLogs } },
    // Store artifact in Azure Blob Storage (default: `{}` (See [values.yaml]))
    withAzure(azure): { artifactRepository+: { azure: azure } },
    // Store artifact in Azure Blob Storage (default: `{}` (See [values.yaml]))
    //
    // **Note:** This function merges passed data with existing values
    withAzureMixin(azure): { artifactRepository+: { azure+: azure } },
    // Store artifact in a GCS object store (default: `{}` (See [values.yaml]))
    withGcs(gcs): { artifactRepository+: { gcs: gcs } },
    // Store artifact in a GCS object store (default: `{}` (See [values.yaml]))
    //
    // **Note:** This function merges passed data with existing values
    withGcsMixin(gcs): { artifactRepository+: { gcs+: gcs } },
    // Store artifact in a S3-compliant object store (default: See [values.yaml])
    withS3(s3): { artifactRepository+: { s3: s3 } },
    // Store artifact in a S3-compliant object store (default: See [values.yaml])
    //
    // **Note:** This function merges passed data with existing values
    withS3Mixin(s3): { artifactRepository+: { s3+: s3 } },
  },
  controller: {
    clusterWorkflowTemplates: {
      // Transforms each element using the function f.
      mapServiceAccounts(f): { controller+: { clusterWorkflowTemplates+: { serviceAccounts: std.map(f, super.serviceAccounts) } } },
      // Create a ClusterRole and CRB for the controller to access ClusterWorkflowTemplates.
      //
      // Default: `true`
      withEnabled(enabled): { controller+: { clusterWorkflowTemplates+: { enabled: enabled } } },
      // Extra service accounts to be added to the ClusterRoleBinding
      withServiceAccounts(serviceAccounts): { controller+: { clusterWorkflowTemplates+: { serviceAccounts: if std.isArray(v=serviceAccounts) then serviceAccounts else [serviceAccounts] } } },
      // Extra service accounts to be added to the ClusterRoleBinding
      //
      // **Note:** This function appends passed data to existing values
      withServiceAccountsMixin(serviceAccounts): { controller+: { clusterWorkflowTemplates+: { serviceAccounts+: if std.isArray(v=serviceAccounts) then serviceAccounts else [serviceAccounts] } } },
    },
    configMap: {
      // ConfigMap annotations
      withAnnotations(annotations): { controller+: { configMap+: { annotations: annotations } } },
      // ConfigMap annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { controller+: { configMap+: { annotations+: annotations } } },
      // Create a ConfigMap for the controller
      //
      // Default: `true`
      withCreate(create): { controller+: { configMap+: { create: create } } },
      // ConfigMap name
      //
      // Default: `""`
      withName(name): { controller+: { configMap+: { name: name } } },
      // Add checksum/config pod annotation to restart the controller when the ConfigMap changes. Alternative to the built-in config watcher; does not cover semaphore ConfigMaps.
      //
      // Default: `false`
      withRestartOnChange(restartOnChange): { controller+: { configMap+: { restartOnChange: restartOnChange } } },
    },
    failedPodRestart: {
      // Enable to restart of pods that fail before entering Running state. This is useful for recovering from transient infrastructure issues like node eviction due to DiskPressure or MemoryPressure without requiring a retryStrategy on every template. ref: https://argo-workflows.readthedocs.io/en/latest/pod-restarts/
      //
      // Default: `false`
      withEnabled(enabled): { controller+: { failedPodRestart+: { enabled: enabled } } },
      // Maximum number of automatic restarts per node before giving up.
      //
      // Default: `3`
      withMaxRestarts(maxRestarts): { controller+: { failedPodRestart+: { maxRestarts: maxRestarts } } },
    },
    image: {
      // Registry to use for the controller
      //
      // Default: `"quay.io"`
      withRegistry(registry): { controller+: { image+: { registry: registry } } },
      // Registry to use for the controller
      //
      // Default: `"argoproj/workflow-controller"`
      withRepository(repository): { controller+: { image+: { repository: repository } } },
      // Image tag for the workflow controller. Defaults to `.Values.images.tag`.
      //
      // Default: `""`
      withTag(tag): { controller+: { image+: { tag: tag } } },
    },
    initlessPod: {
      // Enable the init-less pod layout (beta), which provides the executor to workflow pods through an image volume instead of an init container. Only valid for 4.1+. Requires the `ImageVolume` feature gate on the kube-apiserver and all kubelets (beta in Kubernetes v1.33-1.35, enabled by default from v1.36). Ref: https://argo-workflows.readthedocs.io/en/latest/initless-pod/
      //
      // Default: `false`
      withEnabled(enabled): { controller+: { initlessPod+: { enabled: enabled } } },
    },
    instanceID: {
      // Configures the controller to filter workflow submissions to only those which have a matching instanceID attribute. NOTE: If `instanceID.enabled` is set to `true` then either `instanceID.useReleaseName` or `instanceID.explicitID` must be defined.
      //
      // Default: `false`
      withEnabled(enabled): { controller+: { instanceID+: { enabled: enabled } } },
      // Use a custom instanceID
      //
      // Default: `""`
      withExplicitID(explicitID): { controller+: { instanceID+: { explicitID: explicitID } } },
      // Use ReleaseName as instanceID
      //
      // Default: `false`
      withUseReleaseName(useReleaseName): { controller+: { instanceID+: { useReleaseName: useReleaseName } } },
    },
    // Configure liveness [probe] for the controller (default: See [values.yaml])
    livenessProbe: {
      httpGet: {
        // Default: `"/healthz"`
        withPath(path): { controller+: { livenessProbe+: { httpGet+: { path: path } } } },
        // Default: `6060`
        withPort(port): { controller+: { livenessProbe+: { httpGet+: { port: port } } } },
      },
      // Default: `3`
      withFailureThreshold(failureThreshold): { controller+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      withHttpGet(httpGet): { controller+: { livenessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { controller+: { livenessProbe+: { httpGet+: httpGet } } },
      // Default: `90`
      withInitialDelaySeconds(initialDelaySeconds): { controller+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Default: `60`
      withPeriodSeconds(periodSeconds): { controller+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Default: `30`
      withTimeoutSeconds(timeoutSeconds): { controller+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    logging: {
      // Set the logging format (one of: `text`, `json`)
      //
      // Default: `"text"`
      withFormat(format): { controller+: { logging+: { format: format } } },
      // Set the glog logging level
      //
      // Default: `"0"`
      withGloballevel(globallevel): { controller+: { logging+: { globallevel: globallevel } } },
      // Set the logging level (one of: `debug`, `info`, `warn`, `error`)
      //
      // Default: `"info"`
      withLevel(level): { controller+: { logging+: { level: level } } },
    },
    // Transforms each element using the function f.
    mapColumns(f): { controller+: { columns: std.map(f, super.columns) } },
    // Transforms each element using the function f.
    mapEnvFrom(f): { controller+: { envFrom: std.map(f, super.envFrom) } },
    // Transforms each element using the function f.
    mapExtraArgs(f): { controller+: { extraArgs: std.map(f, super.extraArgs) } },
    // Transforms each element using the function f.
    mapExtraContainers(f): { controller+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapExtraEnv(f): { controller+: { extraEnv: std.map(f, super.extraEnv) } },
    // Transforms each element using the function f.
    mapExtraInitContainers(f): { controller+: { extraInitContainers: std.map(f, super.extraInitContainers) } },
    // Transforms each element using the function f.
    mapLinks(f): { controller+: { links: std.map(f, super.links) } },
    // Transforms each element using the function f.
    mapLoadBalancerSourceRanges(f): { controller+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } },
    // Transforms each element using the function f.
    mapTolerations(f): { controller+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { controller+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    // Transforms each element using the function f.
    mapVolumeMounts(f): { controller+: { volumeMounts: std.map(f, super.volumeMounts) } },
    // Transforms each element using the function f.
    mapVolumes(f): { controller+: { volumes: std.map(f, super.volumes) } },
    // Transforms each element using the function f.
    mapWorkflowNamespaces(f): { controller+: { workflowNamespaces: std.map(f, super.workflowNamespaces) } },
    metricsConfig: {
      // Transforms each element using the function f.
      mapMetricRelabelings(f): { controller+: { metricsConfig+: { metricRelabelings: std.map(f, super.metricRelabelings) } } },
      // Transforms each element using the function f.
      mapRelabelings(f): { controller+: { metricsConfig+: { relabelings: std.map(f, super.relabelings) } } },
      // Transforms each element using the function f.
      mapTargetLabels(f): { controller+: { metricsConfig+: { targetLabels: std.map(f, super.targetLabels) } } },
      // Enables prometheus metrics server (default: `true`  (Argo Workflows default))
      withEnabled(enabled): { controller+: { metricsConfig+: { enabled: enabled } } },
      // Flag to enable headless service
      //
      // Default: `false`
      withHeadlessService(headlessService): { controller+: { metricsConfig+: { headlessService: headlessService } } },
      // When true, honorLabels preserves the metric’s labels when they collide with the target’s labels. Ref: https://github.com/prometheus-operator/prometheus-operator/blob/main/Documentation/api.md#honorlabels
      //
      // Default: `false`
      withHonorLabels(honorLabels): { controller+: { metricsConfig+: { honorLabels: honorLabels } } },
      // Flag that instructs prometheus to ignore metric emission errors.
      //
      // Default: `false`
      withIgnoreErrors(ignoreErrors): { controller+: { metricsConfig+: { ignoreErrors: ignoreErrors } } },
      // Frequency at which prometheus scrapes metrics
      //
      // Default: `"30s"`
      withInterval(interval): { controller+: { metricsConfig+: { interval: interval } } },
      // ServiceMonitor metric relabel configs to apply to samples before ingestion Ref: https://github.com/prometheus-operator/prometheus-operator/blob/main/Documentation/api.md#endpoint
      withMetricRelabelings(metricRelabelings): { controller+: { metricsConfig+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // ServiceMonitor metric relabel configs to apply to samples before ingestion Ref: https://github.com/prometheus-operator/prometheus-operator/blob/main/Documentation/api.md#endpoint
      //
      // **Note:** This function appends passed data to existing values
      withMetricRelabelingsMixin(metricRelabelings): { controller+: { metricsConfig+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // How often custom metrics are cleared from memory
      //
      // Default: `""`
      withMetricsTTL(metricsTTL): { controller+: { metricsConfig+: { metricsTTL: metricsTTL } } },
      // Manipulate the metrics created by the workflow controller Ref: https://argo-workflows.readthedocs.io/en/latest/metrics/#modifiers
      withModifiers(modifiers): { controller+: { metricsConfig+: { modifiers: modifiers } } },
      // Manipulate the metrics created by the workflow controller Ref: https://argo-workflows.readthedocs.io/en/latest/metrics/#modifiers
      //
      // **Note:** This function merges passed data with existing values
      withModifiersMixin(modifiers): { controller+: { metricsConfig+: { modifiers+: modifiers } } },
      // Path is the path where metrics are emitted. Must start with a "/".
      //
      // Default: `"/metrics"`
      withPath(path): { controller+: { metricsConfig+: { path: path } } },
      // Port is the port where metrics are emitted
      //
      // Default: `9090`
      withPort(port): { controller+: { metricsConfig+: { port: port } } },
      // Container metrics port name
      //
      // Default: `"metrics"`
      withPortName(portName): { controller+: { metricsConfig+: { portName: portName } } },
      // ServiceMonitor relabel configs to apply to samples before scraping Ref: https://github.com/prometheus-operator/prometheus-operator/blob/main/Documentation/api.md#relabelconfig
      withRelabelings(relabelings): { controller+: { metricsConfig+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // ServiceMonitor relabel configs to apply to samples before scraping Ref: https://github.com/prometheus-operator/prometheus-operator/blob/main/Documentation/api.md#relabelconfig
      //
      // **Note:** This function appends passed data to existing values
      withRelabelingsMixin(relabelings): { controller+: { metricsConfig+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // serviceMonitor scheme
      //
      // Default: `"http"`
      withScheme(scheme): { controller+: { metricsConfig+: { scheme: scheme } } },
      // Prometheus ServiceMonitor scrapeTimeout. If empty, Prometheus uses the global scrape timeout unless it is less than the target's scrape interval value in which the latter is used.
      //
      // Default: `""`
      withScrapeTimeout(scrapeTimeout): { controller+: { metricsConfig+: { scrapeTimeout: scrapeTimeout } } },
      // Flag that use a self-signed cert for TLS
      //
      // Default: `false`
      withSecure(secure): { controller+: { metricsConfig+: { secure: secure } } },
      // Service metrics port
      //
      // Default: `8080`
      withServicePort(servicePort): { controller+: { metricsConfig+: { servicePort: servicePort } } },
      // Service metrics port name
      //
      // Default: `"metrics"`
      withServicePortName(servicePortName): { controller+: { metricsConfig+: { servicePortName: servicePortName } } },
      // ServiceMonitor will add labels from the service to the Prometheus metric Ref: https://github.com/prometheus-operator/prometheus-operator/blob/main/Documentation/api.md#servicemonitorspec
      withTargetLabels(targetLabels): { controller+: { metricsConfig+: { targetLabels: if std.isArray(v=targetLabels) then targetLabels else [targetLabels] } } },
      // ServiceMonitor will add labels from the service to the Prometheus metric Ref: https://github.com/prometheus-operator/prometheus-operator/blob/main/Documentation/api.md#servicemonitorspec
      //
      // **Note:** This function appends passed data to existing values
      withTargetLabelsMixin(targetLabels): { controller+: { metricsConfig+: { targetLabels+: if std.isArray(v=targetLabels) then targetLabels else [targetLabels] } } },
      // Temporality of the metrics, e.g. "Delta" or "Cumulative". Only used for OTLP push-based metrics. Ref: https://argo-workflows.readthedocs.io/en/latest/telemetry-configuration/#opentelemetry-metrics
      //
      // Default: `""`
      withTemporality(temporality): { controller+: { metricsConfig+: { temporality: temporality } } },
    },
    nodeEvents: {
      // Enable to emit events on node completion. This can take up a lot of space in k8s (typically etcd) resulting in errors when trying to create new events: "Unable to create audit event: etcdserver: mvcc: database space exceeded"
      //
      // Default: `true`
      withEnabled(enabled): { controller+: { nodeEvents+: { enabled: enabled } } },
    },
    // [Node selector]
    nodeSelector: {
      // Default: `"linux"`
      withKubernetesIoOs(kubernetesIoOs): { controller+: { nodeSelector+: { 'kubernetes.io/os': kubernetesIoOs } } },
    },
    pdb: {
      // Configure [Pod Disruption Budget] for the controller pods
      //
      // Default: `false`
      withEnabled(enabled): { controller+: { pdb+: { enabled: enabled } } },
      // Policy for evicting unhealthy (not ready) pods, either `IfHealthyBudget` or `AlwaysAllow`. Defaults to `IfHealthyBudget` if not set
      //
      // Default: `""`
      withUnhealthyPodEvictionPolicy(unhealthyPodEvictionPolicy): { controller+: { pdb+: { unhealthyPodEvictionPolicy: unhealthyPodEvictionPolicy } } },
    },
    rbac: {
      // Transforms each element using the function f.
      mapSecretWhitelist(f): { controller+: { rbac+: { secretWhitelist: std.map(f, super.secretWhitelist) } } },
      // Allows controller to get, list and watch all k8s secrets. Can only be used if secretWhitelist is empty.
      //
      // Default: `false`
      withAccessAllSecrets(accessAllSecrets): { controller+: { rbac+: { accessAllSecrets: accessAllSecrets } } },
      // Adds Role and RoleBinding for the controller.
      //
      // Default: `true`
      withCreate(create): { controller+: { rbac+: { create: create } } },
      // Allows controller to get, list, and watch certain k8s secrets
      withSecretWhitelist(secretWhitelist): { controller+: { rbac+: { secretWhitelist: if std.isArray(v=secretWhitelist) then secretWhitelist else [secretWhitelist] } } },
      // Allows controller to get, list, and watch certain k8s secrets
      //
      // **Note:** This function appends passed data to existing values
      withSecretWhitelistMixin(secretWhitelist): { controller+: { rbac+: { secretWhitelist+: if std.isArray(v=secretWhitelist) then secretWhitelist else [secretWhitelist] } } },
      // Allows controller to create and update ConfigMaps. Enables memoization feature
      //
      // Default: `false`
      withWriteConfigMaps(writeConfigMaps): { controller+: { rbac+: { writeConfigMaps: writeConfigMaps } } },
    },
    // the controller container's securityContext
    securityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { controller+: { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { controller+: { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { controller+: { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { controller+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { controller+: { securityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { controller+: { securityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { controller+: { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { controller+: { securityContext+: { runAsNonRoot: runAsNonRoot } } },
    },
    serviceAccount: {
      // Annotations applied to created service account
      withAnnotations(annotations): { controller+: { serviceAccount+: { annotations: annotations } } },
      // Annotations applied to created service account
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { controller+: { serviceAccount+: { annotations+: annotations } } },
      // Create a service account for the controller
      //
      // Default: `true`
      withCreate(create): { controller+: { serviceAccount+: { create: create } } },
      // Labels applied to created service account
      withLabels(labels): { controller+: { serviceAccount+: { labels: labels } } },
      // Labels applied to created service account
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { controller+: { serviceAccount+: { labels+: labels } } },
      // Service account name
      //
      // Default: `""`
      withName(name): { controller+: { serviceAccount+: { name: name } } },
    },
    serviceMonitor: {
      // Prometheus ServiceMonitor labels
      withAdditionalLabels(additionalLabels): { controller+: { serviceMonitor+: { additionalLabels: additionalLabels } } },
      // Prometheus ServiceMonitor labels
      //
      // **Note:** This function merges passed data with existing values
      withAdditionalLabelsMixin(additionalLabels): { controller+: { serviceMonitor+: { additionalLabels+: additionalLabels } } },
      // Enable a prometheus ServiceMonitor
      //
      // Default: `false`
      withEnabled(enabled): { controller+: { serviceMonitor+: { enabled: enabled } } },
      // Prometheus ServiceMonitor namespace
      //
      // Default: `""`
      withNamespace(namespace): { controller+: { serviceMonitor+: { namespace: namespace } } },
    },
    telemetryConfig: {
      // Enables prometheus telemetry server
      //
      // Default: `false`
      withEnabled(enabled): { controller+: { telemetryConfig+: { enabled: enabled } } },
      // Flag that instructs prometheus to ignore metric emission errors.
      //
      // Default: `false`
      withIgnoreErrors(ignoreErrors): { controller+: { telemetryConfig+: { ignoreErrors: ignoreErrors } } },
      // Frequency at which prometheus scrapes telemetry data
      //
      // Default: `"30s"`
      withInterval(interval): { controller+: { telemetryConfig+: { interval: interval } } },
      // How often custom metrics are cleared from memory
      //
      // Default: `""`
      withMetricsTTL(metricsTTL): { controller+: { telemetryConfig+: { metricsTTL: metricsTTL } } },
      // telemetry path
      //
      // Default: `"/telemetry"`
      withPath(path): { controller+: { telemetryConfig+: { path: path } } },
      // telemetry container port
      //
      // Default: `8081`
      withPort(port): { controller+: { telemetryConfig+: { port: port } } },
      // telemetry serviceMonitor scheme to use
      //
      // Default: `"http"`
      withScheme(scheme): { controller+: { telemetryConfig+: { scheme: scheme } } },
      // Prometheus ServiceMonitor scrapeTimeout. If empty, Prometheus uses the global scrape timeout unless it is less than the target's scrape interval value in which the latter is used.
      //
      // Default: `""`
      withScrapeTimeout(scrapeTimeout): { controller+: { telemetryConfig+: { scrapeTimeout: scrapeTimeout } } },
      // Flag that use a self-signed cert for TLS
      //
      // Default: `false`
      withSecure(secure): { controller+: { telemetryConfig+: { secure: secure } } },
      // telemetry service port
      //
      // Default: `8081`
      withServicePort(servicePort): { controller+: { telemetryConfig+: { servicePort: servicePort } } },
      // telemetry service port name
      //
      // Default: `"telemetry"`
      withServicePortName(servicePortName): { controller+: { telemetryConfig+: { servicePortName: servicePortName } } },
    },
    // Assign custom [affinity] rules
    withAffinity(affinity): { controller+: { affinity: affinity } },
    // Assign custom [affinity] rules
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { controller+: { affinity+: affinity } },
    withClusterWorkflowTemplates(clusterWorkflowTemplates): { controller+: { clusterWorkflowTemplates: clusterWorkflowTemplates } },
    // **Note:** This function merges passed data with existing values
    withClusterWorkflowTemplatesMixin(clusterWorkflowTemplates): { controller+: { clusterWorkflowTemplates+: clusterWorkflowTemplates } },
    // Configure Argo Server to show custom [columns] Ref: https://github.com/argoproj/argo-workflows/pull/10693
    withColumns(columns): { controller+: { columns: if std.isArray(v=columns) then columns else [columns] } },
    // Configure Argo Server to show custom [columns] Ref: https://github.com/argoproj/argo-workflows/pull/10693
    //
    // **Note:** This function appends passed data to existing values
    withColumnsMixin(columns): { controller+: { columns+: if std.isArray(v=columns) then columns else [columns] } },
    withConfigMap(configMap): { controller+: { configMap: configMap } },
    // **Note:** This function merges passed data with existing values
    withConfigMapMixin(configMap): { controller+: { configMap+: configMap } },
    // Number of cron workflow workers Only valid for 3.5+
    withCronWorkflowWorkers(cronWorkflowWorkers): { controller+: { cronWorkflowWorkers: cronWorkflowWorkers } },
    // deploymentAnnotations is an optional map of annotations to be applied to the controller Deployment
    withDeploymentAnnotations(deploymentAnnotations): { controller+: { deploymentAnnotations: deploymentAnnotations } },
    // deploymentAnnotations is an optional map of annotations to be applied to the controller Deployment
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentAnnotationsMixin(deploymentAnnotations): { controller+: { deploymentAnnotations+: deploymentAnnotations } },
    // Disable the creation of agent pods, which are used for HTTP and Plugin templates. When enabled, HTTP and Plugin templates will not be processed by this controller. Only valid for 4.1+
    //
    // Default: `false`
    withDisableAgentPodCreation(disableAgentPodCreation): { controller+: { disableAgentPodCreation: disableAgentPodCreation } },
    // [DNS configuration](https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-dns-config) for controller pods
    withDnsConfig(dnsConfig): { controller+: { dnsConfig: dnsConfig } },
    // [DNS configuration](https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-dns-config) for controller pods
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { controller+: { dnsConfig+: dnsConfig } },
    // Alternative DNS policy for controller pods
    //
    // Default: `""`
    withDnsPolicy(dnsPolicy): { controller+: { dnsPolicy: dnsPolicy } },
    // envFrom to pass to the controller container
    withEnvFrom(envFrom): { controller+: { envFrom: if std.isArray(v=envFrom) then envFrom else [envFrom] } },
    // envFrom to pass to the controller container
    //
    // **Note:** This function appends passed data to existing values
    withEnvFromMixin(envFrom): { controller+: { envFrom+: if std.isArray(v=envFrom) then envFrom else [envFrom] } },
    // Extra arguments to be added to the controller
    withExtraArgs(extraArgs): { controller+: { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // Extra arguments to be added to the controller
    //
    // **Note:** This function appends passed data to existing values
    withExtraArgsMixin(extraArgs): { controller+: { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // Extra containers to be added to the controller deployment
    withExtraContainers(extraContainers): { controller+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Extra containers to be added to the controller deployment
    //
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { controller+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Extra environment variables to provide to the controller container
    withExtraEnv(extraEnv): { controller+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // Extra environment variables to provide to the controller container
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvMixin(extraEnv): { controller+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // Enables init containers to be added to the controller deployment
    withExtraInitContainers(extraInitContainers): { controller+: { extraInitContainers: if std.isArray(v=extraInitContainers) then extraInitContainers else [extraInitContainers] } },
    // Enables init containers to be added to the controller deployment
    //
    // **Note:** This function appends passed data to existing values
    withExtraInitContainersMixin(extraInitContainers): { controller+: { extraInitContainers+: if std.isArray(v=extraInitContainers) then extraInitContainers else [extraInitContainers] } },
    withFailedPodRestart(failedPodRestart): { controller+: { failedPodRestart: failedPodRestart } },
    // **Note:** This function merges passed data with existing values
    withFailedPodRestartMixin(failedPodRestart): { controller+: { failedPodRestart+: failedPodRestart } },
    withImage(image): { controller+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { controller+: { image+: image } },
    // Resolves ongoing, uncommon AWS EKS bug: https://github.com/argoproj/argo-workflows/pull/4224
    withInitialDelay(initialDelay): { controller+: { initialDelay: initialDelay } },
    withInitlessPod(initlessPod): { controller+: { initlessPod: initlessPod } },
    // **Note:** This function merges passed data with existing values
    withInitlessPodMixin(initlessPod): { controller+: { initlessPod+: initlessPod } },
    withInstanceID(instanceID): { controller+: { instanceID: instanceID } },
    // **Note:** This function merges passed data with existing values
    withInstanceIDMixin(instanceID): { controller+: { instanceID+: instanceID } },
    // Configure when workflow controller runs in a different k8s cluster with the workflow workloads, or needs to communicate with the k8s apiserver using an out-of-cluster kubeconfig secret. (default: `{}` (See [values.yaml]))
    withKubeConfig(kubeConfig): { controller+: { kubeConfig: kubeConfig } },
    // Configure when workflow controller runs in a different k8s cluster with the workflow workloads, or needs to communicate with the k8s apiserver using an out-of-cluster kubeconfig secret. (default: `{}` (See [values.yaml]))
    //
    // **Note:** This function merges passed data with existing values
    withKubeConfigMixin(kubeConfig): { controller+: { kubeConfig+: kubeConfig } },
    // Configure Argo Server to show custom [links] Ref: https://argo-workflows.readthedocs.io/en/stable/links/
    withLinks(links): { controller+: { links: if std.isArray(v=links) then links else [links] } },
    // Configure Argo Server to show custom [links] Ref: https://argo-workflows.readthedocs.io/en/stable/links/
    //
    // **Note:** This function appends passed data to existing values
    withLinksMixin(links): { controller+: { links+: if std.isArray(v=links) then links else [links] } },
    // Configure liveness [probe] for the controller (default: See [values.yaml])
    withLivenessProbe(livenessProbe): { controller+: { livenessProbe: livenessProbe } },
    // Configure liveness [probe] for the controller (default: See [values.yaml])
    //
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { controller+: { livenessProbe+: livenessProbe } },
    // The class of the load balancer implementation
    //
    // Default: `""`
    withLoadBalancerClass(loadBalancerClass): { controller+: { loadBalancerClass: loadBalancerClass } },
    // Source ranges to allow access to service from. Only applies to service type `LoadBalancer`
    withLoadBalancerSourceRanges(loadBalancerSourceRanges): { controller+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    // Source ranges to allow access to service from. Only applies to service type `LoadBalancer`
    //
    // **Note:** This function appends passed data to existing values
    withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { controller+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    withLogging(logging): { controller+: { logging: logging } },
    // **Note:** This function merges passed data with existing values
    withLoggingMixin(logging): { controller+: { logging+: logging } },
    withMetricsConfig(metricsConfig): { controller+: { metricsConfig: metricsConfig } },
    // **Note:** This function merges passed data with existing values
    withMetricsConfigMixin(metricsConfig): { controller+: { metricsConfig+: metricsConfig } },
    // Workflow controller name string
    //
    // Default: `"workflow-controller"`
    withName(name): { controller+: { name: name } },
    // Limits the maximum number of incomplete workflows in a namespace
    withNamespaceParallelism(namespaceParallelism): { controller+: { namespaceParallelism: namespaceParallelism } },
    // Set ui navigation bar background color
    //
    // Default: `""`
    withNavColor(navColor): { controller+: { navColor: navColor } },
    withNodeEvents(nodeEvents): { controller+: { nodeEvents: nodeEvents } },
    // **Note:** This function merges passed data with existing values
    withNodeEventsMixin(nodeEvents): { controller+: { nodeEvents+: nodeEvents } },
    // [Node selector]
    withNodeSelector(nodeSelector): { controller+: { nodeSelector: nodeSelector } },
    // [Node selector]
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { controller+: { nodeSelector+: nodeSelector } },
    // parallelism dictates how many workflows can be running at the same time
    withParallelism(parallelism): { controller+: { parallelism: parallelism } },
    withPdb(pdb): { controller+: { pdb: pdb } },
    // **Note:** This function merges passed data with existing values
    withPdbMixin(pdb): { controller+: { pdb+: pdb } },
    // enable Workflow Archive to store the status of workflows. Postgres, MySQL (>= 5.7.8) and MariaDB (>= 10.2.7, requires Argo Workflows v4.1+) are available. Ref: https://argo-workflows.readthedocs.io/en/stable/workflow-archive/
    withPersistence(persistence): { controller+: { persistence: persistence } },
    // enable Workflow Archive to store the status of workflows. Postgres, MySQL (>= 5.7.8) and MariaDB (>= 10.2.7, requires Argo Workflows v4.1+) are available. Ref: https://argo-workflows.readthedocs.io/en/stable/workflow-archive/
    //
    // **Note:** This function merges passed data with existing values
    withPersistenceMixin(persistence): { controller+: { persistence+: persistence } },
    // podAnnotations is an optional map of annotations to be applied to the controller Pods
    withPodAnnotations(podAnnotations): { controller+: { podAnnotations: podAnnotations } },
    // podAnnotations is an optional map of annotations to be applied to the controller Pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { controller+: { podAnnotations+: podAnnotations } },
    // Number of pod cleanup workers
    withPodCleanupWorkers(podCleanupWorkers): { controller+: { podCleanupWorkers: podCleanupWorkers } },
    // The duration in seconds before the pods in the GC queue get deleted. A zero value indicates that the pods will be deleted immediately. (default: `5s` (Argo Workflows default))
    //
    // Default: `""`
    withPodGCDeleteDelayDuration(podGCDeleteDelayDuration): { controller+: { podGCDeleteDelayDuration: podGCDeleteDelayDuration } },
    // Specifies the duration in seconds before a terminating pod is forcefully killed. A zero value indicates that the pod will be forcefully terminated immediately. (default: `30` seconds (Kubernetes default))
    withPodGCGracePeriodSeconds(podGCGracePeriodSeconds): { controller+: { podGCGracePeriodSeconds: podGCGracePeriodSeconds } },
    // Optional labels to add to the controller pods
    withPodLabels(podLabels): { controller+: { podLabels: podLabels } },
    // Optional labels to add to the controller pods
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { controller+: { podLabels+: podLabels } },
    // SecurityContext to set on the controller pods
    withPodSecurityContext(podSecurityContext): { controller+: { podSecurityContext: podSecurityContext } },
    // SecurityContext to set on the controller pods
    //
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { controller+: { podSecurityContext+: podSecurityContext } },
    // Leverage a PriorityClass to ensure your pods survive resource shortages. ref: https://kubernetes.io/docs/concepts/configuration/pod-priority-preemption/
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { controller+: { priorityClassName: priorityClassName } },
    withRbac(rbac): { controller+: { rbac: rbac } },
    // **Note:** This function merges passed data with existing values
    withRbacMixin(rbac): { controller+: { rbac+: rbac } },
    // The number of controller pods to run
    //
    // Default: `1`
    withReplicas(replicas): { controller+: { replicas: replicas } },
    // Globally limits the rate at which pods are created. This is intended to mitigate flooding of the Kubernetes API server by workflows with a large amount of parallel nodes.
    withResourceRateLimit(resourceRateLimit): { controller+: { resourceRateLimit: resourceRateLimit } },
    // Globally limits the rate at which pods are created. This is intended to mitigate flooding of the Kubernetes API server by workflows with a large amount of parallel nodes.
    //
    // **Note:** This function merges passed data with existing values
    withResourceRateLimitMixin(resourceRateLimit): { controller+: { resourceRateLimit+: resourceRateLimit } },
    // Resource limits and requests for the controller
    withResources(resources): { controller+: { resources: resources } },
    // Resource limits and requests for the controller
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { controller+: { resources+: resources } },
    // Workflow retention by number of workflows
    withRetentionPolicy(retentionPolicy): { controller+: { retentionPolicy: retentionPolicy } },
    // Workflow retention by number of workflows
    //
    // **Note:** This function merges passed data with existing values
    withRetentionPolicyMixin(retentionPolicy): { controller+: { retentionPolicy+: retentionPolicy } },
    // The number of revisions to keep.
    //
    // Default: `10`
    withRevisionHistoryLimit(revisionHistoryLimit): { controller+: { revisionHistoryLimit: revisionHistoryLimit } },
    // the controller container's securityContext
    withSecurityContext(securityContext): { controller+: { securityContext: securityContext } },
    // the controller container's securityContext
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { controller+: { securityContext+: securityContext } },
    withServiceAccount(serviceAccount): { controller+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { controller+: { serviceAccount+: serviceAccount } },
    // Annotations to be applied to the controller Service
    withServiceAnnotations(serviceAnnotations): { controller+: { serviceAnnotations: serviceAnnotations } },
    // Annotations to be applied to the controller Service
    //
    // **Note:** This function merges passed data with existing values
    withServiceAnnotationsMixin(serviceAnnotations): { controller+: { serviceAnnotations+: serviceAnnotations } },
    // Optional labels to add to the controller Service
    withServiceLabels(serviceLabels): { controller+: { serviceLabels: serviceLabels } },
    // Optional labels to add to the controller Service
    //
    // **Note:** This function merges passed data with existing values
    withServiceLabelsMixin(serviceLabels): { controller+: { serviceLabels+: serviceLabels } },
    withServiceMonitor(serviceMonitor): { controller+: { serviceMonitor: serviceMonitor } },
    // **Note:** This function merges passed data with existing values
    withServiceMonitorMixin(serviceMonitor): { controller+: { serviceMonitor+: serviceMonitor } },
    // Service type of the controller Service
    //
    // Default: `"ClusterIP"`
    withServiceType(serviceType): { controller+: { serviceType: serviceType } },
    // enable Synchronization to use a database.  Postgres and MySQL (>= 5.7.8) are available. Ref: https://argo-workflows.readthedocs.io/en/latest/workflow-controller-configmap/#syncconfig
    withSynchronization(synchronization): { controller+: { synchronization: synchronization } },
    // enable Synchronization to use a database.  Postgres and MySQL (>= 5.7.8) are available. Ref: https://argo-workflows.readthedocs.io/en/latest/workflow-controller-configmap/#syncconfig
    //
    // **Note:** This function merges passed data with existing values
    withSynchronizationMixin(synchronization): { controller+: { synchronization+: synchronization } },
    withTelemetryConfig(telemetryConfig): { controller+: { telemetryConfig: telemetryConfig } },
    // **Note:** This function merges passed data with existing values
    withTelemetryConfigMixin(telemetryConfig): { controller+: { telemetryConfig+: telemetryConfig } },
    // [Tolerations] for use with node taints
    withTolerations(tolerations): { controller+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // [Tolerations] for use with node taints
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { controller+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Assign custom [TopologySpreadConstraints] rules to the workflow controller Ref: https://kubernetes.io/docs/concepts/workloads/pods/pod-topology-spread-constraints/ If labelSelector is left out, it will default to the labelSelector configuration of the deployment
    withTopologySpreadConstraints(topologySpreadConstraints): { controller+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Assign custom [TopologySpreadConstraints] rules to the workflow controller Ref: https://kubernetes.io/docs/concepts/workloads/pods/pod-topology-spread-constraints/ If labelSelector is left out, it will default to the labelSelector configuration of the deployment
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { controller+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Additional volume mounts to the controller main container
    withVolumeMounts(volumeMounts): { controller+: { volumeMounts: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
    // Additional volume mounts to the controller main container
    //
    // **Note:** This function appends passed data to existing values
    withVolumeMountsMixin(volumeMounts): { controller+: { volumeMounts+: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
    // Additional volumes to the controller pod
    withVolumes(volumes): { controller+: { volumes: if std.isArray(v=volumes) then volumes else [volumes] } },
    // Additional volumes to the controller pod
    //
    // **Note:** This function appends passed data to existing values
    withVolumesMixin(volumes): { controller+: { volumes+: if std.isArray(v=volumes) then volumes else [volumes] } },
    // Default values that will apply to all Workflows from this controller, unless overridden on the Workflow-level. Only valid for 2.7+ See more: https://argo-workflows.readthedocs.io/en/stable/default-workflow-specs/
    withWorkflowDefaults(workflowDefaults): { controller+: { workflowDefaults: workflowDefaults } },
    // Default values that will apply to all Workflows from this controller, unless overridden on the Workflow-level. Only valid for 2.7+ See more: https://argo-workflows.readthedocs.io/en/stable/default-workflow-specs/
    //
    // **Note:** This function merges passed data with existing values
    withWorkflowDefaultsMixin(workflowDefaults): { controller+: { workflowDefaults+: workflowDefaults } },
    withWorkflowEvents(workflowEvents): { controller+: { workflowEvents: workflowEvents } },
    // **Note:** This function merges passed data with existing values
    withWorkflowEventsMixin(workflowEvents): { controller+: { workflowEvents+: workflowEvents } },
    // Specify all namespaces where this workflow controller instance will manage workflows. This controls where the service account and RBAC resources will be created. Only valid when singleNamespace is false.
    withWorkflowNamespaces(workflowNamespaces): { controller+: { workflowNamespaces: if std.isArray(v=workflowNamespaces) then workflowNamespaces else [workflowNamespaces] } },
    // Specify all namespaces where this workflow controller instance will manage workflows. This controls where the service account and RBAC resources will be created. Only valid when singleNamespace is false.
    //
    // **Note:** This function appends passed data to existing values
    withWorkflowNamespacesMixin(workflowNamespaces): { controller+: { workflowNamespaces+: if std.isArray(v=workflowNamespaces) then workflowNamespaces else [workflowNamespaces] } },
    // Restricts the Workflows that the controller will process. Only valid for 2.9+
    withWorkflowRestrictions(workflowRestrictions): { controller+: { workflowRestrictions: workflowRestrictions } },
    // Restricts the Workflows that the controller will process. Only valid for 2.9+
    //
    // **Note:** This function merges passed data with existing values
    withWorkflowRestrictionsMixin(workflowRestrictions): { controller+: { workflowRestrictions+: workflowRestrictions } },
    // Number of workflow TTL workers
    withWorkflowTTLWorkers(workflowTTLWorkers): { controller+: { workflowTTLWorkers: workflowTTLWorkers } },
    // Number of workflow workers
    withWorkflowWorkers(workflowWorkers): { controller+: { workflowWorkers: workflowWorkers } },
    workflowEvents: {
      // Enable to emit events on workflow status changes. This can take up a lot of space in k8s (typically etcd), resulting in errors when trying to create new events: "Unable to create audit event: etcdserver: mvcc: database space exceeded"
      //
      // Default: `true`
      withEnabled(enabled): { controller+: { workflowEvents+: { enabled: enabled } } },
    },
  },
  crds: {
    upgradeJob: {
      // Image for the container that applies the full CRDs. It bundles the CRDs for its own tag, so keep it in step with the app version. Ref: https://argo-workflows.readthedocs.io/en/latest/crd-installer/
      image: {
        // Registry to use for the CRD installer
        //
        // Default: `"quay.io"`
        withRegistry(registry): { crds+: { upgradeJob+: { image+: { registry: registry } } } },
        // Repository to use for the CRD installer
        //
        // Default: `"argoproj/argo-workflows-crdinstaller"`
        withRepository(repository): { crds+: { upgradeJob+: { image+: { repository: repository } } } },
        // Image tag for the CRD installer. Defaults to `.Values.images.tag`.
        //
        // Default: `""`
        withTag(tag): { crds+: { upgradeJob+: { image+: { tag: tag } } } },
      },
      // Transforms each element using the function f.
      mapExtraEnv(f): { crds+: { upgradeJob+: { extraEnv: std.map(f, super.extraEnv) } } },
      // Transforms each element using the function f.
      mapImagePullSecrets(f): { crds+: { upgradeJob+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } } },
      // Transforms each element using the function f.
      mapTolerations(f): { crds+: { upgradeJob+: { tolerations: std.map(f, super.tolerations) } } },
      // Security context for the CRD install Job container
      securityContext: {
        capabilities: {
          // Transforms each element using the function f.
          mapDrop(f): { crds+: { upgradeJob+: { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } } },
          withDrop(drop): { crds+: { upgradeJob+: { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } } },
          // **Note:** This function appends passed data to existing values
          withDropMixin(drop): { crds+: { upgradeJob+: { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } } },
        },
        seccompProfile: {
          // Default: `"RuntimeDefault"`
          withType(type): { crds+: { upgradeJob+: { securityContext+: { seccompProfile+: { type: type } } } } },
        },
        // Default: `false`
        withAllowPrivilegeEscalation(allowPrivilegeEscalation): { crds+: { upgradeJob+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } } },
        withCapabilities(capabilities): { crds+: { upgradeJob+: { securityContext+: { capabilities: capabilities } } } },
        // **Note:** This function merges passed data with existing values
        withCapabilitiesMixin(capabilities): { crds+: { upgradeJob+: { securityContext+: { capabilities+: capabilities } } } },
        // Default: `true`
        withReadOnlyRootFilesystem(readOnlyRootFilesystem): { crds+: { upgradeJob+: { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } } },
        // Default: `8737`
        withRunAsGroup(runAsGroup): { crds+: { upgradeJob+: { securityContext+: { runAsGroup: runAsGroup } } } },
        // Default: `true`
        withRunAsNonRoot(runAsNonRoot): { crds+: { upgradeJob+: { securityContext+: { runAsNonRoot: runAsNonRoot } } } },
        // Default: `8737`
        withRunAsUser(runAsUser): { crds+: { upgradeJob+: { securityContext+: { runAsUser: runAsUser } } } },
        withSeccompProfile(seccompProfile): { crds+: { upgradeJob+: { securityContext+: { seccompProfile: seccompProfile } } } },
        // **Note:** This function merges passed data with existing values
        withSeccompProfileMixin(seccompProfile): { crds+: { upgradeJob+: { securityContext+: { seccompProfile+: seccompProfile } } } },
      },
      // Extra environment variables to provide to the CRD install Job container
      withExtraEnv(extraEnv): { crds+: { upgradeJob+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } } },
      // Extra environment variables to provide to the CRD install Job container
      //
      // **Note:** This function appends passed data to existing values
      withExtraEnvMixin(extraEnv): { crds+: { upgradeJob+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } } },
      // Image for the container that applies the full CRDs. It bundles the CRDs for its own tag, so keep it in step with the app version. Ref: https://argo-workflows.readthedocs.io/en/latest/crd-installer/
      withImage(image): { crds+: { upgradeJob+: { image: image } } },
      // Image for the container that applies the full CRDs. It bundles the CRDs for its own tag, so keep it in step with the app version. Ref: https://argo-workflows.readthedocs.io/en/latest/crd-installer/
      //
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { crds+: { upgradeJob+: { image+: image } } },
      // Image pull secrets for the CRD install Job (default: `.Values.images.pullSecrets`)
      withImagePullSecrets(imagePullSecrets): { crds+: { upgradeJob+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } } },
      // Image pull secrets for the CRD install Job (default: `.Values.images.pullSecrets`)
      //
      // **Note:** This function appends passed data to existing values
      withImagePullSecretsMixin(imagePullSecrets): { crds+: { upgradeJob+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } } },
      // Node selector for the CRD install Job
      withNodeSelector(nodeSelector): { crds+: { upgradeJob+: { nodeSelector: nodeSelector } } },
      // Node selector for the CRD install Job
      //
      // **Note:** This function merges passed data with existing values
      withNodeSelectorMixin(nodeSelector): { crds+: { upgradeJob+: { nodeSelector+: nodeSelector } } },
      // Optional labels to add to the CRD install Job pod
      withPodLabels(podLabels): { crds+: { upgradeJob+: { podLabels: podLabels } } },
      // Optional labels to add to the CRD install Job pod
      //
      // **Note:** This function merges passed data with existing values
      withPodLabelsMixin(podLabels): { crds+: { upgradeJob+: { podLabels+: podLabels } } },
      // Pod security context for the CRD install Job pod
      withPodSecurityContext(podSecurityContext): { crds+: { upgradeJob+: { podSecurityContext: podSecurityContext } } },
      // Pod security context for the CRD install Job pod
      //
      // **Note:** This function merges passed data with existing values
      withPodSecurityContextMixin(podSecurityContext): { crds+: { upgradeJob+: { podSecurityContext+: podSecurityContext } } },
      // Resources for the CRD install Job containers
      withResources(resources): { crds+: { upgradeJob+: { resources: resources } } },
      // Resources for the CRD install Job containers
      //
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { crds+: { upgradeJob+: { resources+: resources } } },
      // Security context for the CRD install Job container
      withSecurityContext(securityContext): { crds+: { upgradeJob+: { securityContext: securityContext } } },
      // Security context for the CRD install Job container
      //
      // **Note:** This function merges passed data with existing values
      withSecurityContextMixin(securityContext): { crds+: { upgradeJob+: { securityContext+: securityContext } } },
      // Tolerations for the CRD install Job
      withTolerations(tolerations): { crds+: { upgradeJob+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } } },
      // Tolerations for the CRD install Job
      //
      // **Note:** This function appends passed data to existing values
      withTolerationsMixin(tolerations): { crds+: { upgradeJob+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } } },
    },
    // Annotations to be added to all CRDs (only applies when crds.full=false)
    withAnnotations(annotations): { crds+: { annotations: annotations } },
    // Annotations to be added to all CRDs (only applies when crds.full=false)
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { crds+: { annotations+: annotations } },
    // Use full CRDs with complete OpenAPI schemas. When false, uses minified CRDs with x-kubernetes-preserve-unknown-fields. Full CRDs are very large and are installed via a pre-install/pre-upgrade hook Job that uses server-side apply.
    //
    // Default: `true`
    withFull(full): { crds+: { full: full } },
    // Install and upgrade CRDs
    //
    // Default: `true`
    withInstall(install): { crds+: { install: install } },
    // Keep CRDs on chart uninstall
    //
    // Default: `true`
    withKeep(keep): { crds+: { keep: keep } },
    withUpgradeJob(upgradeJob): { crds+: { upgradeJob: upgradeJob } },
    // **Note:** This function merges passed data with existing values
    withUpgradeJobMixin(upgradeJob): { crds+: { upgradeJob+: upgradeJob } },
  },
  emissary: {
    // Transforms each element using the function f.
    mapImages(f): { emissary+: { images: std.map(f, super.images) } },
    // The command/args for each image on workflow, needed when the command is not specified and the emissary executor is used. See more: https://argo-workflows.readthedocs.io/en/stable/workflow-executors/#emissary-emissary
    withImages(images): { emissary+: { images: if std.isArray(v=images) then images else [images] } },
    // The command/args for each image on workflow, needed when the command is not specified and the emissary executor is used. See more: https://argo-workflows.readthedocs.io/en/stable/workflow-executors/#emissary-emissary
    //
    // **Note:** This function appends passed data to existing values
    withImagesMixin(images): { emissary+: { images+: if std.isArray(v=images) then images else [images] } },
  },
  executor: {
    image: {
      // Use the `-nonroot` executor image variant. When enabled, the `-nonroot` suffix is appended to the resolved image tag.
      //
      // Default: `false`
      withNonroot(nonroot): { executor+: { image+: { nonroot: nonroot } } },
      // Image PullPolicy to use for the Workflow Executors. Defaults to `.Values.images.pullPolicy`.
      //
      // Default: `""`
      withPullPolicy(pullPolicy): { executor+: { image+: { pullPolicy: pullPolicy } } },
      // Registry to use for the Workflow Executors
      //
      // Default: `"quay.io"`
      withRegistry(registry): { executor+: { image+: { registry: registry } } },
      // Repository to use for the Workflow Executors
      //
      // Default: `"argoproj/argoexec"`
      withRepository(repository): { executor+: { image+: { repository: repository } } },
      // Image tag for the workflow executor. Defaults to `.Values.images.tag`.
      //
      // Default: `""`
      withTag(tag): { executor+: { image+: { tag: tag } } },
    },
    // Transforms each element using the function f.
    mapArgs(f): { executor+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapEnv(f): { executor+: { env: std.map(f, super.env) } },
    // Passes arguments to the executor processes
    withArgs(args): { executor+: { args: if std.isArray(v=args) then args else [args] } },
    // Passes arguments to the executor processes
    //
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { executor+: { args+: if std.isArray(v=args) then args else [args] } },
    // Adds environment variables for the executor.
    withEnv(env): { executor+: { env: if std.isArray(v=env) then env else [env] } },
    // Adds environment variables for the executor.
    //
    // **Note:** This function appends passed data to existing values
    withEnvMixin(env): { executor+: { env+: if std.isArray(v=env) then env else [env] } },
    withImage(image): { executor+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { executor+: { image+: image } },
    // Resource limits and requests for the Workflow Executors
    withResources(resources): { executor+: { resources: resources } },
    // Resource limits and requests for the Workflow Executors
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { executor+: { resources+: resources } },
    // sets security context for the executor container
    withSecurityContext(securityContext): { executor+: { securityContext: securityContext } },
    // sets security context for the executor container
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { executor+: { securityContext+: securityContext } },
  },
  images: {
    // Transforms each element using the function f.
    mapPullSecrets(f): { images+: { pullSecrets: std.map(f, super.pullSecrets) } },
    // imagePullPolicy to apply to all containers
    //
    // Default: `"Always"`
    withPullPolicy(pullPolicy): { images+: { pullPolicy: pullPolicy } },
    // Secrets with credentials to pull images from a private registry
    withPullSecrets(pullSecrets): { images+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } },
    // Secrets with credentials to pull images from a private registry
    //
    // **Note:** This function appends passed data to existing values
    withPullSecretsMixin(pullSecrets): { images+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } },
    // Common tag for Argo Workflows images. Defaults to `.Chart.AppVersion`.
    //
    // Default: `""`
    withTag(tag): { images+: { tag: tag } },
  },
  mainContainer: {
    // Transforms each element using the function f.
    mapEnv(f): { mainContainer+: { env: std.map(f, super.env) } },
    // Transforms each element using the function f.
    mapEnvFrom(f): { mainContainer+: { envFrom: std.map(f, super.envFrom) } },
    // Adds environment variables for the Workflow main container
    withEnv(env): { mainContainer+: { env: if std.isArray(v=env) then env else [env] } },
    // Adds reference environment variables for the Workflow main container
    withEnvFrom(envFrom): { mainContainer+: { envFrom: if std.isArray(v=envFrom) then envFrom else [envFrom] } },
    // Adds reference environment variables for the Workflow main container
    //
    // **Note:** This function appends passed data to existing values
    withEnvFromMixin(envFrom): { mainContainer+: { envFrom+: if std.isArray(v=envFrom) then envFrom else [envFrom] } },
    // Adds environment variables for the Workflow main container
    //
    // **Note:** This function appends passed data to existing values
    withEnvMixin(env): { mainContainer+: { env+: if std.isArray(v=env) then env else [env] } },
    // imagePullPolicy to apply to Workflow main container. Defaults to `.Values.images.pullPolicy`.
    //
    // Default: `""`
    withImagePullPolicy(imagePullPolicy): { mainContainer+: { imagePullPolicy: imagePullPolicy } },
    // Resource limits and requests for the Workflow main container
    withResources(resources): { mainContainer+: { resources: resources } },
    // Resource limits and requests for the Workflow main container
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { mainContainer+: { resources+: resources } },
    // sets security context for the Workflow main container
    withSecurityContext(securityContext): { mainContainer+: { securityContext: securityContext } },
    // sets security context for the Workflow main container
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { mainContainer+: { securityContext+: securityContext } },
  },
  // Transforms each element using the function f.
  mapExtraObjects(f): { extraObjects: std.map(f, super.extraObjects) },
  server: {
    autoscaling: {
      // Configures the scaling behavior of the target in both Up and Down directions. This is only available on HPA apiVersion `autoscaling/v2beta2` and newer
      withBehavior(behavior): { server+: { autoscaling+: { behavior: behavior } } },
      // Configures the scaling behavior of the target in both Up and Down directions. This is only available on HPA apiVersion `autoscaling/v2beta2` and newer
      //
      // **Note:** This function merges passed data with existing values
      withBehaviorMixin(behavior): { server+: { autoscaling+: { behavior+: behavior } } },
      // Enable Horizontal Pod Autoscaler ([HPA]) for the Argo Server
      //
      // Default: `false`
      withEnabled(enabled): { server+: { autoscaling+: { enabled: enabled } } },
      // Maximum number of replicas for the Argo Server [HPA]
      //
      // Default: `5`
      withMaxReplicas(maxReplicas): { server+: { autoscaling+: { maxReplicas: maxReplicas } } },
      // Minimum number of replicas for the Argo Server [HPA]
      //
      // Default: `1`
      withMinReplicas(minReplicas): { server+: { autoscaling+: { minReplicas: minReplicas } } },
      // Average CPU utilization percentage for the Argo Server [HPA]
      //
      // Default: `50`
      withTargetCPUUtilizationPercentage(targetCPUUtilizationPercentage): { server+: { autoscaling+: { targetCPUUtilizationPercentage: targetCPUUtilizationPercentage } } },
      // Average memory utilization percentage for the Argo Server [HPA]
      //
      // Default: `50`
      withTargetMemoryUtilizationPercentage(targetMemoryUtilizationPercentage): { server+: { autoscaling+: { targetMemoryUtilizationPercentage: targetMemoryUtilizationPercentage } } },
    },
    backendTLSPolicy: {
      // Transforms each element using the function f.
      mapTargetRefs(f): { server+: { backendTLSPolicy+: { targetRefs: std.map(f, super.targetRefs) } } },
      // Additional BackendTLSPolicy annotations
      withAnnotations(annotations): { server+: { backendTLSPolicy+: { annotations: annotations } } },
      // Additional BackendTLSPolicy annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { server+: { backendTLSPolicy+: { annotations+: annotations } } },
      // Enable BackendTLSPolicy resource for Argo Workflows server (Gateway API)
      //
      // Default: `false`
      withEnabled(enabled): { server+: { backendTLSPolicy+: { enabled: enabled } } },
      // Additional BackendTLSPolicy labels
      withLabels(labels): { server+: { backendTLSPolicy+: { labels: labels } } },
      // Additional BackendTLSPolicy labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { server+: { backendTLSPolicy+: { labels+: labels } } },
      // Target references for the BackendTLSPolicy (default: `[]` (See [values.yaml]))
      withTargetRefs(targetRefs): { server+: { backendTLSPolicy+: { targetRefs: if std.isArray(v=targetRefs) then targetRefs else [targetRefs] } } },
      // Target references for the BackendTLSPolicy (default: `[]` (See [values.yaml]))
      //
      // **Note:** This function appends passed data to existing values
      withTargetRefsMixin(targetRefs): { server+: { backendTLSPolicy+: { targetRefs+: if std.isArray(v=targetRefs) then targetRefs else [targetRefs] } } },
      // TLS validation configuration (default: `{}` (See [values.yaml]))
      withValidation(validation): { server+: { backendTLSPolicy+: { validation: validation } } },
      // TLS validation configuration (default: `{}` (See [values.yaml]))
      //
      // **Note:** This function merges passed data with existing values
      withValidationMixin(validation): { server+: { backendTLSPolicy+: { validation+: validation } } },
    },
    clusterWorkflowTemplates: {
      // Give the server permissions to edit ClusterWorkflowTemplates.
      //
      // Default: `true`
      withEnableEditing(enableEditing): { server+: { clusterWorkflowTemplates+: { enableEditing: enableEditing } } },
      // Create a ClusterRole and CRB for the server to access ClusterWorkflowTemplates.
      //
      // Default: `true`
      withEnabled(enabled): { server+: { clusterWorkflowTemplates+: { enabled: enabled } } },
    },
    gkEbackendConfig: {
      // Enable BackendConfig custom resource for Google Kubernetes Engine
      //
      // Default: `false`
      withEnabled(enabled): { server+: { GKEbackendConfig+: { enabled: enabled } } },
      // [BackendConfigSpec]
      withSpec(spec): { server+: { GKEbackendConfig+: { spec: spec } } },
      // [BackendConfigSpec]
      //
      // **Note:** This function merges passed data with existing values
      withSpecMixin(spec): { server+: { GKEbackendConfig+: { spec+: spec } } },
    },
    gkEfrontendConfig: {
      // Enable FrontConfig custom resource for Google Kubernetes Engine
      //
      // Default: `false`
      withEnabled(enabled): { server+: { GKEfrontendConfig+: { enabled: enabled } } },
      // [FrontendConfigSpec]
      withSpec(spec): { server+: { GKEfrontendConfig+: { spec: spec } } },
      // [FrontendConfigSpec]
      //
      // **Note:** This function merges passed data with existing values
      withSpecMixin(spec): { server+: { GKEfrontendConfig+: { spec+: spec } } },
    },
    gkEmanagedCertificate: {
      // Transforms each element using the function f.
      mapDomains(f): { server+: { GKEmanagedCertificate+: { domains: std.map(f, super.domains) } } },
      // Domains for the Google Managed Certificate
      withDomains(domains): { server+: { GKEmanagedCertificate+: { domains: if std.isArray(v=domains) then domains else [domains] } } },
      // Domains for the Google Managed Certificate
      //
      // **Note:** This function appends passed data to existing values
      withDomainsMixin(domains): { server+: { GKEmanagedCertificate+: { domains+: if std.isArray(v=domains) then domains else [domains] } } },
      // Enable ManagedCertificate custom resource for Google Kubernetes Engine.
      //
      // Default: `false`
      withEnabled(enabled): { server+: { GKEmanagedCertificate+: { enabled: enabled } } },
    },
    httproute: {
      // Transforms each element using the function f.
      mapHostnames(f): { server+: { httproute+: { hostnames: std.map(f, super.hostnames) } } },
      // Transforms each element using the function f.
      mapParentRefs(f): { server+: { httproute+: { parentRefs: std.map(f, super.parentRefs) } } },
      // Transforms each element using the function f.
      mapRules(f): { server+: { httproute+: { rules: std.map(f, super.rules) } } },
      // Helpers to construct a single item of `rules`.
      //
      // HTTPRoute rules configuration (default: `[]` (See [values.yaml]))
      rules: {
        // Transforms each element using the function f.
        mapMatches(f): { matches: std.map(f, super.matches) },
        // Helpers to construct a single item of `matches`.
        matches: {
          path: {
            // Default: `"PathPrefix"`
            withType(type): { path+: { type: type } },
            // Default: `"/"`
            withValue(value): { path+: { value: value } },
          },
          withPath(path): { path: path },
          // **Note:** This function merges passed data with existing values
          withPathMixin(path): { path+: path },
        },
        withMatches(matches): { matches: if std.isArray(v=matches) then matches else [matches] },
        // **Note:** This function appends passed data to existing values
        withMatchesMixin(matches): { matches+: if std.isArray(v=matches) then matches else [matches] },
      },
      // Additional HTTPRoute annotations
      withAnnotations(annotations): { server+: { httproute+: { annotations: annotations } } },
      // Additional HTTPRoute annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { server+: { httproute+: { annotations+: annotations } } },
      // Enable HTTPRoute resource for Argo Workflows server (Gateway API)
      //
      // Default: `false`
      withEnabled(enabled): { server+: { httproute+: { enabled: enabled } } },
      // List of hostnames for the HTTPRoute (default: `[]` (See [values.yaml]))
      withHostnames(hostnames): { server+: { httproute+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      // List of hostnames for the HTTPRoute (default: `[]` (See [values.yaml]))
      //
      // **Note:** This function appends passed data to existing values
      withHostnamesMixin(hostnames): { server+: { httproute+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      // Additional HTTPRoute labels
      withLabels(labels): { server+: { httproute+: { labels: labels } } },
      // Additional HTTPRoute labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { server+: { httproute+: { labels+: labels } } },
      // Gateway API parentRefs for the HTTPRoute Must reference an existing Gateway (default: `[]` (See [values.yaml]))
      withParentRefs(parentRefs): { server+: { httproute+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
      // Gateway API parentRefs for the HTTPRoute Must reference an existing Gateway (default: `[]` (See [values.yaml]))
      //
      // **Note:** This function appends passed data to existing values
      withParentRefsMixin(parentRefs): { server+: { httproute+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
      // HTTPRoute rules configuration (default: `[]` (See [values.yaml]))
      withRules(rules): { server+: { httproute+: { rules: if std.isArray(v=rules) then rules else [rules] } } },
      // HTTPRoute rules configuration (default: `[]` (See [values.yaml]))
      //
      // **Note:** This function appends passed data to existing values
      withRulesMixin(rules): { server+: { httproute+: { rules+: if std.isArray(v=rules) then rules else [rules] } } },
    },
    image: {
      // Registry to use for the server
      //
      // Default: `"quay.io"`
      withRegistry(registry): { server+: { image+: { registry: registry } } },
      // Repository to use for the server
      //
      // Default: `"argoproj/argocli"`
      withRepository(repository): { server+: { image+: { repository: repository } } },
      // Image tag for the Argo Workflows server. Defaults to `.Values.images.tag`.
      //
      // Default: `""`
      withTag(tag): { server+: { image+: { tag: tag } } },
    },
    ingress: {
      // Transforms each element using the function f.
      mapExtraPaths(f): { server+: { ingress+: { extraPaths: std.map(f, super.extraPaths) } } },
      // Transforms each element using the function f.
      mapHosts(f): { server+: { ingress+: { hosts: std.map(f, super.hosts) } } },
      // Transforms each element using the function f.
      mapPaths(f): { server+: { ingress+: { paths: std.map(f, super.paths) } } },
      // Transforms each element using the function f.
      mapTls(f): { server+: { ingress+: { tls: std.map(f, super.tls) } } },
      // Additional ingress annotations
      withAnnotations(annotations): { server+: { ingress+: { annotations: annotations } } },
      // Additional ingress annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { server+: { ingress+: { annotations+: annotations } } },
      // Enable an ingress resource
      //
      // Default: `false`
      withEnabled(enabled): { server+: { ingress+: { enabled: enabled } } },
      // Additional ingress paths
      withExtraPaths(extraPaths): { server+: { ingress+: { extraPaths: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } },
      // Additional ingress paths
      //
      // **Note:** This function appends passed data to existing values
      withExtraPathsMixin(extraPaths): { server+: { ingress+: { extraPaths+: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } },
      // List of ingress hosts Hostnames must be provided if Ingress is enabled. Secrets must be manually created in the namespace
      withHosts(hosts): { server+: { ingress+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } } },
      // List of ingress hosts Hostnames must be provided if Ingress is enabled. Secrets must be manually created in the namespace
      //
      // **Note:** This function appends passed data to existing values
      withHostsMixin(hosts): { server+: { ingress+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } } },
      // Defines which ingress controller will implement the resource
      //
      // Default: `""`
      withIngressClassName(ingressClassName): { server+: { ingress+: { ingressClassName: ingressClassName } } },
      // Additional ingress labels
      withLabels(labels): { server+: { ingress+: { labels: labels } } },
      // Additional ingress labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { server+: { ingress+: { labels+: labels } } },
      // Ingress path type. One of `Exact`, `Prefix` or `ImplementationSpecific`
      //
      // Default: `"Prefix"`
      withPathType(pathType): { server+: { ingress+: { pathType: pathType } } },
      // List of ingress paths
      withPaths(paths): { server+: { ingress+: { paths: if std.isArray(v=paths) then paths else [paths] } } },
      // List of ingress paths
      //
      // **Note:** This function appends passed data to existing values
      withPathsMixin(paths): { server+: { ingress+: { paths+: if std.isArray(v=paths) then paths else [paths] } } },
      // Ingress TLS configuration
      withTls(tls): { server+: { ingress+: { tls: if std.isArray(v=tls) then tls else [tls] } } },
      // Ingress TLS configuration
      //
      // **Note:** This function appends passed data to existing values
      withTlsMixin(tls): { server+: { ingress+: { tls+: if std.isArray(v=tls) then tls else [tls] } } },
    },
    livenessProbe: {
      httpGet: {
        // Http path to use for the liveness probe
        //
        // Default: `"/"`
        withPath(path): { server+: { livenessProbe+: { httpGet+: { path: path } } } },
        // Http port to use for the liveness probe
        //
        // Default: `2746`
        withPort(port): { server+: { livenessProbe+: { httpGet+: { port: port } } } },
      },
      // Enable Kubernetes liveness probe for server
      //
      // Default: `false`
      withEnabled(enabled): { server+: { livenessProbe+: { enabled: enabled } } },
      // Minimum consecutive failures for the [probe] to be considered failed after having succeeded
      //
      // Default: `3`
      withFailureThreshold(failureThreshold): { server+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      withHttpGet(httpGet): { server+: { livenessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { server+: { livenessProbe+: { httpGet+: httpGet } } },
      // Number of seconds after the container has started before [probe] is initiated
      //
      // Default: `10`
      withInitialDelaySeconds(initialDelaySeconds): { server+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // How often (in seconds) to perform the [probe]
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { server+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Minimum consecutive successes for the [probe] to be considered successful after having failed
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { server+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Number of seconds after which the [probe] times out
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { server+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    logging: {
      // Set the logging format (one of: `text`, `json`)
      //
      // Default: `"text"`
      withFormat(format): { server+: { logging+: { format: format } } },
      // Set the glog logging level
      //
      // Default: `"0"`
      withGloballevel(globallevel): { server+: { logging+: { globallevel: globallevel } } },
      // Set the logging level (one of: `debug`, `info`, `warn`, `error`)
      //
      // Default: `"info"`
      withLevel(level): { server+: { logging+: { level: level } } },
    },
    // Transforms each element using the function f.
    mapAuthModes(f): { server+: { authModes: std.map(f, super.authModes) } },
    // Transforms each element using the function f.
    mapEnvFrom(f): { server+: { envFrom: std.map(f, super.envFrom) } },
    // Transforms each element using the function f.
    mapExtraArgs(f): { server+: { extraArgs: std.map(f, super.extraArgs) } },
    // Transforms each element using the function f.
    mapExtraContainers(f): { server+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapExtraEnv(f): { server+: { extraEnv: std.map(f, super.extraEnv) } },
    // Transforms each element using the function f.
    mapExtraInitContainers(f): { server+: { extraInitContainers: std.map(f, super.extraInitContainers) } },
    // Transforms each element using the function f.
    mapHostAliases(f): { server+: { hostAliases: std.map(f, super.hostAliases) } },
    // Transforms each element using the function f.
    mapLoadBalancerSourceRanges(f): { server+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } },
    // Transforms each element using the function f.
    mapTolerations(f): { server+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { server+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    // Transforms each element using the function f.
    mapVolumeMounts(f): { server+: { volumeMounts: std.map(f, super.volumeMounts) } },
    // Transforms each element using the function f.
    mapVolumes(f): { server+: { volumes: std.map(f, super.volumes) } },
    // [Node selector]
    nodeSelector: {
      // Default: `"linux"`
      withKubernetesIoOs(kubernetesIoOs): { server+: { nodeSelector+: { 'kubernetes.io/os': kubernetesIoOs } } },
    },
    pdb: {
      // Configure [Pod Disruption Budget] for the server pods
      //
      // Default: `false`
      withEnabled(enabled): { server+: { pdb+: { enabled: enabled } } },
      // Policy for evicting unhealthy (not ready) pods, either `IfHealthyBudget` or `AlwaysAllow`. Defaults to `IfHealthyBudget` if not set
      //
      // Default: `""`
      withUnhealthyPodEvictionPolicy(unhealthyPodEvictionPolicy): { server+: { pdb+: { unhealthyPodEvictionPolicy: unhealthyPodEvictionPolicy } } },
    },
    rbac: {
      // Adds Role and RoleBinding for the server.
      //
      // Default: `true`
      withCreate(create): { server+: { rbac+: { create: create } } },
    },
    // Servers container-level security context
    securityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { server+: { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { server+: { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { server+: { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { server+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { server+: { securityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { server+: { securityContext+: { capabilities+: capabilities } } },
      // Default: `false`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { server+: { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { server+: { securityContext+: { runAsNonRoot: runAsNonRoot } } },
    },
    serviceAccount: {
      // Annotations applied to created service account
      withAnnotations(annotations): { server+: { serviceAccount+: { annotations: annotations } } },
      // Annotations applied to created service account
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { server+: { serviceAccount+: { annotations+: annotations } } },
      // Create a service account for the server
      //
      // Default: `true`
      withCreate(create): { server+: { serviceAccount+: { create: create } } },
      // Labels applied to created service account
      withLabels(labels): { server+: { serviceAccount+: { labels: labels } } },
      // Labels applied to created service account
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { server+: { serviceAccount+: { labels+: labels } } },
      // Service account name
      //
      // Default: `""`
      withName(name): { server+: { serviceAccount+: { name: name } } },
    },
    sso: {
      clientId: {
        // Key of secret to retrieve the app OIDC client ID
        //
        // Default: `"client-id"`
        withKey(key): { server+: { sso+: { clientId+: { key: key } } } },
        // Name of secret to retrieve the app OIDC client ID
        //
        // Default: `"argo-server-sso"`
        withName(name): { server+: { sso+: { clientId+: { name: name } } } },
      },
      clientSecret: {
        // Key of a secret to retrieve the app OIDC client secret
        //
        // Default: `"client-secret"`
        withKey(key): { server+: { sso+: { clientSecret+: { key: key } } } },
        // Name of a secret to retrieve the app OIDC client secret
        //
        // Default: `"argo-server-sso"`
        withName(name): { server+: { sso+: { clientSecret+: { name: name } } } },
      },
      // Transforms each element using the function f.
      mapFilterGroupsRegex(f): { server+: { sso+: { filterGroupsRegex: std.map(f, super.filterGroupsRegex) } } },
      // Transforms each element using the function f.
      mapScopes(f): { server+: { sso+: { scopes: std.map(f, super.scopes) } } },
      rbac: {
        // Transforms each element using the function f.
        mapSecretWhitelist(f): { server+: { sso+: { rbac+: { secretWhitelist: std.map(f, super.secretWhitelist) } } } },
        // Adds ServiceAccount Policy to server (Cluster)Role.
        //
        // Default: `true`
        withEnabled(enabled): { server+: { sso+: { rbac+: { enabled: enabled } } } },
        // Whitelist to allow server to fetch Secrets When present, restricts secrets the server can read to a given list. You can use it to restrict the server to only be able to access the service account token secrets that are associated with service accounts used for authorization.
        withSecretWhitelist(secretWhitelist): { server+: { sso+: { rbac+: { secretWhitelist: if std.isArray(v=secretWhitelist) then secretWhitelist else [secretWhitelist] } } } },
        // Whitelist to allow server to fetch Secrets When present, restricts secrets the server can read to a given list. You can use it to restrict the server to only be able to access the service account token secrets that are associated with service accounts used for authorization.
        //
        // **Note:** This function appends passed data to existing values
        withSecretWhitelistMixin(secretWhitelist): { server+: { sso+: { rbac+: { secretWhitelist+: if std.isArray(v=secretWhitelist) then secretWhitelist else [secretWhitelist] } } } },
      },
      withClientId(clientId): { server+: { sso+: { clientId: clientId } } },
      // **Note:** This function merges passed data with existing values
      withClientIdMixin(clientId): { server+: { sso+: { clientId+: clientId } } },
      withClientSecret(clientSecret): { server+: { sso+: { clientSecret: clientSecret } } },
      // **Note:** This function merges passed data with existing values
      withClientSecretMixin(clientSecret): { server+: { sso+: { clientSecret+: clientSecret } } },
      // Override claim name for OIDC groups
      //
      // Default: `""`
      withCustomGroupClaimName(customGroupClaimName): { server+: { sso+: { customGroupClaimName: customGroupClaimName } } },
      // Create SSO configuration. If you set `true` , please also set `.Values.server.authModes` as `sso`.
      //
      // Default: `false`
      withEnabled(enabled): { server+: { sso+: { enabled: enabled } } },
      // Filter the groups returned by the OIDC provider A logical "OR" is used between each regex in the list
      withFilterGroupsRegex(filterGroupsRegex): { server+: { sso+: { filterGroupsRegex: if std.isArray(v=filterGroupsRegex) then filterGroupsRegex else [filterGroupsRegex] } } },
      // Filter the groups returned by the OIDC provider A logical "OR" is used between each regex in the list
      //
      // **Note:** This function appends passed data to existing values
      withFilterGroupsRegexMixin(filterGroupsRegex): { server+: { sso+: { filterGroupsRegex+: if std.isArray(v=filterGroupsRegex) then filterGroupsRegex else [filterGroupsRegex] } } },
      // Skip TLS verification for the HTTP client
      //
      // Default: `false`
      withInsecureSkipVerify(insecureSkipVerify): { server+: { sso+: { insecureSkipVerify: insecureSkipVerify } } },
      // The root URL of the OIDC identity provider
      //
      // Default: `"https://accounts.google.com"`
      withIssuer(issuer): { server+: { sso+: { issuer: issuer } } },
      // Alternate root URLs that can be included for some OIDC providers
      //
      // Default: `""`
      withIssuerAlias(issuerAlias): { server+: { sso+: { issuerAlias: issuerAlias } } },
      withRbac(rbac): { server+: { sso+: { rbac: rbac } } },
      // **Note:** This function merges passed data with existing values
      withRbacMixin(rbac): { server+: { sso+: { rbac+: rbac } } },
      // The OIDC redirect URL. Should be in the form <argo-root-url>/oauth2/callback.
      //
      // Default: `""`
      withRedirectUrl(redirectUrl): { server+: { sso+: { redirectUrl: redirectUrl } } },
      // Custom PEM encoded CA certificate file contents used to validate the OIDC provider's certificate
      //
      // Default: `""`
      withRootCA(rootCA): { server+: { sso+: { rootCA: rootCA } } },
      // Scopes requested from the SSO ID provider The 'groups' scope requests group membership information, which is usually used for authorization decisions.
      withScopes(scopes): { server+: { sso+: { scopes: if std.isArray(v=scopes) then scopes else [scopes] } } },
      // Scopes requested from the SSO ID provider The 'groups' scope requests group membership information, which is usually used for authorization decisions.
      //
      // **Note:** This function appends passed data to existing values
      withScopesMixin(scopes): { server+: { sso+: { scopes+: if std.isArray(v=scopes) then scopes else [scopes] } } },
      // Define how long your login is valid for (in hours) If omitted, defaults to 10h.
      //
      // Default: `""`
      withSessionExpiry(sessionExpiry): { server+: { sso+: { sessionExpiry: sessionExpiry } } },
      // Specify the user info endpoint that contains the groups claim Configure this if your OIDC provider provides groups information only using the user-info endpoint (e.g. Okta)
      //
      // Default: `""`
      withUserInfoPath(userInfoPath): { server+: { sso+: { userInfoPath: userInfoPath } } },
    },
    // Volume to be mounted in Pods for temporary files.
    tmpVolume: {
      withEmptyDir(emptyDir): { server+: { tmpVolume+: { emptyDir: emptyDir } } },
      // **Note:** This function merges passed data with existing values
      withEmptyDirMixin(emptyDir): { server+: { tmpVolume+: { emptyDir+: emptyDir } } },
    },
    // Assign custom [affinity] rules
    withAffinity(affinity): { server+: { affinity: affinity } },
    // Assign custom [affinity] rules
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { server+: { affinity+: affinity } },
    // Deprecated; use server.authModes instead.
    //
    // Default: `""`
    withAuthMode(authMode): { server+: { authMode: authMode } },
    // A list of supported authentication modes. Available values are `server`, `client`, or `sso`. If you provide sso, please configure `.Values.server.sso` as well. Ref: https://argo-workflows.readthedocs.io/en/stable/argo-server-auth-mode/
    withAuthModes(authModes): { server+: { authModes: if std.isArray(v=authModes) then authModes else [authModes] } },
    // A list of supported authentication modes. Available values are `server`, `client`, or `sso`. If you provide sso, please configure `.Values.server.sso` as well. Ref: https://argo-workflows.readthedocs.io/en/stable/argo-server-auth-mode/
    //
    // **Note:** This function appends passed data to existing values
    withAuthModesMixin(authModes): { server+: { authModes+: if std.isArray(v=authModes) then authModes else [authModes] } },
    withAutoscaling(autoscaling): { server+: { autoscaling: autoscaling } },
    // **Note:** This function merges passed data with existing values
    withAutoscalingMixin(autoscaling): { server+: { autoscaling+: autoscaling } },
    withBackendTLSPolicy(backendTLSPolicy): { server+: { backendTLSPolicy: backendTLSPolicy } },
    // **Note:** This function merges passed data with existing values
    withBackendTLSPolicyMixin(backendTLSPolicy): { server+: { backendTLSPolicy+: backendTLSPolicy } },
    // Value for base href in index.html. Used if the server is running behind reverse proxy under subpath different from /. only updates base url of resources on client side, it's expected that a proxy server rewrites the request URL and gets rid of this prefix https://github.com/argoproj/argo-workflows/issues/716#issuecomment-433213190
    //
    // Default: `"/"`
    withBaseHref(baseHref): { server+: { baseHref: baseHref } },
    withClusterWorkflowTemplates(clusterWorkflowTemplates): { server+: { clusterWorkflowTemplates: clusterWorkflowTemplates } },
    // **Note:** This function merges passed data with existing values
    withClusterWorkflowTemplatesMixin(clusterWorkflowTemplates): { server+: { clusterWorkflowTemplates+: clusterWorkflowTemplates } },
    // optional map of annotations to be applied to the ui Deployment
    withDeploymentAnnotations(deploymentAnnotations): { server+: { deploymentAnnotations: deploymentAnnotations } },
    // optional map of annotations to be applied to the ui Deployment
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentAnnotationsMixin(deploymentAnnotations): { server+: { deploymentAnnotations+: deploymentAnnotations } },
    // [DNS configuration](https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-dns-config) for server pods
    withDnsConfig(dnsConfig): { server+: { dnsConfig: dnsConfig } },
    // [DNS configuration](https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-dns-config) for server pods
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { server+: { dnsConfig+: dnsConfig } },
    // Alternative DNS policy for server pods
    //
    // Default: `""`
    withDnsPolicy(dnsPolicy): { server+: { dnsPolicy: dnsPolicy } },
    // Deploy the Argo Server
    //
    // Default: `true`
    withEnabled(enabled): { server+: { enabled: enabled } },
    // envFrom to pass to the argo-server container
    withEnvFrom(envFrom): { server+: { envFrom: if std.isArray(v=envFrom) then envFrom else [envFrom] } },
    // envFrom to pass to the argo-server container
    //
    // **Note:** This function appends passed data to existing values
    withEnvFromMixin(envFrom): { server+: { envFrom+: if std.isArray(v=envFrom) then envFrom else [envFrom] } },
    // Extra arguments to provide to the Argo server binary. Ref: https://argo-workflows.readthedocs.io/en/stable/argo-server/#options
    withExtraArgs(extraArgs): { server+: { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // Extra arguments to provide to the Argo server binary. Ref: https://argo-workflows.readthedocs.io/en/stable/argo-server/#options
    //
    // **Note:** This function appends passed data to existing values
    withExtraArgsMixin(extraArgs): { server+: { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // Extra containers to be added to the server deployment
    withExtraContainers(extraContainers): { server+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Extra containers to be added to the server deployment
    //
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { server+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Extra environment variables to provide to the argo-server container
    withExtraEnv(extraEnv): { server+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // Extra environment variables to provide to the argo-server container
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvMixin(extraEnv): { server+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // Enables init containers to be added to the server deployment
    withExtraInitContainers(extraInitContainers): { server+: { extraInitContainers: if std.isArray(v=extraInitContainers) then extraInitContainers else [extraInitContainers] } },
    // Enables init containers to be added to the server deployment
    //
    // **Note:** This function appends passed data to existing values
    withExtraInitContainersMixin(extraInitContainers): { server+: { extraInitContainers+: if std.isArray(v=extraInitContainers) then extraInitContainers else [extraInitContainers] } },
    withGKEbackendConfig(gkEbackendConfig): { server+: { GKEbackendConfig: gkEbackendConfig } },
    // **Note:** This function merges passed data with existing values
    withGKEbackendConfigMixin(gkEbackendConfig): { server+: { GKEbackendConfig+: gkEbackendConfig } },
    withGKEfrontendConfig(gkEfrontendConfig): { server+: { GKEfrontendConfig: gkEfrontendConfig } },
    // **Note:** This function merges passed data with existing values
    withGKEfrontendConfigMixin(gkEfrontendConfig): { server+: { GKEfrontendConfig+: gkEfrontendConfig } },
    withGKEmanagedCertificate(gkEmanagedCertificate): { server+: { GKEmanagedCertificate: gkEmanagedCertificate } },
    // **Note:** This function merges passed data with existing values
    withGKEmanagedCertificateMixin(gkEmanagedCertificate): { server+: { GKEmanagedCertificate+: gkEmanagedCertificate } },
    // Mapping between IP and hostnames that will be injected as entries in the pod's hosts files
    withHostAliases(hostAliases): { server+: { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Mapping between IP and hostnames that will be injected as entries in the pod's hosts files
    //
    // **Note:** This function appends passed data to existing values
    withHostAliasesMixin(hostAliases): { server+: { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    withHttproute(httproute): { server+: { httproute: httproute } },
    // **Note:** This function merges passed data with existing values
    withHttprouteMixin(httproute): { server+: { httproute+: httproute } },
    withImage(image): { server+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { server+: { image+: image } },
    withIngress(ingress): { server+: { ingress: ingress } },
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { server+: { ingress+: ingress } },
    // Specify postStart and preStop lifecycle hooks for server container
    withLifecycle(lifecycle): { server+: { lifecycle: lifecycle } },
    // Specify postStart and preStop lifecycle hooks for server container
    //
    // **Note:** This function merges passed data with existing values
    withLifecycleMixin(lifecycle): { server+: { lifecycle+: lifecycle } },
    withLivenessProbe(livenessProbe): { server+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { server+: { livenessProbe+: livenessProbe } },
    // The class of the load balancer implementation
    //
    // Default: `""`
    withLoadBalancerClass(loadBalancerClass): { server+: { loadBalancerClass: loadBalancerClass } },
    // Static IP address to assign to loadBalancer service type `LoadBalancer`
    //
    // Default: `""`
    withLoadBalancerIP(loadBalancerIP): { server+: { loadBalancerIP: loadBalancerIP } },
    // Source ranges to allow access to service from. Only applies to service type `LoadBalancer`
    withLoadBalancerSourceRanges(loadBalancerSourceRanges): { server+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    // Source ranges to allow access to service from. Only applies to service type `LoadBalancer`
    //
    // **Note:** This function appends passed data to existing values
    withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { server+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    withLogging(logging): { server+: { logging: logging } },
    // **Note:** This function merges passed data with existing values
    withLoggingMixin(logging): { server+: { logging+: logging } },
    // Server name string
    //
    // Default: `"server"`
    withName(name): { server+: { name: name } },
    // [Node selector]
    withNodeSelector(nodeSelector): { server+: { nodeSelector: nodeSelector } },
    // [Node selector]
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { server+: { nodeSelector+: nodeSelector } },
    withPdb(pdb): { server+: { pdb: pdb } },
    // **Note:** This function merges passed data with existing values
    withPdbMixin(pdb): { server+: { pdb+: pdb } },
    // optional map of annotations to be applied to the ui Pods
    withPodAnnotations(podAnnotations): { server+: { podAnnotations: podAnnotations } },
    // optional map of annotations to be applied to the ui Pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { server+: { podAnnotations+: podAnnotations } },
    // Optional labels to add to the UI pods
    withPodLabels(podLabels): { server+: { podLabels: podLabels } },
    // Optional labels to add to the UI pods
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { server+: { podLabels+: podLabels } },
    // SecurityContext to set on the server pods
    withPodSecurityContext(podSecurityContext): { server+: { podSecurityContext: podSecurityContext } },
    // SecurityContext to set on the server pods
    //
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { server+: { podSecurityContext+: podSecurityContext } },
    // Leverage a PriorityClass to ensure your pods survive resource shortages ref: https://kubernetes.io/docs/concepts/configuration/pod-priority-preemption/
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { server+: { priorityClassName: priorityClassName } },
    withRbac(rbac): { server+: { rbac: rbac } },
    // **Note:** This function merges passed data with existing values
    withRbacMixin(rbac): { server+: { rbac+: rbac } },
    // The number of server pods to run
    //
    // Default: `1`
    withReplicas(replicas): { server+: { replicas: replicas } },
    // Resource limits and requests for the server
    withResources(resources): { server+: { resources: resources } },
    // Resource limits and requests for the server
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { server+: { resources+: resources } },
    // The number of revisions to keep.
    //
    // Default: `10`
    withRevisionHistoryLimit(revisionHistoryLimit): { server+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Run the argo server in "secure" mode. Configure this value instead of `--secure` in extraArgs. See the following documentation for more details on secure mode: https://argo-workflows.readthedocs.io/en/stable/tls/
    //
    // Default: `false`
    withSecure(secure): { server+: { secure: secure } },
    // Servers container-level security context
    withSecurityContext(securityContext): { server+: { securityContext: securityContext } },
    // Servers container-level security context
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { server+: { securityContext+: securityContext } },
    withServiceAccount(serviceAccount): { server+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { server+: { serviceAccount+: serviceAccount } },
    // Annotations to be applied to the UI Service
    withServiceAnnotations(serviceAnnotations): { server+: { serviceAnnotations: serviceAnnotations } },
    // Annotations to be applied to the UI Service
    //
    // **Note:** This function merges passed data with existing values
    withServiceAnnotationsMixin(serviceAnnotations): { server+: { serviceAnnotations+: serviceAnnotations } },
    // Optional labels to add to the UI Service
    withServiceLabels(serviceLabels): { server+: { serviceLabels: serviceLabels } },
    // Optional labels to add to the UI Service
    //
    // **Note:** This function merges passed data with existing values
    withServiceLabelsMixin(serviceLabels): { server+: { serviceLabels+: serviceLabels } },
    // Service node port
    withServiceNodePort(serviceNodePort): { server+: { serviceNodePort: serviceNodePort } },
    // Service port for server
    //
    // Default: `2746`
    withServicePort(servicePort): { server+: { servicePort: servicePort } },
    // Service port name
    //
    // Default: `""`
    withServicePortName(servicePortName): { server+: { servicePortName: servicePortName } },
    // Service target port for server
    //
    // Default: `2746`
    withServiceTargetPort(serviceTargetPort): { server+: { serviceTargetPort: serviceTargetPort } },
    // Service type for server pods
    //
    // Default: `"ClusterIP"`
    withServiceType(serviceType): { server+: { serviceType: serviceType } },
    withSso(sso): { server+: { sso: sso } },
    // **Note:** This function merges passed data with existing values
    withSsoMixin(sso): { server+: { sso+: sso } },
    // terminationGracePeriodSeconds for container lifecycle hook
    //
    // Default: `30`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { server+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    // Volume to be mounted in Pods for temporary files.
    withTmpVolume(tmpVolume): { server+: { tmpVolume: tmpVolume } },
    // Volume to be mounted in Pods for temporary files.
    //
    // **Note:** This function merges passed data with existing values
    withTmpVolumeMixin(tmpVolume): { server+: { tmpVolume+: tmpVolume } },
    // [Tolerations] for use with node taints
    withTolerations(tolerations): { server+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // [Tolerations] for use with node taints
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { server+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Assign custom [TopologySpreadConstraints] rules to the argo server Ref: https://kubernetes.io/docs/concepts/workloads/pods/pod-topology-spread-constraints/ If labelSelector is left out, it will default to the labelSelector configuration of the deployment
    withTopologySpreadConstraints(topologySpreadConstraints): { server+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Assign custom [TopologySpreadConstraints] rules to the argo server Ref: https://kubernetes.io/docs/concepts/workloads/pods/pod-topology-spread-constraints/ If labelSelector is left out, it will default to the labelSelector configuration of the deployment
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { server+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Additional volume mounts to the server main container.
    withVolumeMounts(volumeMounts): { server+: { volumeMounts: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
    // Additional volume mounts to the server main container.
    //
    // **Note:** This function appends passed data to existing values
    withVolumeMountsMixin(volumeMounts): { server+: { volumeMounts+: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
    // Additional volumes to the server pod.
    withVolumes(volumes): { server+: { volumes: if std.isArray(v=volumes) then volumes else [volumes] } },
    // Additional volumes to the server pod.
    //
    // **Note:** This function appends passed data to existing values
    withVolumesMixin(volumes): { server+: { volumes+: if std.isArray(v=volumes) then volumes else [volumes] } },
  },
  withApiVersionOverrides(apiVersionOverrides): { apiVersionOverrides: apiVersionOverrides },
  // **Note:** This function merges passed data with existing values
  withApiVersionOverridesMixin(apiVersionOverrides): { apiVersionOverrides+: apiVersionOverrides },
  withArtifactRepository(artifactRepository): { artifactRepository: artifactRepository },
  // **Note:** This function merges passed data with existing values
  withArtifactRepositoryMixin(artifactRepository): { artifactRepository+: artifactRepository },
  // The section of [artifact repository ref](https://argo-workflows.readthedocs.io/en/stable/artifact-repository-ref/). Each map key is the name of configmap (default: `{}` (See [values.yaml]))
  withArtifactRepositoryRef(artifactRepositoryRef): { artifactRepositoryRef: artifactRepositoryRef },
  // The section of [artifact repository ref](https://argo-workflows.readthedocs.io/en/stable/artifact-repository-ref/). Each map key is the name of configmap (default: `{}` (See [values.yaml]))
  //
  // **Note:** This function merges passed data with existing values
  withArtifactRepositoryRefMixin(artifactRepositoryRef): { artifactRepositoryRef+: artifactRepositoryRef },
  // Labels to set on all resources
  withCommonLabels(commonLabels): { commonLabels: commonLabels },
  // Labels to set on all resources
  //
  // **Note:** This function merges passed data with existing values
  withCommonLabelsMixin(commonLabels): { commonLabels+: commonLabels },
  withController(controller): { controller: controller },
  // **Note:** This function merges passed data with existing values
  withControllerMixin(controller): { controller+: controller },
  withCrds(crds): { crds: crds },
  // **Note:** This function merges passed data with existing values
  withCrdsMixin(crds): { crds+: crds },
  // Create ClusterRoles that extend existing ClusterRoles to interact with Argo Workflows CRDs. Ref: https://kubernetes.io/docs/reference/access-authn-authz/rbac/#aggregated-clusterroles
  //
  // Default: `true`
  withCreateAggregateRoles(createAggregateRoles): { createAggregateRoles: createAggregateRoles },
  // The section of custom artifact repository. Utilize a custom artifact repository that is not one of the current base ones (s3, gcs, azure)
  withCustomArtifactRepository(customArtifactRepository): { customArtifactRepository: customArtifactRepository },
  // The section of custom artifact repository. Utilize a custom artifact repository that is not one of the current base ones (s3, gcs, azure)
  //
  // **Note:** This function merges passed data with existing values
  withCustomArtifactRepositoryMixin(customArtifactRepository): { customArtifactRepository+: customArtifactRepository },
  withEmissary(emissary): { emissary: emissary },
  // **Note:** This function merges passed data with existing values
  withEmissaryMixin(emissary): { emissary+: emissary },
  withExecutor(executor): { executor: executor },
  // **Note:** This function merges passed data with existing values
  withExecutorMixin(executor): { executor+: executor },
  // Array of extra K8s manifests to deploy
  withExtraObjects(extraObjects): { extraObjects: if std.isArray(v=extraObjects) then extraObjects else [extraObjects] },
  // Array of extra K8s manifests to deploy
  //
  // **Note:** This function appends passed data to existing values
  withExtraObjectsMixin(extraObjects): { extraObjects+: if std.isArray(v=extraObjects) then extraObjects else [extraObjects] },
  // String to fully override "argo-workflows.fullname" template
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  withImages(images): { images: images },
  // **Note:** This function merges passed data with existing values
  withImagesMixin(images): { images+: images },
  // Override the Kubernetes version, which is used to evaluate certain manifests
  //
  // Default: `""`
  withKubeVersionOverride(kubeVersionOverride): { kubeVersionOverride: kubeVersionOverride },
  withMainContainer(mainContainer): { mainContainer: mainContainer },
  // **Note:** This function merges passed data with existing values
  withMainContainerMixin(mainContainer): { mainContainer+: mainContainer },
  // String to partially override "argo-workflows.fullname" template
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // Override the namespace (default: `.Release.Namespace`)
  //
  // Default: `""`
  withNamespaceOverride(namespaceOverride): { namespaceOverride: namespaceOverride },
  withServer(server): { server: server },
  // **Note:** This function merges passed data with existing values
  withServerMixin(server): { server+: server },
  // Restrict Argo to operate only in a single namespace (the namespace of the Helm release) by apply Roles and RoleBindings instead of the Cluster equivalents, and start workflow-controller with the --namespaced flag. Use it in clusters with strict access policy.
  //
  // Default: `false`
  withSingleNamespace(singleNamespace): { singleNamespace: singleNamespace },
  // Use static credentials for S3 (eg. when not using AWS IRSA)
  //
  // Default: `true`
  withUseStaticCredentials(useStaticCredentials): { useStaticCredentials: useStaticCredentials },
  withWorkflow(workflow): { workflow: workflow },
  // **Note:** This function merges passed data with existing values
  withWorkflowMixin(workflow): { workflow+: workflow },
  workflow: {
    rbac: {
      // Transforms each element using the function f.
      mapRules(f): { workflow+: { rbac+: { rules: std.map(f, super.rules) } } },
      // Transforms each element using the function f.
      mapServiceAccounts(f): { workflow+: { rbac+: { serviceAccounts: std.map(f, super.serviceAccounts) } } },
      // Allows permissions for the Argo Agent. Only required if using http/plugin templates
      //
      // Default: `false`
      withAgentPermissions(agentPermissions): { workflow+: { rbac+: { agentPermissions: agentPermissions } } },
      // Allows permissions for the Argo Artifact GC pod. Only required if using artifact gc
      //
      // Default: `false`
      withArtifactGC(artifactGC): { workflow+: { rbac+: { artifactGC: artifactGC } } },
      // Adds Role and RoleBinding for the above specified service account to be able to run workflows. A Role and Rolebinding pair is also created for each namespace in controller.workflowNamespaces (see below)
      //
      // Default: `true`
      withCreate(create): { workflow+: { rbac+: { create: create } } },
      // Additional rules for the service account that runs the workflows.
      withRules(rules): { workflow+: { rbac+: { rules: if std.isArray(v=rules) then rules else [rules] } } },
      // Additional rules for the service account that runs the workflows.
      //
      // **Note:** This function appends passed data to existing values
      withRulesMixin(rules): { workflow+: { rbac+: { rules+: if std.isArray(v=rules) then rules else [rules] } } },
      // Extra service accounts to be added to the RoleBinding
      withServiceAccounts(serviceAccounts): { workflow+: { rbac+: { serviceAccounts: if std.isArray(v=serviceAccounts) then serviceAccounts else [serviceAccounts] } } },
      // Extra service accounts to be added to the RoleBinding
      //
      // **Note:** This function appends passed data to existing values
      withServiceAccountsMixin(serviceAccounts): { workflow+: { rbac+: { serviceAccounts+: if std.isArray(v=serviceAccounts) then serviceAccounts else [serviceAccounts] } } },
    },
    serviceAccount: {
      // Transforms each element using the function f.
      mapPullSecrets(f): { workflow+: { serviceAccount+: { pullSecrets: std.map(f, super.pullSecrets) } } },
      // Annotations applied to created service account
      withAnnotations(annotations): { workflow+: { serviceAccount+: { annotations: annotations } } },
      // Annotations applied to created service account
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { workflow+: { serviceAccount+: { annotations+: annotations } } },
      // Specifies whether a service account should be created
      //
      // Default: `false`
      withCreate(create): { workflow+: { serviceAccount+: { create: create } } },
      // Specifies whether a secret for each service account should be created
      //
      // Default: `false`
      withCreateSecret(createSecret): { workflow+: { serviceAccount+: { createSecret: createSecret } } },
      // Labels applied to created service account
      withLabels(labels): { workflow+: { serviceAccount+: { labels: labels } } },
      // Labels applied to created service account
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { workflow+: { serviceAccount+: { labels+: labels } } },
      // Service account which is used to run workflows
      //
      // Default: `"argo-workflow"`
      withName(name): { workflow+: { serviceAccount+: { name: name } } },
      // Secrets with credentials to pull images from a private registry. Same format as `.Values.images.pullSecrets`
      withPullSecrets(pullSecrets): { workflow+: { serviceAccount+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // Secrets with credentials to pull images from a private registry. Same format as `.Values.images.pullSecrets`
      //
      // **Note:** This function appends passed data to existing values
      withPullSecretsMixin(pullSecrets): { workflow+: { serviceAccount+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
    },
    // Deprecated; use controller.workflowNamespaces instead.
    withNamespace(namespace): { workflow+: { namespace: namespace } },
    withRbac(rbac): { workflow+: { rbac: rbac } },
    // **Note:** This function merges passed data with existing values
    withRbacMixin(rbac): { workflow+: { rbac+: rbac } },
    withServiceAccount(serviceAccount): { workflow+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { workflow+: { serviceAccount+: serviceAccount } },
  },
}
