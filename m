Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798728359;
	b=VmkMeCsPsFIjFH7YZb+Er/YrXkS7ug5lRUCe5K/76sF15vuTE/RiZ4bJRvpx478DOJeL
	 fv0h/+Owzxg9wkAwEQyz2tFO961+Sr34mX6WTJCwSBdXFWp8y9/k4nZ60GgPXkibxeki/
	 zFv9sgK+HjELk7QsviGowPGSuKhUll1UbErGqfxe5w7fgj0BeGp3dwWo+pB9LgqisOnXn
	 +8jnstbEIIlmQ+IEQaOoiCfdgNV48dOp8gIn0k9hsgKQyb8dblXF+/IcIdg8M5ogrzjBX
	 Maf/9sAE7N6O8zmR8nUbZfO+QQzAS5BJFxCFhjb02EFAppFGqLHhQGywoHYKamxx+Iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728359;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Bx27kbRivIw3+dWKdt9EBvOH1qzNGmY0+DiUo3K9QK8=;
	b=LM32u33N8LKl1oDrCb+OBykN7ktKfEyH13jvoRGeH6VowgRycfdqnDtm8JAbB5c32uFt
	 Be0yG438yzVnvcCN4K3Vc+/o64wwJbLbqcP6KqOrNGZ1uvww1cP+vLvpDG6gL4gTHb7Nd
	 3Srmko0i5ttwd1iURuJIzxmLFTNAs5qYI3pC5CwdbkCl5GWMFPzyhDDvQaBjDJR3P6XVB
	 pRrcRHN97uzkERr2wtXKbNI2vU3LktvTh7I9MZWfv0jINTBPlCRp5xC3vb6oD54tkKVpn
	 Hwr211vfrM/JcapA9peK0gGDb1L2l2eB7ayurgZkAeVx0dTgt6KrscHSh4kJD2VjXWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G8/xf62B";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E86B560A260B;
	Thu, 31 Dec 2026 14:45:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G8/xf62B
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798728358;
	b=mnx4Qywdly9/bpW9KSNHrwoz7yIRG2NjLHX6BrMJu7BgXwm/hHzhTkOinq/+yHvPbw9d
	 LTv97S1GHNZmw9vnG6w/In503F0nS8U2uOgRh+JuZV/JQTYrE5r6Im4H+yA73WXaICxfo
	 HUOj6KQ7BbIDHEDkZ19JsBMtJeEE6lRszg1OzvrgdfDc9+TApJ9oOIl3PkgxuqMHuasUB
	 N3oe98BXetMnTEd4kA1NwDABOXIwE26vzEzcyiooZ+tEC4B3kB6MV7aH3HfX9WQO5zhrF
	 HmPMeeK9R+v9UlzYYTpZ+pH13uYxDVGwDz2BeStBKmHB2Xyj/ossSehkMkkI1gxcrmA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798728358;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Bx27kbRivIw3+dWKdt9EBvOH1qzNGmY0+DiUo3K9QK8=;
	b=Zn8oIi8tC07jOcnXe/Xi+2/ci72CWCeLZlw3kuo9U0rUs7sdUBX9fSyGgiDjPaDrrPd2
	 zdpTFS/NuyCSR1/Ss4P9S+7aHUkA8eoGE9WXmX1OCez10P/GbHesTE7SrbfvFFgy5xTIw
	 DXAfFl0XboKesQPGwA49VnLil9O6X9IvWPV13DuttKUQQI3jraRc/eIA/RuC1OPTN40gA
	 9WjROBWZFzPB5zREJA4sn1vityeIJVgN+VT33K9HiQrqavC9cL40T0tvOo0MJ+xy9NhIo
	 IqvHGpQJHfjnGKMXus/GLZDnspa+v4gavk1Vr+zI+hhJSn1EMcJVFD2UljZ/HUA0WlQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 76DE61F01D4B;
	Thu, 31 Dec 2026 14:45:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798728358;
	bh=Bx27kbRivIw3+dWKdt9EBvOH1qzNGmY0+DiUo3K9QK8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=G8/xf62BwMl4zH79UlvFR0NicToApExVN9SOFSmjRDs8DaHBAzL/Qbuaf0WcMR8sj
	 4e2e0QzxQMU1KSr86CrrYC9mKPGVJ2gKg/6jVIoSxksmMt6nT8r2JEAl2H8ZvI73J0
	 TuO8wOH/Vt3HmNOiR5hS9M4KZdvN7PsvlutarWJDsJdZF/hZAasX0scuWs/M2OTU3K
	 8hspUiR4E9F664cOUbaQCMEk2QvdFCpnBE4HEpuTbnZGBGNmn7feJiVlu0Tiz/ekv2
	 PIzLOrha0FQlcRqhGb+fjPBxZdGIvxr8NOaY3PFcmmFM+Kvk//KBClgMwL/b8pTnj5
	 8IkLTVTQlyxrA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F2AF158EEC;
	Thu, 31 Dec 2026 14:45:56 +0000 (UTC)
