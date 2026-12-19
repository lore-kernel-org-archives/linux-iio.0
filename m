Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797700876;
	b=g7KPPFKm+/ZeOy5QIfD+cGOBZiHUrWOIEN5ni2ObIGZ5pRlf7NQV30LVhrkGvao6xcFT
	 22RGJNyfk07dipNowbLTvOA7dD2HIXfO3OdjcD0fZOT0H3XI7P8AMfkkuatzwS6qQKGpR
	 9GGr/DsWXkuJFaykE5KLK2XHA7pqHvRZCz5n+MbkNoPb3PWkt5dNFV5oswnh59qe2VED1
	 HNKLBaB2PGqBdzr8nA+Z0rPFRwJ7t8RN9Inq8nc1OWxMGlcoxYJ4GOVQ7U6srfPLuM8ut
	 VQmKUnbfCnZuyvHM1G9nfPcMM1ZbzYaTZV7uZcrqDIdLwsylcMiy9ORfPj9+Wg2rA6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700876;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5AuD2gTBEKUois7Xf7TU2BP6I/sFqhLD3LY/X0nUbjU=;
	b=Rk3CjkD2+JbwA09G3OhUwEYyxEdwJ25on1uQikKPGUne2mUfAgNtZ1hHVUpop3F6ooyK
	 zJpuM84oPWWIJ18gQPtODsmNIg+gijdIbSWfy7QvDtZepBg73sxFX3nEIawNrmtC6uNMm
	 uEokSYeNxoD8U1CYheUywzHtdfIyPhaZjE6poQqoeJQ63/dFRjBc0mfiKBFPmJJ0+7+1L
	 gtjQwmHqDpdtxIakwJl3XBYSpKS8uJ4Ml8OiC18L7OLUxXZQtpI5/EOUXgpUxAdI5Onse
	 w8V439pmRj8w0aM4DGs3nM6AeOzal5/mVShDa5+HFRkc6Y9ZBzzJWnm+WNDkzajFLSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Dy7Nw/7V";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5890F606A692;
	Sat, 19 Dec 2026 17:21:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dy7Nw/7V
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797700876;
	b=PIuE3LebSFl9NsUwrS/FClschRQ/1L760xPTMmWEdbdxbvTrQ849VVSMWKu0xLuNBzgx
	 Oj5b7yOl2CM8yUgf4BTASPwdNNJEsN7qCMu9mo3L82R8DaJmhhpPBKckH3bn7a2+6wD/n
	 cgKnnBopXUQxYMudT+t1WtgjOhKBAG4rjOX3sDU9jjAD++x0FhJ8CgAyhrdHOtiYByL9l
	 lAas/d5hIgNNG7bVfx1MsgIIZ6cY4d0Srg0OMUJI0oz5fdwJKGU0d8neYpUPWAK3W9oek
	 0WLVYTBsIvJFgsxzU4vYJ5QmIr/S6xskegp8KEkpvUGeF3mO380OoKlIfQuukzCzn1g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797700876;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5AuD2gTBEKUois7Xf7TU2BP6I/sFqhLD3LY/X0nUbjU=;
	b=l30aX4BL3Gbqs8s1OGW8xjkA6W8pugPZfkAo61pnjrEEJO8gY03p5gVlqgLpNJ/09T2C
	 jcoW5P3+syaZJnqYoeXfAne03g+IaJ8eVDiOkTpPtokLWMGuRvTJI+j/kXFRNjwpQ/c5X
	 0qaIHQ9SwbngjYtEWw/BPmcyQU+vn9gpTnVTecaC5bIoBoEEG8e5MacHqsrk6VUvS7BUQ
	 BASf99jV9BEt+YW7SfbSZrMepeLwLMNEsFW3OtfkHeHCipz/s7imN03VSFP4KUq+IgcHl
	 jHhsMSAZfDpPiIVTQGYXpXbf7jFAOjBPZ/4bJMiU4zhQvaYF96BE//cyYyUZCNQEK+w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6663C1F000DB;
	Sat, 19 Dec 2026 17:21:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797700875;
	bh=5AuD2gTBEKUois7Xf7TU2BP6I/sFqhLD3LY/X0nUbjU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Dy7Nw/7VNGL5SIhSeCBC6FhlufT54quEH27bj3DvumvNcTe41blugRAt/sUCAXfMb
	 l83A5zbH1jsXWC+hBhvps9cxDahVppAH4RyNwpq3CSTcrVCzurTZN4i+nscQO8EC7e
	 RPVpLK2fwJmpIwJNIuwj2WzJdcoPNqG3quQGHaa6Aem1cyJOHPWem+36uevWTRjN3A
	 a0Ad9MddeIQyKKagtOGmnctTIIi/2iQZL8bMqI/ILF+seMEw6pHfylBtUO4YMnS07K
	 jmJNDCFUgBiGAV7fr1sw4oyO8opaokPAcc6gPR1mNQcWR135LKnQBx8fnzBS1/unOP
	 jDNfXFvSXszZQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E925655973;
	Sat, 19 Dec 2026 17:21:13 +0000 (UTC)
