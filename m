Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797700876;
	b=DHV2NgVi4eq6ZlQav3r7Yk8NcoLw7P13p4/xKYSJUOQ02ljuRyxX+XypuSzlBvpv7+7N
	 VwBLyVCQPgLHfBQTwPE7syOP5BBAG6wzT3G3xpfPapCAP0w0Zfu/XUWtpp0JToFXwjej/
	 knJxveKolyJyJ80lLTQ96fZ8A5cyzkn2EqoIdjWdt4Bh5uL52dHNPKjLpfVcpcfiiqI6v
	 oAdGL8Y6WRFF54knmzc1Am/se7EIdWSYSdnIYQORMryHBniNaz9wn9aCsbDvPFn7fJlX5
	 YbVSQAigbqQ2i2pB6eTlOnUw6u6Rs2FBGM1MaAX6/VAu41aY84hoDvjFFIJlLumDqQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700876;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fI7DhLL59R3U7a96Wo7n1ByFSO92sp8ZNSGwxnLQuMg=;
	b=dv5Qnz9SqBMlpIgJ8EFGN4WpYjXsSID3M8AvpIP2Pt+7xwyzDzoCzj6zgeNfZevriXB6
	 y9ojXt2sKYNIOhaHlNr7SF1/vcAYHwShjdU6Dec6oBwJubqcq8tNR64rfDu67Tu+CkHxO
	 99kKOM71fLKErsd2pslc0YFF5Q3+nyNbMhXkHJT/hhqaiXTbNqzQxyssXinmzDkj5KxPf
	 GUy1vAqhFv5UuA2gi1jk2zBLvKrIPxN79Rl5OXlPTijKx595N8mv7GIb05gL05wYffgB9
	 NxFoJN47RLWUy6BoTZxvWB+GdHI0euUlRjrYIZrncITEZ6aEviuSNMDAV4WuhuNgw9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BS5r9vIb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B48C606A69A;
	Sat, 19 Dec 2026 17:21:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BS5r9vIb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797700876;
	b=jwMA9zBhSH//oFHoy78yOlJTwCm6UST3ZSnsnXjHE7kibJI/TlfXvrlyFUMRt7hsOwwo
	 jspnKIsG9JLdDwXxUku/ub1tCMDqXkwR/ZA1xN2khpvEYPeNu4G2eicqqPljin/caT9rq
	 2NL8/fPo7breR7PpuRi57aw/7R802mTq8De0OZnwg+WMsxChc8uXkg+7op8KwwREsp3YT
	 uY+rJpneBhXvCDmolkA1zHOnvepKCbSbIn1t8Oq/Jy0mCRqXGGx2FQckmt4B3B89GBgBY
	 Jdh/J6FaoH4jgjwlUVsGNJde4fS1MIL0KWdmj2FBJaC6XI6q7x/2hdoZxxVE5oc0/9Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797700876;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fI7DhLL59R3U7a96Wo7n1ByFSO92sp8ZNSGwxnLQuMg=;
	b=0dzoKV+6Oti28dZLHJZn2FLvPTQlmtBT11uxIhLjlISwHCaJmyeeSyDur6K4kKxWTO4c
	 tXrKvgjINjOHLD5IYmC2X4F7xI9Z07WqlnO3v11DL6Je7becHqGf5PRb2HyTaOZO0Aure
	 6zUoH5fP+veM0pGqENpLY8eFNyKuDJ7M1HVlgTHVMkKWZisfq1atrXrcYQrcM2j3orRVs
	 OxIcWnRDFH2WBx+MMjOCvB0va2THaJLXKUIQpcfObTQnNe+mLcFxuMsEfr8MEzVemP/gz
	 yEg6qrWwfwhSX03dxOBBBad2oglmh88vTyXKO+BVNNPzgEZrY4ScmH/GIwMEpfpgrUg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D8DEF1F000DD;
	Sat, 19 Dec 2026 17:21:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797700876;
	bh=fI7DhLL59R3U7a96Wo7n1ByFSO92sp8ZNSGwxnLQuMg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BS5r9vIbuzeVoerUCFIJWW9sT9NMuALYkcHHi0J8gmfet/ewXAVVB4qaVjYTwcChx
	 UZQY7Zd6pEXnkNz0LCxBQ39+UNynWTGjiEU5CjuErN1NgPkx8Yj6e67oF3XX5Yz2Bv
	 9MXvwU/OkBzdWlRkwEenH6sieurb68Km1VRjqZyNrdW4R0MZBf6oYlWbi/iUhuxtnY
	 EFSiZoy6vor72a2wCIeapMoHcDuS8yELJKzErspgYXr+CyOd0a41PsIUK2ryQShXpC
	 GsGsbNPGOMoOcTHxEOkjZxX8puwC6LmOK01mc2m4ZbOL6lYkGRpczYFfRDyf3a5mHH
	 6W+e4TeX+k1eg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6073C5597B;
	Sat, 19 Dec 2026 17:21:14 +0000 (UTC)
