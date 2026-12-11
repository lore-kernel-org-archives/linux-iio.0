Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796968439;
	b=mWxX11QmNck45pf4GeaGgZewsd45PaLAz3anWHdkl/glM9Vz69h09MeQB2U31w/1IbYx
	 jS75E/c4v5oIZl/KO0oLMGKuL/DE2adM0zd8PhIrAB5tALTNT095kCeyGvzvq3gP8bpCu
	 L4gS8hbhuqpcYLFVZ7ZDyLgsJW1UzlBBn5VquZW9HsS+UAdky9Y4If1KH7EB809Pli8N/
	 BIUu/RouhijnqEx59ctufmGKnvbQATf3yq95ZruvGbfZ/+AUf8+jg7EBeifp+BJaemP9x
	 fX/KJ/urJpcR3GatSlPF0y7WzVu8H9t8hmLXKvqmaxS092gFJWnVHiJQpNDk8QXZeNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968439;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=66Tr+hkUgpCxpU1RRym/wRBWp1lGWwtxWucmPHFyfGk=;
	b=xVdC9tzXeVTXr79UpMAt3XeBXtE+CugirRNB8vqKkkhiQm71F6EdS+sq6Z6cRoEajV39
	 R3aW/fxlPNqr+f84l+hjVWThYLDcY9AH6mlPpXnXLBI5Ckqk/bYfS4HOHYCEAGaQ8no1b
	 VR+x+YpTfr0MxFqd0OJ5CaZ+YHSZMwGMe2rTpWA5mKPlY4AWa9iUKZb7eabgJeGUYrM2T
	 fi2PzFqkzLiNgtIANqOVLX3oOMAjHJgd/4+BEuFkLRmzeBtQtHAx7rbXDHKs9TbtYQc4t
	 ulzFPxkI3dA/c2urn0fAVq6+DTagiNxRw85kWcMwvkrew/8XjJm0d5kdfsrZ32YLL3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OnX9ojOA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A74B606A681;
	Fri, 11 Dec 2026 05:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OnX9ojOA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796968438;
	b=YHFb++kSuR1qEoja66HwgwilNfQWstfhgDW15ku6I3GBIa+pP+MncTBrfcSujwhcbn1m
	 mADAJgbPDikMs/6Jp5nAIO64klQzEgI6izclY6oZaxHUkjXb6gCKPwogR3m2NBTHYUi82
	 icoCvSN7Sb2sVwAShjG26uQ/MTmrJ7RuTx+vT88oakvlcsq5FE9H4zUzmDdJ8FdxhH0/X
	 R7VWHcQddP26eDoiZfwIMeg7VB00tXpdBr2LnSs6c31bmSoR2BNP79/Jklcr9FREptCwM
	 uU4ALBJleLTbkkPJTcmP9iKq1QGiF0glKYfjP2+QFWMQryirt8cHKlOURizHbNT8ShA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796968438;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=66Tr+hkUgpCxpU1RRym/wRBWp1lGWwtxWucmPHFyfGk=;
	b=fBlKx/UC8Yip5/iWDRbv/Eoj4mP+mEF5+dtraUHJ6C7MUnde0jS/GKd+0BWAuUpRmbHe
	 0xmndaaQy+1b5pFnDcsK//ZXQrpxoJvtdZBrjwcLuFtBMWzRTF+USjO2/FfsxEfXfL+wf
	 kK4ligHQp15gmZ9nxnby+6bYjpg+DOIgiRGvNIOn99vsUfEvffWtu7kvd80yV0a2cO8dk
	 +kmuD4r+ejjeD6jC/ki/CQ3SjCWzq+S5MYOCoI2nnY02aWZOYkpCcfGILlP/jPU04polV
	 V1h9uEu6FPDoNJzFJJs61l8oE8DqdPSJ7Q7CS+YZ6j1M+rQeynarSvnNqwl9B7x5Z3g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 04A4D1F00A06;
	Fri, 11 Dec 2026 05:53:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796968438;
	bh=66Tr+hkUgpCxpU1RRym/wRBWp1lGWwtxWucmPHFyfGk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OnX9ojOADCESG6QodHzGDIq4SaBk0utnpUPuP4CKwAknPpJaHSTWrvjdXmJPjCK8A
	 pPSOYYIlwKAtLJ+OYQRkU0nFOCkPSneBU8z1SmSqYKg/MuNOoXZPTJ1YyzVpXsROgL
	 lmFQNdf0XxpPMTjwFO/KZGO3EQNulO3/vmJ+cBBDTUfAGfTttjHPcBTWEtHtg0FACk
	 W/ZjhEGAb2lX07duXfIGfYG1dkCrvekhaknQyYF7WorurehDK3bN2AhaPwAuCP2T6C
	 lJ3mR54xD9P5hzBS3KA5CLFsNnq2HtCRo7uf1NR6konrgFu5SMn1qreccwKOXZogG3
	 XL81Zuu1KtjTQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 813FE5252B;
	Fri, 11 Dec 2026 05:53:57 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Fri, 11 Dec 2026 13:54:28 +0800
