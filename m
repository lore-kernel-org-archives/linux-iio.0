Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339867;
	b=wffEUN4SohtivfVKfULf3ZjCTBjhnNdI4Qv5ardljTLYPySbG33GAedva9swuna7KZJY
	 QFL4jMUbJSVKmzxfFRjGHk8uh9JzcX3T/EEckN0WMW/wppyHUnBZxKr23N1HhiOX+uxMp
	 W/G1LLOEATNf2eD4YgSJF0M0moiiOWHr+FVjL1JIiLCx4BgqK+Riu8+iyZD1KPNlO74gg
	 xZSyiCnwwXFHIOE48QH5Fn/r0GPR/y1QNncbMuD9KgBFDoFX+8TtNFHesU7nA6RLljnSW
	 InarpCZX2z3m74r4SjGz9oPDYGQntgWb8lWrBCQ5ukIxsS5huHafUkBNCpue2vLkB/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lsgCZtgrRbj3ajtnnrOyBki0Tu767W0NMp3p7zDLlFw=;
	b=xCLv3kcfT07RBeAKdPs0mMWrv8L/k+DeKvqyOFbrT7ne0yEcE98X4b/N0+G4flCrUyYd
	 yN4MFLKpVgOFYMKefYHv7SFVeZ4nb28gFAlgb8UPG7eCmEPq8hrTB/EUDDQGZ8EeTrQlS
	 PcHU7dXj0guDAQkOi7r4cCTHopPccM6JvvPlhCIjO3lXh58wLnVgyzjGikppNVm1zGJRT
	 ucXwS9P23Dn8aWfblLRYnjMZsFlUpCFt2T5WSXfNqqx2ldJR+l1VXE8u0kebqNOIXeQXk
	 7P05FUTbcBM1ubhT+9wq8ksJcPDT8Wpzy7fA48Qzk1+QRayj4tyHAnKeC/WkaNyTwCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SdJcGl3v;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6712C606A324
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 13:04:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6712C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SdJcGl3v
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so389721a91.0
        for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 05:04:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797339867; x=1797944667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lsgCZtgrRbj3ajtnnrOyBki0Tu767W0NMp3p7zDLlFw=;
        b=SdJcGl3vJ+EiZdaJ3yvNt6xVsXoULzE10hjo8Vu9iPV24OKJeHCBO6SJYmIIWBfFmF
         MnhVweqd2fM6rq9XVcu1dmXsFN9JXCZ4jJW1z1U1Z+8200WnFvYuquCg0kDsc5FLkJf9
         fqpQ5uyuobR8cIi/l/kN02FJeWPKJXHINps4MoneSznfVZ+FZK6XDEd0DU/WUZ/0tVCS
         rRQYHq3fG5gnarKtnbeZYf5LAqpGMFl6UDc+KYWksk+MfH69WCNI4dBoPqHVLfmW/Bjv
         XC6VyF5i249mTNzUmC3/wn9Odi4+HsE+QPDrrpguhATeMJ8/UbvSWPU7oam7PzK1/alp
         H5WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339867; x=1797944667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lsgCZtgrRbj3ajtnnrOyBki0Tu767W0NMp3p7zDLlFw=;
        b=JwWqfVbs882HDgXijKAShtQNonECt5Golsiv8m2IH0v0h+J2D236w5tppfdUee5wR7
         eWd2wGTjLlx2HEErxlYzPVBsG6GH+lAUnWahFKoimVlNI9t+IfB8MWot+/B745MYcgPm
         YjxJ9eJlum07Zf1NlR1yEL49p1gyLlP8OLPyaDYXcLc+yomQVe8XsIEFmLVB/9E+f0mU
         cOLtYIyYZg+fkuSZwLzZrb3HvCPJKLeQbbTQaa6A4qFBMVFUlatAu9xyaRcotgwbTucx
         GRLe1X3ArTOtFQWAVp+FeSRIiBsHM1WkmASiANVOMZ9IdtaiTH0af2B/quE30sve3JUl
         63Lg==
X-Forwarded-Encrypted: i=1; AL+hErHS6ZMHS8zl9c/OAbfwEWUL++iTGyDSxbL9KEfgk5dmBGNfbtrgBu+6dWxECuKf1wvEwIMQHWFPdI8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFT2fl/mPDNzlcE3CaiQXs/zOOaJCv/Ve1iMxjdZFQtHMgWwsg
	+o6/qLO7H0Mrtm5l8hm/FKTRdGokOiuqbLLXX1d1/Y5P5uiETv6vaKp2
