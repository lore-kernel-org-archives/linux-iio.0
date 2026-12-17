Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797481829;
	b=N+Lby/lqCxC0KZ5OdTHl+g5ntRtLOC+9+qQWWc2d8lAAdGsX+V640y/0YtuDfc66erwJ
	 laqGcNeXOeVE3sPlGtJ8+5nWDyRyfIua0Wfxx7oWNdOmdM4hLIZ5Ubtbv4Uk8JzhRmC5g
	 LdQIV3YXwBUl8kIZFsDQqOqbauowXVVd7keQvuO90/egZBh6I+H5zT3wBhKZaXu7dg/Nf
	 EEDQqi0GX2keYxXZhky8FSuBDK8a18YxXsl2iWoDQjdj5EVIxCwBri6DX35tIjjZzygh2
	 46c8op+6F13wKDBqDl8kf/V93Ka14gh1sRA2lKA/WVk5gT6lxqlAjYJDhgeqxT28Wxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797481829;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gULzWdrUU9/r8pG8Jo51e5BmHCys1+fDGMwkIDFsACY=;
	b=yn3oJoJunHl/5Hu2vJHc8W9Q/+GdbSdHaT1QK1zLDD2QEA3Iq5XlbAXfejBZ9p6lAfCM
	 boCb6CvTjfEJB/lkdruXx6Vp19wUemz9Muhs0oIK0WUvT9PrWYSohhoSDndNriDxJxsvD
	 2CUjmrS0n22Pb5Jinij9f458yJwsAX/OYc+FlycLsN81k2ZL6eCT0GqquA8k/WW53o1Fq
	 nPZ8dCkpVSx03u+j02+9XfXKvVQI+cxNG8YWW6+ueMttAd7fnLcyLKuw89/MkgoQ0cZg0
	 on2K2sdeTz6v48chiojVxaiiqFCcRmC5tJ2WHnknLVVO0eUPUKOI82WQhvjAvMACIsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DCxn3Toy;
	arc=none smtp.remote-ip=95.215.58.135