Subject: [PATCH 2/2] iio: adc: add NXP PCF8591 driver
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
Message-Id: <20261211-iio-pcf8591-v1-v1-2-916dc73e6190@qq.com>
References: <20261211-iio-pcf8591-v1-v1-0-916dc73e6190@qq.com>
In-Reply-To: <20261211-iio-pcf8591-v1-v1-0-916dc73e6190@qq.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 Guenter Roeck <linux@roeck-us.net>, Aurelien Jarno <aurelien@aurel32.net>, 
 Maxwell Doose <maxwell@maxwelld.cc>, Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796968485; l=12730;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=Ub0IRyxoYGRIUDtFeIcAwfNidLSOm67VXpo5icUKjYY=;
 b=jAX9AooJ6pACRgRDVCot22R9M1RqAJSQ+hbI+6L/X0HIiFdfyy+bLysK/IT4d+5AnqGsXOSNW
 FVx2RH3vHZ+BC9D1SjrVtfAmt65dyU/9uKql9sX1hUNGSoQ44Co8T2Y
X-Developer-Key: i=3514767322@qq.com; a=ed25519;
 pk=VaXiL+9MRiErF9XrJB+1t1IDrfFIVne11twJP7ImNgY=
X-Endpoint-Received: by B4 Relay for 3514767322@qq.com/default with
 auth_id=1791
X-Original-From: Miao Tianzhong <3514767322@qq.com>
Reply-To: 3514767322@qq.com
Content-Transfer-Encoding: 7bit

From: Miao Tianzhong <3514767322@qq.com>

The PCF8591 is currently supported by the hwmon driver, although it is
an A/D converter with a single D/A output. Add an IIO driver for it, so
that the support can move to the IIO subsystem.

The driver exposes all input configurations as channels: the four
single-ended inputs and the differential pairs AIN0-AIN1, AIN0-AIN3,
AIN1-AIN3 and AIN2-AIN3. The analog output is exposed as an output
voltage channel; its powerdown state is available as an attribute.

The reference voltage is taken from the optional vref-supply; without it
only raw values are exposed. The optional vdd-supply is enabled when
present.

The module is named pcf8591-adc so that it does not conflict with the
existing hwmon module. The hwmon driver will be marked as deprecated
and removed separately once this driver is accepted.

Signed-off-by: Miao Tianzhong <3514767322@qq.com>
---
 drivers/iio/adc/Kconfig       |  10 ++
 drivers/iio/adc/Makefile      |   1 +
 drivers/iio/adc/pcf8591-adc.c | 357 ++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 368 insertions(+)

diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
index a802d8ee4dd9..3ac74385ac74 100644
--- a/drivers/iio/adc/Kconfig
+++ b/drivers/iio/adc/Kconfig
@@ -1391,6 +1391,16 @@ config PALMAS_GPADC
 	  is used in smartphones and tablets and supports a 16 channel
 	  general purpose ADC.
 
