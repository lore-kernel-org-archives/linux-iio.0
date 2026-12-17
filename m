Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510639;
	b=X6J2etiJfb07frQyBvZX2lg3VbRVt5Gy/Do4AKxN3tHQY+4POLtZaDHmDBm5scqWRsvd
	 uIIB8DBD+F7hJBqVVib31k7xaJUWEoSM73/cezSahXEs0q2DDBftOTczGoA0NMg7CVzFW
	 yw2oih9iU4dnak5EOury7kmZC5TQRixmfpbx9hm5H7o9UXdc4GAJ1u/2XX02vBwYTKpQn
	 eBHhFQ9qVEw8Yl4xOOXg6ZT0iwm8Aiq+iInKXAE9oRO34fIwLZyCsQzrLGIVXwRq5OnH6
	 5sWvump/3bb4v00vzYMUWfvPv8stk+Z/DJ+mu1+fxbe4crWDGWQ4HH5JQQzY9HTICyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pLdBmz65/T2bY7NkcsswysSVpYQN3SphV5hrDPy9GLQ=;
	b=ToD1Gn7IakYA1LKWkd2Bvxs9GFX1Ls+cwJAWg4I8IhiYIXlihSHDFqfcU8+4TqnZvXR0
	 mLdfrmMfZQVz2CKGz74nSPbLJ58pRNsxFKtDgl8sAd0q4wRLAOCqDz7v9G4XH02hmwIX8
	 0yCkY8OuOpCViE3+MLMIOEHbfPfxGjxqvoML5/AivluelEb1rkSHq+lllZO4TjBraiHux
	 /wtxdSbikqomqrMV3RXClgCcLWoVlitilrWkZ91FL7fIvnwbkkYNOGVk89nIx7ZIGZmUj
	 rVivq5vimIsYA9TuDu3Jwb6igtRCgG0eZXQD38iNKSggqeVaCBjbsUIj9QdDyRgazgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JcusQ8/g";
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91FBB606A32D
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 12:30:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91FBB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JcusQ8/g
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b95ca1837dso268723a91.3
        for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 04:30:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797510638; x=1798115438; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pLdBmz65/T2bY7NkcsswysSVpYQN3SphV5hrDPy9GLQ=;
        b=JcusQ8/gLbbnVSytimDIh6XQ/p9UTXPdicZzqSR/KxlqqVSRtPENqlGUix+4K9vWF1
         OaO8u7+dZ13lztsG+c6tRHhxR2RvjeQqXJekA9gF607qEVQuehyIcwF6ShFQbQxJpd11
         CDAtAQpwDJOzGbN7Cw6FMS/tFq66eYPp63pCFTGTnulcqvpLZkeOG0y/qK2V5hwaA+A/
         KruEZgalMHxsYWxZb1RD6SflLTFF8HMwllxM6vpleIk+ezjYD1QekUAHQDCXxEKdKMvy
         QspT4uXpmof21/jOxxWC+UB/36yReR/A76f0D0548NYTma4aEmUhjCMVhm6ixwdIQfIf
         rfXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510638; x=1798115438;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pLdBmz65/T2bY7NkcsswysSVpYQN3SphV5hrDPy9GLQ=;
        b=fw4m+omp0WSU95+hCfDn/jyl/ywJRpMtu+XoCLInMVo5CgVeWqvmR/eFfuYb3/W4rD
         dgRnR5G+NKUs8h8vXodkePSlRT8WQQkX1RiQAzG5ZnXUb25YDpS54v8hk7RH7H8OEYrD
         JJtlkJPqt9w/7KsYg4tBM72iK+KBIV0uU+m3CVI5d6P/fTAMusEdF+RqHfLSkSKYxA3z
         QfTaJtf21I0hESW8CUKL/CWrqSmdarTTKPn8q5bG/mIP/4H1i+zFOwKuH1kJtVqzOUr9
         9iKwkmwcq4jy1WpiE5ZhtrgN4qSNxeFwUmZPE7lIIJ0c52F5M0R0w38tELm/rlSq0kjM
         YiOA==
X-Forwarded-Encrypted: i=1; AL+hErEZHOGoJOe+ZcU2JJo6wnddvwxygdvfqo69zTQ0SBF1KaKZqHznr3sS/mwHkmvSTo4heqovTYPf5lU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHF/FjXus2TjB6PaMaidvurY/8HIGaLMmM/GGfZftv++CJ5c730
	A47zx3hc1QjkMS/yczTgwmLZPF5wHdFAdzaJ1IZ8cPsfVBuPHQN9knzT
X-Gm-Gg: AZFdTZda+HFlbP7A36Z6RR+D1l04RAyvbYwB5Er5864ni502xQlqqfqPMcJt5xmwLUS
	wBH/mL8iG/0C2tGAG8a7a99kDxrIxw+kKj6uO0t+Piz5akgm+qNnF1p5PF21BrpzVDmmFRrtjzr
	1+2vyzYvxVByBcboo+3v/BAZJrnDuyY3RCX5qu5k7nSRFqPgBIrwmLkMSK8FrC6guYg6kMxHKAm
	8USx3UquieaLoz9TrOIT2S0XGq1IQM7aei3OOZqTw4J7tn720cc6DoYDrFJM64mjT0eG6nkI5oD
	k7jodFCFSuPf3k+PneqLbLJ6ZIv7S8sEtQ5KqGMkx2JJd9DCDbpcVBDL9BBaI04hPpsS1GqzJtE
	I38FT5fYiTzhXDAKpmjb3KHl+mzlUUAGua+E8Q+6IoirICsLJk9zpZl2hBzYTI8U368WOl28bsJ
	RJTM3KOR666sxLE0SZTgnvGf9LyNH7N6RSGCZtiXaHNqqC5RComcoysvz+2WB49qhBbw4bUNTju
	UbnDNVDRkZ0MRSjSYE9vBfDCblAWUnDLZwalLL2f8NOEY/n5/k0AJT90HiP430jcvnL8gSVOiA+
	gb5rK3NJGuBYOGm25MsgfTnTzcj4BeeGMD6Vjk8hdIohZAxAoW7RsttSH0Y4yAcn55bFkg==