From: Bruce Tsao via B4 Relay <devnull+bruce.tsao.analog.com@kernel.org>
Date: Thu, 31 Dec 2026 22:45:45 +0800
Subject: [PATCH v3 9/9] iio: dac: ad5758: add support for AD5413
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
Message-Id: <20261231-ad5413-upstream-v3-9-cdb880ce3280@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798728353; l=14286;
 i=bruce.tsao@analog.com; s=20261017; h=from:subject:message-id;
 bh=mtIput546NKohSpVy6xpHT2cvDqxD52mb/M22rm3VPg=;
 b=p6V8SoYCzJ/ouTtD0j+Ny8seaTlvj9Kot650bLzGxtYqpgJRCC13BSmYPASWsopfE3QrPI1Sq
 dJ6E52IwHMbDvdHi68Hbx0zWtyt3ci8XJ+biCJLAYA2880iG+gXwMWJ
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
  frame carries a CRC-8. The AD5758 keeps the CRC disabled as before.
- The reset line is handled through the reset controller framework,
  with the software reset as fallback. The reset control is requested
  before the supplies are enabled, so that a probe deferral does not
  switch the supplies on and off.
- The DAC input register is written before the output is enabled, with
  the code for 0 V or 0 mA. The data sheet asks for this write in the
  power-up sequence; without it the output on the evaluation board was
  -10.69 V or 25.72 mA until the first write from user space. The slew
  rate control is enabled after this write. The data sheet lists the
  slew rate in the step before it; in that order the write itself is
  slewed, and with adi,slew-time-us set the output went to -10.4 V at
  probe and took half the slew time to reach 0 V on the evaluation
  board. The AD5758 sequence is not changed.

The parsing of adi,slew-time-us moves into a helper, as the property
applies to both devices. The helper now fails the probe when the
property is present but cannot be read, instead of silently using the
default. This also applies to the AD5758.

The slew rate step of the AD5413 counts LSBs of the 16-bit register,
as on the AD5758, so the full scale used for the slew time is the same
for both devices. Measured on the evaluation board: with 16 s
requested, half the range takes 8 s.

A failing ad5758_init() is now reported with dev_err_probe(), so that a
probe deferral is not logged as an error.

Signed-off-by: Bruce Tsao <bruce.tsao@analog.com>
---
 drivers/iio/dac/Kconfig  |   9 +-
 drivers/iio/dac/ad5758.c | 209 ++++++++++++++++++++++++++++++++++++++++-------
 2 files changed, 187 insertions(+), 31 deletions(-)

diff --git a/drivers/iio/dac/Kconfig b/drivers/iio/dac/Kconfig
index 6352300db71f..ba6e2de36e7c 100644
--- a/drivers/iio/dac/Kconfig
+++ b/drivers/iio/dac/Kconfig
@@ -318,12 +318,15 @@ config AD5755
 	  module will be called ad5755.
 
 config AD5758
-	tristate "Analog Devices AD5758 DAC driver"
+	tristate "Analog Devices AD5758 and similar single channel DAC driver"
 	depends on SPI_MASTER
 	select CRC8
 	help
