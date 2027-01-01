Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798789925;
	b=ovTrKv6dalrf5W3dFZV44sAC5UMIFxa38ADdb0tARGEn4Jpsg+VMHl/tv94PNP1WoBHr
	 qTA7aFKthsPi+jELpBlmD6zrmAD4WQl1ID/fwPyRc58qjwSdnSxv0Bep6+m4m+UtFCP+b
	 K6oxzo4VPpsCCzHJyDiIQBSQhoCRUYufB720qNQ8+Dc70DDW7LVJkGso2aGy50s6cq0tH
	 MhoPbvRK0h7t0YYBo4X7DQaUHf6es7Un2aJGaV3J+MxMNQHUxiAnVwwRJ01wOKIqhM2tu
	 HwOpzTBCSrhk4CWAXFB5LhG/BdYaqrE05xdOpLBzQHlJbJ5G1/x7uB3RdDP55hr0R2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798789925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PgGIiSGQNFAWYwJiK9GhI5JAPxIgUZLTHV97Mkb679w=;
	b=lAPQ+5FfEd1QF6314lM2Hh1NThiGWWOII7TI+FDUUXCqbGmFFWqrDQIUtHS6Aq43hFl7
	 6EkoC58qqLIj1LcU31K44PGC7SAKWR8EPQgImZRcgchZ5je6WmmLL4EVSQUkfByCS9/dI
	 3iHrzTinoCnZYla7qUnoBfpWuS0HqXQujMQw68CUxs+/saQDMZeldd8dvE+FmP6geZjX5
	 88iRpNjSTHjCxsnK48XxgEGZPBq2a66DB6s4BzyC3TFxQ2BhpsEqJ93WU6TXVYdK5+296
	 FBSS7Q9OxL0Uey21F+/wr4kLkzwRLSSFSUeOUYDWc5CPCKIIT88Jp0bKV5OjbQQQ+Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="TLSwyg/R";
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62850606A31F
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 07:52:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62850606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TLSwyg/R
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3c3d6b90f8eso44705391fa.2
        for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 23:52:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798789923; x=1799394723; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PgGIiSGQNFAWYwJiK9GhI5JAPxIgUZLTHV97Mkb679w=;
        b=TLSwyg/R9nCdwZIj4TCWVjj547V4YAvakOrkwk9AAegSjtqdT4lJ0ByB6v0q53Bpka
         j2wIMhDdxd82sSMZuQ+2IhDuE2k8c05MPIUnYGurATbXJM1QBPB95CdWb+JWGaFASX6i
         O51NuOc0Qih1bgoN7oW51L6TcksQZpmP/O/vEl9xZpYjbnuWFwH8O/HFJyfZ9ZAGd0/m
         D7aghjRngJqjZ9bY+kSXddjuTzFReJTRxhkd0/MordU6dhttTeB8W3ojfRRe8UIwWDnh
         vLuwqvsm3bTfpj0At5T+x9ig+ouJrpEktgkDiO7BspvMw7WziLMs/cQUQiPdwDENOacD
         0WwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798789923; x=1799394723;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PgGIiSGQNFAWYwJiK9GhI5JAPxIgUZLTHV97Mkb679w=;
        b=I/CaWWdLzPBcRbHCfyGg/cbpe3tBuTTvljzbrdTMbrIUv3hUQzMeHY3AOCbXZDsvrk
         uzWUQGKylqBnOZvzHJ3xWGvsKHCHphNVHcS/mOBqVXyB8FoHCpyjX5N5xLhUPENnVis8
         Dd8tKhUGAB2b2HT9L4EkZ4QpqAALhcvMhrJJzbuCPHuNjLswNbqt7nFT34TdU8HqzBmp
         U6zey9VMc3YtOSjLO2UY557/pEno/o7/lhSB4Gj0tyyvj3c/dW+erMVi8qI3cRHlZfzU
         OV44xIHlE6UEXzEQA5wuOFpMYhv3tGLdhWRij0vxxYYQi/p+eHwWlxWpzwK9SEyxjrB6
         JXrQ==
