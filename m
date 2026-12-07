Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796653041;
	b=XdY1q3/maZuTZqSNPfxg1VDTQTtmp7hEnkaG8NYsArKLbG12Aqmy6zCvy54r0eVzikK8
	 l7BZ9l0dWifkYe7OJfYvJBBJRQWzfOQBGlVe9l/hqOsoSxPmVVbA28F8P90VZ/nwF32NZ
	 8wEvMnoPVMlq8Ixi9chNcSbVW7v8zoF+OYR0gDF9QLTkBAmavfJHa75Nnz2avsdzfXfXD
	 GaiEmmz7XjcFLmemS2LTVt/rIalsODPaoL7NKvV+uW1CathZzrs/z6J/lCl6dKLj3sDfK
	 +nC7+FlSCQZXnLBX/d4jYbz2icCQwwITL0aotTBdCAQjJCZ3ZzYLrcVYqGJ6QaBMw2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653041;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kpFIIegXltlGZX75x++8dfjR83WSwOQLiyyodUQkv/Y=;
	b=zeaq4W8R8w7ozqrOIqkqgSzcGnpBxJNIswxIFX1UrB3t89hoFhCM5LesckwpPfAdJZxY
	 o9OODexfc2AUjol2RrslHfgixi7tMvqij+//0wDOd75x4Z1hpTkpFYyW9foodXGKq8KDY
	 LxUZpSruGwRxrvLTEqUFxhBsit2wZ6RmMNP8eY71mTjNN7RndNUUrZXkYYagwfD8QIOic
	 D798vezxCAUyqz6ZcjLxP8PSHO/6cJirGZOfAzEDz1i0QAWL0u9GXW7wxy/AD3yJH5jYc
	 u0+hIB6XQysEIewkY6QEUVee51v3t83ZcVyZxKZYZB3PY8fP9QkHAdEFBn0YCyiLBNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBieNo9+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 606C5606A31D;
	Mon,  7 Dec 2026 14:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBieNo9+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796653041;
	b=RNfz7aLSlaVJ7qXdXzpQGBcQinn/WH115QCZlYCPxxkcTa8V85YMgBa0Lbx/ZUqeqIv6
	 0vnB+znqv1sNF1jOcvE5wvdJAjc5JAPDz1SxgcTY2TnkQ0Y8kPjmvOEZkTdhO1We9mWCN
	 HSr25LumlZTnskq0jrbYfwR0YU3/OhQqohhSyxb1bTwMBssKg6Q2Qz6QkEQfGC5IK6J2s
	 yCD90eNwzr2WHIHWop7brXIRqKCCWKk6YOvPJd/g/sTKzHO/Jd0o/8B77CswP3FRkLHzs
	 eBE/CokSVWJRprj695oxXSqZrSBeIW7KJyJ3ULbSeT+9I2j5+8gl0IbcqpO+1nRaaBQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796653041;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kpFIIegXltlGZX75x++8dfjR83WSwOQLiyyodUQkv/Y=;
	b=esGDqy+dmNL0sj56S9ymWmirSJegg/XZrEsaWl55hOsADGJYeNo/UWUhAu+S6Ioya5ZI
	 eSlENHPcOIFHQtTgar1daU0MKXkvTNDXULG8GNwc1NlHsqVmwfi34EZCHHTt98cXKwG1H
	 hJfb5lNe/telO9nuJAd9j4vSmdFsxSw8StKRHQySZmksLZ2FicWuM21bvHuGE3c4JmCC2
	 OTvjRGVLQEUGJu/AchIVvrrZOOwcllDQOrLC9LXix6Z7Ouxgh54jeEhEBCV8/QbWb8sYW
	 zrafNWzFFnZTJ3/6xsEkEPecUfYipDRHII3TPakY75JKfneo9Yej2FYwTq2+/nCppzw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 343581F00A22;
	Mon,  7 Dec 2026 14:17:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796653041;
	bh=kpFIIegXltlGZX75x++8dfjR83WSwOQLiyyodUQkv/Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eBieNo9+Je74l3LbbIavcrrACi+WdVqy/Wsef5OjVpD9YWoR8ECXeAGE/nMkXNmFl
	 M+4DbDvGzRt9CjumaUOWvOzzmFspALukXO9kTxTwl/HaJ0b1lGC3P65flF69iZOSKA
	 +IO+uLCVPBWd4yJ8drTBpp6ohmFH2me1BS1nx6mRNpOXclQRHNWfrB9NpViRLPNaPv
	 gJxAsZiPRurtHpNDk9PbLjGwYAGCVz0CfopZKuHiuPgzJtND3bLdYgkxYG4SztDCSx
	 pl0sc/7tCfQ3WNC4A+zN1B/ynaWhMhZiJz7Vv1szSIhl/xWMx6xg2jOX2pn+TPHBY8
	 ME/8KgRQ8llBw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BA4DD50D76;
	Mon,  7 Dec 2026 14:17:18 +0000 (UTC)