From: Bruce Tsao via B4 Relay <devnull+bruce.tsao.analog.com@kernel.org>
Date: Sun, 20 Dec 2026 01:20:06 +0800
Subject: [PATCH v2 2/4] iio: dac: ad5758: add chip_info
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
Message-Id: <20261220-ad5413-upstream-v2-2-d4ec64d1431c@analog.com>
References: <20261220-ad5413-upstream-v2-0-d4ec64d1431c@analog.com>
In-Reply-To: <20261220-ad5413-upstream-v2-0-d4ec64d1431c@analog.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-iio@vger.kernel.org, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux@analog.com, 
 Bruce Tsao <bruce.tsao@analog.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797700872; l=5916;
 i=bruce.tsao@analog.com; s=20261017; h=from:subject:message-id;
 bh=e4U2vYWvmq4vaBAXoJzr70NYtu99yPMR3X9rDNq2gM8=;
 b=RzGw2KbEjZdxpPwVgiUYYCAWqXG5Z9uonZ0rWJLhBQbmOrSxrcizF5T7xwk/7ZYnntCENhw97
 7UV4TqMEJ2JA9Uw1DlKm/VeLnPGdDn+kbyfPaP+i36Gr68a7Klhs712
X-Developer-Key: i=bruce.tsao@analog.com; a=ed25519;
 pk=dT7qI1i91oYvnYmY2ljmdZ0ZQoCZIzrQ8hnsyjuBedg=
X-Endpoint-Received: by B4 Relay for bruce.tsao@analog.com/20261017 with
 auth_id=1215
X-Original-From: Bruce Tsao <bruce.tsao@analog.com>
Reply-To: bruce.tsao@analog.com
Content-Transfer-Encoding: 7bit

From: Bruce Tsao <bruce.tsao@analog.com>

Move the per-device constants (device name, DAC resolution, full scale
and whether the device has a dc-to-dc converter and uses the SPI CRC)
out of the code and into an ad5758_chip_info structure selected via
the OF/SPI match data. This allows further DACs of the same family to
be added as chip_info entries.

No functional change intended: the structure holds the existing AD5758
values.

Signed-off-by: Bruce Tsao <bruce.tsao@analog.com>
---
 drivers/iio/dac/ad5758.c | 74 +++++++++++++++++++++++++++++++++---------------
 1 file changed, 51 insertions(+), 23 deletions(-)

diff --git a/drivers/iio/dac/ad5758.c b/drivers/iio/dac/ad5758.c
index 4c15447ccb6b..73e39e3529a3 100644
--- a/drivers/iio/dac/ad5758.c
+++ b/drivers/iio/dac/ad5758.c
@@ -91,6 +91,14 @@
 
 #define AD5758_FULL_SCALE_MICRO	65535000000ULL
 
