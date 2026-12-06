Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796585466;
	b=QiBEXTov2Jwq2HiaOR7E0xBv+sOmN7W20z3I/kKmntmHN5eO576LkJnyukgapRAk00pT
	 A3dlkEo1a9jXUYH0FAMwZ/WRRn3ZupwdgAAlUkeP1sK9uDNMk8J9xsgrBXCLm1tPQt9wW
	 RnkNRJb25dFjjYMGlkKUEK53w45uQN8bTGJqWdWjlDCZlehka1XSJgrBTLLihd7N700Vn
	 c+3HiGzSO/HcUbBykdt/QjoAAfT9z5zooXhCQ8z+wl6mK/axIlCovK2tJ5D5OJrcTB0hp
	 B6rIdq449jixvj0sPszR0APFTIB0N6/PcVhTcCJZTJssqvXZBesCFKAmGl/0Xmc5r2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585466;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7TiOzPDKHF16GA7q7d6T3ORE41FJ3VV2jsyB0nJ9Tmc=;
	b=kPgWEGReqn4Hho8qjIssoUtKV2XhfMwbfk+yf7Lm9k4nx/nrkUMxLbNX9JNDwyw/AB5g
	 zwOOFE8raW36Jq6HW4iMRitncQNVILIvYDYZj06HAW5wzD4oLHAMkCRviDZqgS1bYucZ9
	 3JKrFvn2HoMz+ETkcLQLzmcc/waIg4DC9R8k5KUD7uEg+MJgWnVtXRAIBTDEfXbAm0pKs
	 zH5okiGARPtoBj5fXAnYZv3ddfTnLs/7tPYBd2KMtTYhjlKJUrDppCr69U90LTTPNCFCW
	 YFnPlKncaTpgOYUAIMjia4H+GsKaehZS5n0W5VFXeoNjjovpqQg3UQl8EfSg4TQc8mA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+DWttn0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAFEB606A321;
	Sun,  6 Dec 2026 19:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+DWttn0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796585466;
	b=RU4220KwEt12H1iV+szssfKKxJHXcXqegZwSmfat+TsJ/T1oM1KTpa/ovEcWwEfEP8hx
	 ViDIHFrglMjfMNnGafwzKyNPhLUI8FaQFq5YSIlBh0znn89m4mJRGTfAeKDgQi7CZDZ31
	 5OvcXbdhO7SfZmSvuxEoftNbZnU5U6r/ACFGLtmi7l8mnI57M/IaS5nvg/kwza5pQAbhO
	 PHpXUWougXocV/SHb1d5js+oYj87pVOWE4jmzzIbgInhpINo5SDHncioLPVb7lFbyFdq4
	 eHvhZIZQG15Qpe4aPHMIx5tlL2gcNUQoN2jruH/Vrbq3ropAMXNEv6JZlikD7G9a9cQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796585466;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7TiOzPDKHF16GA7q7d6T3ORE41FJ3VV2jsyB0nJ9Tmc=;
	b=YbuL6oX39hMaq6Lw9xvFxbiDDmc+rLFAhyjv3PHcBHSV0k1ZmqpmdKjeE5v83s6hV0ko
	 9RPcVfw2vHy/gkyaa8YdsvEA/3j2J7dQQn25x7co1cwuR8qkW4Y/IcUZqb+lvkMLhXFFI
	 Mfmb4tcI+RhIGPQ7Rgvf3CAz98MI3yUOKgpH/T4tTm4ZHcSf+e0WNDDadIiDIZ3c+RlNr
	 41W9pTIyohwEr8xto+9mlTgKE/8podnJ4TBiT39HFOWUhjCI6vw7m5768VNtu9YIqODm1
	 HNoYucFi5MpcUaKAN6m3GG10sc7g73xK0++bjadhKFiLgl8i7oHBWO5s5hbmmOc3D5Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 15EFF1F00A15;
	Sun,  6 Dec 2026 19:31:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585466;
	bh=7TiOzPDKHF16GA7q7d6T3ORE41FJ3VV2jsyB0nJ9Tmc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=D+DWttn0xzGkMxOa7ZuqJbSbyVEAjxe/MhntINAejFwKqMI7Wjzudhuy6aMxnCfi5
	 DZPgsD0WkUI/M58WP949stlV5SNbUgng6kF813DVy5qoUq6o8nESYXHjbC73uz06T3
	 ALHiDB1HlqGmN58mWKrlPSk8ZsztynD7ObOoJYplwPxjGp8EL+sB8pH7EofZXTatuB
	 FLn2mk9h//t2SGyiolP8ndts3n8oLg1jaIIN1AN05YsLNSNUoM8kXpNV7QyeyHo38G
	 Z7rYAK2erWEZNvj9Ny854K4FD+2ZUb9mgE5og7Gwpuj8kezp0Hgu3SDJXEL6gshdLP
	 K2wegMn/jeObg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9E8CD508BE;
	Sun,  6 Dec 2026 19:31:04 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 20:31:03 +0100
