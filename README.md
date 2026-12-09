# SMPP client

[![Build](https://github.com/telenordigital/sms-smpp/actions/workflows/build.yml/badge.svg)](https://github.com/telenordigital/sms-smpp/actions/workflows/build.yml)

A smpp client library implementing SMPP specification from https://smpp.org.

Uses Netty I/0 asynchronous framework. Requires Java 25.

If you have any questions please raise create a GitHub issue or send an e-mail to this
[group](mailto:sms-smpp-library@telenorlinx.com)

## Features

- Supports SMS MT, delivery receipts and SMS MO
- Modern and simple implementation with limited third-party dependencies
- Performant and reliable, used by Telenor Digital in production services since 2021

## Usage

At first, you need to create an instance
of [SmppConnectionConfig](src/main/java/com/telenordigital/sms/smpp/config/SmppConnectionConfig.java)
type with necessary configuration parameters. Afterwards, you create an instance
of [SmppConnectionGroup](src/main/java/com/telenordigital/sms/smpp/SmppConnectionGroup.java)
using the config instance and handler functions for delivery receipts and SMS MO messages as
constructor parameters

See the [complete example](src/test/java/com/telenordigital/sms/smpp/SmppConnectionTester.java) for
more details.

## Release

Push a tag with the release version:

```bash
git tag v2.0.0
git push origin v2.0.0
```

The [release workflow](.github/workflows/release.yml) builds, signs and publishes the artifacts to Maven Central, then creates the GitHub release.
The tag must look like `v1.2.3`; the version in `pom.xml` is only used for local builds.

## License

Code licensed under the Apache License 2.0.
See [LICENSE file](https://github.com/telenordigital/sms-smpp/blob/master/LICENSE) for terms.
