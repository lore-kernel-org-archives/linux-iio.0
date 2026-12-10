Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888251;
	b=nLyeEWRG65su8M40zvRciZIXQzTEtnt8uYlG1/2LnijHKlpVWbAF8L4lg5ImJtS8sB2K
	 S6X2LswKeSlN4O1cGkXiUEV/HqKBWWqqzf4FP/OcXJ+eGhYpThYHsQzfGR/2KmaS3+uKq
	 4zr661OHcB0rmctWbNIl0m4+Lfk/0nDMxSMbbmcDikTmCS/GGHKqnCMjWxCOHmaejAaE0
	 uhtnBBqLCECXftznkMRsO3AQLkS1jMVbtagrqbSC+4L6mJZpdQur6HAnmFT8qLQZfYnzZ
	 WbmPtHv6/ZGXJgCD40xX+gD9r9RuFhB/JgA1SuuYv7PdPX911cxAX6t5E/pGIMK51lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=fLdOvKL+XAkAOPA4NP5lV1VRHpo5HF1PYBBVbvQgPi4=;
	b=1xYwiek2JCOBn/o5Q17y8lW5smWaCAwzokJKGH+m4tfnHwP0d9BvJYPQI7xq9LKcIQmi
	 3oaxz+5BQv/wna+1yZcPqaThr4qaDfgGKXLToyfz0fbGewJbPLGNI0NZhhGt7r02EtMaC
	 KSFTV6Jth7LIWKcxlJCjYV0PscYeP7IjpCgDmhrhHrH8Tw4tTYUSfy8jweLaRzfc3DGq0
	 lTl3EEQrwvwIWEZPF9Nj5kK/LjEmrLp4F0p7r1/VoMOUhTFmxKYx7nojMtS3DUHjXtcOg
	 MtrXa2d7ZSVWXrshF9suFYPoQMEA3lOLRfDiDTTuXtfY2VriLuv66hveNC3ehFDlZ/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0xc9Q7z/";
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B09606A687
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 07:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52B09606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0xc9Q7z/
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b439e37813so1090392a91.3
        for <linux-iio@vger.kernel.org>; Wed, 09 Dec 2026 23:37:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796888249; x=1797493049; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fLdOvKL+XAkAOPA4NP5lV1VRHpo5HF1PYBBVbvQgPi4=;
        b=0xc9Q7z/AEnPywFEfxeMZnhL1nmKyZ6wweBNn60id3r+5y3zQP44Qfil9NLruiNYEB
         XVH3cIhx3LjJ2rA25rdun8F+TL/9cJlKjegLK5BT9snl+1V/AAshY18wLHAZvn3Dordv
         6nZxrCxjTTo4IlomQPXgUdvkKKBb8qNdR1u5vkoaLWt/OI5+GPnlrY1KqMKx/lrt/G4r
         a5uLNR5bwdu4z4CqE/vbGTG3DuSyrTJrxUF0wlR2C7qAt2Q4lda8k/OPcoXWCaiyJovg
         0+xWxfZVNcwjC4QDIEV4DCcufxlNMcJcQ2JxL15gXzLJxUW8r6HCGXr7V3zkDvFPyygk
         FHUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796888249; x=1797493049;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fLdOvKL+XAkAOPA4NP5lV1VRHpo5HF1PYBBVbvQgPi4=;
        b=YNGPUNPholmVRQHaZecGmaqNW1EPNEeP9d6DYtpQM206RqNor73M64D4HXO6V2eQoz
         kdNcYm/lf1eyOHoPUhrlvciO80Qq7V4vy+FWbi0sRkxqKefdHlJdRc4PwFYv3dwcaRzN
         B7kod3Se9Z6SFAeRclhywDJSDPu9t8GOIePBLD23htwdZgbEw+A9GSEgtUjxVQ7T8fdy
         hUkhlpKDDqU+G4Cqr+uCVN2RZbahIaNLqqAlLzN1liFLU/E2pnZ9cbe6IedseHkI7S/q
         rrSeyY7pL+JOrmStenGwsaNdJoJFLQW9GcvtvFB5vMN/O+XiVvbbOVp+ydBSaA92pf9P
         JDjw==
X-Gm-Message-State: AB4q+uE6CM6Dq85lj2UUYTkNaKmhjED+g33JP1iJls30+q2ewNCTHeFx
	BNHlVGoXp8E6JsctkUY0W/RRfLljjywwBc7KvSFhZI/Whx4d2WOPbtl5