Subject: [PATCH v5 2/2] iio: light: add ams OSRAM TCS3430 XYZ and ambient
 light sensor driver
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
Message-Id: <20261206-iio-tcs3430-v5-2-2b7a3318913a@gmail.com>
References: <20261206-iio-tcs3430-v5-0-2b7a3318913a@gmail.com>
In-Reply-To: <20261206-iio-tcs3430-v5-0-2b7a3318913a@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Matti Vaittinen <mazziesaccount@gmail.com>, linux-iio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796585463; l=19876;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=9ZOaigydFGTQ0E5X5m/uzwR3cO9wO/AfmIsUgzP0Wpc=;
 b=Eg+verJMhxhX9RVZg1zkscMFYVFr1WO/eTobf9CjnUWTXzxIb4siqE54wmCm4Gg572YWcUCdP
 UlOQiofk3FkAo+TkC9TlwEQ5BYYT9hFB649RGiTj8O0e2ESRhrq9pRM
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com
Content-Transfer-Encoding: 7bit

From: Robert Ijtsma <robertijtsma@gmail.com>

Add an IIO driver for the ams OSRAM TCS3430 ambient light and CIE 1931
XYZ tristimulus color sensor (found at I2C address 0x39 on devices such
as the Microsoft Surface Pro X).

Unlike the older TAOS RGBC drivers (tcs3414, tcs3472) that use the 0x80
COMMAND-bit SMBus protocol and RGBC channels, and unlike the banked
MAZeT/JENCOLOR as73211 driver, the TCS3430 uses ams's direct-addressed
0x80..0xdd register map and exposes Z, Y, IR1, and X tristimulus channels.

The driver exposes:
- Illuminance (photopic Y channel) with lux/count scale
- Modified intensity channels for CIE 1931 X, Y, Z, and IR1 with
  per-channel (nW/m^2)/count scales derived from datasheet Figure 8
- Per-channel scale and shared integration time controls via the IIO GTS
  helper across 1x/4x/16x/64x/128x gain and 50.04/100.08/200.16/400.32 ms
  integration time settings
- Regulator management and system sleep suspend/resume support

Tested on Microsoft Surface Pro X SQ2 (SC8180X).

Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 MAINTAINERS                 |   1 +
 drivers/iio/light/Kconfig   |  12 +
 drivers/iio/light/Makefile  |   1 +
 drivers/iio/light/tcs3430.c | 601 ++++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 615 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index ea8ebd8ccd84..0534464e1d5d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1493,6 +1493,7 @@ AMS TCS3430 DRIVER
 M:	Robert Ijtsma <robertijtsma@gmail.com>
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/light/ams,tcs3430.yaml
+F:	drivers/iio/light/tcs3430.c
 
 AMT (Automatic Multicast Tunneling)
 M:	Taehee Yoo <ap420073@gmail.com>
diff --git a/drivers/iio/light/Kconfig b/drivers/iio/light/Kconfig
index 462fff1ddef2..10723c9fc1fc 100644
--- a/drivers/iio/light/Kconfig
+++ b/drivers/iio/light/Kconfig
@@ -609,6 +609,18 @@ config TCS3414
 	  This driver can also be built as a module.  If so, the module
 	  will be called tcs3414.
 