From: Aurelie Fontaine via B4 Relay <devnull+aurelie.fontaine.tdk.com@kernel.org>
Date: Mon, 07 Dec 2026 15:17:10 +0100
Subject: [PATCH 2/6] iio: magnetometer: add ICT-1531x driver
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
Message-Id: <20261207-iio-mag-ict1531x-v1-2-e64942d73e49@tdk.com>
References: <20261207-iio-mag-ict1531x-v1-0-e64942d73e49@tdk.com>
In-Reply-To: <20261207-iio-mag-ict1531x-v1-0-e64942d73e49@tdk.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Aurelie Fontaine <aurelie.fontaine@tdk.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796653037; l=14901;
 i=aurelie.fontaine@tdk.com; s=20261207; h=from:subject:message-id;
 bh=kvg6vrVAIKPPQ3ieTHjOecc5G5MTr4bWfyJUwr/Qumo=;
 b=aCFhWYqH6owIGLiNPguXprfzf0xsuX9+HWwAYcAcV9QXXH4iv3cKdrUnEvrGDcG0MErPq606o
 SXL/MkceCdYAJpyz9Q3ncOQLiC5nAz5MDmmRtFxzdaN8xAPbKh9Ot60
X-Developer-Key: i=aurelie.fontaine@tdk.com; a=ed25519;
 pk=pv0WyxZm5hYkO8AL1UtIgOYL7E6rg8MOBfqHD+5ItyM=
X-Endpoint-Received: by B4 Relay for aurelie.fontaine@tdk.com/20261207 with
 auth_id=1776
X-Original-From: Aurelie Fontaine <aurelie.fontaine@tdk.com>
Reply-To: aurelie.fontaine@tdk.com
Content-Transfer-Encoding: 7bit

From: Aurelie Fontaine <aurelie.fontaine@tdk.com>

Add support for the TDK Invensense ICT-15312 and ICT15318 3-axis
magnetometers, connected over I2C. The driver exposes the raw
magnetic field readings through the IIO sysfs interface.

Signed-off-by: Aurelie Fontaine <aurelie.fontaine@tdk.com>
---
 drivers/iio/magnetometer/Kconfig    |  16 ++
 drivers/iio/magnetometer/Makefile   |   2 +
 drivers/iio/magnetometer/ict1531x.c | 457 ++++++++++++++++++++++++++++++++++++
 3 files changed, 475 insertions(+)

diff --git a/drivers/iio/magnetometer/Kconfig b/drivers/iio/magnetometer/Kconfig
index d359003b248e..230b451fd743 100644
--- a/drivers/iio/magnetometer/Kconfig
+++ b/drivers/iio/magnetometer/Kconfig
@@ -209,6 +209,22 @@ config INFINEON_TLV493D
 	  To compile this driver as a module, choose M here: the module
 	  will be called tlv493d.
 
