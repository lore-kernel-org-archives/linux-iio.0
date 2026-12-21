Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797888658;
	b=khCEu6QYjgWCcff9Zqza+EQGwX2xkHFaMDUsb1zB3Ehb7JYJg33mUy5eiIPC0386/x0B
	 V4B24qcE6e0J8Z7Z4yjmCFlDiqFmBzGNeTmOleB8759X4eFGpOH460YzL6P1ZPbS5s6XU
	 FZylpnrmIycxbvI+QDvi4xAODqfI61RRtMmkqRpD6paIyKWdT67rZLzSobVDXrq+CLSLg
	 AZrnvb0RnjbgFZxtsgzntJS+G0xYrLQksEdzsWr1GL0lCZ3n7JkleXqwFc26kMEuCStf4
	 dZRXA+3g0h7HHYiNWeNmdbmyyhhPA08Re6uEtWisJEc06YGPEanVLNVVymrH7Gu+lzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888658;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+EPJD/wRA5Bn9uWKkQO4Q3ZbXb0ADyMZTHY/u4Xef50=;
	b=vOct/J1h/tXBcZ5CYbpDv5iWx2QgnlbCdGT+7RLg0HS7sI2EH5f0BCT9fkSihq6JBwcg
	 MDGMUyzTE8tTqcXQ8IivdFlvYG/FphWo+xpcUKBsJ5WovlSFMb7faEB1c7f0W9rMO6GLT
	 j0mOKGKRzZgedabaSFM/IE91NFe9ei8zduGBe0Elhy7F3JmYiMaE6+Zc/HfBj3/5vcUPm
	 z29rg0Y61lrDOPsACG2D2Y/cnFK2RF3ZckXIYXQUBL/0jSab83Ms7lWIN+sbQYGlIs1ir
	 iPvIwJY0Ga6u1RvvyYQ5jC45d6fEE2HXKTwDEsnPmcX9+8VUY5Wej0OXWtUOwXP38hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNwgA7Hg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E218606A337;
	Mon, 21 Dec 2026 21:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNwgA7Hg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797888658;
	b=QCICbJ2two/L3BcQL0/Nlqmu4wTklUVT/jmlCBusSZTG1LBwNqOQ1Hl3bxqTX+cYnZWp
	 QzCu0tPmybl6XB7mwnIj2UKi/UuY1o1cMVcwojd/sfq0+PbjMrmz9N+3DWAy8cedP6bo7
	 ecpfD9AtSddPSVw4etHU/w98YQLSVxsLbYN9R3K6R4MMU1hy6syGV00GGEXSsAZDhIDnb
	 UdayZWJjoHWPf7ToifObX5orgxfm+hclBhi3Yn7whSMq+tnjDkki/dQbXr5efKgH0BJBC
	 FSaMAPjcWpv8LmRLNB8uNUWin5HssqKyow8R8cJ2Mdpziqtz5Y6HqlQarMvKJ9AuB8A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797888658;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+EPJD/wRA5Bn9uWKkQO4Q3ZbXb0ADyMZTHY/u4Xef50=;
	b=U8URz7ENqsubWRffiI1r7jqQC+4ClVXen1+CMp1zCJl+/bxyOvza1rDsAEPKX6NV12rb
	 EjG+y0N0OFuk6ADcbu/OV7OMee2m0IGQIXNXotMG/Frg2yi3qEWMzpoWRwT6UsmkcNLnp
	 aZPvd0XavQ3jRnCCUtLg7BWP86iQZYbVMNnLfffEsEfonDMINHvuDYWvy8LS8OY4SSh4q
	 S5AKIQgH5Rax26fFA9LxJOEFQVpJq0IZu/Lr8v9nZzZIdH/36T6ZpGrAuG/8VEnm6zujd
	 wgwudpfe7WooyM5igFPzkN3P3tcPmuhhFsXq5BLC+NM/X737Nu5liaajTvRt6ANMicQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B559A1F000DB;
	Mon, 21 Dec 2026 21:30:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797888658;
	bh=+EPJD/wRA5Bn9uWKkQO4Q3ZbXb0ADyMZTHY/u4Xef50=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lNwgA7HgEh9NrK1YqeVi1o0o1zrcnvCnaw9S8E62SfSOLx/ENpdVRFsC6FYB7+6Te
	 hwMHayNNfMcaHFIRMPC00jNG4YLxM2GOYGSOBN8FfDmsndGu3GfFs7eNJJWjGw/+nH
	 sZVzjI31YzCd0/RMwiF+GWNwMQWG3vHkJ4ISK53W4tsph0R0Qrvovl3rSL3g/Xo+dx
	 gRUdF8e5L1KZdVpeSrTvKdAePGK+h1zPlL+AevD8slSwc9KC5FtOk24o2erZ19mlI6
	 985BuxcLI1H6RH36r3ALkAkXTx6F4vxQsLl3kOS2Wdl7B9K9bUZytZehfB+Tz3h1wD
	 GwlpN5kupxq/g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4424A5648B;
	Mon, 21 Dec 2026 21:30:57 +0000 (UTC)