From: Bruce Tsao via B4 Relay <devnull+bruce.tsao.analog.com@kernel.org>
Date: Sun, 20 Dec 2026 01:20:08 +0800
Subject: [PATCH v2 4/4] iio: dac: ad5758: add support for AD5413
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
Message-Id: <20261220-ad5413-upstream-v2-4-d4ec64d1431c@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797700872; l=16107;
 i=bruce.tsao@analog.com; s=20261017; h=from:subject:message-id;
 bh=A0nqFGaV0uHWUiyZqZdTuUYQ9yw3jyL9ebeawkubcVc=;
 b=Ug/lO5y2y/nWVKw3BFp2vvRlXeeDXlfxiJ/IcruxsM2hudTyU9wYiW9LsETYz/xTjt1bbj1WS
 aeee6nXrD5CAesN3Kysk+Cgp2eHReBF6yq1rztMF1C/mSe7GJKzylL9
X-Developer-Key: i=bruce.tsao@analog.com; a=ed25519;
 pk=dT7qI1i91oYvnYmY2ljmdZ0ZQoCZIzrQ8hnsyjuBedg=
X-Endpoint-Received: by B4 Relay for bruce.tsao@analog.com/20261017 with
 auth_id=1215
X-Original-From: Bruce Tsao <bruce.tsao@analog.com>
Reply-To: bruce.tsao@analog.com
Content-Transfer-Encoding: 7bit

From: Bruce Tsao <bruce.tsao@analog.com>

The AD5413 is a single-channel, 14-bit current and voltage output DAC
with the register map and the SPI protocol of the AD5758. The
differences handled here:

- 14-bit resolution; the DAC code is left-justified in the 16-bit
  register field.
- No dc-to-dc converter. The output function is selected with
  adi,ch-func and each function has one range, +/-10.5 V or 0 mA to
  24 mA.
- The SPI CRC is enabled after reset and is kept enabled, so every
  frame carries a CRC-8. The CRC of the readback frame is not checked,
  because it covers the live FAULT pin status. The AD5758 keeps the
  CRC disabled as before.
- The reset line is handled through the reset controller framework,
  with the software reset as fallback.
- The avdd1, avdd2, avss and vlogic supplies are enabled at probe.
- The DAC input register is written before the output is enabled, with
  the code for 0 V or 0 mA. The data sheet asks for this write in the
  power-up sequence; without it the output on the evaluation board was
  -10.69 V or 25.72 mA until the first write from user space. The
  AD5758 sequence is not changed.

The parsing of adi,slew-time-us moves into a helper, as the property
applies to both devices.

Signed-off-by: Bruce Tsao <bruce.tsao@analog.com>
---
 drivers/iio/dac/Kconfig  |   7 +-
 drivers/iio/dac/ad5758.c | 265 ++++++++++++++++++++++++++++++++++++++++-------
 2 files changed, 230 insertions(+), 42 deletions(-)