-	  Say yes here to build support for Analog Devices AD5758 single channel
-	  Digital to Analog Converter.
+	  Say yes here to build support for the following Analog Devices
+	  single channel Digital to Analog Converters:
+
+	  - AD5413 (14-bit)
+	  - AD5758 (16-bit, dc-to-dc converter)
 
 	  To compile this driver as a module, choose M here: the
 	  module will be called ad5758.
diff --git a/drivers/iio/dac/ad5758.c b/drivers/iio/dac/ad5758.c
index 7fb416f2875e..207b7d625d7d 100644
--- a/drivers/iio/dac/ad5758.c
+++ b/drivers/iio/dac/ad5758.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
- * AD5758 Digital to analog converters driver
+ * AD5758 and similar Digital to analog converters driver
  *
  * Copyright 2018 Analog Devices Inc.
  *
@@ -15,6 +15,7 @@
 #include <linux/once.h>
 #include <linux/property.h>
 #include <linux/regulator/consumer.h>
+#include <linux/reset.h>
 #include <linux/spi/spi.h>
 #include <linux/unaligned.h>
 #include <linux/units.h>
@@ -23,6 +24,8 @@
 #include <linux/iio/iio.h>
 #include <linux/iio/sysfs.h>
 
+#include <dt-bindings/iio/addac/adi,ad74413r.h>
+
 /* AD5758 registers definition */
 #define AD5758_NOP				0x00
 #define AD5758_DAC_INPUT			0x01
@@ -96,24 +99,35 @@
 
 #define AD5758_FULL_SCALE_MICRO	(65535ULL * MICRO)
 
+struct ad5758_range {
+	int reg;
+	int min;
+	int max;
+};
+
 /**
  * struct ad5758_chip_info - chip specific information
  * @name:		device name
  * @realbits:		DAC resolution in bits
  * @has_dcdc:		the device has a dc-to-dc converter
  * @has_crc:		the SPI frames carry a CRC
+ * @reset_use_reset_ctrl: the reset line is handled by a reset controller
+ * @write_dac_before_enable: the DAC code is written before the output is
+ *			enabled
+ * @voltage_range:	fixed voltage output range, for devices without a
+ *			dc-to-dc converter
+ * @current_range:	fixed current output range, for devices without a
+ *			dc-to-dc converter
  */
 struct ad5758_chip_info {
 	const char *name;
 	u8 realbits;
 	bool has_dcdc;
 	bool has_crc;
-};
-
-struct ad5758_range {
-	int reg;
-	int min;
-	int max;
+	bool reset_use_reset_ctrl;
+	bool write_dac_before_enable;
+	struct ad5758_range voltage_range;
+	struct ad5758_range current_range;
 };
 
 /**
@@ -121,11 +135,13 @@ struct ad5758_range {
  * @spi:	spi_device
  * @lock:	mutex lock
  * @gpio_reset:	gpio descriptor for the reset line
+ * @reset:	reset controller for the reset line
  * @chip:	chip specific information
  * @out_range:	struct which stores the output range
  * @dc_dc_mode:	variable which stores the mode of operation
  * @dc_dc_ilim:	variable which stores the dc-to-dc converter current limit
  * @slew_time:	variable which stores the target slew time
+ * @ch_func:	variable which stores the output function of the channel
  * @pwr_down:	variable which contains whether a channel is powered down or not
  * @d8:	spi transfer buffers
  */
@@ -133,11 +149,13 @@ struct ad5758_state {
 	struct spi_device *spi;
 	struct mutex lock;
 	struct gpio_desc *gpio_reset;
+	struct reset_control *reset;
 	const struct ad5758_chip_info *chip;
 	struct ad5758_range out_range;
 	unsigned int dc_dc_mode;
 	unsigned int dc_dc_ilim;
 	unsigned int slew_time;
+	unsigned int ch_func;
 	bool pwr_down;
 	u8 d8[3][4] __aligned(IIO_DMA_MINALIGN);
 };
