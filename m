Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797218031;
	b=yW5Mh48E8r0GBhoK5xti5BK5oF0p+Cl+2WiJ7GDgnCoo10w8mpV4uh9TyVtrCiqV87SA
	 bOgYnroahQyxXpoGe3Ga4/3d17F/raWckLQZt08CTLE73PkvGEc0O6qTNULNo7JTrIdwM
	 ZWBexpYPcPifaVmltnnNMG31rHq901J5Jh8eizbnpSZCOrNBSrnPomMgZXTd7yy6fekfw
	 V6N/vJG7YwGHE8gGS8hz+yyB1Ymx90smK32kEobPR9D7mhLlpJLIbhfH8ISzFxJV6JRkQ
	 +m+6p0ufFs/ZyUjrUG12v4JBnCsbQ9CsYIHyLk/rQ6TqiekJObHoHWCvibrx6iQrO7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218031;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=g1VTtObip4lpnJhLBG9Vqno1HqaTy2aYlxiesQcDDqk=;
	b=iVl/SDJX+Nsre3U+p5tjHBFjhv0kIDDe2M8ExzkYPaKnzRbWauicIbVHk97fTxPmAisv
	 7ydv6dh7Ol5gzKYQT8wcsNdR4NJI7jYwKyYSWoPl5Kvi0xpYdCIaXlDa0unFMDZCJrF9E
	 IxKdcbJzuuiKF/uXKH+2JgTxoEQaTD/EPGkVffQESv5z3/oZUicPleCK3i1bYnxC7q6Xl
	 j8Y7230MtP/2w7VMkcqcFNzVhqTlmkbXsg0YXrjbP1YQlVHs+2lPu3a/s8UKFlvLAFl+p
	 XLNUPTnCuquV8qIxhVMcyz9/wUq/rB+qy98BKKcmvwfWuVKndnU4sVkJhQs0YXszl7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aYtO8nCA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7248606A68C;
	Mon, 14 Dec 2026 03:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aYtO8nCA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797218031;
	b=H03frp9QWlxRsBesvjprFY5Yk74Z8k61L4U0ZqgdCNTSU9KX0vxyRqIJZx7Wti6XJSiY
	 +JmASN0tc/blziqIZMQfDOGCnRXFoygyqQVkJeJXxzFpBLg5dqolmpd1cJZ4sxKPHfA0x
	 al22QkwSLJaQBOs0a/k+UkGa7gUFYa55h82+keqCitvfgguL7O+U6YEpqui/cy9WyIgUu
	 2xHFdVBpB6fnXXDVEWEdvDWl9niaL3R3Qu4/p6QKNT6g0L9pYjX1mwNZOCUoRDB8RlwwT
	 IxyeRXKNVpDJix2vgPuKG5V/dxQPXX2R1k46U5ZwH5FTRyeQFQF4yf11zyp/7G/bU1g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797218031;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=g1VTtObip4lpnJhLBG9Vqno1HqaTy2aYlxiesQcDDqk=;
	b=OWlldjrbwBbQgkZb8xt8v+CbKUZFCDFNx7hjX/EibQ1NjfDGfa2eCa6u0EarHXKMyqiK
	 De/C/Kqg5d6tQc981ezm5f8SHPzk7E4armNxqYNC9s5MKCMLz4xyalAIh4VRrzd3vFIdB
	 5IKQooeGlscXtRt3aKie3vRWiYxKBXeKGkSZW881mu4spkMteRAaTWqT7fClmK5J4vmdf
	 P+GfKNIp/kPy6SbuBAaxVzpCXkaObxcU4Af5An6BVJA0hcIl4TUUHeawbph8tgR175lti
	 b2nXTF7B34cAzCzkUC20EwXrzr4Wy8UVcTpdzMEkSWhJXczMK+2KD+yjG+bSa2HAWww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EDB071F01564;
	Mon, 14 Dec 2026 03:13:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797218031;
	bh=g1VTtObip4lpnJhLBG9Vqno1HqaTy2aYlxiesQcDDqk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aYtO8nCAPciMFX4xleLfLm3jS4KEraVD7oC1BWv3x00w4AXMAQmfZGBRgoH1t5S8/
	 0vdgl1w5jlwIfTdPns70IAjRjwWjrY1XvPIVTBYQ5nGIrNwPLJi0fWD/cJ4hWy4Qjk
	 q150DF4XKzBu+bDpPqnwj9tTOaZw052okNn6Z1idhZswZWmtv1EqCYnepWLFltUZY4
	 uXVlETlCa4/wQdzAogZo/XeGlTxXbY2FaZG/2/s9quAvUHYa9QzVwrv2cKadzkjq6P
	 jsJsKFRlGGnC+LKEx6u02rgZakjtI0Ww3Dlm2Cs5jk1uKGot0JcrD7d0no63CUDpBU
	 cT2JgIToModrA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7CC1F538C6;
	Mon, 14 Dec 2026 03:13:49 +0000 (UTC)