+config INV_ICT1531X
+	tristate "TDK-Invensense ICT-1531x 3-axis magnetometer driver"
+	depends on I2C
+	select REGMAP_I2C
+	select IIO_BUFFER
+	select IIO_TRIGGERED_BUFFER
+	select IIO_SW_TRIGGER
+	select IIO_HRTIMER_TRIGGER
+	help
+	  This driver supports the TDK-Invensense ICT-1531x 3-axis
+	  magnetometer over I2C.
+
+	  This driver can also be compiled as a module.
+	  To compile this driver as a module, choose M here: the module
+	  will be called ict1531x.
+
 config QMC5883L
 	tristate "QST QMC5883L 3-Axis Magnetic Sensor"
 	depends on I2C
diff --git a/drivers/iio/magnetometer/Makefile b/drivers/iio/magnetometer/Makefile
index 8f2205975c1b..a08a80661213 100644
--- a/drivers/iio/magnetometer/Makefile
+++ b/drivers/iio/magnetometer/Makefile
@@ -27,6 +27,8 @@ obj-$(CONFIG_IIO_ST_MAGN_SPI_3AXIS) += st_magn_spi.o
 
 obj-$(CONFIG_INFINEON_TLV493D)		+= tlv493d.o
 
+obj-$(CONFIG_INV_ICT1531X)		+= ict1531x.o
+
 obj-$(CONFIG_QMC5883L)			+= qmc5883l.o
 obj-$(CONFIG_QMC6308)			+= qmc6308.o
 
