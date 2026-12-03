Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316834;
	b=bzFP+KkEtyLQIRV5lSE22toG/6Vkeky3P6rzLCtmUNGkBUtNwGTu/GxnpDz/Re4kU8IA
	 Cmoz2Hi54m+gAhb7N2yg3TXL/IAomOmQTGdB09roVFuWLmKPQ/MSllTLniLsyXHguk7PE
	 4rRm7edPiiv/gQrMLa1n4tqShQnk14T5Sjyhw/TaJ6e89iO+PQ6H4SXgZf6hwaUvOiHXP
	 tDRCmHboEVLKcTZsfIU0zFEQaxiwtZmVy9av12L967knnoHQ1xzu1RvSS4SgDEMkgM28b
	 e/tLDXekafgQW7TDGwp2Iyqrt8CEX7DXaHLvLEN/Z0dYm4m0Wx7TR49i4eAz8/tNuOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fP2VhZXVZiTeWu52TQjBuobtymiCZsEjc4ieax2A4q8=;
	b=zE0Ypcnb3LPd/IOivjoTdL4KchllVE6V1URkLxqNL7zIkoaxtT1nXjq02mB7UU0UWzIg
	 BIvRmfAiLHQkbuNNuxRCMUGy04m48PJlGF1Ae9NCPhfCDjnMYSDKpdcAY7k0sySsTXSNU
	 6Hd1iagDUMK8iFlLGlaw0LUzecppCcLTyb3WT9OdmTTL12YWD7E+qPdXCgVR2nAOlwlRU
	 PAucqcjUscDU7rx1umLPtsUs0jyv+s743LXzXM+TxhGz2mwGOad9jCqoipYtDHndXcis5
	 +gV4vDgPc+ogfIXKvwg5GuS+iJ+dnx9tq/u/OLEB5KfTnOhdn3yo4h/ejlJczEkGk+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lUXyZmvz;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F0960A380C
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 16:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4F0960A380C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lUXyZmvz
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso24377a91.1
        for <linux-iio@vger.kernel.org>; Thu, 03 Dec 2026 08:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796316833; x=1796921633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fP2VhZXVZiTeWu52TQjBuobtymiCZsEjc4ieax2A4q8=;
        b=lUXyZmvzg5gV6wtF87WxOlDP0CZpZ8fF68oGRk9pb54sRBQnGtd3a4ViiuN3A1p/Kg
         0fRh1r0UCJCdh5iWaSUVCBBwwREpCs6jHJ/+M7GrsuJ1QziOWy5OaylnXJ4AdVpj8gTf
         Tidt+QH3UA/SgjE8SJOL9umZ2LOOX2aGRjQ6YsOB6Tm8cxl3mLXBCiuPR6JKgnf0eLIx
         L2mCjTvx+p1iYDtDovrOA6JUmYd/HIo4K7XRGV1aufh9/4jm1AXj3PnuHo4f4BoXVhnT
         noxKbgiXJSDdbR7mdlYx4JKS86Ejlug7UHo/fubdXWsFW2htCekL+B+yshaHDhiog8Lm
         bvdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316833; x=1796921633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fP2VhZXVZiTeWu52TQjBuobtymiCZsEjc4ieax2A4q8=;
        b=HciwD/+8jHIEEV269MR2JSG5EvOz+rph9yF6ZmSgdWmuhR2IxOgNQMPc2wCRdKGLii
         kl7d/q3902T547uCnhnzXEu12OnQANVGQabN0G3m4nmgoPCnVBYzE4lrlR/dkLzXMZTg
         aeO4qEGq2IeSw6XctmmY/BOYein9tthOaoVP53ZO56lYip2ZZggvbdO8OqAbaqzkgvHu
         5mKML1jHPcBu4pdg3AhAtvI18a5BUA0Bx/euOqeN+F1iA9mcv0ip7Z7LOqbIao1pd8Us
         17fILKAEjGjylov5+oSQ+aGZJgQZrSPqA9PT6ZWRICXxFBY+Tce3yQodzTjLfDLMtF37
         1omw==
X-Gm-Message-State: APuU4Z/XLjr8LXqKgD4cogL8Lp8KBWmXEy6HgoS1ATNIakbuam6RRnQh
	zIRsa9lQT1khQMOS3m/6sg7UHREhfr8uwI5rrlzz0N0IHOANZvCv5xCP
X-Gm-Gg: AZFdTZcczK/nLzkhDaeLN5MCqlsToiffkZaLC4BsK7FuwQJEGCijHqHCsobJwmVoKsa
	fv+ng9zGhmWi4s/oz2rlwVSk32hH2ot//ZrcSMUjHhW7vJT15lrb1/4xqRJxpvUdEJ9vRutwn3L
	qsJxqDiJx/rbtnaWe3nu9YzBNn2BWQAbh6niltu58s/p5O2aRNgv4kSUVkIciEGRUe/QbcOgGIo
	k58KdymeVHG+GtXF+O3IQ12sQ3o3J5LYUHnMm5sDVcDv3nVkSJ8yraa8kHD3L0XTu66J7vY0mH+
	xR5zszpUsYqkim2D9i6JFKZEQ8PsYhtuOgJlQqgcdcPheuxQg3iPphEwO/o4UEWDtHVG4lwVUXn
	1gO1JtdKcpYWz8iTkVgRiN8C4ESNUUzZ2EU2hbVcrqmHX2ZAEBdz65/9Z2XF5RNm1I6/mQNtA/B
	bYj2JLNvbpOAaxhtjUNCBI3YtH7vi9NWdq75Cy+qZlRaELIhywirqoEkTV2/JV3uzXIohmtd44X
	D5t19+HZw6EBKTpdWN9k1AkCbmDauGrccg8ISxVUTDrNbdWzno4ler0ZjpIKp7K3dUFLcmhD7Mg
	YreLDsgK0sIsWv4fuqoeL7JP2mZtAii2A34DR2AP