From: Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 22:13:29 -0500
Subject: [PATCH 2/2] iio: accel: add a driver for the Bosch BMA530 and
 BMA580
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
Message-Id: <20261213-b4-bma530-v1-2-4fc743693cef@gmail.com>
References: <20261213-b4-bma530-v1-0-4fc743693cef@gmail.com>
In-Reply-To: <20261213-b4-bma530-v1-0-4fc743693cef@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Haipeng Lin <jimmie.lin@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797218028; l=18517;
 i=jimmie.lin@gmail.com; s=20261011; h=from:subject:message-id;
 bh=sPW4T4ob1sbKPyvoyY4OGeDLLY/Xo+5iTGYiQAxOMHc=;
 b=3+Oipf4ydMawpfkJgA6Mwk8QD03fAkKuXeX4v4nZUvSwjf4sP15KXBENmkS/CoK/1UxkDGsq9
 5g0UG5U2rODCM8ygHHk2LEuBYLBXz/ABruOfDoo7IRA1Jb9QfGTSISK
X-Developer-Key: i=jimmie.lin@gmail.com; a=ed25519;
 pk=3KDRF1RQ/9A7ZUVTdRVEZnVrGltdmq1bRocsOYeXezI=
X-Endpoint-Received: by B4 Relay for jimmie.lin@gmail.com/20261011 with
 auth_id=1164
X-Original-From: Haipeng Lin <jimmie.lin@gmail.com>
Reply-To: jimmie.lin@gmail.com
Content-Transfer-Encoding: 7bit

From: Haipeng Lin <jimmie.lin@gmail.com>

Add a basic I2C driver for the BMA5 family of accelerometers with raw
acceleration and temperature read on demand with selectable range and
output data rate in continuous mode, and a mount matrix.

Feature engine and FIFO are not implemented and left unused.

Add MAINTAINERS entry for the driver and dt binding.

Register layout based on datasheets.

Feature tested on Motorola Moto Pad (2026) XT2575 with BMA530 (0xc0).
The datasheets specify BMA530 (0xc2) and BMA580 (0xc4) so these IDs are
also supported by the driver.

Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
---
 MAINTAINERS                |   7 +
 drivers/iio/accel/Kconfig  |  11 +
 drivers/iio/accel/Makefile |   1 +
 drivers/iio/accel/bma530.c | 543 +++++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 562 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index d748974b429f..47941e5e144b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4987,6 +4987,13 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/iio/accel/bosch,bma400.yaml
 F:	drivers/iio/accel/bma400*
 
+BOSCH SENSORTEC BMA530/BMA580 ACCELEROMETER IIO DRIVER
+M:	Haipeng Lin <jimmie.lin@gmail.com>
+L:	linux-iio@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/iio/accel/bosch,bma530.yaml
+F:	drivers/iio/accel/bma530.c
+
 BOSCH SENSORTEC BMI270 IMU IIO DRIVER
 M:	Alex Lanzano <lanzano.alex@gmail.com>
 L:	linux-iio@vger.kernel.org
