resource "aws_cloudfront_distribution" "portfolio" {
  enabled         = true
  is_ipv6_enabled = true
  aliases         = ["noahfrost.co.uk"]

  origin {
    domain_name = "noahfrost-devsecops.s3-website-us-east-1.amazonaws.com"
    origin_id   = "noahfrost-devsecops.s3-website-us-east-1.amazonaws.com-mdt9md95llx"

    custom_origin_config {
      http_port              = 80
      https_port             = 443
      origin_protocol_policy = "http-only"
      origin_ssl_protocols   = ["SSLv3", "TLSv1", "TLSv1.1", "TLSv1.2"]
    }
  }

  default_cache_behavior {
    allowed_methods  = ["GET", "HEAD"]
    cached_methods   = ["GET", "HEAD"]
    target_origin_id = "noahfrost-devsecops.s3-website-us-east-1.amazonaws.com-mdt9md95llx"

    # AWS managed policy "CachingOptimized"
    cache_policy_id = "658327ea-f89d-4fab-a63d-7e88639e58f6"

    viewer_protocol_policy = "redirect-to-https"
    compress               = true
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  viewer_certificate {
    acm_certificate_arn      = "arn:aws:acm:us-east-1:783764606217:certificate/a3268718-8c18-45eb-8478-10bf7d2583a7"
    ssl_support_method       = "sni-only"
    minimum_protocol_version = "TLSv1.2_2021"
  }

  tags = {
    Name = "noahfrost-devsecops"
  }
}