Received: from mta1.migadu.com (out-135.mta1.migadu.com [95.215.58.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61F69606A329
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 04:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61F69606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DCxn3Toy
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RE+o9zSZJ+qtE6xOUD717rlbuDW1lNC4CurD4Qhm+fs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797481826; v=1; x=1798086626;
 b=DCxn3ToyawUb63nG1qEOh27C/AZZtufyUmqAVqarvbF4Fzuh4OLf+FinEtvD0yydzbkdkG3p
 IopE+0zo9m1NSIdPyaOd7FoZbsrIQnQIFq22TW2Yc5QmOKYBAVHLBFJTTzMFF71W3luerTkGamv
 6/nG9UNY7X4GkQNl/CZ+D4IE=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2b0521762a3af334;
	Thu, 17 Dec 2026 04:30:25 +0000
X-Mizu-Trace-ID: 2b0521762a3af334
X-Migadu-Flow: FLOW_OUT
Date: Thu, 17 Dec 2026 04:30:18 +0000
From: Akhilesh Patil <akhilesh.patil@linux.dev>
To: jic23@kernel.org, andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org,
	joshua.crofts1@gmail.com, siratul.islam@linux.dev,
	maxwell@maxwelld.cc, u.kleine-koenig@baylibre.com
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, akhileshpatilvnit@gmail.com,
	akhilesh@ee.iitb.ac.in
Subject: [PATCH v4 2/2] iio: chemical: acd10: Add driver for ACD10 CO2 sensor
Message-ID: <5f4aba345d31d288ca2ac26354c3cb0e228a4908.1797475662.git.akhilesh.patil@linux.dev>
References: <cover.1797475662.git.akhilesh.patil@linux.dev>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797475662.git.akhilesh.patil@linux.dev>

Add driver for Aosong ASAIR ACD10 carbon dioxide sensor.
Use serdev interface to communicate with sensor over UART.
Implement read co2, get software revision, get instrument number
commands.

Tested on TI am62x sk board on UART5 with 1200 baud rate.

Signed-off-by: Akhilesh Patil <akhilesh.patil@linux.dev>
---
 MAINTAINERS                   |   1 +
 drivers/iio/chemical/Kconfig  |  10 +
 drivers/iio/chemical/Makefile |   3 +
 drivers/iio/chemical/acd10.c  | 384 ++++++++++++++++++++++++++++++++++
 4 files changed, 398 insertions(+)
 create mode 100644 drivers/iio/chemical/acd10.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 3c8018002a72..d4ee3df0a61f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3747,6 +3747,7 @@ AOSONG ACD10 CARBON DIOXIDE SENSOR DRIVER
 M:	Akhilesh Patil <akhilesh.patil@linux.dev>
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
+F:	drivers/iio/chemical/acd10.c
 
 AOSONG AGS02MA TVOC SENSOR DRIVER
 M:	Anshul Dalal <anshulusr@gmail.com>
diff --git a/drivers/iio/chemical/Kconfig b/drivers/iio/chemical/Kconfig
index b22afa1f6d59..c6010210eb09 100644
--- a/drivers/iio/chemical/Kconfig
+++ b/drivers/iio/chemical/Kconfig
@@ -5,6 +5,16 @@
 
 menu "Chemical Sensors"
 
+config ACD10
+	tristate "Aosong ACD10 CO2 gas sensor driver"
+	depends on SERIAL_DEV_BUS
+	help
+	  Say Y here to build Aosong ASAIR ACD10 CO2 (carbon dioxide)
+	  sensor driver.
+
+	  To compile this ACD10 driver as a loadable kernel module,
+	  choose M here: the module will be called acd10
+
 config AOSONG_AGS02MA
 	tristate "Aosong AGS02MA TVOC sensor driver"
 	depends on I2C
diff --git a/drivers/iio/chemical/Makefile b/drivers/iio/chemical/Makefile
index 2287a00a6b75..2187f596728c 100644
--- a/drivers/iio/chemical/Makefile
+++ b/drivers/iio/chemical/Makefile
@@ -3,7 +3,10 @@
 # Makefile for IIO chemical sensors
 #
 
+CONTEXT_ANALYSIS_acd10.o := y
+
 # When adding new entries keep the list in alphabetical order
+obj-$(CONFIG_ACD10)	+= acd10.o
 obj-$(CONFIG_AOSONG_AGS02MA)	+= ags02ma.o
 obj-$(CONFIG_ATLAS_PH_SENSOR)	+= atlas-sensor.o
 obj-$(CONFIG_ATLAS_EZO_SENSOR)	+= atlas-ezo-sensor.o
diff --git a/drivers/iio/chemical/acd10.c b/drivers/iio/chemical/acd10.c
new file mode 100644
index 000000000000..8a290974d4d2
--- /dev/null
+++ b/drivers/iio/chemical/acd10.c
@@ -0,0 +1,384 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Aosong ACD10 CO2 gas sensor driver
+ *
+ * Copyright (c) 2026 Akhilesh Patil <akhilesh.patil@linux.dev>
+ *
+ * Datasheet:
+ * https://www.es.co.th/Schemetic/PDF/ACD10.PDF
+ *
+ * TODO additional features:
+ *	1) single-point calibration feature.
+ *	2) Sensor preheat wait feature.
+ */
+
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/cleanup.h>
+#include <linux/completion.h>
+#include <linux/dev_printk.h>
+#include <linux/errno.h>
+#include <linux/iio/iio.h>
+#include <linux/iio/sysfs.h>
+#include <linux/jiffies.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/regulator/consumer.h>
+#include <linux/serdev.h>
+#include <linux/string.h>
+#include <linux/sysfs.h>
+#include <linux/types.h>
+#include <linux/unaligned.h>
+
+#define ACD10_SERIAL_BAUDRATE		1200
+#define ACD10_SERDEV_TIMEOUT		msecs_to_jiffies(500)
+#define ACD10_FRAME_START		0xFE
+#define ACD10_FRAME_FIXED_CODE		0xA6
+#define ACD10_FRAME_START_IDX		0U
+#define ACD10_FRAME_FIXED_CODE_IDX	1U
+#define ACD10_FRAME_DATA_LEN_IDX	2U
+#define ACD10_FRAME_CMD_CODE_IDX	3U
+#define ACD10_FRAME_DATA_START_IDX	4U
+#define ACD10_FRAME_DATA_LEN_MAX	11U
+
+struct acd10_state {
+	struct serdev_device *serdev;
+
+	/* Lock to acquire during CMD/RESP sequence */
+	struct mutex lock;
+	struct completion buf_ready;
+
+	/* Single buffer to hold tx and rx data */
+	u8 buf[16];
+	u8 buf_idx;
+	u8 rx_expected_len;
+
+	u8 inst_num[10];
+};
+
+enum acd10_cmds {
+	ACD10_CMD_READ_CO2 = 0,
+	ACD10_CMD_CAL = 1,
+	ACD10_CMD_READ_SWREV = 2,
+	ACD10_CMD_READ_INS_NUM = 3,
+};
+
+struct acd10_cmd_info {
+	u8 cmd_code;
+	u8 tx_frame_len;
+	u8 tx_data_len;
+	u8 rx_frame_len;
+};
+
+static const struct acd10_cmd_info cmd_info[] = {
+	[ACD10_CMD_READ_CO2] = {
+		.cmd_code = 0x01,
+		.tx_frame_len = 5,
+		.tx_data_len = 0,
+		.rx_frame_len = 9,
+	},
+
+	[ACD10_CMD_CAL] = {
+		.cmd_code = 0x03,
+		.tx_frame_len = 7,
+		.tx_data_len = 2,
+		.rx_frame_len = 5,
+	},
+
+	[ACD10_CMD_READ_SWREV] = {
+		.cmd_code = 0x1E,
+		.tx_frame_len = 5,
+		.tx_data_len = 0,
+		/*
+		 * Note: datasheet says sw rev response is D1-D11 with D11 reserved.
+		 * However, sensor actually sends only D1-D10 (10 bytes).
+		 * Hence, rx_frame_len is 15 and not 16.
+		 */
+		.rx_frame_len = 15,
+	},
+
+	[ACD10_CMD_READ_INS_NUM] = {
+		.cmd_code = 0x1F,
+		.tx_frame_len = 5,
+		.tx_data_len = 0,
+		.rx_frame_len = 15,
+	}
+};
+
+static u8 acd10_get_checksum(u8 *buf, u8 len)
+{
+	u8 checksum = 0;
+
+	for (u8 i = ACD10_FRAME_FIXED_CODE_IDX; i < len - 1; i += 1)
+		checksum += buf[i];
+
+	return checksum;
+}
+
+/*
+ * Do transfer based on command and fill drv_state->buf with received data.
+ * Caller of this function should use mutex drv_state->lock.
+ */
+static int acd10_serdev_transfer(struct acd10_state *drv_state, enum acd10_cmds cmd)
+				 __must_hold(&drv_state->lock)
+{
+	struct serdev_device *serdev = drv_state->serdev;
+	struct device *dev = &serdev->dev;
+	int ret;
+
+	/* Prepare transmit buffer along with checksum and send over serial */
+	drv_state->buf[ACD10_FRAME_START_IDX] = ACD10_FRAME_START;
+	drv_state->buf[ACD10_FRAME_FIXED_CODE_IDX] = ACD10_FRAME_FIXED_CODE;
+	drv_state->buf[ACD10_FRAME_DATA_LEN_IDX] = cmd_info[cmd].tx_data_len;
+	drv_state->buf[ACD10_FRAME_CMD_CODE_IDX] = cmd_info[cmd].cmd_code;
+	drv_state->buf[cmd_info[cmd].tx_frame_len - 1] =
+		acd10_get_checksum(drv_state->buf, cmd_info[cmd].tx_frame_len);
+	drv_state->buf_idx = 0;
+	drv_state->rx_expected_len = cmd_info[cmd].rx_frame_len;
+	reinit_completion(&drv_state->buf_ready);
+
+	ret = serdev_device_write(serdev, drv_state->buf, cmd_info[cmd].tx_frame_len,
+				  ACD10_SERDEV_TIMEOUT);
+	if (ret < 0)
+		return ret;
+	if (ret != cmd_info[cmd].tx_frame_len)
+		return -EIO;
+
+	/* Wait till we receive expected number of bytes for sent cmd */
+	ret = wait_for_completion_interruptible_timeout(&drv_state->buf_ready,
+							ACD10_SERDEV_TIMEOUT);
+	if (ret < 0)
+		return ret;
+	if (!ret)
+		return -ETIMEDOUT;
+
+	if (drv_state->buf[ACD10_FRAME_START_IDX] != ACD10_FRAME_START ||
+	    drv_state->buf[ACD10_FRAME_FIXED_CODE_IDX] != ACD10_FRAME_FIXED_CODE) {
+		dev_err(dev, "RX frame invalid\n");
+		return -EIO;
+	}
+
+	if (drv_state->buf[ACD10_FRAME_DATA_LEN_IDX] > ACD10_FRAME_DATA_LEN_MAX)
+		return -EIO;
+
+	/* Validate command echo in the frame received from the sensor */
+	if (drv_state->buf[ACD10_FRAME_CMD_CODE_IDX] != cmd_info[cmd].cmd_code)
+		return -EIO;
+
+	if (drv_state->buf[cmd_info[cmd].rx_frame_len - 1] !=
+	    acd10_get_checksum(drv_state->buf, cmd_info[cmd].rx_frame_len)) {
+		dev_err(dev, "Checksum error\n");
+		return -EIO;
+	}
+
+	return 0;
+}
+
+static int acd10_get_sw_rev(struct iio_dev *indio_dev)
+{
+	struct acd10_state *drv_state = iio_priv(indio_dev);
+	struct device *dev = &indio_dev->dev;
+	int ret;
+
+	guard(mutex)(&drv_state->lock);
+
+	ret = acd10_serdev_transfer(drv_state, ACD10_CMD_READ_SWREV);
+	if (ret)
+		return ret;
+
+	dev_dbg(dev, "Software revision: %.10s\n", &drv_state->buf[ACD10_FRAME_DATA_START_IDX]);
+
+	return 0;
+}
+
+static int acd10_get_instrument_num(struct iio_dev *indio_dev)
+{
+	struct acd10_state *drv_state = iio_priv(indio_dev);
+	struct device *dev = &indio_dev->dev;
+	int ret;
+
+	guard(mutex)(&drv_state->lock);
+
+	ret = acd10_serdev_transfer(drv_state, ACD10_CMD_READ_INS_NUM);
+	if (ret)
+		return ret;
+
+	memcpy(drv_state->inst_num, &drv_state->buf[ACD10_FRAME_DATA_START_IDX],
+	       sizeof(drv_state->inst_num));
+
+	dev_dbg(dev, "Instrument number: %.*s\n", (int)sizeof(drv_state->inst_num),
+		drv_state->inst_num);
+
+	return 0;
+}
+
+static size_t acd10_receive_buf(struct serdev_device *serdev,
+				const u8 *data, size_t len)
+{
+	struct iio_dev *indio_dev = serdev_device_get_drvdata(serdev);
+	struct acd10_state *acd10 = iio_priv(indio_dev);
+	size_t consume;
+
+	consume = min3(len, acd10->rx_expected_len, sizeof(acd10->buf) - acd10->buf_idx);
+	for (unsigned int i = 0; i < consume; i++)
+		acd10->buf[acd10->buf_idx++] = data[i];
+
+	acd10->rx_expected_len -= consume;
+
+	if (acd10->rx_expected_len == 0) {
+		acd10->buf_idx = 0;
+		complete(&acd10->buf_ready);
+	}
+
+	return len;
+}
+
+static int acd10_read_raw(struct iio_dev *indio_dev,
+			  struct iio_chan_spec const *chan,
+			  int *val, int *val2, long mask)
+{
+	struct acd10_state *drv_state = iio_priv(indio_dev);
+
+	switch (mask) {
+	case IIO_CHAN_INFO_RAW: {
+		int ret;
+
+		guard(mutex)(&drv_state->lock);
+
+		ret = acd10_serdev_transfer(drv_state, ACD10_CMD_READ_CO2);
+		if (ret)
+			return ret;
+
+		*val = get_unaligned_be16(&drv_state->buf[ACD10_FRAME_DATA_START_IDX]);
+
+		return IIO_VAL_INT;
+	}
+
+	case IIO_CHAN_INFO_SCALE:
+		*val = 0;
+		*val2 = 100;
+		return IIO_VAL_INT_PLUS_MICRO;
+
+	default:
+		return -EINVAL;
+	}
+}
+
+static ssize_t serialnumber_show(struct device *dev,
+				 struct device_attribute *attr,
+				 char *buf)
+{
+	struct acd10_state *drv_state = iio_priv(dev_to_iio_dev(dev));
+
+	return sysfs_emit(buf, "%.*s\n", (int)sizeof(drv_state->inst_num),
+			  drv_state->inst_num);
+}
+
+static IIO_DEVICE_ATTR_RO(serialnumber, 0);
+
+static struct attribute *acd10_attrs[] = {
+	&iio_dev_attr_serialnumber.dev_attr.attr,
+	NULL
+};
+
+static const struct attribute_group acd10_attrs_group = {
+	.attrs = acd10_attrs,
+};
+
+static const struct iio_info acd10_info = {
+	.attrs	  = &acd10_attrs_group,
+	.read_raw = &acd10_read_raw,
+};
+
+static const struct iio_chan_spec acd10_channels[] = {
+	{
+		.type = IIO_CONCENTRATION,
+		.channel2 = IIO_MOD_CO2,
+		.modified = 1,
+		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW) |
+				      BIT(IIO_CHAN_INFO_SCALE),
+	},
+};
+
+static const struct serdev_device_ops acd10_ser_ops = {
+	.receive_buf = &acd10_receive_buf,
+	.write_wakeup = serdev_device_write_wakeup,
+};
+
+static int acd10_probe(struct serdev_device *serdev)
+{
+	struct device *dev = &serdev->dev;
+	struct acd10_state *drv_state;
+	struct iio_dev *indio_dev;
+	unsigned int baudrate;
+	int ret;
+
+	indio_dev = devm_iio_device_alloc(dev, sizeof(*drv_state));
+	if (!indio_dev)
+		return -ENOMEM;
+
+	indio_dev->name = "acd10";
+	indio_dev->channels = acd10_channels;
+	indio_dev->num_channels = ARRAY_SIZE(acd10_channels);
+	indio_dev->info = &acd10_info;
+
+	serdev_device_set_drvdata(serdev, indio_dev);
+
+	drv_state = iio_priv(indio_dev);
+	drv_state->serdev = serdev;
+
+	init_completion(&drv_state->buf_ready);
+
+	ret = devm_mutex_init(dev, &drv_state->lock);
+	if (ret)
+		return ret;
+
+	ret = devm_regulator_get_enable(dev, "vcc");
+	if (ret)
+		return ret;
+
+	serdev_device_set_client_ops(serdev, &acd10_ser_ops);
+	ret = devm_serdev_device_open(dev, serdev);
+	if (ret)
+		return dev_err_probe(dev, ret, "ACD10: serial device open failed\n");
+
+	baudrate = serdev_device_set_baudrate(serdev, ACD10_SERIAL_BAUDRATE);
+	dev_dbg(dev, "baud rate set to: %u\n", baudrate);
+	if (baudrate != ACD10_SERIAL_BAUDRATE)
+		return dev_err_probe(dev, -EIO, "baud rate expected: %u, got: %u\n",
+				     ACD10_SERIAL_BAUDRATE, baudrate);
+
+	serdev_device_set_flow_control(serdev, false);
+	ret = serdev_device_set_parity(serdev, SERDEV_PARITY_NONE);
+	if (ret)
+		return ret;
+
+	ret = acd10_get_sw_rev(indio_dev);
+	if (ret)
+		return ret;
+
+	ret = acd10_get_instrument_num(indio_dev);
+	if (ret)
+		return ret;
+
+	return devm_iio_device_register(dev, indio_dev);
+}
+
+static const struct of_device_id acd10_of_match_table[] = {
+	{ .compatible = "aosong,acd10" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, acd10_of_match_table);
+
+static struct serdev_device_driver acd10_driver = {
+	.driver = {
+		.name = "acd10",
+		.of_match_table = acd10_of_match_table,
+	},
+	.probe = acd10_probe,
+};
+module_serdev_device_driver(acd10_driver);
+
+MODULE_AUTHOR("Akhilesh Patil");
+MODULE_DESCRIPTION("Aosong ACD10 CO2 gas sensor driver");
+MODULE_LICENSE("GPL");
-- 
2.47.3