From: Fabio Forni via B4 Relay <devnull+development.redaril.me@kernel.org>
Date: Mon, 21 Dec 2026 22:30:54 +0100
Subject: [PATCH v3 2/2] iio: afe: iio-rescale: Add platform IDs
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-iio_rescale_platform_ids-v3-2-e4e6dc9f15b3@redaril.me>
References: <20261221-iio_rescale_platform_ids-v3-0-e4e6dc9f15b3@redaril.me>
In-Reply-To: <20261221-iio_rescale_platform_ids-v3-0-e4e6dc9f15b3@redaril.me>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Peter Rosin <peda@lysator.liu.se>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: driver-core@lists.linux.dev, linux-kernel@vger.kernel.org, 
 linux-iio@vger.kernel.org, Fabio Forni <development@redaril.me>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2332;
 i=development@redaril.me; h=from:subject:message-id;
 bh=CbmEmix+uF54asQCldw2KdbmchdNCEL2AmB1lJL7Yd4=;
 b=owGbwMvMwCXWeKho1tqFWemMp9WSGLI1Z00Im3K1UERtoWJLvOy7NzecJp+8tObuqQye2W1pa
 R7Odw8c7ihlYRDjYpAVU2T572S0qdvMxOhWv0QtzBxWJpAhDFycAjCRp08Z/vDNFDjh5Bsha3eK
 K6jqPdOR5afL51f4MVUvfvuI4+AD7gqG/wGed1UEW/V21714ue52pImOraug2c95GwI5/z28ZrF
 OgRcA
X-Developer-Key: i=development@redaril.me; a=openpgp;
 fpr=FF4232B28B363432DA8F187D81C2729AADA16A67
X-Endpoint-Received: by B4 Relay for development@redaril.me/default with
 auth_id=1033
X-Original-From: Fabio Forni <development@redaril.me>
Reply-To: development@redaril.me
Content-Transfer-Encoding: 7bit

From: Fabio Forni <development@redaril.me>

When a rescaler is dynamically instantiated and configured with swnode,
device_get_match_data() will always set rescale->cfg to NULL, because
device_get_match_data() is unimplemented for software nodes.

Define a platform_device_id table (a replica of the of_device_id table)
and call the platform_get_match_data() helper, to deal with both
swnode-based and non-swnode-based instantiation methods.

Signed-off-by: Fabio Forni <development@redaril.me>
---
 drivers/iio/afe/iio-rescale.c | 30 +++++++++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/afe/iio-rescale.c b/drivers/iio/afe/iio-rescale.c
index c01292a15a29..733df20d1176 100644
--- a/drivers/iio/afe/iio-rescale.c
+++ b/drivers/iio/afe/iio-rescale.c
@@ -518,6 +518,30 @@ static const struct of_device_id rescale_match[] = {
 };
 MODULE_DEVICE_TABLE(of, rescale_match);
 
+static const struct platform_device_id rescale_platform_ids[] = {
+	{
+		.name = "current-sense-amplifier",
+		.driver_data = (kernel_ulong_t)&rescale_cfg[CURRENT_SENSE_AMPLIFIER]
+	},
+	{	.name = "current-sense-shunt",
+		.driver_data = (kernel_ulong_t)&rescale_cfg[CURRENT_SENSE_SHUNT]
+	},
+	{
+		.name = "voltage-divider",
+		.driver_data = (kernel_ulong_t)&rescale_cfg[VOLTAGE_DIVIDER]
+	},
+	{
+		.name = "temperature-sense-rtd",
+		.driver_data = (kernel_ulong_t)&rescale_cfg[TEMP_SENSE_RTD]
+	},
+	{
+		.name = "temperature-transducer",
+		.driver_data = (kernel_ulong_t)&rescale_cfg[TEMP_TRANSDUCER]
+	},
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, rescale_platform_ids);
+
 static int rescale_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -548,7 +572,10 @@ static int rescale_probe(struct platform_device *pdev)
 
 	rescale = iio_priv(indio_dev);
 
-	rescale->cfg = device_get_match_data(dev);
+	rescale->cfg = platform_get_match_data(pdev);
+	if (!rescale->cfg)
+		return dev_err_probe(dev, -ENODATA, "configuration was not set");
+
 	rescale->numerator = 1;
 	rescale->denominator = 1;
 	rescale->offset = 0;
@@ -603,6 +630,7 @@ static struct platform_driver rescale_driver = {
 		.name = "iio-rescale",
 		.of_match_table = rescale_match,
 	},
+	.id_table = rescale_platform_ids,
 };
 module_platform_driver(rescale_driver);
 

-- 
2.56.1


