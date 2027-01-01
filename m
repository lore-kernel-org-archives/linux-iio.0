Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798812865;
	b=sgoVQ9b1N1A9W8eMbNUtEbXU9ZUGERz2ZLixUp8WDRG50eZ75g2dT19kg9cis+HDM5Wf
	 K+f8aiHbm+tlzOgscKBPsPLWy536Xk0bWTdvQYrSePyQsqfFZ+Puh2RkvNSZ4kgAPVc1R
	 v4D9sHuNICFLuEL1lyrftXjiIMZiH3NGCFRinmHaDU1TqBXRS+B1g7b2Fs6AtobTqQwkS
	 1CCJyBQ5Cren+bJKsIM/Z7+kkjiQAw17ognBsW7vFaBJOxIIkU+HhD2s+ZfzY9iSG+kcL
	 N1++t8SeV4B0+ogWHum4JTjxuWT60NZ+MElVakTzM2hkkAuuDfEZEN+Zy1RkV5syHJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ANg4ToroTDaYLciNGICeXiRG3V9tQLEggBafupLWTOQ=;
	b=0IolgFK1NBoA7ecwT7nUwaxWeCVWAUngyhvRChJdtMiFsYPcCEW4skETdo7oWTF8uItD
	 BeWwW5MeodtMUObNt5nV8LwB4JtRt4bfJIuYtnWz9aAyNm0Npw9rKEcQIpYK10zkz5WIE
	 xwPrK9L6Qgbk15OyaftTDKZpPyOaQQ862vFhIE8SWHsZKzNB8aa6vpIOQSATZDU+tN5tw
	 igIUFIMeGRqVxSBSC1gpouUKbKZMLyUJFLPgjEUJsWhZJbaKI3s43YYCKFlngoxduCiEr
	 x5pf8hByaSGo7zGQaqxAncVwAmBFfr4p4lKzDb5wxmsz+hct+Nr9zNXJb5SEMNYxWKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FkOQV+WS;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E015606A31F
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 14:14:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E015606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FkOQV+WS
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8eeedbd7ae3so3934636b3a.2
        for <linux-iio@vger.kernel.org>; Fri, 01 Jan 2027 06:14:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798812864; x=1799417664; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ANg4ToroTDaYLciNGICeXiRG3V9tQLEggBafupLWTOQ=;
        b=FkOQV+WSbKuR9cld2hOUt1/cNN/q5hFRURt9hL/lTQdduXMte45/Su9uM9VYcbVp9W
         Bu8tUjjI2HxK9BrG2Ty7ZbhWe3NFqRnqf8x3e+7NXM91I8g9g/DDi0WTGMAy5UIxnJnf
         Wx4iTJ9tyV2Tsef4kNJ/HrJ/oaNMsqYq5854CjHQyBF28mWuf2TP9ulRQrHmQ9O6uMmm
         x4RvnpR/nXOSTAdg1MDyyeFgzSpahI6sbgo6HPh8gYRAy5iYmvKN0wzeCZkitN7YVhxR
         vDgP63qn6C1CvYeaZOcuhGVItYfGM/58LNJf8ZnISSpjBD10SIigcS7CamRo1QpGAaKt
         E0nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798812864; x=1799417664;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ANg4ToroTDaYLciNGICeXiRG3V9tQLEggBafupLWTOQ=;
        b=UuEakSUIXHUHnkJCD83f7vFZK+JDn8/hX47BEQRrW0P3Ct1i8nKX4gfsiBBGArFLbj
         ZHlQNNIwBRvXbdMfNDI0IYJmYaya4WtiLMOBQvsugewo1FT2DUxU4J3nYq04StAIW/tK
         AL48nLmocUb6btj8C9KVMikbWuSE4qyE0hHo2iotktu1SqPH0er678pPrtMLOnB3IMS8
         kND3ogngzWEUAQa8CdBG2cNWySALMtdkLr6g5om2ZyvBBjhppY35emA+cBT6gwt0w5Ce
         nufth3iAf3YzUI3TtZXKSSeJSnFUNmb3LKTqcIuVtjTkqAVUGhnK89wJjZPNnRjGs19J
         eBFQ==
X-Forwarded-Encrypted: i=1; AL+hErEGaGAQ5jkwBc8pQW1jdFd9xEB7rsJFKhr+ZoviCMfl5+oeK96vPJA5RPVjqL5fGWrKEw3QB055m70=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXs8VoupOykM7N68ZEAgeajK2QCeLPgJXttY4j/m6sQb9wO+jL
	9uk8D6Pef8ELtC6xokGcJn2PDdNNVRrluHtrJqoGKitMXCu3r+5RsNlg