+config PCF8591_ADC
+	tristate "NXP PCF8591 8-bit ADC/DAC driver"
+	depends on I2C
+	help
+	  Say yes here to build support for the NXP (formerly Philips)
+	  PCF8591 4-channel 8-bit ADC and 1-channel 8-bit DAC over I2C.
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called pcf8591-adc.
+
 config QCOM_VADC_COMMON
 	tristate
 
diff --git a/drivers/iio/adc/Makefile b/drivers/iio/adc/Makefile
index 9e82c21dbd37..99fa4521ffb4 100644
--- a/drivers/iio/adc/Makefile
+++ b/drivers/iio/adc/Makefile
@@ -120,6 +120,7 @@ obj-$(CONFIG_NXP_SAR_ADC) += nxp-sar-adc.o
 obj-$(CONFIG_PAC1921) += pac1921.o
 obj-$(CONFIG_PAC1934) += pac1934.o
 obj-$(CONFIG_PALMAS_GPADC) += palmas_gpadc.o
+obj-$(CONFIG_PCF8591_ADC) += pcf8591-adc.o
 obj-$(CONFIG_QCOM_PM8XXX_XOADC) += qcom-pm8xxx-xoadc.o
 obj-$(CONFIG_QCOM_SPMI_ADC5) += qcom-spmi-adc5.o
 obj-$(CONFIG_QCOM_SPMI_ADC5_GEN3) += qcom-spmi-adc5-gen3.o
