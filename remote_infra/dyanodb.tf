resource "aws_dynomodb" "dynoTable" {
    
 name = "Dynamodb_table"
 billing_mode = "PAY_PER_REQUEST"
 hash_key = "LockId"
 attribute {
   name = "LockId"
   type = "S"
 }
 tags = {
   Environment = "Dev"
   Name = "ExampleTable"
 }
}