X-Received: by 2002:a17:90b:5284:b0:3b8:b73b:7338 with SMTP id 98e67ed59e1d1-3b9702562acmr1345546a91.32.1797510637513;
        Thu, 17 Dec 2026 04:30:37 -0800 (PST)
Received: from Vicious.localdomain ([103.37.82.147])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970579fsm8350627b3a.20.2026.12.17.04.30.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:30:37 -0800 (PST)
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
Subject: [PATCH] staging: iio: addac: adt7316: convert to regmap
Date: Thu, 17 Dec 2026 12:30:01 +0000
Message-ID: <20261217123001.61079-1-work.ashmitkumar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215130347.3369-1-work.ashmitkumar@gmail.com>
References: <20261215130347.3369-1-work.ashmitkumar@gmail.com>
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

Replace the custom struct adt7316_bus abstraction (including the unused
multi_read and multi_write callbacks) with regmap across adt7316,
adt7316-i2c, and adt7316-spi:

- Update Kconfig to select REGMAP and REGMAP_I2C.
- Pass struct regmap * and irq directly to adt7316_probe(), and convert
  all chip->bus.read/write callers in adt7316.c to regmap_read/write().
- Convert adt7316-i2c.c to devm_regmap_init_i2c().
- Convert adt7316-spi.c to devm_regmap_init() using a custom regmap_bus
  with a per-device devm_kzalloc()'d DMA-aligned buffer (tx_buf aligned to
  IIO_DMA_MINALIGN, followed by rx_buf), replacing the stack-allocated
  SPI buffers and removing spi_write_then_read().

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Ashmit Kumar <work.ashmitkumar@gmail.com>
---
Compile and sparse tested (make W=1 C=2) on x86_64.
Link: https://lore.kernel.org/linux-iio/20261212120144.6836-1-work.ashmitkumar@gmail.com/

 drivers/staging/iio/addac/Kconfig       |   2 +
 drivers/staging/iio/addac/adt7316-i2c.c |  95 ++--------------
 drivers/staging/iio/addac/adt7316-spi.c | 118 ++++++++++++--------
 drivers/staging/iio/addac/adt7316.c     | 142 ++++++++++++------------
 drivers/staging/iio/addac/adt7316.h     |  16 +--
 5 files changed, 159 insertions(+), 214 deletions(-)

diff --git a/drivers/staging/iio/addac/Kconfig b/drivers/staging/iio/addac/Kconfig
index b7c3c4a7dfe4..77c41e322ab4 100644
--- a/drivers/staging/iio/addac/Kconfig
+++ b/drivers/staging/iio/addac/Kconfig
@@ -7,6 +7,7 @@ menu "Analog digital bi-direction converters"
 config ADT7316
 	tristate "Analog Devices ADT7316/7/8 ADT7516/7/9 temperature sensor, ADC and DAC driver"
 	depends on GPIOLIB || COMPILE_TEST
+	select REGMAP
 	help
 	  Say yes here to build support for Analog Devices ADT7316, ADT7317, ADT7318
 	  and ADT7516, ADT7517, ADT7519 temperature sensors, ADC and DAC.
@@ -28,6 +29,7 @@ config ADT7316_SPI
 config ADT7316_I2C
 	tristate "support I2C bus connection"
 	depends on I2C && ADT7316
+	select REGMAP_I2C
 	help
 	  Say yes here to build I2C bus support for Analog Devices ADT7316/7/8
 	  and ADT7516/7/9.
diff --git a/drivers/staging/iio/addac/adt7316-i2c.c b/drivers/staging/iio/addac/adt7316-i2c.c
index 98f2e23c6a4b..c1d545e137ea 100644
--- a/drivers/staging/iio/addac/adt7316-i2c.c
+++ b/drivers/staging/iio/addac/adt7316-i2c.c
@@ -7,87 +7,19 @@
  */
 
 #include <linux/device.h>
+#include <linux/err.h>
 #include <linux/kernel.h>
 #include <linux/i2c.h>
 #include <linux/interrupt.h>
 #include <linux/module.h>
+#include <linux/regmap.h>
 
 #include "adt7316.h"
 
