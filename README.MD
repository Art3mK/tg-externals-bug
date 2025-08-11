# readme

```shell
# terragrunt --version
terragrunt version v0.84.1
# cd live/test/eu-west-1/random
# TG_QUEUE_INCLUDE_EXTERNAL=true terragrunt dag graph
08:46:59.388 INFO   Unit . has external dependency ../../us-east-1/random
↓
Should Terragrunt apply the external dependency? (y/n) n
↑
digraph {
        "/Users/artemk/tg-externals-bug/live/test/eu-west-1/random" ;
        "/Users/artemk/tg-externals-bug/live/test/eu-west-1/random" -> "/Users/artemk/tg-externals-bug/live/test/us-east-1/random";
        "/Users/artemk/tg-externals-bug/live/test/us-east-1/random" ;
}

# asdf set terragrunt 0.77.21
# terragrunt --version
terragrunt version v0.77.21
# TG_QUEUE_INCLUDE_EXTERNAL=true terragrunt graph-dependencies
digraph {
        "/Users/artemk/tg-externals-bug/live/test/eu-west-1/random" ;
        "/Users/artemk/tg-externals-bug/live/test/eu-west-1/random" -> "/Users/artemk/tg-externals-bug/live/test/us-east-1/random";
        "/Users/artemk/tg-externals-bug/live/test/us-east-1/random" ;
}
```
