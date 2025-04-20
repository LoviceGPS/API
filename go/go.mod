module gitlab.com/device-locator/api/go

go 1.24.1

retract (
	v1.2.0 // published accidentally
	v1.2.0-retract // retraction version
	v1.2.1 // actual retraction version
)

require (
	connectrpc.com/connect v1.18.1
	google.golang.org/protobuf v1.36.6
)
