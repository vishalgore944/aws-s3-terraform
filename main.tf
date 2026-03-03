resource "aws_s3_bucket" "demo-bucket" {
    bucket = "demo-bucket-${random_id.rand_id.hex}"
}

resource "random_id" "rand_id" {
  byte_length = 8
}
resource "aws_s3_object" "bucket-data" {
  bucket = aws_s3_bucket.demo-bucket.id
  source = "./index.html"
  key = "index1.html"
}

output "name" {
  value = random_id.rand_id.hex
}