X-Gm-Gg: AZFdTZcBOAtP0sZZYZej/Q6yp2Fvh9N9MKJyuCopBuxs8ofiPSnSUNpw822LFZt80h5
	3OxkY2Ya2NXZvfcbT69oUfovhaJtilvz3guJyzl+HdT1oS93FXqkYQFUTrdVhd9fO436hPbAusv
	pdO10EX1Sg9U/GXTq/9krMmQs3SwN8ay+d/dX3gkKX8t3Ly6hzk6mG6xdHsohUEvmy7NHKxEeIP
	ueqtyqxPC4kEpJoIG0z/ZF1wlO0D9EQ++4pFNpLOh2zV3vNOb5docSqNr4ZIYZDcSlBb7etvYk1
	zmA68yL2MKAbeWw6o5Ll0WqYxTT8xrCdmmLpbn03CkHCTPV6d9U8yXgNXRJmT6cMEMRxBF24ZCM
	NGj5yeAfbdgljs8DumtOjRwgAKxa7q8nmoWxY6snEhzPAOcLKBhhgLqfu6VH+JI6TqMK/Ym5Qmn
	1Z3T/bLZl3U1HugK154RUChwPMuf7Yfoxcxt5BP8XK1PView35Kw5Mhmhg5YAhVFNVTBWWVcOJe
	DZKgSiKomqICd06fD+PyXibvbi79jtYCWZg/GZMCVzuqvSDsgwYFk0sDgx9Y1hE5M6ego6dq/Wj
	D6kUxdGBhpCAu58Nsxe3MIeZUuhw7nS4R32wnVBZ+e7Hx5bTzeIhPgRoZWt00MrwmMxajUdHeBK
	vG9CosNJsPbLZ5Rm3azm+3G3ThoxWM6TlaNRaXgJZeE5OpNZ3EG1xNuIGoM3cpbRQbLgnXfjG
X-Received: by 2002:a05:6a00:2293:b0:8c2:5120:4218 with SMTP id d2e1a72fcca58-8f274b9d36bmr22758798b3a.7.1798812863933;
        Fri, 01 Jan 2027 06:14:23 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([89.167.172.7])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460984d9sm28131955b3a.5.2027.01.01.06.14.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:14:23 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	carlos.song@nxp.com,
	rjones@gateworks.com
Subject: [PATCH 3/4] iio: imu: fxos8700: Serialize configuration and sample access
Date: Fri,  1 Jan 2027 23:13:55 +0900
Message-ID: <20270101141356.66-4-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20270101141356.66-1-carsonwhite060@gmail.com>
References: <20270101141356.66-1-carsonwhite060@gmail.com>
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

Regmap serializes individual transfers but a range change spans a
read, a switch to standby, a range write and a restore. A sampling
rate update between the read and the restore can be lost.

Use a per-device mutex for both IIO callbacks. This keeps register
updates together and protects the shared sample buffer from the
bulk read through extraction of the requested axis.

Fixes: 84e5ddd5c46e ("iio: imu: Add support for the FXOS8700 IMU")
Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
In a local KUnit test, two work items each completed 32 updates.
The final scale and rate matched both requests. A separate check
observed the mutex held on all 15 register callbacks exercised.
These tests do not cover every possible interleaving.

Coevon helped trace the driver callbacks. Codex assisted with the
analysis, changes, local tests and write-up. No hardware test.

 drivers/iio/imu/fxos8700_core.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/iio/imu/fxos8700_core.c b/drivers/iio/imu/fxos8700_core.c
index a3d505e94..0f313e836 100644
--- a/drivers/iio/imu/fxos8700_core.c
+++ b/drivers/iio/imu/fxos8700_core.c
@@ -7,6 +7,7 @@
  * TODO: Buffer, trigger, and IRQ support
  */
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/regmap.h>
 #include <linux/bitops.h>
 #include <linux/bitfield.h>
@@ -166,6 +167,8 @@
 struct fxos8700_data {
 	struct regmap *regmap;
 	struct iio_trigger *trig;
+	/* Serialize standby transitions and access to the shared sample buffer. */
+	struct mutex lock;
 	__be16 buf[FXOS8700_DATA_BUF_SIZE] __aligned(IIO_DMA_MINALIGN);
 };
 
@@ -546,6 +549,8 @@ static int fxos8700_read_raw(struct iio_dev *indio_dev,
 	int ret;
 	struct fxos8700_data *data = iio_priv(indio_dev);
 
+	guard(mutex)(&data->lock);
+
 	switch (mask) {
 	case IIO_CHAN_INFO_RAW:
 		ret = fxos8700_get_data(data, chan->type, chan->channel2, val);
@@ -572,6 +577,8 @@ static int fxos8700_write_raw(struct iio_dev *indio_dev,
 {
 	struct fxos8700_data *data = iio_priv(indio_dev);
 
+	guard(mutex)(&data->lock);
+
 	switch (mask) {
 	case IIO_CHAN_INFO_SCALE:
 		return fxos8700_set_scale(data, fxos8700_to_sensor(chan->type),
@@ -692,6 +699,7 @@ int fxos8700_core_probe(struct device *dev, struct regmap *regmap,
 	data = iio_priv(indio_dev);
 	dev_set_drvdata(dev, indio_dev);
 	data->regmap = regmap;
+	mutex_init(&data->lock);
 
 	ret = fxos8700_chip_init(data, use_spi);
 	if (ret)