@@ -505,6 +523,26 @@ static int ad5758_internal_buffers_en(struct ad5758_state *st, bool enable)
 
 static int ad5758_reset(struct ad5758_state *st)
 {
+	int ret;
+
+	if (st->reset) {
+		ret = reset_control_assert(st->reset);
+		if (ret)
+			return ret;
+
+		/* Minimum RESET low pulse width is 5 us (t15) */
+		fsleep(100);
+
+		ret = reset_control_deassert(st->reset);
+		if (ret)
+			return ret;
+
+		/* No SPI access within 100 us of a reset (t17) */
+		fsleep(100);
+
+		return 0;
+	}
+
 	if (st->gpio_reset) {
 		gpiod_set_value(st->gpio_reset, 0);
 		usleep_range(100, 1000);
@@ -544,6 +582,24 @@ static int ad5758_reg_access(struct iio_dev *indio_dev,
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
+	s64 below_zero = -(s64)st->out_range.min;
+	int span = st->out_range.max - st->out_range.min;
+
+	if (below_zero <= 0)
+		return 0;
+
+	return div_s64(below_zero * BIT_ULL(st->chip->realbits), span);
+}
+
 static int ad5758_read_raw(struct iio_dev *indio_dev,
 			   struct iio_chan_spec const *chan,
 			   int *val, int *val2, long info)
@@ -559,7 +615,7 @@ static int ad5758_read_raw(struct iio_dev *indio_dev,
 		if (ret < 0)
 			return ret;
 
-		*val = ret;
+		*val = ret >> ad5758_data_shift(st);
 		return IIO_VAL_INT;
 	case IIO_CHAN_INFO_SCALE:
 		min = st->out_range.min;
@@ -590,7 +646,8 @@ static int ad5758_write_raw(struct iio_dev *indio_dev,
 			return -EINVAL;
 
 		mutex_lock(&st->lock);
-		ret = ad5758_spi_reg_write(st, AD5758_DAC_INPUT, val);
+		ret = ad5758_spi_reg_write(st, AD5758_DAC_INPUT,
+					   val << ad5758_data_shift(st));
 		mutex_unlock(&st->lock);
 		return ret;
 	default:
@@ -723,12 +780,74 @@ static int ad5758_find_out_range(struct ad5758_state *st,
 	return -EINVAL;
 }
 
+static int ad5758_parse_slew_time(struct ad5758_state *st)
+{
+	const char *propname = "adi,slew-time-us";
+	struct device *dev = &st->spi->dev;
+	int ret;
+
+	st->slew_time = 0;
+	if (!device_property_present(dev, propname))
+		return 0;
+
+	ret = device_property_read_u32(dev, propname, &st->slew_time);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to read \"%s\"\n",
+				     propname);
+
+	return 0;
+}
+
+static int ad5758_parse_ch_func(struct ad5758_state *st)
+{
+	const char *propname = "adi,ch-func";
+	struct device *dev = &st->spi->dev;
+	int ret;
+
+	if (!device_property_present(dev, propname))
+		return dev_err_probe(dev, -EINVAL, "Missing \"%s\" property\n",
+				     propname);
+
+	ret = device_property_read_u32(dev, propname, &st->ch_func);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to read \"%s\"\n",
+				     propname);
+
+	switch (st->ch_func) {
+	case CH_FUNC_VOLTAGE_OUTPUT:
+		st->out_range = st->chip->voltage_range;
+		return 0;
+	case CH_FUNC_CURRENT_OUTPUT:
+		st->out_range = st->chip->current_range;
+		return 0;
+	default:
+		return dev_err_probe(dev, -EINVAL, "Invalid \"%s\" value %u\n",
+				     propname, st->ch_func);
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
 
+	ret = ad5758_parse_slew_time(st);
+	if (ret)
+		return ret;
+
+	/* Without a dc-to-dc converter the output is selected by adi,ch-func */
+	if (!st->chip->has_dcdc)
+		return ad5758_parse_ch_func(st);
+
 	st->dc_dc_ilim = 0;
 	ret = device_property_read_u32(&st->spi->dev,
 				       "adi,dc-dc-ilim-microamp", &tmp);
@@ -785,14 +904,6 @@ static int ad5758_parse_dt(struct ad5758_state *st)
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
 
@@ -800,10 +911,12 @@ static int ad5758_init(struct ad5758_state *st)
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
 	if (!st->chip->has_crc) {
@@ -856,7 +969,7 @@ static int ad5758_init(struct ad5758_state *st)
 		return ret;
 
 	/* Enable Slew Rate Control, set the slew rate clock and step */
-	if (st->slew_time) {
+	if (st->slew_time && !st->chip->write_dac_before_enable) {
 		ret = ad5758_slew_rate_config(st);
 		if (ret < 0)
 			return ret;
@@ -867,6 +980,21 @@ static int ad5758_init(struct ad5758_state *st)
 	if (ret < 0)
 		return ret;
 
+	if (st->chip->write_dac_before_enable) {
+		/* Without this write the output is wrong until the first one */
+		ret = ad5758_spi_reg_write(st, AD5758_DAC_INPUT,
+					   ad5758_zero_code(st) << ad5758_data_shift(st));
+		if (ret)
+			return ret;
+
+		/* Enabled after the write above, which would be slewed otherwise */
+		if (st->slew_time) {
+			ret = ad5758_slew_rate_config(st);
+			if (ret < 0)
+				return ret;
+		}
+	}
+
 	/* Enable VIOUT */
 	return ad5758_spi_write_mask(st, AD5758_DAC_CONFIG,
 				     AD5758_DAC_CONFIG_OUT_EN_MSK,
@@ -911,11 +1039,18 @@ static int ad5758_probe(struct spi_device *spi)
 	if (ret < 0)
 		return ret;
 
-	if (st->dc_dc_mode == AD5758_DCDC_MODE_DPC_VOLTAGE)
+	if (ad5758_is_voltage_out(st))
 		indio_dev->channels = ad5758_voltage_ch;
 	else
 		indio_dev->channels = ad5758_current_ch;
 
+	if (st->chip->reset_use_reset_ctrl) {
+		st->reset = devm_reset_control_get_optional_exclusive(&spi->dev, NULL);
+		if (IS_ERR(st->reset))
+			return dev_err_probe(&spi->dev, PTR_ERR(st->reset),
+					     "Failed to get reset control\n");
+	}
+
 	ret = devm_regulator_bulk_get_enable(&spi->dev,
 					     ARRAY_SIZE(ad5758_supply_names),
 					     ad5758_supply_names);
@@ -934,10 +1069,8 @@ static int ad5758_probe(struct spi_device *spi)
 		DO_ONCE_SLEEPABLE(crc8_populate_msb, ad5758_crc8_table, 0x07);
 
 	ret = ad5758_init(st);
-	if (ret < 0) {
-		dev_err(&spi->dev, "AD5758 init failed\n");
-		return ret;
-	}
+	if (ret < 0)
+		return dev_err_probe(&spi->dev, ret, "AD5758 init failed\n");
 
 	return devm_iio_device_register(&st->spi->dev, indio_dev);
 }
@@ -949,13 +1082,33 @@ static const struct ad5758_chip_info ad5758_chip_info = {
 	.has_crc = false,
 };
 
+static const struct ad5758_chip_info ad5413_chip_info = {
+	.name = "ad5413",
+	.realbits = 14,
+	.has_crc = true,
+	.reset_use_reset_ctrl = true,
+	.write_dac_before_enable = true,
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
+};
+
 static const struct spi_device_id ad5758_id[] = {
+	{ .name = "ad5413", .driver_data = (kernel_ulong_t)&ad5413_chip_info },
 	{ .name = "ad5758", .driver_data = (kernel_ulong_t)&ad5758_chip_info },
 	{ }
 };
 MODULE_DEVICE_TABLE(spi, ad5758_id);
 
 static const struct of_device_id ad5758_of_match[] = {
+	{ .compatible = "adi,ad5413", .data = &ad5413_chip_info },
 	{ .compatible = "adi,ad5758", .data = &ad5758_chip_info },
 	{ }
 };
@@ -973,5 +1126,5 @@ static struct spi_driver ad5758_driver = {
 module_spi_driver(ad5758_driver);
 
 MODULE_AUTHOR("Stefan Popa <stefan.popa@analog.com>");
-MODULE_DESCRIPTION("Analog Devices AD5758 DAC");
+MODULE_DESCRIPTION("Analog Devices AD5758 and similar single channel DACs");
 MODULE_LICENSE("GPL v2");

-- 
2.53.0


