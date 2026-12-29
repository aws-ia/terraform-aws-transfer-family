# Basic example

The basic example for this module is
[`examples/sftp-public-endpoint-service-managed-S3`](../sftp-public-endpoint-service-managed-S3/):
a public SFTP endpoint with service-managed users and S3 storage.
`tests/01_mandatory.tftest.hcl` plans and applies it first, then the other examples.

This directory exists because the ABP v2 static tests require `examples/basic/`.