X-Forwarded-Encrypted: i=1; AL+hErHZJm0sVDBZRfmAvsdM4WueY74LvKOYvADHtvK9FxxlBSLaCjR0Vs8TTvzatzPk3MNT6LFgRf3rh0k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvzn/Vq3QYnkX1zO87tigoEEKVrDXFSS68oZqkySsnq90c5/aT
	fefEXMTI4CIUg8SN5+uKAydgRmQk0s7oDeE0NKYKRMpZRX5nDnJHtDfz
X-Gm-Gg: AZFdTZcrD1jELqRdnKLLZ+0VLYNJcDhclnX5fPpE2XuNfNR3jVdL6By7IPyOQHBBrm/
	e+jzdTOl1GqA5IOKjn9n6n9USa+rnNb16Xn5QYaXcmx4Kt6pnaR3uL6mhJHBbwOOPnOL6UMyq45
	TYO8ooesrUH1JZD0BoznC/grMwDdMX+MY2QEDIN1V9rgVB4ucQaJu7off9OpN8PxhzPkER35zHj
	1Fg0VjA3tw2NGaIFmIhfJl/MPDLQG2YXXsHf+xWkUfK/6GzQ/EGqsIL5Vo+cxRnoIW18qxJjWLh
	K6AqTgqMItpZuot7Q7pTRARd3POWWyjJ8F55Fgb8+VBQRmaZdeTwDJzRi14YuFb/f2hyg4dURhI
	WjId8+uPIhZCZ5HgnJue4vwKadaLX6r9FCOh1YfocKDjSzAP/q7zT3NVKPjxcO/HyQ+5bsGl7eY
	9miwpBKtnIWcXOxcZofs4eQLu8UjStZCU7WLwksYr5owIYapdR4PfKySjmnf9s1ZwgL8ACS9s5y
	VIZESo/MMCLqLGPKHZqBtLS2HZcWah7D2rfF2v5taa50GVbnaxCUkpVi7rn2l7bqwWuVeklqs+m
	ueHwNms+F+brhz8jZCGsV19t6uu7S7u7K5kXC5M5RWrj1y2rxuY=
X-Received: by 2002:a05:651c:a336:b0:3b0:22b1:5f63 with SMTP id 38308e7fff4ca-3c253b5a0b4mr64535331fa.14.1798789923096;
        Thu, 31 Dec 2026 23:52:03 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c775898a2asm48940391fa.28.2026.12.31.23.52.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:52:02 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	linux-iio@vger.kernel.org
Subject: [PATCH] iio: magnetometer: yas530: Handle runtime resume failures
Date: Fri,  1 Jan 2027 11:45:57 +0400
Message-Id: <20270101074557.408-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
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

YAS530 raw and buffered reads can measure after runtime resume
fails to enable supplies or initialize the sensor. Remove can then
disable regulator references already released by the failed resume.

Return resume errors before measurement and enable runtime PM before
IIO registration. Add PM and supply cleanup on registration failure.
If remove cannot resume a SUSPENDED device, skip its final bulk
disable. Propagate a regulator disable error from runtime suspend.

AI helped review and draft the changes. QEMU/KUnit covered read, probe,
remove and suspend faults with a shared supply counter; it did not test
two-rail rollback or physical hardware.

Fixes: de8860b1ed47 ("iio: magnetometer: Add driver for Yamaha YAS530")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---