diff --git a/drivers/iio/magnetometer/ict1531x.c b/drivers/iio/magnetometer/ict1531x.c
new file mode 100644
index 000000000000..bc7ea859998b
--- /dev/null
+++ b/drivers/iio/magnetometer/ict1531x.c
@@ -0,0 +1,457 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * ICT-1531x 3-axis compass driver
+ *
+ * Copyright (C) 2024 InvenSense, Inc.
+ */
+
+#include <linux/delay.h>
+#include <linux/err.h>
+#include <linux/i2c.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/of.h>
+#include <linux/pm.h>
+#include <linux/regmap.h>
+#include <linux/regulator/consumer.h>
+#include <linux/types.h>
+
+#include <linux/iio/buffer.h>
+#include <linux/iio/iio.h>
+#include <linux/iio/sw_trigger.h>
+#include <linux/iio/sysfs.h>
+#include <linux/iio/trigger.h>
+#include <linux/iio/trigger_consumer.h>
+#include <linux/iio/triggered_buffer.h>
+
+/* register definitions */
+#define ICT1531X_REG_MANU_ID		0x00
+#define ICT1531X_REG_CHIP_ID		0x01
+#define ICT1531X_REG_MODE_CTRL		0x04
+#define ICT1531X_REG_MODE_STATUS	0x05
+#define ICT1531X_REG_STATUS		0x06
+#define ICT1531X_REG_FRAME_CNT		0x07
+#define ICT1531X_REG_TEMP_DATA		0x08
+#define ICT1531X_REG_MAG_X_DATA		0x0A
+#define ICT1531X_REG_MAG_Y_DATA		0x0C
+#define ICT1531X_REG_MAG_Z_DATA		0x0E
+#define ICT1531X_REG_SEQ_CTRL		0x7C
+#define ICT1531X_REG_GLOBAL_LOCK	0x7F
+
+/* register values */
+#define ICT1531X_MANUFACTURER_ID	0xE7
+#define ICT1531X_CHIP_ID		0x45
+#define ICT1531X_MODE_CTRL_MODE(_val)	FIELD_PREP(GENMASK(1, 0), _val)
+#define ICT1531X_MODE_CTRL_ODR(_val)	FIELD_PREP(GENMASK(6, 4), _val)
+#define ICT1531X_STATUS_DATA_READY	BIT(0)
+#define ICT1531X_FRAME_CNT_GET(_val)	FIELD_GET(GENMASK(2, 0), _val)
+#define ICT1531X_SEQ_CTRL_SOFT_RESET	BIT(7)
+#define ICT1531X_LOCK_UNLOCK_VAL	0xCA
+
+/* vdd rise + bootup time = 5ms */
+#define ICT1531X_POWER_UP_TIME_US	5000
+#define ICT1531X_MEASUREMENT_TIME_US	3355
+
+#define ICT1531X_TEMP_OFFSET_UDEGC	(25 * 1000000)
+#define ICT1531X_TEMP_SENS_UDEGC	6250
+/* 0.075 uT resoluton to micro Gauss */
+#define ICT1531X_RAW_TO_MICRO_GAUSS	750
+
+enum ict1531x_mode_ctrl_mode {
+	ICT1531X_MODE_CTRL_MODE_SLEEP,
+	ICT1531X_MODE_CTRL_MODE_PULSED,
+	ICT1531X_MODE_CTRL_MODE_SINGLE,
+	ICT1531X_MODE_CTRL_MODE_MRM,
+};
+
+enum ict1531x_mode_ctrl_odr {
+	ICT1531X_MODE_CTRL_ODR_100Hz,
+	ICT1531X_MODE_CTRL_ODR_50HZ,
+	ICT1531X_MODE_CTRL_ODR_20HZ,
+	ICT1531X_MODE_CTRL_ODR_10HZ,
+	ICT1531X_MODE_CTRL_ODR_5HZ,
+	ICT1531X_MODE_CTRL_ODR_320HZ,
+	ICT1531X_MODE_CTRL_ODR_200HZ,
+};
+
+enum ict1531x_scan {
+	ICT1531X_SCAN_TEMP,
+	ICT1531X_SCAN_MAG_X,
+	ICT1531X_SCAN_MAG_Y,
+	ICT1531X_SCAN_MAG_Z,
+	ICT1531X_SCAN_TIMESTAMP,
+};
+
+struct ict1531x_data {
+	u8 frame_cnt;
+	__le16 data[4];
+} __packed;
+
+struct ict1531x_state {
+	struct regmap *map;
+	struct mutex lock;
+	struct regulator *vdd;
+	struct iio_mount_matrix orientation;
+	struct iio_sw_trigger *sw_trig;
+	int frame_cnt;
+	struct ict1531x_data sample __aligned(IIO_DMA_MINALIGN);
+};
+
+static int ict1531x_do_single_meas(struct ict1531x_state *st)
+{
+	unsigned int reg_val;
+	int ret;
+
+	reg_val = ICT1531X_MODE_CTRL_MODE(ICT1531X_MODE_CTRL_MODE_SINGLE);
+	ret = regmap_write(st->map, ICT1531X_REG_MODE_CTRL, reg_val);
+	if (ret)
+		return ret;
+
+	fsleep(ICT1531X_MEASUREMENT_TIME_US);
+
+	return 0;
+}
+
+static irqreturn_t ict1531x_read_data(int irq, void *handle)
+{
+	struct iio_poll_func *pf = handle;
+	struct iio_dev *indio_dev = pf->indio_dev;
+	struct ict1531x_state *st = iio_priv(indio_dev);
+	int frame_cnt;
+	struct {
+		__le16 data[4];
+		aligned_s64 ts;
+	} buffer = { };
+	int ret;
+
+	guard(mutex)(&st->lock);
+
+	/* launch single measurement */
+	ret = ict1531x_do_single_meas(st);
+	if (ret) {
+		dev_err(regmap_get_device(st->map), "single measurement error %d\n", ret);
+		goto exit;
+	}
+
+	ret = regmap_bulk_read(st->map, ICT1531X_REG_FRAME_CNT, &st->sample, sizeof(st->sample));
+	if (ret) {
+		dev_err(regmap_get_device(st->map), "data read error %d\n", ret);
+		goto exit;
+	}
+
+	frame_cnt = ICT1531X_FRAME_CNT_GET(st->sample.frame_cnt);
+	/* check only if this is not the first value */
+	if (st->frame_cnt >= 0) {
+		if (st->frame_cnt == frame_cnt) {
+			dev_dbg(regmap_get_device(st->map), "data not updated\n");
+			goto exit;
+		}
+		st->frame_cnt = (st->frame_cnt + 1) % 8;
+		if (frame_cnt != st->frame_cnt)
+			dev_warn_ratelimited(regmap_get_device(st->map), "data frames lost, cnt=%d prev_cnt=%d\n",
+					     frame_cnt, st->frame_cnt);
+	}
+	st->frame_cnt = frame_cnt;
+
+	memcpy(&buffer.data, &st->sample.data, sizeof(buffer.data));
+	iio_push_to_buffers_with_ts(indio_dev, &buffer, sizeof(buffer), pf->timestamp);
+
+exit:
+	iio_trigger_notify_done(indio_dev->trig);
+	return IRQ_HANDLED;
+}
+
+static int ict1531x_read_axis(struct iio_dev *indio_dev, unsigned int reg, int *val)
+{
+	struct ict1531x_state *st = iio_priv(indio_dev);
+	__le16 data;
+	int ret;
+
+	scoped_guard(mutex, &st->lock) {
+		ret = ict1531x_do_single_meas(st);
+		if (ret)
+			return ret;
+		ret = regmap_bulk_read(st->map, reg, &data, sizeof(data));
+		if (ret)
+			return ret;
+	}
+
+	*val = (s16)le16_to_cpu(data);
+
+	return IIO_VAL_INT;
+}
+
+static int ict1531x_read_raw(struct iio_dev *indio_dev,
+			     struct iio_chan_spec const *chan,
+			     int *val, int *val2,
+			     long mask)
+{
+	int ret;
+
+	switch (mask) {
+	case IIO_CHAN_INFO_RAW:
+		if (!iio_device_claim_direct(indio_dev))
+			return -EBUSY;
+		ret = ict1531x_read_axis(indio_dev, chan->address, val);
+		iio_device_release_direct(indio_dev);
+		return ret;
+	case IIO_CHAN_INFO_OFFSET:
+		if (chan->type == IIO_TEMP) {
+			*val = ICT1531X_TEMP_OFFSET_UDEGC / ICT1531X_TEMP_SENS_UDEGC;
+			*val2 = 0;
+			return IIO_VAL_INT;
+		}
+		break;
+	case IIO_CHAN_INFO_SCALE:
+		if (chan->type == IIO_TEMP) {
+			*val = ICT1531X_TEMP_SENS_UDEGC / 1000;
+			*val2 = (ICT1531X_TEMP_SENS_UDEGC % 1000) * 1000;
+			return IIO_VAL_INT_PLUS_MICRO;
+		} else if (chan->type == IIO_MAGN) {
+			*val = 0;
+			*val2 = ICT1531X_RAW_TO_MICRO_GAUSS;
+			return IIO_VAL_INT_PLUS_MICRO;
+		}
+		break;
+	}
+
+	return -EINVAL;
+}
+
+static const struct iio_mount_matrix *
+ict1531x_get_mount_matrix(const struct iio_dev *indio_dev,
+			  const struct iio_chan_spec *chan)
+{
+	const struct ict1531x_state *st = iio_priv(indio_dev);
+
+	return &st->orientation;
+}
+
+static const struct iio_chan_spec_ext_info ict1531x_ext_info[] = {
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_ALL, ict1531x_get_mount_matrix),
+	{ },
+};
+
+static const struct iio_info ict1531x_info = {
+	.read_raw = &ict1531x_read_raw,
+};
+
+#define ICT1531X_CHANNEL_TEMP(_index, _addr)				\
+	{								\
+		.type = IIO_TEMP,					\
+		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW) |		\
+				BIT(IIO_CHAN_INFO_OFFSET) |		\
+				BIT(IIO_CHAN_INFO_SCALE),		\
+		.address = _addr,					\
+		.scan_index = _index,					\
+		.scan_type = {						\
+			.sign = 's',					\
+			.realbits = 16,					\
+			.storagebits = 16,				\
+			.shift = 0,					\
+			.endianness = IIO_LE,				\
+		},							\
+		.ext_info = ict1531x_ext_info,				\
+	}
+
+#define ICT1531X_CHANNEL_MAG(_mod, _index, _addr)			\
+	{								\
+		.type = IIO_MAGN,					\
+		.modified = 1,						\
+		.channel2 = _mod,					\
+		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW) |		\
+				BIT(IIO_CHAN_INFO_SCALE),		\
+		.address = _addr,					\
+		.scan_index = _index,					\
+		.scan_type = {						\
+			.sign = 's',					\
+			.realbits = 16,					\
+			.storagebits = 16,				\
+			.shift = 0,					\
+			.endianness = IIO_LE,				\
+		},							\
+		.ext_info = ict1531x_ext_info,				\
+	}
+
+static const struct iio_chan_spec ict1531x_channels[] = {
+	ICT1531X_CHANNEL_TEMP(ICT1531X_SCAN_TEMP, ICT1531X_REG_TEMP_DATA),
+	ICT1531X_CHANNEL_MAG(IIO_MOD_X, ICT1531X_SCAN_MAG_X, ICT1531X_REG_MAG_X_DATA),
+	ICT1531X_CHANNEL_MAG(IIO_MOD_Y, ICT1531X_SCAN_MAG_Y, ICT1531X_REG_MAG_Y_DATA),
+	ICT1531X_CHANNEL_MAG(IIO_MOD_Z, ICT1531X_SCAN_MAG_Z, ICT1531X_REG_MAG_Z_DATA),
+	IIO_CHAN_SOFT_TIMESTAMP(ICT1531X_SCAN_TIMESTAMP),
+};
+
+#define ICT1531X_SCAN_MASK_TEMP			(BIT(ICT1531X_SCAN_TEMP))
+#define ICT1531X_SCAN_MASK_3AXIS_MAG		\
+	(BIT(ICT1531X_SCAN_MAG_X) | BIT(ICT1531X_SCAN_MAG_Y) | BIT(ICT1531X_SCAN_MAG_Z))
+
+/* all data only: temp + 3-axes mag */
+static const unsigned long ict1531x_scan_masks[] = {
+	ICT1531X_SCAN_MASK_TEMP | ICT1531X_SCAN_MASK_3AXIS_MAG,
+	0,
+};
+
+static int ict1531x_enable_buffer(struct iio_dev *indio_dev)
+{
+	struct ict1531x_state *st = iio_priv(indio_dev);
+
+	guard(mutex)(&st->lock);
+
+	/* init frame count for ignoring 1st value */
+	st->frame_cnt = -1;
+
+	return 0;
+}
+
+static const struct iio_buffer_setup_ops ict1531x_buffer_ops = {
+	.preenable = ict1531x_enable_buffer,
+};
+
+static int ict1531x_init_chip(struct ict1531x_state *st)
+{
+	u8 ids[2];
+	int ret;
+
+	/* unlock and reset chip */
+	ret = regmap_write(st->map, ICT1531X_REG_GLOBAL_LOCK, ICT1531X_LOCK_UNLOCK_VAL);
+	if (ret)
+		return ret;
+	ret = regmap_write(st->map, ICT1531X_REG_SEQ_CTRL, ICT1531X_SEQ_CTRL_SOFT_RESET);
+	if (ret)
+		return ret;
+	fsleep(ICT1531X_POWER_UP_TIME_US);
+	ret = regmap_write(st->map, ICT1531X_REG_GLOBAL_LOCK, 0);
+	if (ret)
+		return ret;
+
+	/* read and check ids */
+	ret = regmap_bulk_read(st->map, ICT1531X_REG_MANU_ID, ids, ARRAY_SIZE(ids));
+	if (ret < 0) {
+		dev_err(regmap_get_device(st->map), "error reading chip ids\n");
+		return ret;
+	}
+
+	dev_dbg(regmap_get_device(st->map), "manu_id=%02x, chip_id=%02x\n", ids[0], ids[1]);
+
+	if (ids[0] != ICT1531X_MANUFACTURER_ID || ids[1] != ICT1531X_CHIP_ID) {
+		dev_err(regmap_get_device(st->map), "device not found, bad ids\n");
+		return -ENODEV;
+	}
+
+	return ret;
+}
+
+static const struct regmap_config ict1531x_regmap_config = {
+	.reg_bits = 8,
+	.val_bits = 8,
+};
+
+static int ict1531x_probe(struct i2c_client *client)
+{
+	struct regmap *regmap;
+	struct device *dev;
+	struct iio_dev *indio_dev;
+	struct ict1531x_state *st;
+	int ret;
+
+	regmap = devm_regmap_init_i2c(client, &ict1531x_regmap_config);
+	if (IS_ERR(regmap))
+		return PTR_ERR(regmap);
+	dev = regmap_get_device(regmap);
+
+	indio_dev = devm_iio_device_alloc(dev, sizeof(*st));
+	if (!indio_dev)
+		return -ENOMEM;
+
+	st = iio_priv(indio_dev);
+	st->map = regmap;
+	mutex_init(&st->lock);
+
+	ret = iio_read_mount_matrix(dev, &st->orientation);
+	if (ret) {
+		dev_err(dev, "failed to retrieve mounting matrix\n");
+		return ret;
+	}
+
+	ret = devm_regulator_get_enable(dev, "vdd");
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to get vdd regulator\n");
+
+	dev_set_drvdata(dev, indio_dev);
+	indio_dev->name = client->name;
+	indio_dev->channels = ict1531x_channels;
+	indio_dev->num_channels = ARRAY_SIZE(ict1531x_channels);
+	indio_dev->available_scan_masks = ict1531x_scan_masks;
+	indio_dev->info = &ict1531x_info;
+
+	fsleep(ICT1531X_POWER_UP_TIME_US);
+
+	ret = ict1531x_init_chip(st);
+	if (ret)
+		return ret;
+
+	ret = devm_iio_triggered_buffer_setup(dev, indio_dev, iio_pollfunc_store_time,
+					      ict1531x_read_data, &ict1531x_buffer_ops);
+	if (ret) {
+		dev_err(dev, "iio triggered buffer error\n");
+		return ret;
+	}
+
+	st->sw_trig = iio_sw_trigger_create("hrtimer", "ict1531x-timer");
+	if (IS_ERR(st->sw_trig))
+		dev_info(dev, "cannot create hrtimer sw trigger\n");
+	else
+		indio_dev->trig = iio_trigger_get(st->sw_trig->trigger);
+
+	ret = devm_iio_device_register(dev, indio_dev);
+	if (ret) {
+		dev_err(dev, "iio register failed\n");
+		goto error;
+	}
+
+	return 0;
+
+error:
+	if (!IS_ERR(st->sw_trig))
+		iio_sw_trigger_destroy(st->sw_trig);
+	return ret;
+}
+
+static void ict1531x_remove(struct i2c_client *client)
+{
+	struct iio_dev *indio_dev = i2c_get_clientdata(client);
+	struct ict1531x_state *st = iio_priv(indio_dev);
+
+	if (!IS_ERR(st->sw_trig))
+		iio_sw_trigger_destroy(st->sw_trig);
+}
+
+static const struct i2c_device_id ict1531x_ids[] = {
+	{ "ict15312" },
+	{ "ict15318" },
+	{ }
+};
+MODULE_DEVICE_TABLE(i2c, ict1531x_ids);
+
+static const struct of_device_id ict1531x_of_matches[] = {
+	{ .compatible = "invensense,ict15312" },
+	{ .compatible = "invensense,ict15318" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, ict1531x_of_matches);
+
+static struct i2c_driver ict1531x_driver = {
+	.driver = {
+		.name = "ict1531x",
+		.of_match_table = of_match_ptr(ict1531x_of_matches),
+	},
+	.id_table = ict1531x_ids,
+	.probe = ict1531x_probe,
+	.remove = ict1531x_remove,
+};
+module_i2c_driver(ict1531x_driver);
+
+MODULE_AUTHOR("InvenSense, Inc.");
+MODULE_DESCRIPTION("TDK-InvenSense ICT-1531X TMR sensor magnetometer driver");
+MODULE_LICENSE("GPL");
+MODULE_SOFTDEP("pre: iio-trig-hrtimer");

-- 
2.34.1


