package main

deny[msg] {
    resource := input.resource_changes[_]
    resource.type == "aws_instance"
    actual_type := resource.change.after.instance_type
    actual_type != "t3.micro"
    msg := sprintf("DENIED: Instance type '%v' is not allowed. Only t3.micro allowed.", [actual_type])
}