diff --git a/drivers/iio/accel/Kconfig b/drivers/iio/accel/Kconfig
index c6fce69ac470..45a96ab65adf 100644
--- a/drivers/iio/accel/Kconfig
+++ b/drivers/iio/accel/Kconfig
@@ -276,6 +276,17 @@ config BMA400_SPI
 	select REGMAP_SPI
 	depends on BMA400
 
+config BMA530
+	tristate "Bosch BMA530/BMA580 3-Axis Accelerometer Driver"
+	depends on I2C
+	select REGMAP_I2C
+	help
+	  Say Y here if you want to build a driver for the Bosch BMA530 and
+	  BMA580 triaxial acceleration sensors on an I2C bus.
+
+	  To compile this driver as a module, choose M here: the
+	  module will be called bma530.
+
 config BMC150_ACCEL
 	tristate "Bosch BMC150 Accelerometer Driver"
 	select IIO_BUFFER
diff --git a/drivers/iio/accel/Makefile b/drivers/iio/accel/Makefile
index fa440a859283..49654779ccf7 100644
--- a/drivers/iio/accel/Makefile
+++ b/drivers/iio/accel/Makefile
@@ -31,6 +31,7 @@ obj-$(CONFIG_BMA220_SPI) += bma220_spi.o
 obj-$(CONFIG_BMA400) += bma400_core.o
 obj-$(CONFIG_BMA400_I2C) += bma400_i2c.o
 obj-$(CONFIG_BMA400_SPI) += bma400_spi.o
+obj-$(CONFIG_BMA530) += bma530.o
 obj-$(CONFIG_BMC150_ACCEL) += bmc150-accel-core.o
 obj-$(CONFIG_BMC150_ACCEL_I2C) += bmc150-accel-i2c.o
 obj-$(CONFIG_BMC150_ACCEL_SPI) += bmc150-accel-spi.o
