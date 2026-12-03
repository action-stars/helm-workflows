# Action Stars Helm Workflows for GitHub Actions

![GitHub Release (latest SemVer)](https://img.shields.io/github/v/release/action-stars/helm-workflows?sort=semver)
![Validate](https://github.com/action-stars/helm-workflows/actions/workflows/_validate.yaml/badge.svg?branch=main)

## Release Helm Charts Workflow (_release.yaml_)

This GitHub Actions workflow is used to release _Helm_ charts.

### Usage

```yaml
jobs:
  workflow:
    name: Workflow
    uses: action-stars/helmworkflows/.github/workflows/release.yaml@<COMMIT_SHA> # <VERSION>
    permissions:
      artifact-metadata: write
      attestations: write
      contents: write
      id-token: write
      packages: write
```

<!-- actdocs:start:release -->
### Inputs

| Name | Description | Type | Default | Required |
| :--- | :---------- | :--- | :------ | :------: |
| ah_lint | If the Artifact Hub linter should be run. | `boolean` | `true` | no |
| artifact_hub_config_file | Name of the Artifact Hub repository configuration file. | `string` | `artifacthub-repo.yaml` | no |
| chart_dir | Directory containing the charts to validate. | `string` | `charts` | no |
| helm_repos | List of Helm repos to install; as a comma separated list in the format `<name>=<address>`. | `string` | `` | no |
| oci_registry | OCI registry to publish the charts to. | `string` | `ghcr.io` | no |
| oci_repository_prefix | OCI repository prefix, will default to the current repository name. | `string` | `${{ github.repository }}` | no |
| oci_username | OCI registry username. | `string` | `${{ github.actor }}` | no |
| publish_gh_pages | If the chart should be released to the current repository's GH Pages. | `boolean` | `true` | no |
| publish_oci | If the chart should be released to an OCI registry. | `boolean` | `false` | no |
| release_as_latest | If the release should be created as latest. | `boolean` | `true` | no |
| release_name_version_prefix | Prefix for the release name version. | `string` | `` | no |
| release_notes | If the release notes should be created from a CHANGELOG. | `boolean` | `false` | no |

### Secrets

| Name | Description | Required |
| :--- | :---------- | :------: |
| oci_password | OCI registry password. | no |

### Permissions

| Scope | Access |
| :--- | :---- |
| artifact-metadata | write |
| attestations | write |
| contents | write |
| id-token | write |
| packages | write |

<!-- actdocs:end:release -->

## Validate Helm Charts (_validate.yaml_)

This GitHub Actions workflow is used to validate _Helm_ charts.

### Usage

```yaml
jobs:
  workflow:
    name: Workflow
    uses: action-stars/helmworkflows/.github/workflows/validate.yaml@<COMMIT_SHA> # <VERSION>
    permissions:
      contents: write
      id-token: write
      pull-requests: write
```

<!-- actdocs:start:validate -->
### Inputs

| Name | Description | Type | Default | Required |
| :--- | :---------- | :--- | :------ | :------: |
| ah_lint | If the Artifact Hub linter should be run. | `boolean` | `true` | no |
| changelog | If the CHANGELOG needs to be validated. | `boolean` | `false` | no |
| chart_dir | Directory containing the charts to validate. | `string` | `charts` | no |
| excluded_charts | Charts to exclude from validation. | `string` | `` | no |
| helm_docs | If helm-docs should be run. | `boolean` | `false` | no |
| helm_docs_args | Args for the helm-docs command. | `string` | `` | no |
| helm_extra_args | Extra arguments to pass to Helm as part of chart testing. | `string` | `` | no |
| helm_repos | List of Helm repos to install; as a comma separated list in the format `<name>=<address>`. | `string` | `` | no |
| kubeconform | If the Kubeconform should be run. | `boolean` | `true` | no |
| kubeconform_k8s_versions | List of Kubernetes versions to use for Kubeconform; as a comma separated list in the format `<major>.<minor>.<patch>`. | `string` | `` | no |
| kubeconform_skip | List of Kubeconform schemas to skip; as a comma separated list of kinds or GVKs. | `string` | `` | no |
| target_branch | Target branch for charts. | `string` | `main` | no |

### Permissions

| Scope | Access |
| :--- | :---- |
| contents | read |
| id-token | write |
| pull-requests | write |

<!-- actdocs:end:validate -->