X-Gm-Gg: AZFdTZc1GQYptJibLPuuNkRjQJF+jYXXe7Rk/QeYBvEk+TTAoURoLNC39/BDJhwLrFl
	eF10MxrhhyAWUHBEkyHoP65zVI3zBlia+6o1FsPC/LBibNZ9Pak52DkDbTbiqkVIev7vtMit5T1
	TPQubmzXDfySgWUO16iOy2ZlGQUHY6unm+ljI22BeGRYI+BZox2vawNzFISQbWaE0zk9zQRy/9Y
	i4TVOTv3Ic8J6njrfEJd/o2ak75bHcHriQk8FBcAUWZN7zZv1SDcIYAxiEl0apYdpZWTdpKju1Y
	WltE7W7KCzTfa4h54acUoYvxj0ylcHab3ko9w1qG7M1DiVqBw0mvKic4/S61LgI8tdT/fPZdpsx
	4VgW5v8B2npDCt5K8jvXJVoz3fpHK0ufzOcJMqrQfDdRktcUPcu67mFKukpQVPJ6MLj3bUNnmcz
	tLLXpyUqEJ/JC+CNkJDX4QlShdgufY/YlfQAEVvM+QUgYgS3XT8B+9ZbYfAcbBThef2bCp5TQ/X
	+L/v8yPDgMRwFUM/aNZTvAw4BX95onUM1/Xq30SnMdDu5xCjgFi2erTVJVPKdCvmGMVTNePhscb
	gWt6RNElWqF9u4j6mJg8zyLaoX1p256jLHu/8JKsJmua5YwdQaQQhahjyyyaVZhC40SGzdwv5y7
	biwFHne4vURu3hx4=
X-Received: by 2002:a17:90b:2750:b0:3b0:91ce:672e with SMTP id 98e67ed59e1d1-3b93135c45emr1989598a91.17.1797339866648;
        Tue, 15 Dec 2026 05:04:26 -0800 (PST)
Received: from Vicious.localdomain ([103.37.82.147])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95e13sm3931458a91.5.2026.12.15.05.04.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:04:26 -0800 (PST)
From: Ashmit Kumar <work.ashmitkumar@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>
Cc: Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	David Lechner <dlechner@baylibre.com>,
	Dan Carpenter <error27@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Ashmit Kumar <work.ashmitkumar@gmail.com>
Subject: [PATCH v3 1/2] staging: iio: addac: adt7316-spi: Fix DMA-unsafe stack buffers in SPI transfers
Date: Tue, 15 Dec 2026 13:03:45 +0000
Message-ID: <20261215130347.3369-2-work.ashmitkumar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215130347.3369-1-work.ashmitkumar@gmail.com>
References: <20261212120144.6836-1-work.ashmitkumar@gmail.com>
 <20261215130347.3369-1-work.ashmitkumar@gmail.com>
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

In adt7316_spi_multi_read() and adt7316_spi_multi_write(), stack-allocated
buffers (cmd and buf) are passed directly to spi_write(). Because SPI
controllers may perform DMA directly on spi_write() buffers, passing stack
memory is not DMA-safe and can trigger DMA-API warnings or corrupt memory
when CONFIG_VMAP_STACK is enabled.

Add a per-device struct adt7316_spi_state allocated via devm_kzalloc()
with an IIO_DMA_MINALIGN-aligned transfer buffer, protect buffer accesses
with a per-device mutex (devm_mutex_init() and guard(mutex)), and use
st->buf with spi_write().

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Ashmit Kumar <work.ashmitkumar@gmail.com>
---
 drivers/staging/iio/addac/adt7316-spi.c | 74 +++++++++++++++++--------
 1 file changed, 51 insertions(+), 23 deletions(-)

diff --git a/drivers/staging/iio/addac/adt7316-spi.c b/drivers/staging/iio/addac/adt7316-spi.c
index 459dd7416b1d..64b3d41b3fb3 100644
--- a/drivers/staging/iio/addac/adt7316-spi.c
+++ b/drivers/staging/iio/addac/adt7316-spi.c
@@ -6,11 +6,15 @@
  * Copyright 2010 Analog Devices Inc.
  */
 
+#include <linux/cleanup.h>
 #include <linux/device.h>
+#include <linux/iio/iio.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/interrupt.h>
+#include <linux/mutex.h>
 #include <linux/spi/spi.h>
+#include <linux/string.h>
 
 #include "adt7316.h"
 
@@ -18,33 +22,44 @@
 #define ADT7316_SPI_CMD_READ		0x91
 #define ADT7316_SPI_CMD_WRITE		0x90
 