diff --git a/drivers/iio/dac/Kconfig b/drivers/iio/dac/Kconfig
index e373885e7c7a..c0b705d9a645 100644
--- a/drivers/iio/dac/Kconfig
+++ b/drivers/iio/dac/Kconfig
@@ -318,11 +318,12 @@ config AD5755
 	  module will be called ad5755.
 
 config AD5758
-	tristate "Analog Devices AD5758 DAC driver"
+	tristate "Analog Devices AD5758 and AD5413 DAC driver"
 	depends on SPI_MASTER
+	select CRC8
 	help
-	  Say yes here to build support for Analog Devices AD5758 single channel
-	  Digital to Analog Converter.
+	  Say yes here to build support for Analog Devices AD5758 and AD5413
+	  single channel Digital to Analog Converters.
 
 	  To compile this driver as a module, choose M here: the
 	  module will be called ad5758.
diff --git a/drivers/iio/dac/ad5758.c b/drivers/iio/dac/ad5758.c
index b88e1b1e528c..8199a9c37270 100644
--- a/drivers/iio/dac/ad5758.c
+++ b/drivers/iio/dac/ad5758.c
@@ -1,17 +1,20 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
- * AD5758 Digital to analog converters driver
+ * AD5758 and AD5413 Digital to analog converters driver
  *
  * Copyright 2018 Analog Devices Inc.
  *
- * TODO: Currently CRC is not supported in this driver
+ * TODO: Currently CRC is not supported for the AD5758
  */
 #include <linux/bsearch.h>
+#include <linux/crc8.h>
 #include <linux/delay.h>
 #include <linux/kernel.h>
 #include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/property.h>
+#include <linux/regulator/consumer.h>
+#include <linux/reset.h>
 #include <linux/spi/spi.h>
 #include <linux/unaligned.h>
 #include <linux/gpio/consumer.h>
@@ -19,6 +22,8 @@
 #include <linux/iio/iio.h>
 #include <linux/iio/sysfs.h>
 
+#include <dt-bindings/iio/addac/adi,ad74413r.h>
+
 /* AD5758 registers definition */
 #define AD5758_NOP				0x00
 #define AD5758_DAC_INPUT			0x01
@@ -91,19 +96,47 @@
 #define AD5758_WR_FLAG_MSK(x)		(0x80 | ((x) & 0x1F))
 
 #define AD5758_FULL_SCALE_MICRO	65535000000ULL
+#define AD5413_FULL_SCALE_MICRO	16383000000ULL
+
+/* CRC-8 polynomial x^8 + x^2 + x + 1 */
+#define AD5758_CRC8_POLY	0x07
+
+struct ad5758_range {
+	int reg;
+	int min;
+	int max;
+};
 