-/*
- * adt7316 register access by I2C
- */
-static int adt7316_i2c_read(void *client, u8 reg, u8 *data)
-{
-	struct i2c_client *cl = client;
-	int ret;
-
-	ret = i2c_smbus_write_byte(cl, reg);
-	if (ret < 0) {
-		dev_err(&cl->dev, "I2C fail to select reg\n");
-		return ret;
-	}
-
-	ret = i2c_smbus_read_byte(client);
-	if (ret < 0) {
-		dev_err(&cl->dev, "I2C read error\n");
-		return ret;
-	}
-
-	*data = ret;
-
-	return 0;
-}
-
-static int adt7316_i2c_write(void *client, u8 reg, u8 data)
-{
-	struct i2c_client *cl = client;
-	int ret;
-
-	ret = i2c_smbus_write_byte_data(cl, reg, data);
-	if (ret < 0)
-		dev_err(&cl->dev, "I2C write error\n");
-
-	return ret;
-}
-
-static int adt7316_i2c_multi_read(void *client, u8 reg, u8 count, u8 *data)
-{
-	struct i2c_client *cl = client;
-	int i, ret;
-
-	if (count > ADT7316_REG_MAX_ADDR)
-		count = ADT7316_REG_MAX_ADDR;
-
-	for (i = 0; i < count; i++) {
-		ret = adt7316_i2c_read(cl, reg, &data[i]);
-		if (ret < 0) {
-			dev_err(&cl->dev, "I2C multi read error\n");
-			return ret;
-		}
-	}
-
-	return 0;
-}
-
-static int adt7316_i2c_multi_write(void *client, u8 reg, u8 count, u8 *data)
-{
-	struct i2c_client *cl = client;
-	int i, ret;
-
-	if (count > ADT7316_REG_MAX_ADDR)
-		count = ADT7316_REG_MAX_ADDR;
-
-	for (i = 0; i < count; i++) {
-		ret = adt7316_i2c_write(cl, reg, data[i]);
-		if (ret < 0) {
-			dev_err(&cl->dev, "I2C multi write error\n");
-			return ret;
-		}
-	}
-
-	return 0;
-}
+static const struct regmap_config adt7316_i2c_regmap_config = {
+	.reg_bits = 8,
+	.val_bits = 8,
+};
 
 /*
  * device probe and remove
@@ -96,16 +28,13 @@ static int adt7316_i2c_multi_write(void *client, u8 reg, u8 count, u8 *data)
 static int adt7316_i2c_probe(struct i2c_client *client)
 {
 	const struct i2c_device_id *id = i2c_client_get_device_id(client);
-	struct adt7316_bus bus = {
-		.client = client,
-		.irq = client->irq,
-		.read = adt7316_i2c_read,
-		.write = adt7316_i2c_write,
-		.multi_read = adt7316_i2c_multi_read,
-		.multi_write = adt7316_i2c_multi_write,
-	};
+	struct regmap *regmap;
+
+	regmap = devm_regmap_init_i2c(client, &adt7316_i2c_regmap_config);
+	if (IS_ERR(regmap))
+		return PTR_ERR(regmap);
 
-	return adt7316_probe(&client->dev, &bus, id->name);
+	return adt7316_probe(&client->dev, regmap, client->irq, id->name);
 }
 
 static const struct i2c_device_id adt7316_i2c_id[] = {
diff --git a/drivers/staging/iio/addac/adt7316-spi.c b/drivers/staging/iio/addac/adt7316-spi.c
index 459dd7416b1d..d1576294bbe2 100644
--- a/drivers/staging/iio/addac/adt7316-spi.c
+++ b/drivers/staging/iio/addac/adt7316-spi.c
@@ -7,9 +7,12 @@
  */
 
 #include <linux/device.h>
+#include <linux/err.h>
+#include <linux/iio/iio.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/interrupt.h>
+#include <linux/regmap.h>
 #include <linux/spi/spi.h>
 
 #include "adt7316.h"
@@ -18,71 +21,86 @@
 #define ADT7316_SPI_CMD_READ		0x91
 #define ADT7316_SPI_CMD_WRITE		0x90
 
+struct adt7316_spi_state {
+	struct spi_device *spi;
+	/*
+	 * DMA (thus cache coherency maintenance) requires the
+	 * transfer buffers to live in their own cache lines.
+	 */
+	u8 tx_buf[3] __aligned(IIO_DMA_MINALIGN);
+	u8 rx_buf;
+};
+
 /*
  * adt7316 register access by SPI
  */
 
-static int adt7316_spi_multi_read(void *client, u8 reg, u8 count, u8 *data)
+static int adt7316_spi_regmap_read(void *context, unsigned int reg,
+				   unsigned int *val)
 {
-	struct spi_device *spi_dev = client;
-	u8 cmd[2];
+	struct adt7316_spi_state *st = context;
+	struct spi_transfer xfers[2] = {
+		{
+			.tx_buf = st->tx_buf,
+			.len = 1,
+		},
+		{
+			.rx_buf = &st->rx_buf,
+			.len = 1,
+		},
+	};
 	int ret;
 
-	if (count > ADT7316_REG_MAX_ADDR)
-		count = ADT7316_REG_MAX_ADDR;
+	st->tx_buf[0] = ADT7316_SPI_CMD_WRITE;
+	st->tx_buf[1] = reg;
 
-	cmd[0] = ADT7316_SPI_CMD_WRITE;
-	cmd[1] = reg;
-
-	ret = spi_write(spi_dev, cmd, 2);
+	ret = spi_write(st->spi, st->tx_buf, 2);
 	if (ret < 0) {
-		dev_err(&spi_dev->dev, "SPI fail to select reg\n");
+		dev_err(&st->spi->dev, "SPI fail to select reg\n");
 		return ret;
 	}
 
-	cmd[0] = ADT7316_SPI_CMD_READ;
+	st->tx_buf[0] = ADT7316_SPI_CMD_READ;
 
-	ret = spi_write_then_read(spi_dev, cmd, 1, data, count);
+	ret = spi_sync_transfer(st->spi, xfers, ARRAY_SIZE(xfers));
 	if (ret < 0) {
-		dev_err(&spi_dev->dev, "SPI read data error\n");
+		dev_err(&st->spi->dev, "SPI read data error\n");
 		return ret;
 	}
 
+	*val = st->rx_buf;
+
 	return 0;
 }
 
-static int adt7316_spi_multi_write(void *client, u8 reg, u8 count, u8 *data)
+static int adt7316_spi_regmap_write(void *context, unsigned int reg,
+				    unsigned int val)
 {
-	struct spi_device *spi_dev = client;
-	u8 buf[ADT7316_REG_MAX_ADDR + 2];
-	int i, ret;
-
-	if (count > ADT7316_REG_MAX_ADDR)
-		count = ADT7316_REG_MAX_ADDR;
+	struct adt7316_spi_state *st = context;
+	int ret;
 
-	buf[0] = ADT7316_SPI_CMD_WRITE;
-	buf[1] = reg;
-	for (i = 0; i < count; i++)
-		buf[i + 2] = data[i];
+	st->tx_buf[0] = ADT7316_SPI_CMD_WRITE;
+	st->tx_buf[1] = reg;
+	st->tx_buf[2] = val;
 
-	ret = spi_write(spi_dev, buf, count + 2);
+	ret = spi_write(st->spi, st->tx_buf, 3);
 	if (ret < 0) {
-		dev_err(&spi_dev->dev, "SPI write error\n");
+		dev_err(&st->spi->dev, "SPI write error\n");
 		return ret;
 	}
 
-	return ret;
+	return 0;
 }
 
