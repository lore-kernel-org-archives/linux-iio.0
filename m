Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374580;
	b=LqhJIRulcpeVhOwoWq63M7saDT5yz/Y+ULTLQxC20y1jI1KaB5aBRg5YNs1Ya8I1KRd2
	 qTkIxJkzVDmoKDtRyiiCW8+2kT2tXxasPQqoMGAFTK8wgod3XaYnpcDlaT7LN/kWUlzpG
	 TJrGI+RJh2hsOncBR3EocSC3IJHNIuaWVxX1KTs7nnJjGlTNY2kVvTgOslIbHKx2CWQ/2
	 m7FQ5WqsbK0q/2z8DYkHXowy6dFvpf2uczCHgGP8fBs8lcMHcD3DiZ/MZStDcgCuORRi+
	 f6ja+ILJKEhqDQbsmX6YEpz40g4fi2dYHHBFOdxpFyGCxmu/RO9Y8J6MikeJgKkXCWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374580;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W0DaMJUjenpaO+2S+1Xsya8khh/OA1loFhbFxY+NHL0=;
	b=2R7pYE2EryYldCp8fO5173E9wRFsKPmEpESQM3aFzgQzqsKc+47rJJrRcFkye1vVNLdn
	 Th2l9AN8aeIoe4jgnZX+5vtHB72cOCz8ZkQPoLHgJwchf+PIf8Bu1xd1d3Y+ECucUizJH
	 +Gy4fz3PyWrS8wMJ2Q/0VvQ1CG5+g1TGCj6Ib4LhGbH1OY/M9pciNdIv2v/IZcyAEttJd
	 PvZo9SANDuONEFalFHSA/RhylvNr95hNnl4Fd4g/9NyQTM48SW/KIuOOPpgm9RgVd5DVu
	 u5TZrJZS9LZ7YJqrcLSlkplHhbXgi6KAX3nN2uGXaJbjjI92DC7MXoiyWEupzjnsJiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yosoro.hk;
	spf=none smtp.mailfrom=yosoro.hk;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Gp457waA;
	arc=none smtp.remote-ip=162.62.58.211