+/**
+ * struct ad5758_chip_info - chip specific information
+ * @name:		device name
+ * @realbits:		DAC resolution in bits
+ * @full_scale_micro:	full scale DAC code multiplied by 1000000, used for the
+ *			slew rate calculation
+ * @has_dcdc:		the device has a dc-to-dc converter
+ * @uses_crc:		the SPI frames carry a CRC
+ * @reset_use_reset_ctrl: the reset line is handled by a reset controller
+ * @write_dac_before_enable: the DAC code is written before the output is
+ *			enabled
+ * @supply_names:	names of the supplies to enable
+ * @num_supplies:	number of entries in @supply_names
+ * @voltage_range:	fixed voltage output range, for devices without a
+ *			dc-to-dc converter
+ * @current_range:	fixed current output range, for devices without a
+ *			dc-to-dc converter
+ */
 struct ad5758_chip_info {
 	const char *name;
 	u8 realbits;
 	u64 full_scale_micro;
 	bool has_dcdc;
 	bool uses_crc;
-};
-
-struct ad5758_range {
-	int reg;
-	int min;
-	int max;
+	bool reset_use_reset_ctrl;
+	bool write_dac_before_enable;
+	const char * const *supply_names;
+	unsigned int num_supplies;
+	struct ad5758_range voltage_range;
+	struct ad5758_range current_range;
 };
 
 /**
@@ -117,6 +150,7 @@ struct ad5758_range {
  * @dc_dc_ilim:	variable which stores the dc-to-dc converter current limit
  * @slew_time:	variable which stores the target slew time
  * @pwr_down:	variable which contains whether a channel is powered down or not
+ * @ch_func:	variable which stores the output function of the channel
  * @d8:	spi transfer buffers
  */
 struct ad5758_state {
@@ -129,6 +163,7 @@ struct ad5758_state {
 	unsigned int dc_dc_ilim;
 	unsigned int slew_time;
 	bool pwr_down;
+	unsigned int ch_func;
 	u8 d8[3][4] __aligned(IIO_DMA_MINALIGN);
 };
 
@@ -194,12 +229,15 @@ static const int ad5758_dc_dc_ilim[6] = {
 	150000, 200000, 250000, 300000, 350000, 400000
 };
 
-static void ad5758_spi_fill_frame(u8 *frame, unsigned int addr,
-				  unsigned int val)
+DECLARE_CRC8_TABLE(ad5758_crc8_table);
+
+/* The CRC covers the first three bytes of the 32-bit frame */
+static void ad5758_spi_fill_frame(struct ad5758_state *st, u8 *frame,
+				  unsigned int addr, unsigned int val)
 {
 	frame[0] = AD5758_WR_FLAG_MSK(addr);
 	put_unaligned_be16(val, &frame[1]);
-	frame[3] = 0;
+	frame[3] = st->chip->uses_crc ? crc8(ad5758_crc8_table, frame, 3, 0) : 0;
 }
 
 static int ad5758_spi_reg_read(struct ad5758_state *st, unsigned int addr)
@@ -217,14 +255,18 @@ static int ad5758_spi_reg_read(struct ad5758_state *st, unsigned int addr)
 	};
 	int ret;
 
-	ad5758_spi_fill_frame(st->d8[0], AD5758_TWO_STAGE_READBACK_SELECT,
+	ad5758_spi_fill_frame(st, st->d8[0], AD5758_TWO_STAGE_READBACK_SELECT,
 			      addr);
-	ad5758_spi_fill_frame(st->d8[1], AD5758_NOP, 0);
+	ad5758_spi_fill_frame(st, st->d8[1], AD5758_NOP, 0);
 
 	ret = spi_sync_transfer(st->spi, t, ARRAY_SIZE(t));
 	if (ret < 0)
 		return ret;
 
+	/*
+	 * The readback CRC covers the live FAULT pin status bit, which can
+	 * toggle between capture and clock-out, so it is not validated here.
+	 */
 	return get_unaligned_be16(&st->d8[2][1]);
 }
 
@@ -232,7 +274,7 @@ static int ad5758_spi_reg_write(struct ad5758_state *st,
 				unsigned int addr,
 				unsigned int val)
 {
-	ad5758_spi_fill_frame(st->d8[0], addr, val);
+	ad5758_spi_fill_frame(st, st->d8[0], addr, val);
 
 	return spi_write(st->spi, st->d8[0], sizeof(st->d8[0]));
 }