X-Received: by 2002:a17:90b:5346:b0:3b0:9976:c1c6 with SMTP id 98e67ed59e1d1-3b41c9bbe00mr41867547a91.66.1796316833051;
        Thu, 03 Dec 2026 08:53:53 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10dadsm5096527a91.5.2026.12.03.08.53.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:52 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org,
	Kevin Tsai <ktsai@capellamicro.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/3] iio: light: cm3232: serialize access to the cached command register
Date: Thu,  3 Dec 2026 16:52:53 +0000
Message-ID: <20261203165254.135545-3-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203165254.135545-1-vineet789thakran@gmail.com>
References: <20261203165254.135545-1-vineet789thakran@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The driver keeps a copy of the command register in chip->regs_cmd.
cm3232_write_als_it(), cm3232_suspend() and cm3232_resume() update it
with a read-modify-write followed by an I2C write, and
cm3232_get_lux() and cm3232_read_als_it() derive the integration time
from it, but nothing serializes these paths. The IIO core does not
serialize read_raw() and write_raw(), so concurrent sysfs accesses can
race: two integration time writes can leave regs_cmd out of sync with
the value last written to the device, and a lux read that races with
an integration time write can scale the ALS count of one integration
time by the other. calibscale is updated and used in the same way.

Add a mutex that protects calibscale, regs_cmd, regs_als and the
device register accesses, and take it in read_raw(), write_raw(),
suspend and resume.

Fixes: b84894c7f088 ("iio: Added Capella cm3232 ambient light sensor driver.")
Fixes: 1ec28ce66aa4 ("iio: light: Added PM support for Capella CM3232 ambient light sensor driver.")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 drivers/iio/light/cm3232.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/iio/light/cm3232.c b/drivers/iio/light/cm3232.c
index 7e81b1c8ce9c..6f0ec4ce6207 100644
--- a/drivers/iio/light/cm3232.c
+++ b/drivers/iio/light/cm3232.c
@@ -8,8 +8,10 @@
  * IIO driver for CM3232 (7-bit I2C slave address 0x10).
  */
 
+#include <linux/cleanup.h>
 #include <linux/i2c.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/iio/iio.h>
 #include <linux/iio/sysfs.h>
 #include <linux/init.h>
@@ -67,6 +69,8 @@ static const struct cm3232_als_info cm3232_als_info_default = {
 struct cm3232_chip {
 	struct i2c_client *client;
 	const struct cm3232_als_info *als_info;
+	/* Protects calibscale, regs_cmd, regs_als and the device registers */
+	struct mutex lock;
 	int calibscale;
 	u8 regs_cmd;
 	u16 regs_als;
@@ -237,6 +241,8 @@ static int cm3232_read_raw(struct iio_dev *indio_dev,
 	struct cm3232_chip *chip = iio_priv(indio_dev);
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	switch (mask) {
 	case IIO_CHAN_INFO_PROCESSED:
 		ret = cm3232_get_lux(chip);
@@ -260,6 +266,8 @@ static int cm3232_write_raw(struct iio_dev *indio_dev,
 {
 	struct cm3232_chip *chip = iio_priv(indio_dev);
 
+	guard(mutex)(&chip->lock);
+
 	switch (mask) {
 	case IIO_CHAN_INFO_CALIBSCALE:
 		chip->calibscale = val;
@@ -337,6 +345,10 @@ static int cm3232_probe(struct i2c_client *client)
 	chip->client = client;
 	chip->calibscale = CM3232_CALIBSCALE_DEFAULT;
 
+	ret = devm_mutex_init(&client->dev, &chip->lock);
+	if (ret)
+		return ret;
+
 	indio_dev->channels = cm3232_channels;
 	indio_dev->num_channels = ARRAY_SIZE(cm3232_channels);
 	indio_dev->info = &cm3232_info;
@@ -377,6 +389,8 @@ static int cm3232_suspend(struct device *dev)
 	struct i2c_client *client = chip->client;
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	chip->regs_cmd |= CM3232_CMD_ALS_DISABLE;
 	ret = i2c_smbus_write_byte_data(client, CM3232_REG_ADDR_CMD,
 					chip->regs_cmd);
@@ -391,6 +405,8 @@ static int cm3232_resume(struct device *dev)
 	struct i2c_client *client = chip->client;
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	chip->regs_cmd &= ~CM3232_CMD_ALS_DISABLE;
 	ret = i2c_smbus_write_byte_data(client, CM3232_REG_ADDR_CMD,
 					chip->regs_cmd | CM3232_CMD_ALS_RESET);
-- 
2.43.0

