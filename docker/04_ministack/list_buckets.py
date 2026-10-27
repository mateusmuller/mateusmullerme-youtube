#!/usr/bin/env python3
"""List S3 buckets from a local Ministack instance."""

import os
import sys

import boto3
from botocore.exceptions import BotoCoreError, ClientError


def main() -> int:
    session = boto3.Session()
    s3 = session.client("s3", endpoint_url="http://localhost:4566")

    try:
        response = s3.list_buckets()
    except (BotoCoreError, ClientError) as error:
        print(f"Unable to list Ministack buckets: {error}", file=sys.stderr)
        return 1

    buckets = response.get("Buckets", [])
    if not buckets:
        print("No buckets found.")
        return 0

    for bucket in buckets:
        print(bucket["Name"])

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