Received: from out162-62-58-211.mail.qq.com (out162-62-58-211.mail.qq.com [162.62.58.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B79606A69D;
	Fri,  4 Dec 2026 08:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73B79606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yosoro.hk
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=yosoro.hk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Gp457waA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796374574; bh=W0DaMJUjenpaO+2S+1Xsya8khh/OA1loFhbFxY+NHL0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Gp457waA6OOZ4R5jnCXx/ooWGyPiasj4y24AfE48VMxDUDSN15HEeES34OpZm+nqL
	 gRXVqwib39Efv88gIj0GgaN8MOvhgkszhV5P5JZSQ+dTvUcPCImoKjbItMruDo/r+9
	 unNfeGsPsyB3tkY5A0nLdjNNk3w/TqKFMic4HOqo=
Received: from fedora ([122.191.232.216])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id DCDAE492; Fri, 04 Dec 2026 16:55:13 +0800
X-QQ-mid: xmsmtpt1796374569tzfddnefr
Message-ID: <tencent_9200994207A2F601959504D19340EC540707@qq.com>
X-QQ-XMAILINFO: MXmDp/tJlYy7zZnyD80mkyVABEtXip2AkBx6NgzW9T3ux1FOTJ1DvNBSaEZXr+
	 vaoSjHSvSZ1YJ5Wl+RgP7stmLBm/NBkT8iKS8WeY98ndzY92TT+607Dsro3ZXxrkq8YKp6+RJxNt
	 aPwZflg2e/ddGc7Qc+eUpODQvm75aQoA0y648G+lbtRihImPYKYMZRDhN+PkmudQbAFCmaoYSfHK
	 x6VwaULOB3he33sJyAG86YglrnmiQn9k12Svv/Mkj//clI3d8uF8dm3grpMraPwblP8ZekBj5Ybi
	 Iw6ckv/Qun9QvHzj9fWkbQ0rq4bOa0d7AWpAUVyX7HCoVfltvYVt9CcLIs6HfyB+/onVMSsdjDGK
	 778lFaRs0y8ogdcr0nqTXb3j2zFNZ2HXFuo4b7udqyaXbjxfjj5HhCCIMtAoiYX00e/infIhcunS
	 NlhrXT+aiyPVsLu2I0YnCg25ojOJUV8j4g/FeRJpFtdMaXK0QqnI1OJ57hZj944LuWlIcvoBIhzF
	 QhK+PnuXPFofYufLm7uF5V57hcDQnYwD4XuXYCMJ/cjc5y4LlMgd3SG3KVcLNPl96P8GPLAumMM4
	 R+x7+Mrlym/Hs2ImydAqPFNKu6K3RJZxr/7zRVMNIWYNwg26NCsK7K5g9m4C2YEHjj2QQHDwt5qy
	 bwop+SSgsbN05ceWrtZYHFD/pK9ozTU5/dSb57wbMqC0w0EBO8qkSqWTBl4n+GV/arV/aZ1/AHdF
	 dpqSC1zWqDJMHU6mS+JFy8bl2UX+IuvXKkSBhBNxvhouPW6LKbIB8pp/acOm9gKZP15qKtrQYmQ8
	 Q9/k45p7/wxzqawf3FieWplJsO2c6hpw5yTBWtOfu4Sg5CfUMLrM8fnDmwVzp48ECJRHsJwer8mx
	 +ydZtVrnFG0KRhpBjTcN3bAI5rAjFzb2hJXdx5TGYvMTBtuMjWpUA8uUJVBBzR+5lT8OCSx2NEK7
	 D8io1K0QOA5n60ifboNUbBjfGv2Xv2C6yAD9iz60GClNyZyu5pYZRteDmhkkpCLKqoQfP/TxRfn7
	 BMgwg1GsxRJYRy7G0MnhPKCYwb2Xr0d3sKzMszJ72pGYFN5Ytj5TvODPUDpS+9jSz3Q2Ir56Ztd5
	 +kDC45c8mbMMpfI6CyXYLUU4PefP4B77mdrbuXSOjsd3Dmdp0t2jgRsGPxctjkfVE+uY4/sYcl+U
	 lsvl2C8qe7uUvrJWfrjW+onsQKtI0dzoh4tmqJqzRMwu6m3w==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: NanamiKite <nanami@yosoro.hk>
To: Jonathan Cameron <jic23@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	NanamiKite <nanami@yosoro.hk>
Subject: [RFC PATCH v1 2/2] iio: imu: Add driver for QST QMI8658C
Date: Fri,  4 Dec 2026 16:55:04 +0800
X-OQ-MSGID: <20261204085504.184447-3-nanami@yosoro.hk>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204085504.184447-1-nanami@yosoro.hk>
References: <20261204085504.184447-1-nanami@yosoro.hk>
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

Add an I2C IIO driver for the QST QMI8658C 6-axis IMU, supporting
3-axis accelerometer, 3-axis gyroscope, and die temperature reads, along
with scale, 6DOF ODR configuration, and mount-matrix.

Signed-off-by: NanamiKite <nanami@yosoro.hk>
---
 MAINTAINERS               |   1 +
 drivers/iio/imu/Kconfig   |  12 +
 drivers/iio/imu/Makefile  |   2 +
 drivers/iio/imu/qmi8658.c | 622 ++++++++++++++++++++++++++++++++++++++
 4 files changed, 637 insertions(+)
 create mode 100644 drivers/iio/imu/qmi8658.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 2166f80a0..72007981e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23148,6 +23148,7 @@ M:	NanamiKite <nanami@yosoro.hk>
 L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/imu/qstcorp,qmi8658c.yaml
+F:	drivers/iio/imu/qmi8658.c
 
 QT1010 MEDIA DRIVER
 L:	linux-media@vger.kernel.org
diff --git a/drivers/iio/imu/Kconfig b/drivers/iio/imu/Kconfig
index 8bab4616b..7bfb891c3 100644
--- a/drivers/iio/imu/Kconfig
+++ b/drivers/iio/imu/Kconfig
@@ -113,6 +113,18 @@ source "drivers/iio/imu/inv_icm42607/Kconfig"
 source "drivers/iio/imu/inv_icm45600/Kconfig"
 source "drivers/iio/imu/inv_mpu6050/Kconfig"
 
+config QMI8658
+	tristate "QST QMI8658C 6-Axis IMU"
+	depends on I2C
+	select REGMAP_I2C
+	help
+	  Say yes here to build support for the QST QMI8658C 6-axis inertial
+	  measurement unit (3-axis accelerometer, 3-axis gyroscope, and
+	  on-chip temperature sensor) connected via I2C.
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called qmi8658.
+
 config SMI240
 	tristate "Bosch Sensor SMI240 Inertial Measurement Unit"
 	depends on SPI
diff --git a/drivers/iio/imu/Makefile b/drivers/iio/imu/Makefile
index 3268dc237..898fdb1ed 100644
--- a/drivers/iio/imu/Makefile
+++ b/drivers/iio/imu/Makefile
@@ -31,6 +31,8 @@ obj-y += inv_mpu6050/
 
 obj-$(CONFIG_KMX61) += kmx61.o
 
+obj-$(CONFIG_QMI8658) += qmi8658.o
+
 obj-$(CONFIG_SMI240) += smi240.o
 
 obj-y += smi330/
diff --git a/drivers/iio/imu/qmi8658.c b/drivers/iio/imu/qmi8658.c
new file mode 100644
index 000000000..6ccb67dcf
--- /dev/null
+++ b/drivers/iio/imu/qmi8658.c
@@ -0,0 +1,622 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * QST QMI8658C 6-axis IMU (3-axis accelerometer, 3-axis gyroscope, temperature)
+ *
+ * Datasheet:
+ * https://qstcorp.com/upload/pdf/202202/QMI8658C%20datasheet%20rev%200.9.pdf
+ */
+
+#include <linux/array_size.h>
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/byteorder/generic.h>
+#include <linux/cleanup.h>
+#include <linux/delay.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/i2c.h>
+#include <linux/mod_devicetable.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/regmap.h>
+#include <linux/regulator/consumer.h>
+#include <linux/types.h>
+#include <linux/units.h>
+
+#include <linux/iio/iio.h>
+
+#define QMI8658_REG_WHO_AM_I		0x00
+#define QMI8658_REG_REVISION_ID		0x01
+#define QMI8658_REG_CTRL1		0x02
+#define QMI8658_REG_CTRL2		0x03
+#define QMI8658_REG_CTRL3		0x04
+#define QMI8658_REG_CTRL7		0x08
+#define QMI8658_REG_CTRL9		0x0a
+#define QMI8658_REG_STATUSINT		0x2d
+#define QMI8658_REG_TEMP_L		0x33
+#define QMI8658_REG_AX_L		0x35
+#define QMI8658_REG_AY_L		0x37
+#define QMI8658_REG_AZ_L		0x39
+#define QMI8658_REG_GX_L		0x3b
+#define QMI8658_REG_GY_L		0x3d
+#define QMI8658_REG_GZ_L		0x3f
+#define QMI8658_REG_GZ_H		0x40
+#define QMI8658_REG_RESET		0x60
+
+#define QMI8658_CTRL1_ADDR_AI		BIT(6)
+#define QMI8658_CTRL1_SENSOR_DISABLE	BIT(0)
+
+#define QMI8658_CTRL2_ACCEL_FS_MASK	GENMASK(6, 4)
+#define QMI8658_CTRL2_ACCEL_ODR_MASK	GENMASK(3, 0)
+
+#define QMI8658_CTRL3_GYRO_FS_MASK	GENMASK(6, 4)
+#define QMI8658_CTRL3_GYRO_ODR_MASK	GENMASK(3, 0)
+
+#define QMI8658_CTRL7_GYRO_EN		BIT(1)
+#define QMI8658_CTRL7_ACCEL_EN		BIT(0)
+
+#define QMI8658_WHO_AM_I_VAL		0x05
+#define QMI8658_RESET_CMD		0xb0
+
+#define QMI8658_RESET_DELAY_MS		150
+#define QMI8658_STARTUP_DELAY_MS	80
+
+#define QMI8658_TEMP_SENSITIVITY	256
+#define QMI8658_ODR_6DOF_MIN_REG	8
+
+#define QMI8658_DEFAULT_ACCEL_FS_IDX	0 /* +/-2 g */
+#define QMI8658_DEFAULT_GYRO_FS_IDX	4 /* +/-256 dps */
+#define QMI8658_DEFAULT_ODR_IDX		3 /* 235 Hz */
+
+struct qmi8658_data {
+	struct device *dev;
+	struct regmap *regmap;
+	struct mutex lock; /* Protect register RMW and cached config state */
+	struct iio_mount_matrix orientation;
+	unsigned int accel_fs_idx;
+	unsigned int gyro_fs_idx;
+	unsigned int accel_odr_idx;
+	unsigned int gyro_odr_idx;
+};
+
+static const char * const qmi8658_regulators[] = {
+	"vdd",
+	"vddio",
+};
+
+/*
+ * Accelerometer full-scale sensitivity: 16384, 8192, 4096, 2048 LSB/g.
+ * Values in m/s^2 per LSB (9.80665 / sensitivity) in ascending order.
+ */
+static const int qmi8658_accel_scales[][2] = {
+	{ 0, 598550 },	/* +/-2 g */
+	{ 0, 1197101 },	/* +/-4 g */
+	{ 0, 2394202 },	/* +/-8 g */
+	{ 0, 4788403 },	/* +/-16 g */
+};
+
+/*
+ * Gyroscope full-scale sensitivity: 2048 .. 16 LSB/dps.
+ * Values in rad/s per LSB ((pi / 180) / sensitivity) in ascending order.
+ */
+static const int qmi8658_gyro_scales[][2] = {
+	{ 0, 8522 },	/* +/-16 dps */
+	{ 0, 17044 },	/* +/-32 dps */
+	{ 0, 34088 },	/* +/-64 dps */
+	{ 0, 68177 },	/* +/-128 dps */
+	{ 0, 136354 },	/* +/-256 dps */
+	{ 0, 272708 },	/* +/-512 dps */
+	{ 0, 545415 },	/* +/-1024 dps */
+	{ 0, 1090831 },	/* +/-2048 dps */
+};
+
+/*
+ * 6DOF Output Data Rates (Hz) in ascending order.
+ * Index i maps to register field (QMI8658_ODR_6DOF_MIN_REG - i).
+ */
+static const int qmi8658_samp_freqs[][2] = {
+	{ 29, 375000 },
+	{ 58, 750000 },
+	{ 117, 500000 },
+	{ 235, 0 },
+	{ 470, 0 },
+	{ 940, 0 },
+	{ 1880, 0 },
+	{ 3760, 0 },
+	{ 7520, 0 },
+};
+
+static const struct regmap_range qmi8658_rd_ranges[] = {
+	regmap_reg_range(QMI8658_REG_WHO_AM_I, QMI8658_REG_CTRL9),
+	regmap_reg_range(QMI8658_REG_STATUSINT, QMI8658_REG_GZ_H),
+};
+
+static const struct regmap_access_table qmi8658_rd_table = {
+	.yes_ranges = qmi8658_rd_ranges,
+	.n_yes_ranges = ARRAY_SIZE(qmi8658_rd_ranges),
+};
+
+static const struct regmap_range qmi8658_wr_ranges[] = {
+	regmap_reg_range(QMI8658_REG_CTRL1, QMI8658_REG_CTRL9),
+	regmap_reg_range(QMI8658_REG_RESET, QMI8658_REG_RESET),
+};
+
+static const struct regmap_access_table qmi8658_wr_table = {
+	.yes_ranges = qmi8658_wr_ranges,
+	.n_yes_ranges = ARRAY_SIZE(qmi8658_wr_ranges),
+};
+
+static const struct regmap_config qmi8658_regmap_config = {
+	.reg_bits = 8,
+	.val_bits = 8,
+	.max_register = QMI8658_REG_RESET,
+	.rd_table = &qmi8658_rd_table,
+	.wr_table = &qmi8658_wr_table,
+};
+
+static const struct iio_mount_matrix *
+qmi8658_get_mount_matrix(const struct iio_dev *indio_dev,
+			 const struct iio_chan_spec *chan)
+{
+	struct qmi8658_data *data = iio_priv(indio_dev);
+
+	return &data->orientation;
+}
+
+static const struct iio_chan_spec_ext_info qmi8658_ext_info[] = {
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_DIR, qmi8658_get_mount_matrix),
+	{ }
+};
+
+#define QMI8658_CHANNEL(_type, _axis, _reg) {				\
+	.type = _type,							\
+	.modified = 1,							\
+	.channel2 = IIO_MOD_##_axis,					\
+	.address = _reg,						\
+	.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),			\
+	.info_mask_shared_by_type = BIT(IIO_CHAN_INFO_SCALE) |		\
+				    BIT(IIO_CHAN_INFO_SAMP_FREQ),	\
+	.info_mask_shared_by_type_available =				\
+		BIT(IIO_CHAN_INFO_SCALE) |				\
+		BIT(IIO_CHAN_INFO_SAMP_FREQ),				\
+	.ext_info = qmi8658_ext_info,					\
+}
+
+static const struct iio_chan_spec qmi8658_channels[] = {
+	QMI8658_CHANNEL(IIO_ACCEL, X, QMI8658_REG_AX_L),
+	QMI8658_CHANNEL(IIO_ACCEL, Y, QMI8658_REG_AY_L),
+	QMI8658_CHANNEL(IIO_ACCEL, Z, QMI8658_REG_AZ_L),
+	QMI8658_CHANNEL(IIO_ANGL_VEL, X, QMI8658_REG_GX_L),
+	QMI8658_CHANNEL(IIO_ANGL_VEL, Y, QMI8658_REG_GY_L),
+	QMI8658_CHANNEL(IIO_ANGL_VEL, Z, QMI8658_REG_GZ_L),
+	{
+		.type = IIO_TEMP,
+		.address = QMI8658_REG_TEMP_L,
+		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW) |
+				      BIT(IIO_CHAN_INFO_SCALE),
+	},
+};
+
+static int qmi8658_find_table_idx(const int table[][2], size_t len,
+				  int val, int val2)
+{
+	size_t i;
+
+	for (i = 0; i < len; i++) {
+		if (table[i][0] == val && table[i][1] == val2)
+			return i;
+	}
+
+	return -EINVAL;
+}
+
+static int qmi8658_read_raw_val(struct qmi8658_data *data,
+				const struct iio_chan_spec *chan, int *val)
+{
+	__le16 raw;
+	int ret;
+
+	guard(mutex)(&data->lock);
+
+	ret = regmap_bulk_read(data->regmap, chan->address, &raw, sizeof(raw));
+	if (ret)
+		return ret;
+
+	*val = (s16)le16_to_cpu(raw);
+	return IIO_VAL_INT;
+}
+
+static int qmi8658_read_raw(struct iio_dev *indio_dev,
+			    const struct iio_chan_spec *chan,
+			    int *val, int *val2, long mask)
+{
+	struct qmi8658_data *data = iio_priv(indio_dev);
+	unsigned int idx;
+
+	switch (mask) {
+	case IIO_CHAN_INFO_RAW:
+		switch (chan->type) {
+		case IIO_ACCEL:
+		case IIO_ANGL_VEL:
+		case IIO_TEMP:
+			return qmi8658_read_raw_val(data, chan, val);
+		default:
+			return -EINVAL;
+		}
+	case IIO_CHAN_INFO_SCALE:
+		switch (chan->type) {
+		case IIO_ACCEL: {
+			guard(mutex)(&data->lock);
+			idx = data->accel_fs_idx;
+			*val = qmi8658_accel_scales[idx][0];
+			*val2 = qmi8658_accel_scales[idx][1];
+			return IIO_VAL_INT_PLUS_NANO;
+		}
+		case IIO_ANGL_VEL: {
+			guard(mutex)(&data->lock);
+			idx = data->gyro_fs_idx;
+			*val = qmi8658_gyro_scales[idx][0];
+			*val2 = qmi8658_gyro_scales[idx][1];
+			return IIO_VAL_INT_PLUS_NANO;
+		}
+		case IIO_TEMP:
+			*val = MILLI;
+			*val2 = QMI8658_TEMP_SENSITIVITY;
+			return IIO_VAL_FRACTIONAL;
+		default:
+			return -EINVAL;
+		}
+	case IIO_CHAN_INFO_SAMP_FREQ:
+		switch (chan->type) {
+		case IIO_ACCEL: {
+			guard(mutex)(&data->lock);
+			idx = data->accel_odr_idx;
+			*val = qmi8658_samp_freqs[idx][0];
+			*val2 = qmi8658_samp_freqs[idx][1];
+			return IIO_VAL_INT_PLUS_MICRO;
+		}
+		case IIO_ANGL_VEL: {
+			guard(mutex)(&data->lock);
+			idx = data->gyro_odr_idx;
+			*val = qmi8658_samp_freqs[idx][0];
+			*val2 = qmi8658_samp_freqs[idx][1];
+			return IIO_VAL_INT_PLUS_MICRO;
+		}
+		default:
+			return -EINVAL;
+		}
+	default:
+		return -EINVAL;
+	}
+}
+
+static int qmi8658_update_locked(struct qmi8658_data *data, unsigned int reg,
+				 unsigned int mask, unsigned int reg_val,
+				 unsigned int *target, unsigned int idx)
+{
+	int ret;
+
+	guard(mutex)(&data->lock);
+
+	ret = regmap_update_bits(data->regmap, reg, mask, reg_val);
+	if (ret)
+		return ret;
+
+	*target = idx;
+	return 0;
+}
+
+static int qmi8658_set_scale(struct qmi8658_data *data, enum iio_chan_type type,
+			     int val, int val2)
+{
+	unsigned int *target;
+	unsigned int reg_val;
+	unsigned int mask;
+	unsigned int reg;
+	int idx;
+
+	switch (type) {
+	case IIO_ACCEL:
+		idx = qmi8658_find_table_idx(qmi8658_accel_scales,
+					     ARRAY_SIZE(qmi8658_accel_scales),
+					     val, val2);
+		if (idx < 0)
+			return idx;
+
+		reg = QMI8658_REG_CTRL2;
+		mask = QMI8658_CTRL2_ACCEL_FS_MASK;
+		reg_val = FIELD_PREP(QMI8658_CTRL2_ACCEL_FS_MASK, idx);
+		target = &data->accel_fs_idx;
+		break;
+	case IIO_ANGL_VEL:
+		idx = qmi8658_find_table_idx(qmi8658_gyro_scales,
+					     ARRAY_SIZE(qmi8658_gyro_scales),
+					     val, val2);
+		if (idx < 0)
+			return idx;
+
+		reg = QMI8658_REG_CTRL3;
+		mask = QMI8658_CTRL3_GYRO_FS_MASK;
+		reg_val = FIELD_PREP(QMI8658_CTRL3_GYRO_FS_MASK, idx);
+		target = &data->gyro_fs_idx;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return qmi8658_update_locked(data, reg, mask, reg_val, target, idx);
+}
+
+static int qmi8658_set_samp_freq(struct qmi8658_data *data,
+				 enum iio_chan_type type, int val, int val2)
+{
+	unsigned int odr_field;
+	unsigned int *target;
+	unsigned int reg_val;
+	unsigned int mask;
+	unsigned int reg;
+	int idx;
+
+	idx = qmi8658_find_table_idx(qmi8658_samp_freqs,
+				     ARRAY_SIZE(qmi8658_samp_freqs),
+				     val, val2);
+	if (idx < 0)
+		return idx;
+
+	odr_field = QMI8658_ODR_6DOF_MIN_REG - idx;
+
+	switch (type) {
+	case IIO_ACCEL:
+		reg = QMI8658_REG_CTRL2;
+		mask = QMI8658_CTRL2_ACCEL_ODR_MASK;
+		reg_val = FIELD_PREP(QMI8658_CTRL2_ACCEL_ODR_MASK, odr_field);
+		target = &data->accel_odr_idx;
+		break;
+	case IIO_ANGL_VEL:
+		reg = QMI8658_REG_CTRL3;
+		mask = QMI8658_CTRL3_GYRO_ODR_MASK;
+		reg_val = FIELD_PREP(QMI8658_CTRL3_GYRO_ODR_MASK, odr_field);
+		target = &data->gyro_odr_idx;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return qmi8658_update_locked(data, reg, mask, reg_val, target, idx);
+}
+
+static int qmi8658_write_raw(struct iio_dev *indio_dev,
+			     const struct iio_chan_spec *chan,
+			     int val, int val2, long mask)
+{
+	struct qmi8658_data *data = iio_priv(indio_dev);
+
+	switch (mask) {
+	case IIO_CHAN_INFO_SCALE:
+		return qmi8658_set_scale(data, chan->type, val, val2);
+	case IIO_CHAN_INFO_SAMP_FREQ:
+		return qmi8658_set_samp_freq(data, chan->type, val, val2);
+	default:
+		return -EINVAL;
+	}
+}
+
+static int qmi8658_write_raw_get_fmt(struct iio_dev *indio_dev,
+				     const struct iio_chan_spec *chan,
+				     long mask)
+{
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
+static int qmi8658_read_avail(struct iio_dev *indio_dev,
+			      const struct iio_chan_spec *chan,
+			      const int **vals, int *type, int *length,
+			      long mask)
+{
+	switch (mask) {
+	case IIO_CHAN_INFO_SCALE:
+		switch (chan->type) {
+		case IIO_ACCEL:
+			*vals = (const int *)qmi8658_accel_scales;
+			*type = IIO_VAL_INT_PLUS_NANO;
+			*length = ARRAY_SIZE(qmi8658_accel_scales) * 2;
+			return IIO_AVAIL_LIST;
+		case IIO_ANGL_VEL:
+			*vals = (const int *)qmi8658_gyro_scales;
+			*type = IIO_VAL_INT_PLUS_NANO;
+			*length = ARRAY_SIZE(qmi8658_gyro_scales) * 2;
+			return IIO_AVAIL_LIST;
+		default:
+			return -EINVAL;
+		}
+	case IIO_CHAN_INFO_SAMP_FREQ:
+		switch (chan->type) {
+		case IIO_ACCEL:
+		case IIO_ANGL_VEL:
+			*vals = (const int *)qmi8658_samp_freqs;
+			*type = IIO_VAL_INT_PLUS_MICRO;
+			*length = ARRAY_SIZE(qmi8658_samp_freqs) * 2;
+			return IIO_AVAIL_LIST;
+		default:
+			return -EINVAL;
+		}
+	default:
+		return -EINVAL;
+	}
+}
+
+static const struct iio_info qmi8658_info = {
+	.read_raw = qmi8658_read_raw,
+	.write_raw = qmi8658_write_raw,
+	.write_raw_get_fmt = qmi8658_write_raw_get_fmt,
+	.read_avail = qmi8658_read_avail,
+};
+
+static void qmi8658_power_down(void *ctx)
+{
+	struct qmi8658_data *data = ctx;
+
+	regmap_write(data->regmap, QMI8658_REG_CTRL7, 0);
+	regmap_write(data->regmap, QMI8658_REG_CTRL1,
+		     QMI8658_CTRL1_SENSOR_DISABLE);
+}
+
+static int qmi8658_chip_init(struct qmi8658_data *data)
+{
+	unsigned int odr_reg;
+	unsigned int val;
+	int ret;
+
+	odr_reg = QMI8658_ODR_6DOF_MIN_REG - QMI8658_DEFAULT_ODR_IDX;
+
+	ret = regmap_read(data->regmap, QMI8658_REG_WHO_AM_I, &val);
+	if (ret)
+		return dev_err_probe(data->dev, ret,
+				     "Failed to read WHO_AM_I register\n");
+
+	if (val != QMI8658_WHO_AM_I_VAL)
+		dev_warn(data->dev, "Unexpected WHO_AM_I value: 0x%02x\n", val);
+
+	ret = regmap_read(data->regmap, QMI8658_REG_REVISION_ID, &val);
+	if (ret)
+		return dev_err_probe(data->dev, ret,
+				     "Failed to read REVISION_ID register\n");
+
+	dev_dbg(data->dev, "QMI8658 revision ID: 0x%02x\n", val);
+
+	/*
+	 * Ensure the internal 2 MHz oscillator is enabled before soft reset;
+	 * otherwise a reset written while SensorDisable=1 stays pending until
+	 * CTRL1 clears SensorDisable and then wipes CTRL1 back to 0x20.
+	 */
+	ret = regmap_clear_bits(data->regmap, QMI8658_REG_CTRL1,
+				QMI8658_CTRL1_SENSOR_DISABLE);
+	if (ret)
+		return ret;
+
+	ret = regmap_write(data->regmap, QMI8658_REG_RESET, QMI8658_RESET_CMD);
+	if (ret)
+		return dev_err_probe(data->dev, ret, "Soft reset failed\n");
+
+	msleep(QMI8658_RESET_DELAY_MS);
+
+	/* Enable auto-increment and clear default big-endian bit */
+	ret = regmap_write(data->regmap, QMI8658_REG_CTRL1,
+			   QMI8658_CTRL1_ADDR_AI);
+	if (ret)
+		return ret;
+
+	data->accel_fs_idx = QMI8658_DEFAULT_ACCEL_FS_IDX;
+	data->gyro_fs_idx = QMI8658_DEFAULT_GYRO_FS_IDX;
+	data->accel_odr_idx = QMI8658_DEFAULT_ODR_IDX;
+	data->gyro_odr_idx = QMI8658_DEFAULT_ODR_IDX;
+
+	ret = regmap_write(data->regmap, QMI8658_REG_CTRL2,
+			   FIELD_PREP(QMI8658_CTRL2_ACCEL_FS_MASK,
+				      data->accel_fs_idx) |
+			   FIELD_PREP(QMI8658_CTRL2_ACCEL_ODR_MASK, odr_reg));
+	if (ret)
+		return ret;
+
+	ret = regmap_write(data->regmap, QMI8658_REG_CTRL3,
+			   FIELD_PREP(QMI8658_CTRL3_GYRO_FS_MASK,
+				      data->gyro_fs_idx) |
+			   FIELD_PREP(QMI8658_CTRL3_GYRO_ODR_MASK, odr_reg));
+	if (ret)
+		return ret;
+
+	/* Enable both accelerometer and gyroscope for consistent 6DOF ODRs */
+	ret = regmap_write(data->regmap, QMI8658_REG_CTRL7,
+			   QMI8658_CTRL7_ACCEL_EN | QMI8658_CTRL7_GYRO_EN);
+	if (ret)
+		return ret;
+
+	ret = devm_add_action_or_reset(data->dev, qmi8658_power_down, data);
+	if (ret)
+		return ret;
+
+	msleep(QMI8658_STARTUP_DELAY_MS);
+
+	return 0;
+}
+
+static int qmi8658_probe(struct i2c_client *client)
+{
+	struct device *dev = &client->dev;
+	struct iio_dev *indio_dev;
+	struct qmi8658_data *data;
+	int ret;
+
+	indio_dev = devm_iio_device_alloc(dev, sizeof(*data));
+	if (!indio_dev)
+		return -ENOMEM;
+
+	data = iio_priv(indio_dev);
+	data->dev = dev;
+
+	data->regmap = devm_regmap_init_i2c(client, &qmi8658_regmap_config);
+	if (IS_ERR(data->regmap))
+		return dev_err_probe(dev, PTR_ERR(data->regmap),
+				     "Failed to initialize regmap\n");
+
+	ret = devm_mutex_init(dev, &data->lock);
+	if (ret)
+		return ret;
+
+	ret = iio_read_mount_matrix(dev, &data->orientation);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "Failed to read mount matrix\n");
+
+	ret = devm_regulator_bulk_get_enable(dev,
+					     ARRAY_SIZE(qmi8658_regulators),
+					     qmi8658_regulators);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "Failed to enable regulators\n");
+
+	ret = qmi8658_chip_init(data);
+	if (ret)
+		return ret;
+
+	indio_dev->name = "qmi8658c";
+	indio_dev->info = &qmi8658_info;
+	indio_dev->modes = INDIO_DIRECT_MODE;
+	indio_dev->channels = qmi8658_channels;
+	indio_dev->num_channels = ARRAY_SIZE(qmi8658_channels);
+
+	return devm_iio_device_register(dev, indio_dev);
+}
+
+static const struct of_device_id qmi8658_of_match[] = {
+	{ .compatible = "qstcorp,qmi8658c" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, qmi8658_of_match);
+
+static const struct i2c_device_id qmi8658_id[] = {
+	{ "qmi8658c" },
+	{ }
+};
+MODULE_DEVICE_TABLE(i2c, qmi8658_id);
+
+static struct i2c_driver qmi8658_driver = {
+	.driver = {
+		.name = "qmi8658",
+		.of_match_table = qmi8658_of_match,
+	},
+	.probe = qmi8658_probe,
+	.id_table = qmi8658_id,
+};
+module_i2c_driver(qmi8658_driver);
+
+MODULE_AUTHOR("NanamiKite <nanami@yosoro.hk>");
+MODULE_DESCRIPTION("QST QMI8658C 6-axis IMU driver");
+MODULE_LICENSE("GPL");
-- 
2.56.1