+config TCS3430
+	tristate "ams OSRAM TCS3430 ambient light and CIE 1931 XYZ sensor"
+	depends on I2C
+	select IIO_GTS_HELPER
+	select REGMAP_I2C
+	help
+	  If you say yes here you get support for the ams OSRAM TCS3430
+	  ambient light and CIE 1931 XYZ tristimulus color sensor.
+
+	  This driver can also be built as a module.  If so, the module
+	  will be called tcs3430.
+
 config TCS3472
 	tristate "TAOS TCS3472 color light-to-digital converter"
 	depends on I2C
diff --git a/drivers/iio/light/Makefile b/drivers/iio/light/Makefile
index 6672ed01a819..cd7b42e55246 100644
--- a/drivers/iio/light/Makefile
+++ b/drivers/iio/light/Makefile
@@ -56,6 +56,7 @@ obj-$(CONFIG_ST_UVIS25)		+= st_uvis25_core.o
 obj-$(CONFIG_ST_UVIS25_I2C)	+= st_uvis25_i2c.o
 obj-$(CONFIG_ST_UVIS25_SPI)	+= st_uvis25_spi.o
 obj-$(CONFIG_TCS3414)		+= tcs3414.o
+obj-$(CONFIG_TCS3430)		+= tcs3430.o
 obj-$(CONFIG_TCS3472)		+= tcs3472.o
 obj-$(CONFIG_SENSORS_TSL2563)	+= tsl2563.o
 obj-$(CONFIG_TSL2583)		+= tsl2583.o