diff --git a/drivers/iio/magnetometer/yamaha-yas530.c b/drivers/iio/magnetometer/yamaha-yas530.c
index f9afe9a59464..6f695912c91b 100644
--- a/drivers/iio/magnetometer/yamaha-yas530.c
+++ b/drivers/iio/magnetometer/yamaha-yas530.c
@@ -622,7 +622,9 @@ static int yas5xx_read_raw(struct iio_dev *indio_dev,
 	switch (mask) {
 	case IIO_CHAN_INFO_PROCESSED:
 	case IIO_CHAN_INFO_RAW:
-		pm_runtime_get_sync(yas5xx->dev);
+		ret = pm_runtime_resume_and_get(yas5xx->dev);
+		if (ret)
+			return ret;
 		ret = ci->get_measure(yas5xx, &t, &x, &y, &z);
 		pm_runtime_put_autosuspend(yas5xx->dev);
 		if (ret)
@@ -662,7 +664,11 @@ static void yas5xx_fill_buffer(struct iio_dev *indio_dev)
 	s32 t, x, y, z;
 	int ret;
 
-	pm_runtime_get_sync(yas5xx->dev);
+	ret = pm_runtime_resume_and_get(yas5xx->dev);
+	if (ret) {
+		dev_err(yas5xx->dev, "error resuming device\n");
+		return;
+	}
 	ret = ci->get_measure(yas5xx, &t, &x, &y, &z);
 	pm_runtime_put_autosuspend(yas5xx->dev);
 	if (ret) {
@@ -1394,6 +1400,7 @@ static int yas5xx_probe(struct i2c_client *i2c)
 	struct device *dev = &i2c->dev;
 	struct yas5xx *yas5xx;
 	const struct yas5xx_chip_info *ci;
+	bool pm_needs_suspend = false;
 	int id_check;
 	int ret;
 
@@ -1488,19 +1495,27 @@ static int yas5xx_probe(struct i2c_client *i2c)
 		goto assert_reset;
 	}
 
-	ret = iio_device_register(indio_dev);
+	/* Take runtime PM online */
+	pm_runtime_get_noresume(dev);
+	ret = pm_runtime_set_active(dev);
 	if (ret) {
-		dev_err_probe(dev, ret, "device register failed\n");
+		pm_runtime_put_noidle(dev);
 		goto cleanup_buffer;
 	}
-
-	/* Take runtime PM online */
-	pm_runtime_get_noresume(dev);
-	pm_runtime_set_active(dev);
 	pm_runtime_enable(dev);
 
 	pm_runtime_set_autosuspend_delay(dev, YAS5XX_AUTOSUSPEND_DELAY_MS);
 	pm_runtime_use_autosuspend(dev);
+
+	ret = iio_device_register(indio_dev);
+	if (ret) {
+		dev_err_probe(dev, ret, "device register failed\n");
+		pm_runtime_disable(dev);
+		pm_runtime_put_noidle(dev);
+		pm_needs_suspend = true;
+		goto cleanup_buffer;
+	}
+
 	pm_runtime_put(dev);
 
 	return 0;
@@ -1511,6 +1526,8 @@ assert_reset:
 	gpiod_set_value_cansleep(yas5xx->reset, 1);
 reg_off:
 	regulator_bulk_disable(ARRAY_SIZE(yas5xx->regs), yas5xx->regs);
+	if (pm_needs_suspend)
+		pm_runtime_set_suspended(dev);
 
 	return ret;
 }
@@ -1520,6 +1537,7 @@ static void yas5xx_remove(struct i2c_client *i2c)
 	struct iio_dev *indio_dev = i2c_get_clientdata(i2c);
 	struct yas5xx *yas5xx = iio_priv(indio_dev);
 	struct device *dev = &i2c->dev;
+	int ret;
 
 	iio_device_unregister(indio_dev);
 	iio_triggered_buffer_cleanup(indio_dev);
@@ -1528,11 +1546,15 @@ static void yas5xx_remove(struct i2c_client *i2c)
 	 * also call pm_runtime* functions and race with our disable
 	 * code. Disable PM runtime in orderly fashion and power down.
 	 */
-	pm_runtime_get_sync(dev);
-	pm_runtime_put_noidle(dev);
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret)
+		dev_warn(dev, "failed to resume before removal: %d\n", ret);
+	else
+		pm_runtime_put_noidle(dev);
 	pm_runtime_disable(dev);
 	gpiod_set_value_cansleep(yas5xx->reset, 1);
-	regulator_bulk_disable(ARRAY_SIZE(yas5xx->regs), yas5xx->regs);
+	if (!pm_runtime_status_suspended(dev))
+		regulator_bulk_disable(ARRAY_SIZE(yas5xx->regs), yas5xx->regs);
 }
 
 static int yas5xx_runtime_suspend(struct device *dev)
@@ -1541,9 +1563,7 @@ static int yas5xx_runtime_suspend(struct device *dev)
 	struct yas5xx *yas5xx = iio_priv(indio_dev);
 
 	gpiod_set_value_cansleep(yas5xx->reset, 1);
-	regulator_bulk_disable(ARRAY_SIZE(yas5xx->regs), yas5xx->regs);
-
-	return 0;
+	return regulator_bulk_disable(ARRAY_SIZE(yas5xx->regs), yas5xx->regs);
 }
 
 static int yas5xx_runtime_resume(struct device *dev)
-- 
2.34.1