+struct ad5758_chip_info {
+	const char *name;
+	u8 realbits;
+	u64 full_scale_micro;
+	bool has_dcdc;
+	bool uses_crc;
+};
+
 struct ad5758_range {
 	int reg;
 	int min;
@@ -102,6 +110,7 @@ struct ad5758_range {
  * @spi:	spi_device
  * @lock:	mutex lock
  * @gpio_reset:	gpio descriptor for the reset line
+ * @chip:	chip specific information
  * @out_range:	struct which stores the output range
  * @dc_dc_mode:	variable which stores the mode of operation
  * @dc_dc_ilim:	variable which stores the dc-to-dc converter current limit
@@ -113,6 +122,7 @@ struct ad5758_state {
 	struct spi_device *spi;
 	struct mutex lock;
 	struct gpio_desc *gpio_reset;
+	const struct ad5758_chip_info *chip;
 	struct ad5758_range out_range;
 	unsigned int dc_dc_mode;
 	unsigned int dc_dc_ilim;
@@ -414,7 +424,7 @@ static int ad5758_slew_rate_config(struct ad5758_state *st)
 		 * value for the step size by using the formula:
 		 * Step Size = Full Scale Out / (Update Clk Freq * Slew Time)
 		 */
-		sr_step = AD5758_FULL_SCALE_MICRO;
+		sr_step = st->chip->full_scale_micro;
 		do_div(sr_step, ad5758_sr_clk[i]);
 		do_div(sr_step, st->slew_time);
 		/*
@@ -425,7 +435,7 @@ static int ad5758_slew_rate_config(struct ad5758_state *st)
 						ARRAY_SIZE(ad5758_sr_step),
 						sr_step);
 		/* Calculate the slew time */
-		calc_slew_time = AD5758_FULL_SCALE_MICRO;
+		calc_slew_time = st->chip->full_scale_micro;
 		do_div(calc_slew_time, ad5758_sr_step[res]);
 		do_div(calc_slew_time, ad5758_sr_clk[i]);
 		/*
@@ -536,12 +546,12 @@ static int ad5758_read_raw(struct iio_dev *indio_dev,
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
+		*val = div_s64((s64)min * (1 << st->chip->realbits), max - min);
 		return IIO_VAL_INT;
 	default:
 		return -EINVAL;
@@ -557,7 +567,7 @@ static int ad5758_write_raw(struct iio_dev *indio_dev,
 
 	switch (info) {
 	case IIO_CHAN_INFO_RAW:
-		if (val < 0 || val > U16_MAX)
+		if (val < 0 || val > (1 << st->chip->realbits) - 1)
 			return -EINVAL;
 
 		mutex_lock(&st->lock);
@@ -778,9 +788,11 @@ static int ad5758_init(struct ad5758_state *st)
 		return PTR_ERR(st->gpio_reset);
 
 	/* Disable CRC checks */
-	ret = ad5758_crc_disable(st);
-	if (ret < 0)
-		return ret;
+	if (!st->chip->uses_crc) {
+		ret = ad5758_crc_disable(st);
+		if (ret < 0)
+			return ret;
+	}
 
 	/* Perform a reset */
 	ret = ad5758_reset(st);
@@ -788,9 +800,11 @@ static int ad5758_init(struct ad5758_state *st)
 		return ret;
 
 	/* Disable CRC checks */
-	ret = ad5758_crc_disable(st);
-	if (ret < 0)
-		return ret;
+	if (!st->chip->uses_crc) {
+		ret = ad5758_crc_disable(st);
+		if (ret < 0)
+			return ret;
+	}
 
 	/* Perform a calibration memory refresh */
 	ret = ad5758_calib_mem_refresh(st);
@@ -806,15 +820,17 @@ static int ad5758_init(struct ad5758_state *st)
 	if (ret < 0)
 		return ret;
 
-	/* Set the dc-to-dc current limit */
-	ret = ad5758_set_dc_dc_ilim(st, st->dc_dc_ilim);
-	if (ret < 0)
-		return ret;
+	if (st->chip->has_dcdc) {
+		/* Set the dc-to-dc current limit */
+		ret = ad5758_set_dc_dc_ilim(st, st->dc_dc_ilim);
+		if (ret < 0)
+			return ret;
 
-	/* Configure the dc-to-dc controller mode */
-	ret = ad5758_set_dc_dc_conv_mode(st, st->dc_dc_mode);
-	if (ret < 0)
-		return ret;
+		/* Configure the dc-to-dc controller mode */
+		ret = ad5758_set_dc_dc_conv_mode(st, st->dc_dc_mode);
+		if (ret < 0)
+			return ret;
+	}
 
 	/* Configure the output range */
 	ret = ad5758_set_out_range(st, st->out_range.reg);
@@ -854,11 +870,15 @@ static int ad5758_probe(struct spi_device *spi)
 
 	st->spi = spi;
 
+	st->chip = spi_get_device_match_data(spi);
+	if (!st->chip)
+		return -ENODEV;
+
 	ret = devm_mutex_init(&spi->dev, &st->lock);
 	if (ret)
 		return ret;
 
-	indio_dev->name = spi_get_device_id(spi)->name;
+	indio_dev->name = st->chip->name;
 	indio_dev->info = &ad5758_info;
 	indio_dev->modes = INDIO_DIRECT_MODE;
 	indio_dev->num_channels = 1;
@@ -881,15 +901,23 @@ static int ad5758_probe(struct spi_device *spi)
 	return devm_iio_device_register(&st->spi->dev, indio_dev);
 }
 
+static const struct ad5758_chip_info ad5758_chip_info = {
+	.name = "ad5758",
+	.realbits = 16,
+	.full_scale_micro = AD5758_FULL_SCALE_MICRO,
+	.has_dcdc = true,
+	.uses_crc = false,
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