-static int adt7316_spi_read(void *client, u8 reg, u8 *data)
-{
-	return adt7316_spi_multi_read(client, reg, 1, data);
-}
+static const struct regmap_bus adt7316_spi_regmap_bus = {
+	.reg_read = adt7316_spi_regmap_read,
+	.reg_write = adt7316_spi_regmap_write,
+};
 
-static int adt7316_spi_write(void *client, u8 reg, u8 val)
-{
-	return adt7316_spi_multi_write(client, reg, 1, &val);
-}
+static const struct regmap_config adt7316_spi_regmap_config = {
+	.reg_bits = 8,
+	.val_bits = 8,
+};
 
 /*
  * device probe and remove
@@ -90,14 +108,8 @@ static int adt7316_spi_write(void *client, u8 reg, u8 val)
 
 static int adt7316_spi_probe(struct spi_device *spi_dev)
 {
-	struct adt7316_bus bus = {
-		.client = spi_dev,
-		.irq = spi_dev->irq,
-		.read = adt7316_spi_read,
-		.write = adt7316_spi_write,
-		.multi_read = adt7316_spi_multi_read,
-		.multi_write = adt7316_spi_multi_write,
-	};
+	struct adt7316_spi_state *st;
+	struct regmap *regmap;
 
 	/* don't exceed max specified SPI CLK frequency */
 	if (spi_dev->max_speed_hz > ADT7316_SPI_MAX_FREQ_HZ) {
@@ -106,6 +118,17 @@ static int adt7316_spi_probe(struct spi_device *spi_dev)
 		return -EINVAL;
 	}
 
+	st = devm_kzalloc(&spi_dev->dev, sizeof(*st), GFP_KERNEL);
+	if (!st)
+		return -ENOMEM;
+
+	st->spi = spi_dev;
+
+	regmap = devm_regmap_init(&spi_dev->dev, &adt7316_spi_regmap_bus,
+				  st, &adt7316_spi_regmap_config);
+	if (IS_ERR(regmap))
+		return PTR_ERR(regmap);
+
 	/*
 	 * The device powers up in I2C mode. Switching to SPI mode
 	 * requires sending a sequence of SPI writes as described in
@@ -118,11 +141,12 @@ static int adt7316_spi_probe(struct spi_device *spi_dev)
 	 *
 	 * TL;DR: Do not change this!
 	 */
-	adt7316_spi_write(spi_dev, 0, 0);
-	adt7316_spi_write(spi_dev, 0, 0);
-	adt7316_spi_write(spi_dev, 0, 0);
+	regmap_write(regmap, 0, 0);
+	regmap_write(regmap, 0, 0);
+	regmap_write(regmap, 0, 0);
 