+struct adt7316_spi_state {
+	struct spi_device *spi;
+	struct mutex lock; /* serialize SPI transfer buffer access */
+	/*
+	 * DMA (thus cache coherency maintenance) requires the
+	 * transfer buffers to live in their own cache lines.
+	 */
+	u8 buf[ADT7316_REG_MAX_ADDR + 2] __aligned(IIO_DMA_MINALIGN);
+};
+
 /*
  * adt7316 register access by SPI
  */
 
 static int adt7316_spi_multi_read(void *client, u8 reg, u8 count, u8 *data)
 {
-	struct spi_device *spi_dev = client;
-	u8 cmd[2];
+	struct adt7316_spi_state *st = client;
 	int ret;
 
 	if (count > ADT7316_REG_MAX_ADDR)
 		count = ADT7316_REG_MAX_ADDR;
 
-	cmd[0] = ADT7316_SPI_CMD_WRITE;
-	cmd[1] = reg;
+	guard(mutex)(&st->lock);
 
-	ret = spi_write(spi_dev, cmd, 2);
+	st->buf[0] = ADT7316_SPI_CMD_WRITE;
+	st->buf[1] = reg;
+
+	ret = spi_write(st->spi, st->buf, 2);
 	if (ret < 0) {
-		dev_err(&spi_dev->dev, "SPI fail to select reg\n");
+		dev_err(&st->spi->dev, "SPI fail to select reg\n");
 		return ret;
 	}
 
-	cmd[0] = ADT7316_SPI_CMD_READ;
+	st->buf[0] = ADT7316_SPI_CMD_READ;
 
-	ret = spi_write_then_read(spi_dev, cmd, 1, data, count);
+	ret = spi_write_then_read(st->spi, st->buf, 1, data, count);
 	if (ret < 0) {
-		dev_err(&spi_dev->dev, "SPI read data error\n");
+		dev_err(&st->spi->dev, "SPI read data error\n");
 		return ret;
 	}
 
@@ -53,25 +68,25 @@ static int adt7316_spi_multi_read(void *client, u8 reg, u8 count, u8 *data)
 
 static int adt7316_spi_multi_write(void *client, u8 reg, u8 count, u8 *data)
 {
-	struct spi_device *spi_dev = client;
-	u8 buf[ADT7316_REG_MAX_ADDR + 2];
-	int i, ret;
+	struct adt7316_spi_state *st = client;
+	int ret;
 
 	if (count > ADT7316_REG_MAX_ADDR)
 		count = ADT7316_REG_MAX_ADDR;
 
-	buf[0] = ADT7316_SPI_CMD_WRITE;
-	buf[1] = reg;
-	for (i = 0; i < count; i++)
-		buf[i + 2] = data[i];
+	guard(mutex)(&st->lock);
+
+	st->buf[0] = ADT7316_SPI_CMD_WRITE;
+	st->buf[1] = reg;
+	memcpy(&st->buf[2], data, count);
 
-	ret = spi_write(spi_dev, buf, count + 2);
+	ret = spi_write(st->spi, st->buf, count + 2);
 	if (ret < 0) {
-		dev_err(&spi_dev->dev, "SPI write error\n");
+		dev_err(&st->spi->dev, "SPI write error\n");
 		return ret;
 	}
 
-	return ret;
+	return 0;
 }
 
 static int adt7316_spi_read(void *client, u8 reg, u8 *data)
@@ -90,14 +105,15 @@ static int adt7316_spi_write(void *client, u8 reg, u8 val)
 
 static int adt7316_spi_probe(struct spi_device *spi_dev)
 {
+	struct adt7316_spi_state *st;
 	struct adt7316_bus bus = {
-		.client = spi_dev,
 		.irq = spi_dev->irq,
 		.read = adt7316_spi_read,
 		.write = adt7316_spi_write,
 		.multi_read = adt7316_spi_multi_read,
 		.multi_write = adt7316_spi_multi_write,
 	};
+	int ret;
 
 	/* don't exceed max specified SPI CLK frequency */
 	if (spi_dev->max_speed_hz > ADT7316_SPI_MAX_FREQ_HZ) {
@@ -106,6 +122,18 @@ static int adt7316_spi_probe(struct spi_device *spi_dev)
 		return -EINVAL;
 	}
 
+	st = devm_kzalloc(&spi_dev->dev, sizeof(*st), GFP_KERNEL);
+	if (!st)
+		return -ENOMEM;
+
+	st->spi = spi_dev;
+
+	ret = devm_mutex_init(&spi_dev->dev, &st->lock);
+	if (ret)
+		return ret;
+
+	bus.client = st;
+
 	/*
 	 * The device powers up in I2C mode. Switching to SPI mode
 	 * requires sending a sequence of SPI writes as described in
@@ -118,9 +146,9 @@ static int adt7316_spi_probe(struct spi_device *spi_dev)
 	 *
 	 * TL;DR: Do not change this!
 	 */
-	adt7316_spi_write(spi_dev, 0, 0);
-	adt7316_spi_write(spi_dev, 0, 0);
-	adt7316_spi_write(spi_dev, 0, 0);
+	adt7316_spi_write(st, 0, 0);
+	adt7316_spi_write(st, 0, 0);
+	adt7316_spi_write(st, 0, 0);
 
 	return adt7316_probe(&spi_dev->dev, &bus, spi_dev->modalias);
 }
-- 
2.43.0