diff --git a/drivers/iio/accel/bma530.c b/drivers/iio/accel/bma530.c
new file mode 100644
index 000000000000..dd6e6ed6ed95
--- /dev/null
+++ b/drivers/iio/accel/bma530.c
@@ -0,0 +1,543 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Bosch BMA530/BMA580 triaxial accelerometers (BMA5 family),
+ * I2C interface.
+ *
+ * Copyright (c) 2026 Haipeng Lin <jimmie.lin@gmail.com>
+ *
+ * This driver uses the accelerometer in the continuous (high performance)
+ * mode and reads samples on demand.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/cleanup.h>
+#include <linux/delay.h>
+#include <linux/i2c.h>
+#include <linux/iopoll.h>
+#include <linux/iio/iio.h>
+#include <linux/mod_devicetable.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/pm.h>
+#include <linux/regmap.h>
+#include <linux/regulator/consumer.h>
+#include <linux/units.h>
+
+#define BMA530_REG_CHIP_ID		0x00
+#define BMA530_REG_HEALTH_STATUS	0x02
+#define   BMA530_HEALTH_OK		0x0f
+#define BMA530_REG_CMD_SUSPEND		0x04
+#define   BMA530_SUSPEND_ENABLE		BIT(0)
+#define   BMA530_SUSPEND_DISABLE	0x00
+#define BMA530_REG_CONFIG_STATUS	0x10
+#define   BMA530_ACC_CONF_ERR		BIT(1)
+#define BMA530_REG_ACC_DATA_X		0x18
+#define   BMA530_NUM_AXES		3
+#define   BMA530_ACC_DATA_INVALID	cpu_to_le16(0x8000)
+#define BMA530_REG_TEMP_DATA		0x1e
+#define BMA530_REG_ACC_CONF_0		0x30
+#define   BMA530_SENSOR_CTRL_ENABLE	0x0f
+#define   BMA530_SENSOR_CTRL_DISABLE	0x00
+#define BMA530_REG_ACC_CONF_1		0x31
+#define   BMA530_ACC_ODR		GENMASK(3, 0)
+#define   BMA530_ACC_BWP		GENMASK(6, 4)
+#define   BMA530_ACC_BWP_NORMAL		2
+#define   BMA530_POWER_MODE_HPM		BIT(7)
+#define BMA530_REG_ACC_CONF_2		0x32
+#define   BMA530_ACC_RANGE		GENMASK(1, 0)
+#define BMA530_REG_CMD			0x7e
+
+#define BMA530_CHIP_ID_XT2575		0xc0 /* Motorola Moto Pad 2026 */
+#define BMA530_CHIP_ID			0xc2
+#define BMA580_CHIP_ID			0xc4
+
+/* The temperature register reads 0 at 23 degrees Celsius, 1 K/LSB. */
+#define BMA530_TEMP_OFFSET		23
+
+/*
+ * Wait for a valid sample for up to two periods of the slowest output
+ * data rate (12.5 Hz) after a configuration change.
+ */
+#define BMA530_ACC_DATA_POLL_US		2000
+#define BMA530_ACC_DATA_TIMEOUT_US	160000
+
+#define BMA530_ODR_MIN			3 /* 12.5 Hz (0x3) */
+#define BMA530_ODR_DEFAULT		6	/* 100 Hz (0x6) */
+#define BMA530_RANGE_DEFAULT		1	/* +-4 g (0x1) */
+
+struct bma530_data {
+	struct regmap *regmap;
+	struct iio_mount_matrix orientation;
+	/* Serialize sample reads and configuration changes. */
+	struct mutex lock;
+};
+
+/*
+ * Continuous mode output data rates.
+ * Indexed by the ODR field minus BMA530_ODR_MIN.
+ */
+static const int bma530_odr_table[][2] = {
+	{ 12, 500000 }, { 25, 0 }, { 50, 0 }, { 100, 0 },
+	{ 200, 0 }, { 400, 0 }, { 800, 0 },
+};
+
+/*
+ * m/s^2 per LSB for the +-2, 4, 8 and 16 g ranges:
+ * samples are 16 bit, scale = range * g / 2^15.
+ */
+static const int bma530_scale_table[][2] = {
+	{ 0, 598550 }, { 0, 1197101 }, { 0, 2394202 }, { 0, 4788403 },
+};
+
+static const struct iio_mount_matrix *
+bma530_get_mount_matrix(const struct iio_dev *indio_dev,
+			const struct iio_chan_spec *chan)
+{
+	struct bma530_data *data = iio_priv(indio_dev);
+
+	return &data->orientation;
+}
+
+static const struct iio_chan_spec_ext_info bma530_ext_info[] = {
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_DIR, bma530_get_mount_matrix),
+	{ }
+};
+
+#define BMA530_ACC_CHANNEL(_axis, _index) {				\
+	.type = IIO_ACCEL,						\
+	.modified = 1,							\
+	.channel2 = IIO_MOD_##_axis,					\
+	.address = (_index),						\
+	.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),			\
+	.info_mask_shared_by_type = BIT(IIO_CHAN_INFO_SCALE) |		\
+				    BIT(IIO_CHAN_INFO_SAMP_FREQ),	\
+	.info_mask_shared_by_type_available = BIT(IIO_CHAN_INFO_SCALE) | \
+					      BIT(IIO_CHAN_INFO_SAMP_FREQ), \
+	.ext_info = bma530_ext_info,					\
+}
+
+static const struct iio_chan_spec bma530_channels[] = {
+	BMA530_ACC_CHANNEL(X, 0),
+	BMA530_ACC_CHANNEL(Y, 1),
+	BMA530_ACC_CHANNEL(Z, 2),
+	{
+		.type = IIO_TEMP,
+		.address = BMA530_REG_TEMP_DATA,
+		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW) |
+				      BIT(IIO_CHAN_INFO_OFFSET) |
+				      BIT(IIO_CHAN_INFO_SCALE),
+	},
+};
+
+static int bma530_write_config(struct bma530_data *data, u8 odr, u8 range)
+{
+	unsigned int status;
+	int ret;
+
+	ret = regmap_write(data->regmap, BMA530_REG_ACC_CONF_1,
+			   BMA530_POWER_MODE_HPM |
+			   FIELD_PREP(BMA530_ACC_BWP, BMA530_ACC_BWP_NORMAL) |
+			   FIELD_PREP(BMA530_ACC_ODR, odr));
+	if (ret)
+		return ret;
+
+	ret = regmap_update_bits(data->regmap, BMA530_REG_ACC_CONF_2,
+				 BMA530_ACC_RANGE,
+				 FIELD_PREP(BMA530_ACC_RANGE, range));
+	if (ret)
+		return ret;
+
+	ret = regmap_read(data->regmap, BMA530_REG_CONFIG_STATUS, &status);
+	if (ret)
+		return ret;
+	if (status & BMA530_ACC_CONF_ERR)
+		return -EINVAL;
+
+	return 0;
+}
+
+static int bma530_set_enabled(struct bma530_data *data, bool enable)
+{
+	return regmap_write(data->regmap, BMA530_REG_ACC_CONF_0,
+			    enable ? BMA530_SENSOR_CTRL_ENABLE :
+				     BMA530_SENSOR_CTRL_DISABLE);
+}
+
+static int bma530_update_config(struct bma530_data *data, unsigned int reg,
+				unsigned int mask, unsigned int val)
+{
+	int ret, ret2;
+
+	ret = bma530_set_enabled(data, false);
+	if (ret)
+		return ret;
+
+	ret = regmap_update_bits(data->regmap, reg, mask, val);
+	ret2 = bma530_set_enabled(data, true);
+
+	return ret ?: ret2;
+}
+
+static int bma530_get_sleep_state(struct bma530_data *data)
+{
+	unsigned int regval;
+	int ret;
+
+	ret = regmap_read(data->regmap, BMA530_REG_CMD_SUSPEND, &regval);
+	if (ret)
+		return ret;
+
+	return FIELD_GET(BMA530_SUSPEND_ENABLE, regval);
+}
+
+static int bma530_set_sleep_state(struct bma530_data *data, bool state)
+{
+	return regmap_write(data->regmap, BMA530_REG_CMD_SUSPEND,
+			    state ? BMA530_SUSPEND_ENABLE :
+			    BMA530_SUSPEND_DISABLE);
+}
+
+static int bma530_read_accel(struct bma530_data *data, unsigned int axis,
+			     int *val)
+{
+	__le16 sample[BMA530_NUM_AXES];
+	int ret, err;
+
+	/*
+	 * ACC_DATA_0 through ACC_DATA_5 must be read in a single burst.
+	 * Reads as 0x8000 (ACC_DATA_INVALID) until ready.
+	 */
+	ret = read_poll_timeout(regmap_bulk_read, err,
+				err || sample[axis] != BMA530_ACC_DATA_INVALID,
+				BMA530_ACC_DATA_POLL_US,
+				BMA530_ACC_DATA_TIMEOUT_US, false,
+				data->regmap, BMA530_REG_ACC_DATA_X,
+				sample, sizeof(sample));
+	if (err)
+		return err;
+	if (ret)
+		return -EAGAIN;
+
+	*val = sign_extend32(le16_to_cpu(sample[axis]), 15);
+	return IIO_VAL_INT;
+}
+
+static int bma530_read_raw(struct iio_dev *indio_dev,
+			   struct iio_chan_spec const *chan,
+			   int *val, int *val2, long mask)
+{
+	struct bma530_data *data = iio_priv(indio_dev);
+	unsigned int regval;
+	int ret;
+
+	guard(mutex)(&data->lock);
+
+	switch (mask) {
+	case IIO_CHAN_INFO_RAW:
+		if (chan->type == IIO_TEMP) {
+			ret = regmap_read(data->regmap, chan->address, &regval);
+			if (ret)
+				return ret;
+			/* 0x80 indicates that no valid temperature is available. */
+			if (regval == 0x80)
+				return -EAGAIN;
+			*val = sign_extend32(regval, 7);
+			return IIO_VAL_INT;
+		}
+		return bma530_read_accel(data, chan->address, val);
+	case IIO_CHAN_INFO_OFFSET:
+		*val = BMA530_TEMP_OFFSET;
+		return IIO_VAL_INT;
+	case IIO_CHAN_INFO_SCALE:
+		if (chan->type == IIO_TEMP) {
+			*val = MILLIDEGREE_PER_DEGREE;
+			return IIO_VAL_INT;
+		}
+		ret = regmap_read(data->regmap, BMA530_REG_ACC_CONF_2, &regval);
+		if (ret)
+			return ret;
+		regval = FIELD_GET(BMA530_ACC_RANGE, regval);
+		*val = bma530_scale_table[regval][0];
+		*val2 = bma530_scale_table[regval][1];
+		return IIO_VAL_INT_PLUS_NANO;
+	case IIO_CHAN_INFO_SAMP_FREQ:
+		ret = regmap_read(data->regmap, BMA530_REG_ACC_CONF_1, &regval);
+		if (ret)
+			return ret;
+		regval = FIELD_GET(BMA530_ACC_ODR, regval);
+		if (regval < BMA530_ODR_MIN ||
+		    regval >= BMA530_ODR_MIN + ARRAY_SIZE(bma530_odr_table))
+			return -EINVAL;
+		regval -= BMA530_ODR_MIN;
+		*val = bma530_odr_table[regval][0];
+		*val2 = bma530_odr_table[regval][1];
+		return IIO_VAL_INT_PLUS_MICRO;
+	default:
+		return -EINVAL;
+	}
+}
+
+static int bma530_read_avail(struct iio_dev *indio_dev,
+			     struct iio_chan_spec const *chan,
+			     const int **vals, int *type, int *length,
+			     long mask)
+{
+	switch (mask) {
+	case IIO_CHAN_INFO_SCALE:
+		*vals = (const int *)bma530_scale_table;
+		*length = ARRAY_SIZE(bma530_scale_table) * 2;
+		*type = IIO_VAL_INT_PLUS_NANO;
+		return IIO_AVAIL_LIST;
+	case IIO_CHAN_INFO_SAMP_FREQ:
+		*vals = (const int *)bma530_odr_table;
+		*length = ARRAY_SIZE(bma530_odr_table) * 2;
+		*type = IIO_VAL_INT_PLUS_MICRO;
+		return IIO_AVAIL_LIST;
+	default:
+		return -EINVAL;
+	}
+}
+
+static int bma530_write_raw(struct iio_dev *indio_dev,
+			    struct iio_chan_spec const *chan,
+			    int val, int val2, long mask)
+{
+	struct bma530_data *data = iio_priv(indio_dev);
+	unsigned int i;
+
+	if (chan->type != IIO_ACCEL)
+		return -EINVAL;
+
+	guard(mutex)(&data->lock);
+
+	switch (mask) {
+	case IIO_CHAN_INFO_SCALE:
+		for (i = 0; i < ARRAY_SIZE(bma530_scale_table); i++)
+			if (bma530_scale_table[i][0] == val &&
+			    bma530_scale_table[i][1] == val2)
+				return bma530_update_config(data,
+							    BMA530_REG_ACC_CONF_2,
+							    BMA530_ACC_RANGE,
+							    FIELD_PREP(BMA530_ACC_RANGE, i));
+		return -EINVAL;
+	case IIO_CHAN_INFO_SAMP_FREQ:
+		for (i = 0; i < ARRAY_SIZE(bma530_odr_table); i++)
+			if (bma530_odr_table[i][0] == val &&
+			    bma530_odr_table[i][1] == val2)
+				return bma530_update_config(data,
+							    BMA530_REG_ACC_CONF_1,
+							    BMA530_ACC_ODR,
+							    FIELD_PREP(BMA530_ACC_ODR,
+								       i + BMA530_ODR_MIN));
+		return -EINVAL;
+	default:
+		return -EINVAL;
+	}
+}
+
+static int bma530_write_raw_get_fmt(struct iio_dev *indio_dev,
+				    struct iio_chan_spec const *chan,
+				    long mask)
+{
+	if (chan->type != IIO_ACCEL)
+		return -EINVAL;
+
+	switch (mask) {
+	case IIO_CHAN_INFO_SCALE:
+		return IIO_VAL_INT_PLUS_NANO;
+	case IIO_CHAN_INFO_SAMP_FREQ:
+		return IIO_VAL_INT_PLUS_MICRO;
+	default:
+		return -EINVAL;
+	}
+}
+
+static const struct iio_info bma530_info = {
+	.read_raw = bma530_read_raw,
+	.read_avail = bma530_read_avail,
+	.write_raw = bma530_write_raw,
+	.write_raw_get_fmt = bma530_write_raw_get_fmt,
+};
+
+static const struct regmap_config bma530_regmap_config = {
+	.reg_bits = 8,
+	.val_bits = 8,
+	.max_register = BMA530_REG_CMD,
+};
+
+static void bma530_disable(void *data_ptr)
+{
+	struct bma530_data *data = data_ptr;
+	int ret;
+
+	ret = bma530_set_sleep_state(data, true);
+	if (ret)
+		dev_warn(regmap_get_device(data->regmap),
+			 "failed to put sensor into suspend (%pe)\n",
+			 ERR_PTR(ret));
+}
+
+static int bma530_probe(struct i2c_client *client)
+{
+	struct device *dev = &client->dev;
+	struct iio_dev *indio_dev;
+	struct bma530_data *data;
+	size_t max_read;
+	unsigned int val;
+	int ret;
+
+	if (!i2c_check_functionality(client->adapter, I2C_FUNC_I2C) &&
+	    !i2c_check_functionality(client->adapter, I2C_FUNC_SMBUS_I2C_BLOCK))
+		return dev_err_probe(dev, -EOPNOTSUPP, "burst reads required\n");
+
+	indio_dev = devm_iio_device_alloc(dev, sizeof(*data));
+	if (!indio_dev)
+		return -ENOMEM;
+
+	data = iio_priv(indio_dev);
+	ret = devm_mutex_init(dev, &data->lock);
+	if (ret)
+		return ret;
+
+	data->regmap = devm_regmap_init_i2c(client, &bma530_regmap_config);
+	if (IS_ERR(data->regmap))
+		return dev_err_probe(dev, PTR_ERR(data->regmap),
+				     "failed to set up the register map\n");
+
+	max_read = regmap_get_raw_read_max(data->regmap);
+	if (max_read && max_read < BMA530_NUM_AXES * sizeof(__le16))
+		return dev_err_probe(dev, -EOPNOTSUPP, "short maximum read length\n");
+
+	ret = devm_regulator_get_enable(dev, "vdd");
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to enable VDD\n");
+
+	/* power on time before stable register access */
+	fsleep(3000);
+
+	ret = iio_read_mount_matrix(dev, &data->orientation);
+	if (ret)
+		return ret;
+
+	/*
+	 * Datasheet instructs to read chip_id with one initial transaction,
+	 * which is NACK by the sensor in I2C.
+	 */
+	regmap_read(data->regmap, BMA530_REG_CHIP_ID, &val);
+	ret = regmap_read(data->regmap, BMA530_REG_CHIP_ID, &val);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to read the chip ID\n");
+	switch (val) {
+	case BMA530_CHIP_ID_XT2575:
+	case BMA530_CHIP_ID:
+		indio_dev->name = "bma530";
+		break;
+	case BMA580_CHIP_ID:
+		indio_dev->name = "bma580";
+		break;
+	default:
+		return dev_err_probe(dev, -ENODEV,
+				     "unexpected chip ID 0x%02x\n", val);
+	}
+	dev_dbg(dev, "chip ID 0x%02x\n", val);
+
+	ret = bma530_get_sleep_state(data);
+	if (ret < 0)
+		return dev_err_probe(dev, ret, "failed to get sleep state\n");
+
+	if (ret) {
+		ret = bma530_set_sleep_state(data, false);
+		if (ret)
+			return dev_err_probe(dev, ret, "failed to wake sensor\n");
+		fsleep(3150);
+	}
+
+	ret = devm_add_action_or_reset(dev, bma530_disable, data);
+	if (ret)
+		return ret;
+
+	ret = regmap_read(data->regmap, BMA530_REG_HEALTH_STATUS, &val);
+	if (ret)
+		return ret;
+	if ((val & BMA530_HEALTH_OK) != BMA530_HEALTH_OK)
+		dev_warn(dev, "sensor health status 0x%02x\n", val);
+
+	/* the BMA530 powers up enabled. Disable it before reconfiguring. */
+	ret = bma530_set_enabled(data, false);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to disable sensor\n");
+
+	ret = bma530_write_config(data, BMA530_ODR_DEFAULT,
+				  BMA530_RANGE_DEFAULT);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to configure\n");
+
+	ret = bma530_set_enabled(data, true);
+	if (ret)
+		return ret;
+
+	indio_dev->info = &bma530_info;
+	indio_dev->channels = bma530_channels;
+	indio_dev->num_channels = ARRAY_SIZE(bma530_channels);
+	indio_dev->modes = INDIO_DIRECT_MODE;
+
+	i2c_set_clientdata(client, indio_dev);
+
+	return devm_iio_device_register(dev, indio_dev);
+}
+
+static int bma530_suspend(struct device *dev)
+{
+	struct bma530_data *data = iio_priv(dev_get_drvdata(dev));
+
+	guard(mutex)(&data->lock);
+
+	return bma530_set_sleep_state(data, true);
+}
+
+static int bma530_resume(struct device *dev)
+{
+	struct bma530_data *data = iio_priv(dev_get_drvdata(dev));
+	int ret;
+
+	guard(mutex)(&data->lock);
+	ret = bma530_set_sleep_state(data, false);
+	if (ret)
+		return ret;
+
+	/* Start-up time from suspend to first valid sample (3.15 ms typ) */
+	fsleep(3150);
+
+	return 0;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(bma530_pm_ops, bma530_suspend, bma530_resume);
+
+static const struct i2c_device_id bma530_i2c_ids[] = {
+	{ "bma530" },
+	{ "bma580" },
+	{ }
+};
+MODULE_DEVICE_TABLE(i2c, bma530_i2c_ids);
+
+static const struct of_device_id bma530_of_match[] = {
+	{ .compatible = "bosch,bma530" },
+	{ .compatible = "bosch,bma580" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, bma530_of_match);
+
+static struct i2c_driver bma530_driver = {
+	.driver = {
+		.name = "bma530",
+		.of_match_table = bma530_of_match,
+		.pm = pm_sleep_ptr(&bma530_pm_ops),
+	},
+	.probe = bma530_probe,
+	.id_table = bma530_i2c_ids,
+};
+module_i2c_driver(bma530_driver);
+
+MODULE_DESCRIPTION("Bosch BMA530/BMA580 triaxial accelerometer driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