diff --git a/drivers/iio/adc/pcf8591-adc.c b/drivers/iio/adc/pcf8591-adc.c
new file mode 100644
index 000000000000..e7613652d0b3
--- /dev/null
+++ b/drivers/iio/adc/pcf8591-adc.c
@@ -0,0 +1,357 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * NXP PCF8591 8-bit A/D and D/A converter IIO driver
+ *
+ * Based on drivers/hwmon/pcf8591.c:
+ * Copyright (C) 2001-2004 Aurelien Jarno <aurelien@aurel32.net>
+ *
+ * Datasheet: https://www.nxp.com/docs/en/data-sheet/PCF8591.pdf
+ */
+
+#include <linux/array_size.h>
+#include <linux/bitfield.h>
+#include <linux/bitops.h>
+#include <linux/bits.h>
+#include <linux/cleanup.h>
+#include <linux/dev_printk.h>
+#include <linux/err.h>
+#include <linux/i2c.h>
+#include <linux/kstrtox.h>
+#include <linux/mod_devicetable.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/regulator/consumer.h>
+#include <linux/sysfs.h>
+#include <linux/units.h>
+
+#include <linux/iio/iio.h>
+
+#define PCF8591_ADC_RESOLUTION		8
+
+/*
+ * The PCF8591 control byte:
+ *      7    6    5    4    3    2    1    0
+ *   |  0 |AOEF|   AIP   |  0 |AINC|  AICH   |
+ */
+#define PCF8591_CONTROL_AOEF		BIT(6)
+#define PCF8591_CONTROL_AIP_MASK	GENMASK(5, 4)
+#define PCF8591_CONTROL_AICH_MASK	GENMASK(1, 0)
+#define PCF8591_CONTROL_MUX_MASK	(PCF8591_CONTROL_AIP_MASK | \
+					 PCF8591_CONTROL_AICH_MASK)
+
+/* Analog input programming modes */
+#define PCF8591_AIP_4_SINGLE		0
+#define PCF8591_AIP_3_DIFF		1
+#define PCF8591_AIP_MIXED		2
+#define PCF8591_AIP_2_DIFF		3
+
+/* Combined AIP and AICH fields selecting one input configuration */
+#define PCF8591_MUX(_aip, _aich) \
+	(FIELD_PREP_CONST(PCF8591_CONTROL_AIP_MASK, _aip) | (_aich))
+
+struct pcf8591_state {
+	struct i2c_client *client;
+	struct mutex lock;	/* protects control/aout and I2C transfers */
+	int vref_mv;
+	u8 control;
+	u8 aout;
+};
+
+static int pcf8591_read_adc(struct pcf8591_state *st,
+			    const struct iio_chan_spec *chan, int *val)
+{
+	u8 control;
+	int ret;
+
+	guard(mutex)(&st->lock);
+
+	control = (st->control & ~PCF8591_CONTROL_MUX_MASK) | chan->address;
+	if (control != st->control) {
+		ret = i2c_smbus_write_byte(st->client, control);
+		if (ret)
+			return ret;
+		st->control = control;
+	}
+
+	/*
+	 * The first byte read is the result of the previous conversion
+	 * cycle; the second one belongs to the channel selected above.
+	 */
+	ret = i2c_smbus_read_byte(st->client);
+	if (ret < 0)
+		return ret;
+	ret = i2c_smbus_read_byte(st->client);
+	if (ret < 0)
+		return ret;
+
+	if (chan->differential)
+		*val = sign_extend32(ret, PCF8591_ADC_RESOLUTION - 1);
+	else
+		*val = ret;
+
+	return 0;
+}
+
+static int pcf8591_read_raw(struct iio_dev *indio_dev,
+			    const struct iio_chan_spec *chan, int *val,
+			    int *val2, long mask)
+{
+	struct pcf8591_state *st = iio_priv(indio_dev);
+	int ret;
+
+	switch (mask) {
+	case IIO_CHAN_INFO_RAW:
+		if (chan->output) {
+			guard(mutex)(&st->lock);
+			*val = st->aout;
+			return IIO_VAL_INT;
+		}
+
+		ret = pcf8591_read_adc(st, chan, val);
+		if (ret)
+			return ret;
+
+		return IIO_VAL_INT;
+
+	case IIO_CHAN_INFO_SCALE:
+		*val = st->vref_mv;
+		*val2 = PCF8591_ADC_RESOLUTION;
+		return IIO_VAL_FRACTIONAL_LOG2;
+
+	default:
+		return -EINVAL;
+	}
+}
+
+static int pcf8591_write_raw(struct iio_dev *indio_dev,
+			     const struct iio_chan_spec *chan, int val,
+			     int val2, long mask)
+{
+	struct pcf8591_state *st = iio_priv(indio_dev);
+	int ret;
+
+	if (mask != IIO_CHAN_INFO_RAW || !chan->output)
+		return -EINVAL;
+
+	if (val < 0 || val > U8_MAX || val2 != 0)
+		return -EINVAL;
+
+	guard(mutex)(&st->lock);
+
+	ret = i2c_smbus_write_byte_data(st->client, st->control, val);
+	if (ret)
+		return ret;
+
+	st->aout = val;
+	return 0;
+}
+
+static ssize_t pcf8591_dac_powerdown_show(struct iio_dev *indio_dev,
+					  uintptr_t private,
+					  const struct iio_chan_spec *chan,
+					  char *buf)
+{
+	struct pcf8591_state *st = iio_priv(indio_dev);
+	bool powerdown;
+
+	scoped_guard(mutex, &st->lock)
+		powerdown = !(st->control & PCF8591_CONTROL_AOEF);
+
+	return sysfs_emit(buf, "%d\n", powerdown);
+}
+
+static ssize_t pcf8591_dac_powerdown_store(struct iio_dev *indio_dev,
+					   uintptr_t private,
+					   const struct iio_chan_spec *chan,
+					   const char *buf, size_t len)
+{
+	struct pcf8591_state *st = iio_priv(indio_dev);
+	bool powerdown;
+	u8 control;
+	int ret;
+
+	ret = kstrtobool(buf, &powerdown);
+	if (ret)
+		return ret;
+
+	guard(mutex)(&st->lock);
+
+	if (powerdown)
+		control = st->control & ~PCF8591_CONTROL_AOEF;
+	else
+		control = st->control | PCF8591_CONTROL_AOEF;
+
+	ret = i2c_smbus_write_byte_data(st->client, control, st->aout);
+	if (ret)
+		return ret;
+
+	st->control = control;
+	return len;
+}
+
+static const struct iio_chan_spec_ext_info pcf8591_dac_ext_info[] = {
+	{
+		.name = "powerdown",
+		.read = pcf8591_dac_powerdown_show,
+		.write = pcf8591_dac_powerdown_store,
+		.shared = IIO_SEPARATE,
+	},
+	{ }
+};
+
+#define PCF8591_CHAN_SE(_chan, _mux, _shared) {			\
+	.type = IIO_VOLTAGE,						\
+	.indexed = 1,							\
+	.channel = (_chan),						\
+	.address = (_mux),						\
+	.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),			\
+	.info_mask_shared_by_type = (_shared),				\
+	.datasheet_name = "AIN" #_chan,					\
+}
+
+#define PCF8591_CHAN_DIFF(_chan, _chan2, _mux, _shared) {		\
+	.type = IIO_VOLTAGE,						\
+	.differential = 1,						\
+	.indexed = 1,							\
+	.channel = (_chan),						\
+	.channel2 = (_chan2),						\
+	.address = (_mux),						\
+	.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),			\
+	.info_mask_shared_by_type = (_shared),				\
+	.datasheet_name = "AIN" #_chan "-AIN" #_chan2,			\
+}
+
+#define PCF8591_CHAN_DAC(_shared) {					\
+	.type = IIO_VOLTAGE,						\
+	.indexed = 1,							\
+	.output = 1,							\
+	.channel = 0,							\
+	.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),			\
+	.info_mask_shared_by_type = (_shared),				\
+	.ext_info = pcf8591_dac_ext_info,				\
+	.datasheet_name = "AOUT",					\
+}
+
+static const struct iio_chan_spec pcf8591_channels[] = {
+	PCF8591_CHAN_SE(0, PCF8591_MUX(PCF8591_AIP_4_SINGLE, 0), 0),
+	PCF8591_CHAN_SE(1, PCF8591_MUX(PCF8591_AIP_4_SINGLE, 1), 0),
+	PCF8591_CHAN_SE(2, PCF8591_MUX(PCF8591_AIP_4_SINGLE, 2), 0),
+	PCF8591_CHAN_SE(3, PCF8591_MUX(PCF8591_AIP_4_SINGLE, 3), 0),
+	PCF8591_CHAN_DIFF(0, 1, PCF8591_MUX(PCF8591_AIP_2_DIFF, 0), 0),
+	PCF8591_CHAN_DIFF(0, 3, PCF8591_MUX(PCF8591_AIP_3_DIFF, 0), 0),
+	PCF8591_CHAN_DIFF(1, 3, PCF8591_MUX(PCF8591_AIP_3_DIFF, 1), 0),
+	PCF8591_CHAN_DIFF(2, 3, PCF8591_MUX(PCF8591_AIP_3_DIFF, 2), 0),
+	PCF8591_CHAN_DAC(0),
+};
+
+static const struct iio_chan_spec pcf8591_channels_with_scale[] = {
+	PCF8591_CHAN_SE(0, PCF8591_MUX(PCF8591_AIP_4_SINGLE, 0),
+			BIT(IIO_CHAN_INFO_SCALE)),
+	PCF8591_CHAN_SE(1, PCF8591_MUX(PCF8591_AIP_4_SINGLE, 1),
+			BIT(IIO_CHAN_INFO_SCALE)),
+	PCF8591_CHAN_SE(2, PCF8591_MUX(PCF8591_AIP_4_SINGLE, 2),
+			BIT(IIO_CHAN_INFO_SCALE)),
+	PCF8591_CHAN_SE(3, PCF8591_MUX(PCF8591_AIP_4_SINGLE, 3),
+			BIT(IIO_CHAN_INFO_SCALE)),
+	PCF8591_CHAN_DIFF(0, 1, PCF8591_MUX(PCF8591_AIP_2_DIFF, 0),
+			  BIT(IIO_CHAN_INFO_SCALE)),
+	PCF8591_CHAN_DIFF(0, 3, PCF8591_MUX(PCF8591_AIP_3_DIFF, 0),
+			  BIT(IIO_CHAN_INFO_SCALE)),
+	PCF8591_CHAN_DIFF(1, 3, PCF8591_MUX(PCF8591_AIP_3_DIFF, 1),
+			  BIT(IIO_CHAN_INFO_SCALE)),
+	PCF8591_CHAN_DIFF(2, 3, PCF8591_MUX(PCF8591_AIP_3_DIFF, 2),
+			  BIT(IIO_CHAN_INFO_SCALE)),
+	PCF8591_CHAN_DAC(BIT(IIO_CHAN_INFO_SCALE)),
+};
+
+static const struct iio_info pcf8591_info = {
+	.read_raw = pcf8591_read_raw,
+	.write_raw = pcf8591_write_raw,
+};
+
+static int pcf8591_probe(struct i2c_client *client)
+{
+	struct device *dev = &client->dev;
+	struct iio_dev *indio_dev;
+	struct pcf8591_state *st;
+	int ret;
+
+	if (!i2c_check_functionality(client->adapter,
+				     I2C_FUNC_SMBUS_BYTE |
+				     I2C_FUNC_SMBUS_BYTE_DATA))
+		return -EOPNOTSUPP;
+
+	indio_dev = devm_iio_device_alloc(dev, sizeof(*st));
+	if (!indio_dev)
+		return -ENOMEM;
+
+	st = iio_priv(indio_dev);
+	st->client = client;
+
+	ret = devm_mutex_init(dev, &st->lock);
+	if (ret)
+		return ret;
+
+	ret = devm_regulator_get_enable_optional(dev, "vdd");
+	if (ret < 0 && ret != -ENODEV)
+		return dev_err_probe(dev, ret, "failed to enable vdd supply\n");
+
+	ret = devm_regulator_get_enable_read_voltage(dev, "vref");
+	if (ret < 0 && ret != -ENODEV)
+		return dev_err_probe(dev, ret, "failed to get vref voltage\n");
+
+	if (ret >= 0) {
+		st->vref_mv = ret / (MICRO / MILLI);
+		if (!st->vref_mv)
+			return dev_err_probe(dev, -EINVAL, "invalid vref voltage\n");
+		indio_dev->channels = pcf8591_channels_with_scale;
+		indio_dev->num_channels = ARRAY_SIZE(pcf8591_channels_with_scale);
+	} else {
+		indio_dev->channels = pcf8591_channels;
+		indio_dev->num_channels = ARRAY_SIZE(pcf8591_channels);
+	}
+
+	indio_dev->name = "pcf8591";
+	indio_dev->modes = INDIO_DIRECT_MODE;
+	indio_dev->info = &pcf8591_info;
+
+	/*
+	 * Enable the analog output with an initial value of 0 and select
+	 * single-ended channel 0.
+	 */
+	st->control = PCF8591_CONTROL_AOEF | PCF8591_MUX(PCF8591_AIP_4_SINGLE, 0);
+	st->aout = 0;
+
+	ret = i2c_smbus_write_byte_data(client, st->control, st->aout);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to initialize chip\n");
+
+	return devm_iio_device_register(dev, indio_dev);
+}
+
+static const struct of_device_id pcf8591_of_match[] = {
+	{ .compatible = "nxp,pcf8591" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, pcf8591_of_match);
+
+static const struct i2c_device_id pcf8591_id[] = {
+	{ .name = "pcf8591" },
+	{ }
+};
+MODULE_DEVICE_TABLE(i2c, pcf8591_id);
+
+static struct i2c_driver pcf8591_driver = {
+	.driver = {
+		.name = "pcf8591-adc",
+		.of_match_table = pcf8591_of_match,
+	},
+	.probe = pcf8591_probe,
+	.id_table = pcf8591_id,
+};
+module_i2c_driver(pcf8591_driver);
+
+MODULE_AUTHOR("Aurelien Jarno <aurelien@aurel32.net>");
+MODULE_AUTHOR("Miao Tianzhong <3514767322@qq.com>");
+MODULE_DESCRIPTION("NXP PCF8591 8-bit ADC/DAC IIO driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