X-Gm-Gg: AZFdTZdL8Yp70Aw7CGrtm1KHpizgKvEUyxCxXWq95/gIdbXdXr1Ii4IaNGBM6qfl32l
	+2p228OFENyiKdO5SXozqQ7rV3yj8Kdg6g0RjUC+nBG8kzHM3LWLKfNy9JvOyeNOQWGTWd2lQcl
	2NB9Crx0uQGdVBbxwaOcVOw+co2bzp/KhAP/5Dpt2OS1tsb3MqgMk5f9T6Jh+sjwMT2g9tjOpsL
	d2KfKc08N33p9I7u0oC05WD5E6bAz/EPOTxQ/7r0R4ysx/xmvu/Kl/rze3p5L/+l+T54DHWjCNc
	moX9+AjeVFazLBZ0Qrd/AyDAR/cDBFZoIVebpvhezoGLfmGLxlK1T/hPbIpafIGo88sTzEEtgBf
	HpJMkeHSrrpTc2xoRhWBIbRU438NdxdCoQB398qYBxJqXE8i+2ZIB9xkYfe2jITbNaecuiJb6Vc
	nZxa14ctcXOFRlFL+W+COX5xIYfP2/G6SSErue0ISiS9TQGkufmOUd4WmIO2zVRcX9/E8mDo1ed
	9SAriBRGI6lWtn6Xf2eNE6FVK0wMERy//2htTaxzqXEqzNwih/GAeIuY+o9UyZF8xL6S3W+lPlV
	JqdLZ8FO6Iaoh+3lv1sHleN7pm2WjRwyDR9w5/qBUX4JWXvmZb6+6//Krbyv1+Ndju3bh5uoIIo
	J6CqPhaRdUBGyDmsv4clpBryMX+V1V2E=
X-Received: by 2002:a17:90b:28c8:b0:3ac:9599:a689 with SMTP id 98e67ed59e1d1-3b86f6c05b3mr4564431a91.34.1796888249619;
        Wed, 09 Dec 2026 23:37:29 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org. [2605:bc80:3010:104:21e:67ff:fefd:7034])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331a4dsm33747405ad.6.2026.12.09.23.37.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:37:28 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 10 Dec 2026 07:37:16 +0000
Subject: [PATCH v2 4/4] iio: potentiometer: max5481: Use
 spi_get_device_match_data()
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-b4-max5481-cleanups-v2-4-a36d00cadf7a@gmail.com>
References: <20261210-b4-max5481-cleanups-v2-0-a36d00cadf7a@gmail.com>
In-Reply-To: <20261210-b4-max5481-cleanups-v2-0-a36d00cadf7a@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0

When instantiated purely via firmware nodes (such as ACPI PRP0001)
without a matching spi_device_id entry, spi_get_device_id() returns
NULL, leading to a NULL pointer dereference when accessing
id->driver_data or id->name.

Store pointers to struct max5481_cfg in max5481_id_table[] driver_data
so spi_get_device_match_data() works uniformly across OF, ACPI, and SPI
ID tables, and store the chip name in struct max5481_cfg so
indio_dev->name does not rely on spi_device_id. Return -ENODATA if no
match data is found.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 drivers/iio/potentiometer/max5481.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/iio/potentiometer/max5481.c b/drivers/iio/potentiometer/max5481.c
index b0608d153..87a3cc416 100644
--- a/drivers/iio/potentiometer/max5481.c
+++ b/drivers/iio/potentiometer/max5481.c
@@ -32,14 +32,15 @@ enum max5481_variant {
 };
 
 struct max5481_cfg {
+	const char *name;
 	int kohms;
 };
 
 static const struct max5481_cfg max5481_cfg[] = {
-	[max5481] = { .kohms =  10, },
-	[max5482] = { .kohms =  50, },
-	[max5483] = { .kohms =  10, },
-	[max5484] = { .kohms =  50, },
+	[max5481] = { .name = "max5481", .kohms = 10 },
+	[max5482] = { .name = "max5482", .kohms = 50 },
+	[max5483] = { .name = "max5483", .kohms = 10 },
+	[max5484] = { .name = "max5484", .kohms = 50 },
 };
 
 struct max5481_data {
@@ -139,7 +140,6 @@ static int max5481_probe(struct spi_device *spi)
 {
 	struct iio_dev *indio_dev;
 	struct max5481_data *data;
-	const struct spi_device_id *id = spi_get_device_id(spi);
 	int ret;
 
 	indio_dev = devm_iio_device_alloc(&spi->dev, sizeof(*data));
@@ -154,11 +154,11 @@ static int max5481_probe(struct spi_device *spi)
 	if (ret)
 		return ret;
 
-	data->cfg = device_get_match_data(&spi->dev);
+	data->cfg = spi_get_device_match_data(spi);
 	if (!data->cfg)
-		data->cfg = &max5481_cfg[id->driver_data];
+		return -ENODATA;
 
-	indio_dev->name = id->name;
+	indio_dev->name = data->cfg->name;
 	indio_dev->modes = INDIO_DIRECT_MODE;
 
 	/* variant specific configuration */
@@ -179,10 +179,10 @@ static int max5481_probe(struct spi_device *spi)
 }
 
 static const struct spi_device_id max5481_id_table[] = {
-	{ .name = "max5481", .driver_data = max5481 },
-	{ .name = "max5482", .driver_data = max5482 },
-	{ .name = "max5483", .driver_data = max5483 },
-	{ .name = "max5484", .driver_data = max5484 },
+	{ "max5481", (kernel_ulong_t)&max5481_cfg[max5481] },
+	{ "max5482", (kernel_ulong_t)&max5481_cfg[max5482] },
+	{ "max5483", (kernel_ulong_t)&max5481_cfg[max5483] },
+	{ "max5484", (kernel_ulong_t)&max5481_cfg[max5484] },
 	{ }
 };
 MODULE_DEVICE_TABLE(spi, max5481_id_table);

-- 
2.53.0