diff --git a/drivers/iio/light/tcs3430.c b/drivers/iio/light/tcs3430.c
new file mode 100644
index 000000000000..d0bac19696b4
--- /dev/null
+++ b/drivers/iio/light/tcs3430.c
@@ -0,0 +1,601 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * ams OSRAM TCS3430 ambient light and CIE 1931 XYZ sensor driver
+ *
+ * Copyright (C) 2026 Robert Ijtsma <robertijtsma@gmail.com>
+ *
+ * Datasheet:
+ *   https://look.ams-osram.com/m/43d518b4cd81e3f2/original/TCS3430-DS000539.pdf
+ */
+
+#include <linux/array_size.h>
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/cleanup.h>
+#include <linux/dev_printk.h>
+#include <linux/device/devres.h>
+#include <linux/err.h>
+#include <linux/i2c.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/pm.h>
+#include <linux/regmap.h>
+#include <linux/regulator/consumer.h>
+#include <linux/types.h>
+
+#include <asm/byteorder.h>
+
+#include <linux/iio/iio.h>
+#include <linux/iio/iio-gts-helper.h>
+
+#define TCS3430_REG_ENABLE		0x80
+#define   TCS3430_ENABLE_PON		BIT(0)
+#define   TCS3430_ENABLE_AEN		BIT(1)
+#define TCS3430_REG_ATIME		0x81
+#define TCS3430_REG_CFG1		0x90
+#define   TCS3430_CFG1_AGAIN_MASK	GENMASK(1, 0)
+#define TCS3430_REG_ID			0x92
+#define   TCS3430_ID_MASK		GENMASK(7, 2)
+#define   TCS3430_ID_VAL		0xdc
+#define TCS3430_REG_CH0DATAL		0x94
+#define TCS3430_REG_CH1DATAL		0x96
+#define TCS3430_REG_CH2DATAL		0x98
+#define TCS3430_REG_CH3DATAL		0x9a
+#define TCS3430_REG_CH3DATAH		0x9b
+#define TCS3430_REG_CFG2		0x9f
+#define   TCS3430_CFG2_DEFAULT		0x04
+#define   TCS3430_CFG2_HGAIN		BIT(4)
+#define TCS3430_REG_CFG3		0xab
+#define   TCS3430_CFG3_DEFAULT		0x0c
+#define TCS3430_REG_INTENAB		0xdd
+
+#define TCS3430_DEFAULT_GAIN_SEL	2	/* 16x */
+#define TCS3430_DEFAULT_ATIME_SEL	71	/* 72 * 2.78 ms = 200.16 ms */
+
+enum tcs3430_chan_idx {
+	TCS3430_CHAN_LIGHT,
+	TCS3430_CHAN_Z,
+	TCS3430_CHAN_Y,
+	TCS3430_CHAN_IR1,
+	TCS3430_CHAN_X,
+	TCS3430_NUM_CHANS
+};
+
+struct tcs3430_scale_spec {
+	int max_scale_int;
+	int max_scale_nano;
+};
+
+/*
+ * Typical bare-sensor sensitivities from datasheet Figure 8 at AGAIN = 16x
+ * and ATIME = 400 ms (144 cycles = 400.32 ms, total_gain = 16 * 8 = 128):
+ *
+ * Warm-white 2700 K LED (Ee = 25 uW/cm^2, ~330 lm/W => 82.5 lux; CIE 1931
+ * chromaticity x = 0.4599, y = 0.4106, z = 0.1295):
+ *   CH3 (X):   74 counts/(uW/cm^2)   -> 1850 counts @ 135.29 mW/m^2 CIE X
+ *   CH1 (Y):   62 counts/(uW/cm^2)   -> 1550 counts @ 120.79 mW/m^2 CIE Y
+ *   CH0 (Z):   12.2 counts/(uW/cm^2) ->  305 counts @  38.10 mW/m^2 CIE Z
+ * Far-red 730 nm LED (Ee = 11.6 uW/cm^2):
+ *   CH2 (IR1): 135 counts/(uW/cm^2)
+ *
+ * Per Documentation/ABI/testing/sysfs-bus-iio, illuminance scale is in lux
+ * per count and CIE 1931 XYZ / intensity scales are in nW/m^2 per count.
+ * At minimum total_gain = 1 (AGAIN = 1x, ATIME = 50.04 ms):
+ *   Illuminance (CH1): 128 * 82.5 / 1550      = 6.812903424 lux/count
+ *   CIE X (CH3):       128 * 135290000 / 1850 = 9361108 (nW/m^2)/count
+ *   CIE Y (CH1):       128 * 120790000 / 1550 = 9974940 (nW/m^2)/count
+ *   CIE Z (CH0):       128 *  38100000 /  305 = 15988354 (nW/m^2)/count
+ *   IR1 (CH2):         128 *  10000000 /  135 = 9481482 (nW/m^2)/count
+ */
+static const struct tcs3430_scale_spec tcs3430_max_scales[TCS3430_NUM_CHANS] = {
+	[TCS3430_CHAN_LIGHT] = { 6, 812903424 },
+	[TCS3430_CHAN_Z]     = { 15988354, 0 },
+	[TCS3430_CHAN_Y]     = { 9974940, 0 },
+	[TCS3430_CHAN_IR1]   = { 9481482, 0 },
+	[TCS3430_CHAN_X]     = { 9361108, 0 },
+};
+
+static const struct iio_gain_sel_pair tcs3430_gain_sel[] = {
+	GAIN_SCALE_GAIN(1, 0),
+	GAIN_SCALE_GAIN(4, 1),
+	GAIN_SCALE_GAIN(16, 2),
+	GAIN_SCALE_GAIN(64, 3),
+	GAIN_SCALE_GAIN(128, 4),
+};
+
+/*
+ * Integration time = (ATIME + 1) * 2.78 ms.
+ * Default 200.16 ms (72 cycles, ATIME = 71) is placed first so
+ * iio_gts_find_gain_time_sel_for_scale() prefers it when possible.
+ */
+static const struct iio_itime_sel_mul tcs3430_itime_sel[] = {
+	GAIN_SCALE_ITIME_US(200160, 71, 4),
+	GAIN_SCALE_ITIME_US(100080, 35, 2),
+	GAIN_SCALE_ITIME_US(50040, 17, 1),
+	GAIN_SCALE_ITIME_US(400320, 143, 8),
+};
+
+struct tcs3430_data {
+	struct regmap *regmap;
+	struct iio_gts gts[TCS3430_NUM_CHANS];
+	/* Protects device configuration across multi-register updates */
+	struct mutex lock;
+	u8 gain_sel;
+	u8 atime;
+};
+
+static const struct regmap_range tcs3430_volatile_ranges[] = {
+	regmap_reg_range(TCS3430_REG_ID, TCS3430_REG_CH3DATAH),
+};
+
+static const struct regmap_access_table tcs3430_volatile_table = {
+	.yes_ranges = tcs3430_volatile_ranges,
+	.n_yes_ranges = ARRAY_SIZE(tcs3430_volatile_ranges),
+};
+
+static const struct regmap_config tcs3430_regmap_config = {
+	.name = "tcs3430",
+	.reg_bits = 8,
+	.val_bits = 8,
+	.max_register = TCS3430_REG_INTENAB,
+	.volatile_table = &tcs3430_volatile_table,
+	.cache_type = REGCACHE_MAPLE,
+};
+
+static struct iio_gts *tcs3430_chan_gts(struct tcs3430_data *data,
+					const struct iio_chan_spec *chan)
+{
+	if (chan->type == IIO_LIGHT)
+		return &data->gts[TCS3430_CHAN_LIGHT];
+
+	switch (chan->channel2) {
+	case IIO_MOD_Z:
+		return &data->gts[TCS3430_CHAN_Z];
+	case IIO_MOD_Y:
+		return &data->gts[TCS3430_CHAN_Y];
+	case IIO_MOD_LIGHT_IR:
+		return &data->gts[TCS3430_CHAN_IR1];
+	case IIO_MOD_X:
+		return &data->gts[TCS3430_CHAN_X];
+	default:
+		return NULL;
+	}
+}
+
+static int tcs3430_apply_gain(struct tcs3430_data *data, u8 gain_sel)
+{
+	struct regmap *map = data->regmap;
+	u8 cfg1, cfg2;
+	int ret;
+
+	if (gain_sel == 4) {
+		cfg1 = FIELD_PREP(TCS3430_CFG1_AGAIN_MASK, 3);
+		cfg2 = TCS3430_CFG2_DEFAULT | TCS3430_CFG2_HGAIN;
+	} else {
+		cfg1 = FIELD_PREP(TCS3430_CFG1_AGAIN_MASK, gain_sel);
+		cfg2 = TCS3430_CFG2_DEFAULT;
+	}
+
+	ret = regmap_write(map, TCS3430_REG_CFG1, cfg1);
+	if (ret)
+		return ret;
+
+	ret = regmap_write(map, TCS3430_REG_CFG2, cfg2);
+	if (ret)
+		return ret;
+
+	data->gain_sel = gain_sel;
+
+	return 0;
+}
+
+static int tcs3430_apply_itime(struct tcs3430_data *data, u8 atime)
+{
+	int ret;
+
+	ret = regmap_write(data->regmap, TCS3430_REG_ATIME, atime);
+	if (ret)
+		return ret;
+
+	data->atime = atime;
+
+	return 0;
+}
+
+static int tcs3430_init_hw(struct tcs3430_data *data)
+{
+	struct regmap *map = data->regmap;
+	int ret;
+
+	ret = regmap_write(map, TCS3430_REG_ENABLE, 0x00);
+	if (ret)
+		return ret;
+
+	ret = tcs3430_apply_itime(data, data->atime);
+	if (ret)
+		return ret;
+
+	ret = tcs3430_apply_gain(data, data->gain_sel);
+	if (ret)
+		return ret;
+
+	ret = regmap_write(map, TCS3430_REG_CFG3, TCS3430_CFG3_DEFAULT);
+	if (ret)
+		return ret;
+
+	ret = regmap_write(map, TCS3430_REG_INTENAB, 0x00);
+	if (ret)
+		return ret;
+
+	return regmap_write(map, TCS3430_REG_ENABLE,
+			    TCS3430_ENABLE_PON | TCS3430_ENABLE_AEN);
+}
+
+static void tcs3430_power_off(void *priv)
+{
+	struct tcs3430_data *data = priv;
+
+	regmap_write(data->regmap, TCS3430_REG_ENABLE, 0x00);
+}
+
+static int tcs3430_read_raw(struct iio_dev *indio_dev,
+			    const struct iio_chan_spec *chan,
+			    int *val, int *val2, long mask)
+{
+	struct tcs3430_data *data = iio_priv(indio_dev);
+	int ret;
+
+	switch (mask) {
+	case IIO_CHAN_INFO_RAW: {
+		struct regmap *map = data->regmap;
+		__le16 raw;
+
+		guard(mutex)(&data->lock);
+
+		ret = regmap_bulk_read(map, chan->address, &raw, sizeof(raw));
+		if (ret)
+			return ret;
+
+		*val = le16_to_cpu(raw);
+
+		return IIO_VAL_INT;
+	}
+
+	case IIO_CHAN_INFO_SCALE: {
+		struct iio_gts *gts = tcs3430_chan_gts(data, chan);
+		int gain, itime;
+
+		if (!gts)
+			return -EINVAL;
+
+		guard(mutex)(&data->lock);
+
+		gain = iio_gts_find_gain_by_sel(gts, data->gain_sel);
+		if (gain < 0)
+			return gain;
+
+		itime = iio_gts_find_int_time_by_sel(gts, data->atime);
+		if (itime < 0)
+			return itime;
+
+		ret = iio_gts_get_scale(gts, gain, itime, val, val2);
+		if (ret)
+			return ret;
+
+		return IIO_VAL_INT_PLUS_NANO;
+	}
+
+	case IIO_CHAN_INFO_INT_TIME: {
+		struct iio_gts *gts = &data->gts[TCS3430_CHAN_LIGHT];
+		int itime;
+
+		guard(mutex)(&data->lock);
+
+		itime = iio_gts_find_int_time_by_sel(gts, data->atime);
+		if (itime < 0)
+			return itime;
+
+		*val = 0;
+		*val2 = itime;
+
+		return IIO_VAL_INT_PLUS_MICRO;
+	}
+
+	default:
+		return -EINVAL;
+	}
+}
+
+static int tcs3430_set_scale(struct tcs3430_data *data, struct iio_gts *gts,
+			     int val, int val2)
+{
+	int gain_sel, time_sel, ret;
+
+	if (!gts)
+		return -EINVAL;
+
+	ret = iio_gts_find_gain_sel_for_scale_using_time(gts, data->atime,
+							 val, val2, &gain_sel);
+	if (ret) {
+		ret = iio_gts_find_gain_time_sel_for_scale(gts, val, val2,
+							   &gain_sel, &time_sel);
+		if (ret)
+			return ret;
+
+		ret = tcs3430_apply_itime(data, time_sel);
+		if (ret)
+			return ret;
+	}
+
+	return tcs3430_apply_gain(data, gain_sel);
+}
+
+static int tcs3430_set_itime(struct tcs3430_data *data, int val, int val2)
+{
+	struct device *dev = regmap_get_device(data->regmap);
+	struct iio_gts *gts = &data->gts[TCS3430_CHAN_LIGHT];
+	int prev_gain, prev_time, new_gain, gain_sel, time_sel, ret;
+	bool gain_in_range;
+
+	if (val || !iio_gts_valid_time(gts, val2))
+		return -EINVAL;
+
+	prev_time = iio_gts_find_int_time_by_sel(gts, data->atime);
+	if (prev_time < 0)
+		return prev_time;
+	if (prev_time == val2)
+		return 0;
+
+	prev_gain = iio_gts_find_gain_by_sel(gts, data->gain_sel);
+	if (prev_gain < 0)
+		return prev_gain;
+
+	ret = iio_gts_find_new_gain_by_gain_time_min(gts, prev_gain,
+						     prev_time, val2,
+						     &new_gain, &gain_in_range);
+	if (ret)
+		return ret;
+	if (!gain_in_range)
+		dev_dbg(dev, "optimal gain out of range for integration time %d\n", val2);
+
+	time_sel = iio_gts_find_sel_by_int_time(gts, val2);
+	if (time_sel < 0)
+		return time_sel;
+
+	gain_sel = iio_gts_find_sel_by_gain(gts, new_gain);
+	if (gain_sel < 0)
+		return gain_sel;
+
+	ret = tcs3430_apply_itime(data, time_sel);
+	if (ret)
+		return ret;
+
+	return tcs3430_apply_gain(data, gain_sel);
+}
+
+static int tcs3430_write_raw(struct iio_dev *indio_dev,
+			     const struct iio_chan_spec *chan,
+			     int val, int val2, long mask)
+{
+	struct tcs3430_data *data = iio_priv(indio_dev);
+
+	guard(mutex)(&data->lock);
+
+	switch (mask) {
+	case IIO_CHAN_INFO_SCALE:
+		return tcs3430_set_scale(data, tcs3430_chan_gts(data, chan),
+					 val, val2);
+	case IIO_CHAN_INFO_INT_TIME:
+		return tcs3430_set_itime(data, val, val2);
+	default:
+		return -EINVAL;
+	}
+}
+
+static int tcs3430_write_raw_get_fmt(struct iio_dev *indio_dev,
+				     const struct iio_chan_spec *chan,
+				     long mask)
+{
+	switch (mask) {
+	case IIO_CHAN_INFO_SCALE:
+		return IIO_VAL_INT_PLUS_NANO;
+	case IIO_CHAN_INFO_INT_TIME:
+		return IIO_VAL_INT_PLUS_MICRO;
+	default:
+		return -EINVAL;
+	}
+}
+
+static int tcs3430_read_avail(struct iio_dev *indio_dev,
+			      const struct iio_chan_spec *chan,
+			      const int **vals, int *type, int *length,
+			      long mask)
+{
+	struct tcs3430_data *data = iio_priv(indio_dev);
+	struct iio_gts *gts;
+
+	switch (mask) {
+	case IIO_CHAN_INFO_SCALE:
+		gts = tcs3430_chan_gts(data, chan);
+		if (!gts)
+			return -EINVAL;
+
+		return iio_gts_all_avail_scales(gts, vals, type, length);
+	case IIO_CHAN_INFO_INT_TIME:
+		return iio_gts_avail_times(&data->gts[TCS3430_CHAN_LIGHT],
+					   vals, type, length);
+	default:
+		return -EINVAL;
+	}
+}
+
+#define TCS3430_INTENSITY_CHANNEL(_mod, _addr) {			\
+	.type = IIO_INTENSITY,						\
+	.modified = 1,							\
+	.channel2 = (_mod),						\
+	.address = (_addr),						\
+	.info_mask_separate = BIT(IIO_CHAN_INFO_RAW) |			\
+			      BIT(IIO_CHAN_INFO_SCALE),			\
+	.info_mask_separate_available = BIT(IIO_CHAN_INFO_SCALE),	\
+	.info_mask_shared_by_all = BIT(IIO_CHAN_INFO_INT_TIME),		\
+	.info_mask_shared_by_all_available =				\
+		BIT(IIO_CHAN_INFO_INT_TIME),				\
+}
+
+static const struct iio_chan_spec tcs3430_channels[] = {
+	{
+		.type = IIO_LIGHT,
+		.address = TCS3430_REG_CH1DATAL,
+		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW) |
+				      BIT(IIO_CHAN_INFO_SCALE),
+		.info_mask_separate_available = BIT(IIO_CHAN_INFO_SCALE),
+		.info_mask_shared_by_all = BIT(IIO_CHAN_INFO_INT_TIME),
+		.info_mask_shared_by_all_available =
+			BIT(IIO_CHAN_INFO_INT_TIME),
+	},
+	TCS3430_INTENSITY_CHANNEL(IIO_MOD_Z, TCS3430_REG_CH0DATAL),
+	TCS3430_INTENSITY_CHANNEL(IIO_MOD_Y, TCS3430_REG_CH1DATAL),
+	TCS3430_INTENSITY_CHANNEL(IIO_MOD_LIGHT_IR, TCS3430_REG_CH2DATAL),
+	TCS3430_INTENSITY_CHANNEL(IIO_MOD_X, TCS3430_REG_CH3DATAL),
+};
+
+static const struct iio_info tcs3430_info = {
+	.read_raw = tcs3430_read_raw,
+	.write_raw = tcs3430_write_raw,
+	.write_raw_get_fmt = tcs3430_write_raw_get_fmt,
+	.read_avail = tcs3430_read_avail,
+};
+
+static int tcs3430_probe(struct i2c_client *client)
+{
+	struct device *dev = &client->dev;
+	struct tcs3430_data *data;
+	struct iio_dev *indio_dev;
+	unsigned int dev_id, i;
+	int ret;
+
+	indio_dev = devm_iio_device_alloc(dev, sizeof(*data));
+	if (!indio_dev)
+		return -ENOMEM;
+
+	ret = devm_regulator_get_enable(dev, "vdd");
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to enable vdd supply\n");
+
+	data = iio_priv(indio_dev);
+	data->regmap = devm_regmap_init_i2c(client, &tcs3430_regmap_config);
+	if (IS_ERR(data->regmap))
+		return dev_err_probe(dev, PTR_ERR(data->regmap),
+				     "failed to initialize regmap\n");
+
+	for (i = 0; i < TCS3430_NUM_CHANS; i++) {
+		ret = devm_iio_init_iio_gts(dev,
+					    tcs3430_max_scales[i].max_scale_int,
+					    tcs3430_max_scales[i].max_scale_nano,
+					    tcs3430_gain_sel,
+					    ARRAY_SIZE(tcs3430_gain_sel),
+					    tcs3430_itime_sel,
+					    ARRAY_SIZE(tcs3430_itime_sel),
+					    &data->gts[i]);
+		if (ret)
+			return ret;
+	}
+
+	data->gain_sel = TCS3430_DEFAULT_GAIN_SEL;
+	data->atime = TCS3430_DEFAULT_ATIME_SEL;
+	i2c_set_clientdata(client, data);
+
+	ret = devm_mutex_init(dev, &data->lock);
+	if (ret)
+		return ret;
+
+	ret = regmap_read(data->regmap, TCS3430_REG_ID, &dev_id);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to read device ID\n");
+	if ((dev_id & TCS3430_ID_MASK) != TCS3430_ID_VAL)
+		dev_info(dev, "unexpected part ID 0x%02x\n", dev_id);
+
+	ret = tcs3430_init_hw(data);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to initialize device\n");
+
+	ret = devm_add_action_or_reset(dev, tcs3430_power_off, data);
+	if (ret)
+		return ret;
+
+	indio_dev->name = "tcs3430";
+	indio_dev->info = &tcs3430_info;
+	indio_dev->modes = INDIO_DIRECT_MODE;
+	indio_dev->channels = tcs3430_channels;
+	indio_dev->num_channels = ARRAY_SIZE(tcs3430_channels);
+
+	return devm_iio_device_register(dev, indio_dev);
+}
+
+static int tcs3430_suspend(struct device *dev)
+{
+	struct tcs3430_data *data = i2c_get_clientdata(to_i2c_client(dev));
+	struct regmap *map = data->regmap;
+	int ret;
+
+	guard(mutex)(&data->lock);
+
+	ret = regmap_write(map, TCS3430_REG_ENABLE, 0x00);
+	if (ret)
+		return ret;
+
+	regcache_cache_only(map, true);
+
+	return 0;
+}
+
+static int tcs3430_resume(struct device *dev)
+{
+	struct tcs3430_data *data = i2c_get_clientdata(to_i2c_client(dev));
+	struct regmap *map = data->regmap;
+	int ret;
+
+	guard(mutex)(&data->lock);
+
+	regcache_cache_only(map, false);
+	regcache_mark_dirty(map);
+
+	ret = regcache_sync(map);
+	if (ret) {
+		regcache_cache_only(map, true);
+		return ret;
+	}
+
+	return regmap_write(map, TCS3430_REG_ENABLE,
+			    TCS3430_ENABLE_PON | TCS3430_ENABLE_AEN);
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(tcs3430_pm_ops, tcs3430_suspend, tcs3430_resume);
+
+static const struct of_device_id tcs3430_of_match[] = {
+	{ .compatible = "ams,tcs3430" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, tcs3430_of_match);
+
+static const struct i2c_device_id tcs3430_id[] = {
+	{ .name = "tcs3430" },
+	{ }
+};
+MODULE_DEVICE_TABLE(i2c, tcs3430_id);
+
+static struct i2c_driver tcs3430_driver = {
+	.driver = {
+		.name = "tcs3430",
+		.of_match_table = tcs3430_of_match,
+		.pm = pm_sleep_ptr(&tcs3430_pm_ops),
+	},
+	.probe = tcs3430_probe,
+	.id_table = tcs3430_id,
+};
+module_i2c_driver(tcs3430_driver);
+
+MODULE_AUTHOR("Robert Ijtsma <robertijtsma@gmail.com>");
+MODULE_DESCRIPTION("ams OSRAM TCS3430 ambient light and CIE 1931 XYZ sensor driver");
+MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("IIO_GTS_HELPER");

-- 
2.56.1


