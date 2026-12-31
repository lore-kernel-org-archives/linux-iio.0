Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798728357;
	b=DQwzIJSuG6PsIrxTCzsof19IsMyeAOZlEkbjG9Aei5oMN16uZlDYmHRaOyUBkzqpGrr5
	 R7Y0nQTpGTcePcuXjxVndMMVyDxEioRSyVtoqMlG/5b+kRT9LgFwkIIPGzbmpMIq+hjaF
	 HvBykbDiexlTeRgseV4fMd7cFAYr8gcHhF/mT9slzdyN0rqtuDqX6XU4ANgWf9RxdNab7
	 KXHR6UGhBpPfs1joq0jCpQqWBLfFW61pbAbB74WNZ0XWRPBlHcGabZOjNJGgwMi8q/V0z
	 Is4RAUW/EJeomWELxuTYFTb3dVSwcBGsbeeT+hwr4qrg0E9M40xqOuqY3V+WmFs6wFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728357;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vSH7O9k8LHA1hAICecSgc0PRwETiek8jd4+NkhMRVYQ=;
	b=MemOmlO9GOistu2FIh+X2wf3q+zIsCg0hu1/EGZtb5iPsD8IufCcebIf8eYP+YZGVjtO
	 /0MmVsuzL5zup0XwP8ix9ThmmZQE6Shg4iZRczNkPtFbXCASNDaZxtFsAhFts4ILrkOGe
	 laN6Ig7xtogi3M7M6aI4L0upW1xp7+ZnOsavGWH8mAIMPvBdUa4F8Bwj6y9hq5IN7GSce
	 FFsca5+lnUT29023ZOmPX9nNffs26+yJAnS4QnOb8gQISiDB/GOu0kh8RE4uzvHGgrInt
	 uUNAF1cPSZro13ZYt7nGpddom8K1ns7L1384SybmFgFDi6LzxGrMH0IAWckvhj+IfdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3KS6F9+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A988606A6A4;
	Thu, 31 Dec 2026 14:45:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3KS6F9+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798728357;
	b=vSjkHtJM5F5HfMcO2C+yjR3kcR2djhvTvb/CBx+zPOKCzCId5jIELKBWtudjxK99Az3h
	 VXc2/CHt4xN4lmyGdwW4OP3KzwZUWAsl7RpJ68kldAZqr19jvdcLvIfXGITEYRWdwJkJT
	 OzVAoJtLGU1JrGGAOHFiSg4wrYYq+W71u1HwP80TzPSSg+k6yVF/vMETZ3yDtBOnjdVJt
	 oTE9FeSXAICwWNRV++xB0vI+ghpwjRDSRBfvshAOnibpyZh+eoIkILaQciQqinxvDG2LZ
	 tSp54tG5P+uGh/ogrq/dgKS/ViN2qFvXpp3OsrGqX6SLCGHI0Iap3FB3Hc6rye54DnQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798728357;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vSH7O9k8LHA1hAICecSgc0PRwETiek8jd4+NkhMRVYQ=;
	b=TYUNs9RdB3Su6Ywoo0dJ6tLwgz1EfJUiYt7e5tKrRRsD6Lg+IzRKqGvCWqpb6Iqd9/dg
	 YF19sKdb32hr/0Wcu4k2wX/wypeC29mzo5/SoHBbanGAesSvVGqBrlhAh9in64pCWnv6p
	 sU6sCi8DnsObomfaLuMYnCkppKIwZT/MpvWH63Vs4HszQhh55reJQ8xC/q+6tECuRbcCl
	 8xoIw5Ot87y04lG/cx519mGDDgJZJeLHA9Cxmxu/kEP61n4Kv9VyAYFKvdv0pZ85PEwAS
	 NTR3Q9Oth7C2HxvX2R2Q8k7bo+71EjCIPELinUic+1xM2LjC7qvhodIEhVCQT77pQ2g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C8A1B1F000DD;
	Thu, 31 Dec 2026 14:45:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798728357;
	bh=vSH7O9k8LHA1hAICecSgc0PRwETiek8jd4+NkhMRVYQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=k3KS6F9+ec52MIKVEx1FaKaP90mYRq+KPaAkr6IPInfUe5iUOtbDt82h4jei2JVti
	 LD5AUhyKwCHV6Fpgt3sH+hxixJTAnW+MnkhF7FAkHIg9Z7Grg6rZ3QJIGK2g8mJqsT
	 yTXxJA3qcOtovlZU9noJt82+8e943/muLhcwirtZY14+23xhhO2joZYBHHIpYGItsY
	 MVD6s+CTHIec83QVZ8ryJYlgKOUvsQShm6sGeqfKm8LejLB/uuMh6RO3+yHUi8xCwQ
	 /eFCwqBkQzI9Bxi5ks5j34uJDY9xLesMTJiLCw2otZs6jh8Om0QR9zeoUvha/oM0WX
	 zlBcEQrC+2UCg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4D2E058ED7;
	Thu, 31 Dec 2026 14:45:55 +0000 (UTC)
From: Bruce Tsao via B4 Relay <devnull+bruce.tsao.analog.com@kernel.org>
Date: Thu, 31 Dec 2026 22:45:39 +0800
Subject: [PATCH v3 3/9] iio: dac: ad5758: add chip_info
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
Message-Id: <20261231-ad5413-upstream-v3-3-cdb880ce3280@analog.com>
References: <20261231-ad5413-upstream-v3-0-cdb880ce3280@analog.com>
In-Reply-To: <20261231-ad5413-upstream-v3-0-cdb880ce3280@analog.com>
To: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux@analog.com, linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Bruce Tsao <bruce.tsao@analog.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798728353; l=3669;
 i=bruce.tsao@analog.com; s=20261017; h=from:subject:message-id;
 bh=DWnftS1669xNGIJ1UDs2TZV3ENqFxC4G77O7bgqusZ0=;
 b=SoZUqxa8iXKw4Qm6RAbxbEPm2YoF75yuQ2ZdgYdyLxd+WqnFJAiX2BQzyEeyNZVHK+othwrQM
 vnWxebwM6ByCu+ZjuEFc3tyRj8ygXiXU5HTMhCLWm0tHVq0Is/GraBP