@@ -493,6 +535,36 @@ static int ad5758_internal_buffers_en(struct ad5758_state *st, bool enable)
 
 static int ad5758_reset(struct ad5758_state *st)
 {
+	if (st->chip->reset_use_reset_ctrl) {
+		struct reset_control *reset;
+		int ret;
+
+		reset = devm_reset_control_get_optional_exclusive(&st->spi->dev,
+								  NULL);
+		if (IS_ERR(reset))
+			return dev_err_probe(&st->spi->dev, PTR_ERR(reset),
+					     "Failed to get reset control\n");
+
+		if (!reset)
+			return ad5758_soft_reset(st);
+
+		ret = reset_control_assert(reset);
+		if (ret)
+			return ret;
+
+		/* Minimum RESET pulse width low is 5 us (t15 in the datasheet) */
+		fsleep(100);
+
+		ret = reset_control_deassert(reset);
+		if (ret)
+			return ret;
+
+		/* No SPI access within 100 us of a reset (t17 in the datasheet) */
+		fsleep(100);
+
+		return 0;
+	}
+
 	if (st->gpio_reset) {
 		gpiod_set_value(st->gpio_reset, 0);
 		usleep_range(100, 1000);
@@ -500,10 +572,10 @@ static int ad5758_reset(struct ad5758_state *st)
 		usleep_range(100, 1000);
 
 		return 0;
-	} else {
-		/* Perform a software reset */
-		return ad5758_soft_reset(st);
 	}
+
+	/* Perform a software reset */
+	return ad5758_soft_reset(st);
 }
 
 static int ad5758_reg_access(struct iio_dev *indio_dev,
@@ -532,6 +604,24 @@ static int ad5758_reg_access(struct iio_dev *indio_dev,
 	return ret;
 }
 
+/* DAC data is left-justified in the 16-bit register field */
+static unsigned int ad5758_data_shift(const struct ad5758_state *st)
+{
+	return 16 - st->chip->realbits;
+}
+
+/* DAC code for an output of 0 V or 0 mA */
+static unsigned int ad5758_zero_code(const struct ad5758_state *st)
+{
+	int min = st->out_range.min;
+	int max = st->out_range.max;
+
+	if (min >= 0)
+		return 0;
+
+	return div_s64(-(s64)min * (1 << st->chip->realbits), max - min);
+}
+
 static int ad5758_read_raw(struct iio_dev *indio_dev,
 			   struct iio_chan_spec const *chan,
 			   int *val, int *val2, long info)
@@ -547,7 +637,7 @@ static int ad5758_read_raw(struct iio_dev *indio_dev,
 		if (ret < 0)
 			return ret;
 
-		*val = ret;
+		*val = ret >> ad5758_data_shift(st);
 		return IIO_VAL_INT;
 	case IIO_CHAN_INFO_SCALE:
 		min = st->out_range.min;
@@ -574,11 +664,12 @@ static int ad5758_write_raw(struct iio_dev *indio_dev,
 
 	switch (info) {
 	case IIO_CHAN_INFO_RAW:
-		if (val < 0 || val > (1 << st->chip->realbits) - 1)
+		if (val < 0 || val >= BIT(st->chip->realbits))
 			return -EINVAL;
 
 		mutex_lock(&st->lock);
-		ret = ad5758_spi_reg_write(st, AD5758_DAC_INPUT, val);
+		ret = ad5758_spi_reg_write(st, AD5758_DAC_INPUT,
+					   val << ad5758_data_shift(st));
 		mutex_unlock(&st->lock);
 		return ret;
 	default:
@@ -712,12 +803,64 @@ static int ad5758_find_out_range(struct ad5758_state *st,
 	return -EINVAL;
 }
 
+static void ad5758_parse_slew_time(struct ad5758_state *st)
+{
+	unsigned int tmp;
+	int ret;
+
+	ret = device_property_read_u32(&st->spi->dev, "adi,slew-time-us", &tmp);
+	if (ret) {
+		dev_dbg(&st->spi->dev, "Missing \"slew-time-us\" property\n");
+		st->slew_time = 0;
+	} else {
+		st->slew_time = tmp;
+	}
+}
+
+static int ad5758_parse_ch_func(struct ad5758_state *st)
+{
+	int ret;
+
+	ret = device_property_read_u32(&st->spi->dev, "adi,ch-func",
+				       &st->ch_func);
+	if (ret)
+		return dev_err_probe(&st->spi->dev, ret,
+				     "Missing \"ch-func\" property\n");
+
+	switch (st->ch_func) {
+	case CH_FUNC_VOLTAGE_OUTPUT:
+		st->out_range = st->chip->voltage_range;
+		return 0;
+	case CH_FUNC_CURRENT_OUTPUT:
+		st->out_range = st->chip->current_range;
+		return 0;
+	default:
+		return dev_err_probe(&st->spi->dev, -EINVAL,
+				     "Invalid \"ch-func\" value %u\n",
+				     st->ch_func);
+	}
+}
+
+static bool ad5758_is_voltage_out(const struct ad5758_state *st)
+{
+	if (st->chip->has_dcdc)
+		return st->dc_dc_mode == AD5758_DCDC_MODE_DPC_VOLTAGE;
+
+	return st->ch_func == CH_FUNC_VOLTAGE_OUTPUT;
+}
+
 static int ad5758_parse_dt(struct ad5758_state *st)
 {
 	unsigned int tmp, tmparray[2], size;
 	const struct ad5758_range *range;
 	int *index, ret;
 
+	ad5758_parse_slew_time(st);
+
+	/* Without a dc-to-dc converter the output is selected by adi,ch-func */
+	if (!st->chip->has_dcdc)
+		return ad5758_parse_ch_func(st);
+
 	st->dc_dc_ilim = 0;
 	ret = device_property_read_u32(&st->spi->dev,
 				       "adi,dc-dc-ilim-microamp", &tmp);
@@ -774,14 +917,6 @@ static int ad5758_parse_dt(struct ad5758_state *st)
 		return ret;
 	}
 
-	ret = device_property_read_u32(&st->spi->dev, "adi,slew-time-us", &tmp);
-	if (ret) {
-		dev_dbg(&st->spi->dev, "Missing \"slew-time-us\" property\n");
-		st->slew_time = 0;
-	} else {
-		st->slew_time = tmp;
-	}
-
 	return 0;
 }
 
@@ -789,15 +924,17 @@ static int ad5758_init(struct ad5758_state *st)
 {
 	int regval, ret;
 
-	st->gpio_reset = devm_gpiod_get_optional(&st->spi->dev, "reset",
-						 GPIOD_OUT_HIGH);
-	if (IS_ERR(st->gpio_reset))
-		return PTR_ERR(st->gpio_reset);
+	if (!st->chip->reset_use_reset_ctrl) {
+		st->gpio_reset = devm_gpiod_get_optional(&st->spi->dev, "reset",
+							 GPIOD_OUT_HIGH);
+		if (IS_ERR(st->gpio_reset))
+			return PTR_ERR(st->gpio_reset);
+	}
 
 	/* Disable CRC checks */
 	if (!st->chip->uses_crc) {
 		ret = ad5758_crc_disable(st);
-		if (ret < 0)
+		if (ret)
 			return ret;
 	}
 
@@ -809,7 +946,7 @@ static int ad5758_init(struct ad5758_state *st)
 	/* Disable CRC checks */
 	if (!st->chip->uses_crc) {
 		ret = ad5758_crc_disable(st);
-		if (ret < 0)
+		if (ret)
 			return ret;
 	}
 
@@ -830,12 +967,12 @@ static int ad5758_init(struct ad5758_state *st)
 	if (st->chip->has_dcdc) {
 		/* Set the dc-to-dc current limit */
 		ret = ad5758_set_dc_dc_ilim(st, st->dc_dc_ilim);
-		if (ret < 0)
+		if (ret)
 			return ret;
 
 		/* Configure the dc-to-dc controller mode */
 		ret = ad5758_set_dc_dc_conv_mode(st, st->dc_dc_mode);
-		if (ret < 0)
+		if (ret)
 			return ret;
 	}
 
@@ -856,6 +993,15 @@ static int ad5758_init(struct ad5758_state *st)
 	if (ret < 0)
 		return ret;
 
+	if (st->chip->write_dac_before_enable) {
+		/* Without this write the output is wrong until the first one */
+		ret = ad5758_spi_reg_write(st, AD5758_DAC_INPUT,
+					   ad5758_zero_code(st) <<
+					   ad5758_data_shift(st));
+		if (ret)
+			return ret;
+	}
+
 	/* Enable VIOUT */
 	return ad5758_spi_write_mask(st, AD5758_DAC_CONFIG,
 				     AD5758_DAC_CONFIG_OUT_EN_MSK,
@@ -894,11 +1040,23 @@ static int ad5758_probe(struct spi_device *spi)
 	if (ret < 0)
 		return ret;
 
-	if (st->dc_dc_mode == AD5758_DCDC_MODE_DPC_VOLTAGE)
+	if (ad5758_is_voltage_out(st))
 		indio_dev->channels = ad5758_voltage_ch;
 	else
 		indio_dev->channels = ad5758_current_ch;
 
+	if (st->chip->num_supplies) {
+		ret = devm_regulator_bulk_get_enable(&spi->dev,
+						     st->chip->num_supplies,
+						     st->chip->supply_names);
+		if (ret)
+			return dev_err_probe(&spi->dev, ret,
+					     "Failed to enable supplies\n");
+	}
+
+	if (st->chip->uses_crc)
+		crc8_populate_msb(ad5758_crc8_table, AD5758_CRC8_POLY);
+
 	ret = ad5758_init(st);
 	if (ret < 0) {
 		dev_err(&spi->dev, "AD5758 init failed\n");
@@ -913,17 +1071,46 @@ static const struct ad5758_chip_info ad5758_chip_info = {
 	.realbits = 16,
 	.full_scale_micro = AD5758_FULL_SCALE_MICRO,
 	.has_dcdc = true,
-	.uses_crc = false,
+};
+
+static const char * const ad5413_supply_names[] = {
+	"avdd1",
+	"avdd2",
+	"avss",
+	"vlogic",
+};
+
+static const struct ad5758_chip_info ad5413_chip_info = {
+	.name = "ad5413",
+	.realbits = 14,
+	.full_scale_micro = AD5413_FULL_SCALE_MICRO,
+	.uses_crc = true,
+	.reset_use_reset_ctrl = true,
+	.write_dac_before_enable = true,
+	.supply_names = ad5413_supply_names,
+	.num_supplies = ARRAY_SIZE(ad5413_supply_names),
+	.voltage_range = {
+		.reg = AD5758_RANGE_PLUSMINUS_10V,
+		.min = -10500000,
+		.max = 10500000,
+	},
+	.current_range = {
+		.reg = AD5758_RANGE_0mA_24mA,
+		.min = 0,
+		.max = 24000,
+	},
 };
 
 static const struct spi_device_id ad5758_id[] = {
 	{ .name = "ad5758", .driver_data = (kernel_ulong_t)&ad5758_chip_info },
+	{ .name = "ad5413", .driver_data = (kernel_ulong_t)&ad5413_chip_info },
 	{ }
 };
 MODULE_DEVICE_TABLE(spi, ad5758_id);
 
 static const struct of_device_id ad5758_of_match[] = {
 	{ .compatible = "adi,ad5758", .data = &ad5758_chip_info },
+	{ .compatible = "adi,ad5413", .data = &ad5413_chip_info },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, ad5758_of_match);
@@ -940,5 +1127,5 @@ static struct spi_driver ad5758_driver = {
 module_spi_driver(ad5758_driver);
 
 MODULE_AUTHOR("Stefan Popa <stefan.popa@analog.com>");
-MODULE_DESCRIPTION("Analog Devices AD5758 DAC");
+MODULE_DESCRIPTION("Analog Devices AD5758 and AD5413 DAC");
 MODULE_LICENSE("GPL v2");

-- 
2.53.0