-	return adt7316_probe(&spi_dev->dev, &bus, spi_dev->modalias);
+	return adt7316_probe(&spi_dev->dev, regmap, spi_dev->irq,
+			     spi_dev->modalias);
 }
 
 static const struct spi_device_id adt7316_spi_id[] = {
diff --git a/drivers/staging/iio/addac/adt7316.c b/drivers/staging/iio/addac/adt7316.c
index 861261bf18fc..6622a51db2f9 100644
--- a/drivers/staging/iio/addac/adt7316.c
+++ b/drivers/staging/iio/addac/adt7316.c
@@ -15,6 +15,7 @@
 #include <linux/kstrtox.h>
 #include <linux/module.h>
 #include <linux/pm.h>
+#include <linux/regmap.h>
 #include <linux/string.h>
 #include <linux/sysfs.h>
 #include <linux/types.h>
@@ -180,7 +181,8 @@
  */
 
 struct adt7316_chip_info {
-	struct adt7316_bus	bus;
+	struct regmap		*regmap;
+	int			irq;
 	struct gpio_desc	*ldac_pin;
 	u16			int_mask;	/* 0x2f */
 	u8			config1;
@@ -232,7 +234,7 @@ static ssize_t _adt7316_store_enabled(struct adt7316_chip_info *chip,
 	else
 		config1 = chip->config1 & ~ADT7316_EN;
 
-	ret = chip->bus.write(chip->bus.client, ADT7316_CONFIG1, config1);
+	ret = regmap_write(chip->regmap, ADT7316_CONFIG1, config1);
 	if (ret)
 		return -EIO;
 
@@ -301,7 +303,7 @@ static ssize_t adt7316_store_select_ex_temp(struct device *dev,
 	if (val)
 		config1 |= ADT7516_SEL_EX_TEMP;
 
-	ret = chip->bus.write(chip->bus.client, ADT7316_CONFIG1, config1);
+	ret = regmap_write(chip->regmap, ADT7316_CONFIG1, config1);
 	if (ret)
 		return -EIO;
 
@@ -342,7 +344,7 @@ static ssize_t adt7316_store_mode(struct device *dev,
 	if (!memcmp(buf, "single_channel", 14))
 		config2 |= ADT7316_AD_SINGLE_CH_MODE;
 
-	ret = chip->bus.write(chip->bus.client, ADT7316_CONFIG2, config2);
+	ret = regmap_write(chip->regmap, ADT7316_CONFIG2, config2);
 	if (ret)
 		return -EIO;
 
@@ -435,7 +437,7 @@ static ssize_t adt7316_store_ad_channel(struct device *dev,
 
 	config2 |= data;
 
-	ret = chip->bus.write(chip->bus.client, ADT7316_CONFIG2, config2);
+	ret = regmap_write(chip->regmap, ADT7316_CONFIG2, config2);
 	if (ret)
 		return -EIO;
 
@@ -500,7 +502,7 @@ static ssize_t adt7316_store_disable_averaging(struct device *dev,
 	if (val)
 		config2 |= ADT7316_DISABLE_AVERAGING;
 
-	ret = chip->bus.write(chip->bus.client, ADT7316_CONFIG2, config2);
+	ret = regmap_write(chip->regmap, ADT7316_CONFIG2, config2);
 	if (ret)
 		return -EIO;
 
@@ -544,7 +546,7 @@ static ssize_t adt7316_store_enable_smbus_timeout(struct device *dev,
 	if (val)
 		config2 |= ADT7316_EN_SMBUS_TIMEOUT;
 
-	ret = chip->bus.write(chip->bus.client, ADT7316_CONFIG2, config2);
+	ret = regmap_write(chip->regmap, ADT7316_CONFIG2, config2);
 	if (ret)
 		return -EIO;
 
@@ -587,7 +589,7 @@ static ssize_t adt7316_store_powerdown(struct device *dev,
 	if (val)
 		config1 |= ADT7316_PD;
 
-	ret = chip->bus.write(chip->bus.client, ADT7316_CONFIG1, config1);
+	ret = regmap_write(chip->regmap, ADT7316_CONFIG1, config1);
 	if (ret)
 		return -EIO;
 
@@ -630,7 +632,7 @@ static ssize_t adt7316_store_fast_ad_clock(struct device *dev,
 	if (val)
 		config3 |= ADT7316_ADCLK_22_5;
 
-	ret = chip->bus.write(chip->bus.client, ADT7316_CONFIG3, config3);
+	ret = regmap_write(chip->regmap, ADT7316_CONFIG3, config3);
 	if (ret)
 		return -EIO;
 
@@ -681,7 +683,7 @@ static ssize_t adt7316_store_da_high_resolution(struct device *dev,
 	if (val)
 		config3 |= ADT7316_DA_HIGH_RESOLUTION;
 
-	ret = chip->bus.write(chip->bus.client, ADT7316_CONFIG3, config3);
+	ret = regmap_write(chip->regmap, ADT7316_CONFIG3, config3);
 	if (ret)
 		return -EIO;
 
@@ -732,7 +734,7 @@ static ssize_t adt7316_store_AIN_internal_Vref(struct device *dev,
 	else
 		config3 = chip->config3 | ADT7516_AIN_IN_VREF;
 
-	ret = chip->bus.write(chip->bus.client, ADT7316_CONFIG3, config3);
+	ret = regmap_write(chip->regmap, ADT7316_CONFIG3, config3);
 	if (ret)
 		return -EIO;
 
@@ -776,7 +778,7 @@ static ssize_t adt7316_store_enable_prop_DACA(struct device *dev,
 	if (val)
 		config3 |= ADT7316_EN_IN_TEMP_PROP_DACA;
 
-	ret = chip->bus.write(chip->bus.client, ADT7316_CONFIG3, config3);
+	ret = regmap_write(chip->regmap, ADT7316_CONFIG3, config3);
 	if (ret)
 		return -EIO;
 
@@ -820,7 +822,7 @@ static ssize_t adt7316_store_enable_prop_DACB(struct device *dev,
 	if (val)
 		config3 |= ADT7316_EN_EX_TEMP_PROP_DACB;
 
-	ret = chip->bus.write(chip->bus.client, ADT7316_CONFIG3, config3);
+	ret = regmap_write(chip->regmap, ADT7316_CONFIG3, config3);
 	if (ret)
 		return -EIO;
 
@@ -863,7 +865,7 @@ static ssize_t adt7316_store_DAC_2Vref_ch_mask(struct device *dev,
 	dac_config = chip->dac_config & (~ADT7316_DA_2VREF_CH_MASK);
 	dac_config |= data;
 
-	ret = chip->bus.write(chip->bus.client, ADT7316_DAC_CONFIG, dac_config);
+	ret = regmap_write(chip->regmap, ADT7316_DAC_CONFIG, dac_config);
 	if (ret)
 		return -EIO;
 
@@ -923,7 +925,7 @@ static ssize_t adt7316_store_DAC_update_mode(struct device *dev,
 	dac_config = chip->dac_config & (~ADT7316_DA_EN_MODE_MASK);
 	dac_config |= data << ADT7316_DA_EN_MODE_SHIFT;
 
-	ret = chip->bus.write(chip->bus.client, ADT7316_DAC_CONFIG, dac_config);
+	ret = regmap_write(chip->regmap, ADT7316_DAC_CONFIG, dac_config);
 	if (ret)
 		return -EIO;
 
@@ -978,8 +980,7 @@ static ssize_t adt7316_store_update_DAC(struct device *dev,
 		ldac_config = chip->ldac_config & (~ADT7316_LDAC_EN_DA_MASK);
 		ldac_config |= data;
 
-		ret = chip->bus.write(chip->bus.client, ADT7316_LDAC_CONFIG,
-			ldac_config);
+		ret = regmap_write(chip->regmap, ADT7316_LDAC_CONFIG, ldac_config);
 		if (ret)
 			return -EIO;
 	} else {
@@ -1025,7 +1026,7 @@ static ssize_t adt7316_store_DA_AB_Vref_bypass(struct device *dev,
 	if (val)
 		dac_config |= ADT7316_VREF_BYPASS_DAC_AB;
 
-	ret = chip->bus.write(chip->bus.client, ADT7316_DAC_CONFIG, dac_config);
+	ret = regmap_write(chip->regmap, ADT7316_DAC_CONFIG, dac_config);
 	if (ret)
 		return -EIO;
 
@@ -1069,7 +1070,7 @@ static ssize_t adt7316_store_DA_CD_Vref_bypass(struct device *dev,
 	if (val)
 		dac_config |= ADT7316_VREF_BYPASS_DAC_CD;
 
-	ret = chip->bus.write(chip->bus.client, ADT7316_DAC_CONFIG, dac_config);
+	ret = regmap_write(chip->regmap, ADT7316_DAC_CONFIG, dac_config);
 	if (ret)
 		return -EIO;
 
@@ -1129,8 +1130,7 @@ static ssize_t adt7316_store_DAC_internal_Vref(struct device *dev,
 			ldac_config = chip->ldac_config | ADT7316_DAC_IN_VREF;
 	}
 
-	ret = chip->bus.write(chip->bus.client, ADT7316_LDAC_CONFIG,
-			ldac_config);
+	ret = regmap_write(chip->regmap, ADT7316_LDAC_CONFIG, ldac_config);
 	if (ret)
 		return -EIO;
 
@@ -1148,7 +1148,7 @@ static ssize_t adt7316_show_ad(struct adt7316_chip_info *chip,
 			       int channel, char *buf)
 {
 	u16 data;
-	u8 msb, lsb;
+	unsigned int msb, lsb;
 	char sign = ' ';
 	int ret;
 
@@ -1158,13 +1158,12 @@ static ssize_t adt7316_show_ad(struct adt7316_chip_info *chip,
 
 	switch (channel) {
 	case ADT7316_AD_SINGLE_CH_IN:
-		ret = chip->bus.read(chip->bus.client,
-			ADT7316_LSB_IN_TEMP_VDD, &lsb);
+		ret = regmap_read(chip->regmap, ADT7316_LSB_IN_TEMP_VDD, &lsb);
 		if (ret)
 			return -EIO;
 
-		ret = chip->bus.read(chip->bus.client,
-			ADT7316_AD_MSB_DATA_BASE + channel, &msb);
+		ret = regmap_read(chip->regmap,
+				  ADT7316_AD_MSB_DATA_BASE + channel, &msb);
 		if (ret)
 			return -EIO;
 
@@ -1172,14 +1171,12 @@ static ssize_t adt7316_show_ad(struct adt7316_chip_info *chip,
 		data |= lsb & ADT7316_LSB_IN_TEMP_MASK;
 		break;
 	case ADT7316_AD_SINGLE_CH_VDD:
-		ret = chip->bus.read(chip->bus.client,
-			ADT7316_LSB_IN_TEMP_VDD, &lsb);
+		ret = regmap_read(chip->regmap, ADT7316_LSB_IN_TEMP_VDD, &lsb);
 		if (ret)
 			return -EIO;
 
-		ret = chip->bus.read(chip->bus.client,
-
-			ADT7316_AD_MSB_DATA_BASE + channel, &msb);
+		ret = regmap_read(chip->regmap,
+				  ADT7316_AD_MSB_DATA_BASE + channel, &msb);
 		if (ret)
 			return -EIO;
 
@@ -1187,13 +1184,12 @@ static ssize_t adt7316_show_ad(struct adt7316_chip_info *chip,
 		data |= (lsb & ADT7316_LSB_VDD_MASK) >> ADT7316_LSB_VDD_OFFSET;
 		return sysfs_emit(buf, "%d\n", data);
 	default: /* ex_temp and ain */
-		ret = chip->bus.read(chip->bus.client,
-			ADT7316_LSB_EX_TEMP_AIN, &lsb);
+		ret = regmap_read(chip->regmap, ADT7316_LSB_EX_TEMP_AIN, &lsb);
 		if (ret)
 			return -EIO;
 
-		ret = chip->bus.read(chip->bus.client,
-			ADT7316_AD_MSB_DATA_BASE + channel, &msb);
+		ret = regmap_read(chip->regmap,
+				  ADT7316_AD_MSB_DATA_BASE + channel, &msb);
 		if (ret)
 			return -EIO;
 
@@ -1293,10 +1289,10 @@ static ssize_t adt7316_show_temp_offset(struct adt7316_chip_info *chip,
 					int offset_addr, char *buf)
 {
 	int data;
-	u8 val;
+	unsigned int val;
 	int ret;
 
-	ret = chip->bus.read(chip->bus.client, offset_addr, &val);
+	ret = regmap_read(chip->regmap, offset_addr, &val);
 	if (ret)
 		return -EIO;
 
@@ -1325,7 +1321,7 @@ static ssize_t adt7316_store_temp_offset(struct adt7316_chip_info *chip,
 
 	val = (u8)data;
 
-	ret = chip->bus.write(chip->bus.client, offset_addr, val);
+	ret = regmap_write(chip->regmap, offset_addr, val);
 	if (ret)
 		return -EIO;
 
@@ -1442,7 +1438,8 @@ static ssize_t adt7316_show_DAC(struct adt7316_chip_info *chip,
 				int channel, char *buf)
 {
 	u16 data = 0;
-	u8 msb, lsb, offset;
+	unsigned int msb, lsb;
+	u8 offset;
 	int ret;
 
 	if (channel >= ADT7316_DA_MSB_DATA_REGS ||
@@ -1455,14 +1452,14 @@ static ssize_t adt7316_show_DAC(struct adt7316_chip_info *chip,
 	offset = chip->dac_bits - 8;
 
 	if (chip->dac_bits > 8) {
-		ret = chip->bus.read(chip->bus.client,
-			ADT7316_DA_DATA_BASE + channel * 2, &lsb);
+		ret = regmap_read(chip->regmap,
+				  ADT7316_DA_DATA_BASE + channel * 2, &lsb);
 		if (ret)
 			return -EIO;
 	}
 
-	ret = chip->bus.read(chip->bus.client,
-		ADT7316_DA_DATA_BASE + 1 + channel * 2, &msb);
+	ret = regmap_read(chip->regmap,
+			  ADT7316_DA_DATA_BASE + 1 + channel * 2, &msb);
 	if (ret)
 		return -EIO;
 
@@ -1501,15 +1498,15 @@ static ssize_t adt7316_store_DAC(struct adt7316_chip_info *chip,
 			lsb_reg = lsb << ADT7316_DA_12_BIT_LSB_SHIFT;
 		else
 			lsb_reg = lsb << ADT7316_DA_10_BIT_LSB_SHIFT;
-		ret = chip->bus.write(chip->bus.client,
-			ADT7316_DA_DATA_BASE + channel * 2, lsb_reg);
+		ret = regmap_write(chip->regmap,
+				   ADT7316_DA_DATA_BASE + channel * 2, lsb_reg);
 		if (ret)
 			return -EIO;
 	}
 
 	msb = data >> offset;
-	ret = chip->bus.write(chip->bus.client,
-		ADT7316_DA_DATA_BASE + 1 + channel * 2, msb);
+	ret = regmap_write(chip->regmap,
+			   ADT7316_DA_DATA_BASE + 1 + channel * 2, msb);
 	if (ret)
 		return -EIO;
 
@@ -1618,10 +1615,10 @@ static ssize_t adt7316_show_device_id(struct device *dev,
 {
 	struct iio_dev *dev_info = dev_to_iio_dev(dev);
 	struct adt7316_chip_info *chip = iio_priv(dev_info);
-	u8 id;
+	unsigned int id;
 	int ret;
 
-	ret = chip->bus.read(chip->bus.client, ADT7316_DEVICE_ID, &id);
+	ret = regmap_read(chip->regmap, ADT7316_DEVICE_ID, &id);
 	if (ret)
 		return -EIO;
 
@@ -1636,10 +1633,10 @@ static ssize_t adt7316_show_manufactorer_id(struct device *dev,
 {
 	struct iio_dev *dev_info = dev_to_iio_dev(dev);
 	struct adt7316_chip_info *chip = iio_priv(dev_info);
-	u8 id;
+	unsigned int id;
 	int ret;
 
-	ret = chip->bus.read(chip->bus.client, ADT7316_MANUFACTURE_ID, &id);
+	ret = regmap_read(chip->regmap, ADT7316_MANUFACTURE_ID, &id);
 	if (ret)
 		return -EIO;
 
@@ -1655,10 +1652,10 @@ static ssize_t adt7316_show_device_rev(struct device *dev,
 {
 	struct iio_dev *dev_info = dev_to_iio_dev(dev);
 	struct adt7316_chip_info *chip = iio_priv(dev_info);
-	u8 rev;
+	unsigned int rev;
 	int ret;
 
-	ret = chip->bus.read(chip->bus.client, ADT7316_DEVICE_REV, &rev);
+	ret = regmap_read(chip->regmap, ADT7316_DEVICE_REV, &rev);
 	if (ret)
 		return -EIO;
 
@@ -1673,10 +1670,10 @@ static ssize_t adt7316_show_bus_type(struct device *dev,
 {
 	struct iio_dev *dev_info = dev_to_iio_dev(dev);
 	struct adt7316_chip_info *chip = iio_priv(dev_info);
-	u8 stat;
+	unsigned int stat;
 	int ret;
 
-	ret = chip->bus.read(chip->bus.client, ADT7316_SPI_LOCK_STAT, &stat);
+	ret = regmap_read(chip->regmap, ADT7316_SPI_LOCK_STAT, &stat);
 	if (ret)
 		return -EIO;
 
@@ -1779,11 +1776,11 @@ static irqreturn_t adt7316_event_handler(int irq, void *private)
 {
 	struct iio_dev *indio_dev = private;
 	struct adt7316_chip_info *chip = iio_priv(indio_dev);
-	u8 stat1, stat2;
+	unsigned int stat1, stat2;
 	int ret;
 	s64 time;
 
-	ret = chip->bus.read(chip->bus.client, ADT7316_INT_STAT1, &stat1);
+	ret = regmap_read(chip->regmap, ADT7316_INT_STAT1, &stat1);
 	if (!ret) {
 		if ((chip->id & ID_FAMILY_MASK) != ID_ADT75XX)
 			stat1 &= 0x1F;
@@ -1832,7 +1829,7 @@ static irqreturn_t adt7316_event_handler(int irq, void *private)
 							    IIO_EV_DIR_EITHER),
 				       time);
 		}
-	ret = chip->bus.read(chip->bus.client, ADT7316_INT_STAT2, &stat2);
+	ret = regmap_read(chip->regmap, ADT7316_INT_STAT2, &stat2);
 	if (!ret) {
 		if (stat2 & ADT7316_INT_MASK2_VDD)
 			iio_push_event(indio_dev,
@@ -1851,7 +1848,7 @@ static int adt7316_setup_irq(struct iio_dev *indio_dev)
 	struct adt7316_chip_info *chip = iio_priv(indio_dev);
 	int irq_type, ret;
 
-	irq_type = irq_get_trigger_type(chip->bus.irq);
+	irq_type = irq_get_trigger_type(chip->irq);
 
 	switch (irq_type) {
 	case IRQF_TRIGGER_HIGH:
@@ -1867,7 +1864,7 @@ static int adt7316_setup_irq(struct iio_dev *indio_dev)
 		break;
 	}
 
-	ret = devm_request_threaded_irq(&indio_dev->dev, chip->bus.irq,
+	ret = devm_request_threaded_irq(&indio_dev->dev, chip->irq,
 					NULL, adt7316_event_handler,
 					irq_type | IRQF_ONESHOT,
 					indio_dev->name, indio_dev);
@@ -1916,7 +1913,7 @@ static ssize_t adt7316_set_int_mask(struct device *dev,
 	else
 		mask = ADT7316_INT_MASK2_VDD;	/* disable vdd int */
 
-	ret = chip->bus.write(chip->bus.client, ADT7316_INT_MASK2, mask);
+	ret = regmap_write(chip->regmap, ADT7316_INT_MASK2, mask);
 	if (!ret) {
 		chip->int_mask &= ~ADT7316_VDD_INT_MASK;
 		chip->int_mask |= data & ADT7316_VDD_INT_MASK;
@@ -1930,7 +1927,7 @@ static ssize_t adt7316_set_int_mask(struct device *dev,
 			/* mask in reg is opposite, set 1 to disable */
 			mask = (~data) & ADT7316_TEMP_AIN_INT_MASK;
 	}
-	ret = chip->bus.write(chip->bus.client, ADT7316_INT_MASK1, mask);
+	ret = regmap_write(chip->regmap, ADT7316_INT_MASK1, mask);
 
 	chip->int_mask = mask;
 
@@ -1944,7 +1941,7 @@ static inline ssize_t adt7316_show_ad_bound(struct device *dev,
 	struct iio_dev_attr *this_attr = to_iio_dev_attr(attr);
 	struct iio_dev *dev_info = dev_to_iio_dev(dev);
 	struct adt7316_chip_info *chip = iio_priv(dev_info);
-	u8 val;
+	unsigned int val;
 	int data;
 	int ret;
 
@@ -1952,7 +1949,7 @@ static inline ssize_t adt7316_show_ad_bound(struct device *dev,
 	    this_attr->address > ADT7316_EX_TEMP_LOW)
 		return -EPERM;
 
-	ret = chip->bus.read(chip->bus.client, this_attr->address, &val);
+	ret = regmap_read(chip->regmap, this_attr->address, &val);
 	if (ret)
 		return -EIO;
 
@@ -2001,7 +1998,7 @@ static inline ssize_t adt7316_set_ad_bound(struct device *dev,
 
 	val = (u8)data;
 
-	ret = chip->bus.write(chip->bus.client, this_attr->address, val);
+	ret = regmap_write(chip->regmap, this_attr->address, val);
 	if (ret)
 		return -EIO;
 
@@ -2037,7 +2034,7 @@ static ssize_t adt7316_set_int_enabled(struct device *dev,
 	if (val)
 		config1 |= ADT7316_INT_EN;
 
-	ret = chip->bus.write(chip->bus.client, ADT7316_CONFIG1, config1);
+	ret = regmap_write(chip->regmap, ADT7316_CONFIG1, config1);
 	if (ret)
 		return -EIO;
 
@@ -2172,8 +2169,8 @@ static const struct iio_info adt7516_info = {
 /*
  * device probe and remove
  */
-int adt7316_probe(struct device *dev, struct adt7316_bus *bus,
-		  const char *name)
+int adt7316_probe(struct device *dev, struct regmap *regmap,
+		  int irq, const char *name)
 {
 	struct adt7316_chip_info *chip;
 	struct iio_dev *indio_dev;
@@ -2186,7 +2183,8 @@ int adt7316_probe(struct device *dev, struct adt7316_bus *bus,
 	/* this is only used for device removal purposes */
 	dev_set_drvdata(dev, indio_dev);
 
-	chip->bus = *bus;
+	chip->regmap = regmap;
+	chip->irq = irq;
 
 	if (name[4] == '3')
 		chip->id = ID_ADT7316 + (name[6] - '6');
@@ -2224,17 +2222,17 @@ int adt7316_probe(struct device *dev, struct adt7316_bus *bus,
 	indio_dev->name = name;
 	indio_dev->modes = INDIO_DIRECT_MODE;
 
-	if (chip->bus.irq > 0) {
+	if (chip->irq > 0) {
 		ret = adt7316_setup_irq(indio_dev);
 		if (ret)
 			return ret;
 	}
 
-	ret = chip->bus.write(chip->bus.client, ADT7316_CONFIG1, chip->config1);
+	ret = regmap_write(chip->regmap, ADT7316_CONFIG1, chip->config1);
 	if (ret)
 		return -EIO;
 
-	ret = chip->bus.write(chip->bus.client, ADT7316_CONFIG3, chip->config3);
+	ret = regmap_write(chip->regmap, ADT7316_CONFIG3, chip->config3);
 	if (ret)
 		return -EIO;
 
diff --git a/drivers/staging/iio/addac/adt7316.h b/drivers/staging/iio/addac/adt7316.h
index f208f0d3583a..62f85f820378 100644
--- a/drivers/staging/iio/addac/adt7316.h
+++ b/drivers/staging/iio/addac/adt7316.h
@@ -11,20 +11,12 @@
 #include <linux/types.h>
 #include <linux/pm.h>
 
-#define ADT7316_REG_MAX_ADDR		0x3F
-
-struct adt7316_bus {
-	void *client;
-	int irq;
-	int (*read)(void *client, u8 reg, u8 *data);
-	int (*write)(void *client, u8 reg, u8 val);
-	int (*multi_read)(void *client, u8 first_reg, u8 count, u8 *data);
-	int (*multi_write)(void *client, u8 first_reg, u8 count, u8 *data);
-};
+struct device;
+struct regmap;
 
 extern const struct dev_pm_ops adt7316_pm_ops;
 
-int adt7316_probe(struct device *dev, struct adt7316_bus *bus,
-		  const char *name);
+int adt7316_probe(struct device *dev, struct regmap *regmap,
+		  int irq, const char *name);
 
 #endif
-- 
2.43.0