X-Developer-Key: i=bruce.tsao@analog.com; a=ed25519;
 pk=dT7qI1i91oYvnYmY2ljmdZ0ZQoCZIzrQ8hnsyjuBedg=
X-Endpoint-Received: by B4 Relay for bruce.tsao@analog.com/20261017 with
 auth_id=1215
X-Original-From: Bruce Tsao <bruce.tsao@analog.com>
Reply-To: bruce.tsao@analog.com
Content-Transfer-Encoding: 7bit

From: Bruce Tsao <bruce.tsao@analog.com>

Move the per-device constants (device name and DAC resolution) out of
the code and into an ad5758_chip_info structure selected via the OF/SPI
match data. This allows further DACs of the same family to be added as
chip_info entries.

The resolution also sets the range of the raw value and the offset,
which now use BIT() and BIT_ULL().

No functional change intended: the structure holds the existing AD5758
values.

Signed-off-by: Bruce Tsao <bruce.tsao@analog.com>
---
 drivers/iio/dac/ad5758.c | 35 ++++++++++++++++++++++++++++-------
 1 file changed, 28 insertions(+), 7 deletions(-)

diff --git a/drivers/iio/dac/ad5758.c b/drivers/iio/dac/ad5758.c
index 4c15447ccb6b..614f421bdb03 100644
--- a/drivers/iio/dac/ad5758.c
+++ b/drivers/iio/dac/ad5758.c
@@ -91,6 +91,16 @@
 
 #define AD5758_FULL_SCALE_MICRO	65535000000ULL
 
+/**
+ * struct ad5758_chip_info - chip specific information
+ * @name:		device name
+ * @realbits:		DAC resolution in bits
+ */
+struct ad5758_chip_info {
+	const char *name;
+	u8 realbits;
+};
+
 struct ad5758_range {
 	int reg;
 	int min;
@@ -102,6 +112,7 @@ struct ad5758_range {
  * @spi:	spi_device
  * @lock:	mutex lock
  * @gpio_reset:	gpio descriptor for the reset line
+ * @chip:	chip specific information
  * @out_range:	struct which stores the output range
  * @dc_dc_mode:	variable which stores the mode of operation
  * @dc_dc_ilim:	variable which stores the dc-to-dc converter current limit
@@ -113,6 +124,7 @@ struct ad5758_state {
 	struct spi_device *spi;
 	struct mutex lock;
 	struct gpio_desc *gpio_reset;
+	const struct ad5758_chip_info *chip;
 	struct ad5758_range out_range;
 	unsigned int dc_dc_mode;
 	unsigned int dc_dc_ilim;
@@ -536,12 +548,12 @@ static int ad5758_read_raw(struct iio_dev *indio_dev,
 		min = st->out_range.min;
 		max = st->out_range.max;
 		*val = (max - min) / 1000;
-		*val2 = 16;
+		*val2 = st->chip->realbits;
 		return IIO_VAL_FRACTIONAL_LOG2;
 	case IIO_CHAN_INFO_OFFSET:
 		min = st->out_range.min;
 		max = st->out_range.max;
-		*val = div_s64((s64)min * (1 << 16), max - min);
+		*val = div_s64(min * BIT_ULL(st->chip->realbits), max - min);
 		return IIO_VAL_INT;
 	default:
 		return -EINVAL;
@@ -557,7 +569,7 @@ static int ad5758_write_raw(struct iio_dev *indio_dev,
 
 	switch (info) {
 	case IIO_CHAN_INFO_RAW:
-		if (val < 0 || val > U16_MAX)
+		if (val < 0 || val >= BIT(st->chip->realbits))
 			return -EINVAL;
 
 		mutex_lock(&st->lock);
@@ -854,11 +866,15 @@ static int ad5758_probe(struct spi_device *spi)
 
 	st->spi = spi;
 
+	st->chip = spi_get_device_match_data(spi);
+	if (!st->chip)
+		return -ENODATA;
+
 	ret = devm_mutex_init(&spi->dev, &st->lock);
 	if (ret)
 		return ret;
 
-	indio_dev->name = spi_get_device_id(spi)->name;
+	indio_dev->name = st->chip->name;
 	indio_dev->info = &ad5758_info;
 	indio_dev->modes = INDIO_DIRECT_MODE;
 	indio_dev->num_channels = 1;
@@ -881,15 +897,20 @@ static int ad5758_probe(struct spi_device *spi)
 	return devm_iio_device_register(&st->spi->dev, indio_dev);
 }
 
+static const struct ad5758_chip_info ad5758_chip_info = {
+	.name = "ad5758",
+	.realbits = 16,
+};
+
 static const struct spi_device_id ad5758_id[] = {
-	{ .name = "ad5758" },
+	{ .name = "ad5758", .driver_data = (kernel_ulong_t)&ad5758_chip_info },
 	{ }
 };
 MODULE_DEVICE_TABLE(spi, ad5758_id);
 
 static const struct of_device_id ad5758_of_match[] = {
-        { .compatible = "adi,ad5758" },
-        { },
+	{ .compatible = "adi,ad5758", .data = &ad5758_chip_info },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, ad5758_of_match);
 

-- 
2.53.0


