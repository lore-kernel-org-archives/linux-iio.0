Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002475;
	b=zkPdR8r3LMqKyRp0AQEgUFaFZFoBCdQaI5PnwH1fb43Rc2tvkRMF3QyXWc5bLvSqJ9j5
	 ixihRJqqUxC1TU/SrVzolOb2+/H7CXUSmM6iif08Eb+sYh7UlhXTkC9OK06OEYZfZ3kPK
	 LrPhGtwCMFzqu8xfsmTC61UTicPuge0BRGDk1bwPrt0KMY1MWbLBib2tqftCOtsGYBjJP
	 rfvPCEdimrhuwG/PLhhMad31Nb4xjMOV10RsSLbzhNY29l1k3bkbdbCXLcVD5Z/YDQZHh
	 qmdmTgjOpVYQE3Wp4x1YEqrPUMVqI2w+fYtuXnN8nzpdARhi6mhTHdVjL9/d4M2oZDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002475;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bpVG5rHOVA0rsogBNhjsczDNAuceBL+aofwD75AUTEA=;
	b=UkIYrf8hVm8HqSjRpZtVoUZHu+m64DH9niYU2KTHLoubwmWaAnYVAZ9b7UzEsXrjxYi0
	 5hw/EYO7JlGNvbIRQopkbsAUgwEPlmER1jiE2booPqc05IWzqmIZdVG7ynR+m68H+gyYo
	 RVduF1mwZEe/35/m+6/wOcTC3TwHMVYROaQMi13dDE5Jgl2RYru7jdXVK+kIM82IQybhQ
	 7vvScS3X9/UL0mETe0vJ3DZxY5zEFE3YC1dD6sZ+ExQSi+GVkfdStHttKLsXOaLg6EK71
	 4vYsEydPbw8kwVezRcqhcU+blbJ4WDB2J8pGcoJqiQKYYLG60xtsyuvJwvcEtHSXHQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VgeXAu2S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A072E606A334;
	Fri, 11 Dec 2026 15:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VgeXAu2S
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797002475;
	b=a1DDaOUI5oPQU8iZ3P0Hb0dkk81ciqaLC8SRmnE2W5dbvgmiuWpFuc+IZOGZ+hUfbJ9f
	 vpJmhHJUZxi86P2EDNnVkb2IDSaXAjq0kjyANHEoH2skaGGOarzieiaXYpA9+uMtZYJAl
	 EU/p86NC2B5vCCz3shpAZUKvEo3tqIMuww0VFeJ/BRfoYwcdMl1E+1Q6V2DDShCPP4FZ8
	 7XrYVbwHCQ8zV+hekQUFFov6eMvkl6186q8triyTWl+lDLvujVnYWNgxwNIvBvXnc0IiD
	 Q9xh3rmSJyye+pTygw6cEG8rz8K9qMFEyuEbftPKRVMLTmdZzVoWUdSF71qSmsHSr5g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797002475;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bpVG5rHOVA0rsogBNhjsczDNAuceBL+aofwD75AUTEA=;
	b=1Fy1jX2lxkp1PI8+IIoSfFGmdj6U6OXdLTWrT+xnfjK9QBOp18IAfVgfqnwDcQiG5/xJ
	 7iKjVwhWGlKqTT5AI4xV1wg1cki8AKDKeMi3u0nRdoHfNNsot1fnUQJzA9FngKruNpNiX
	 HwJbLQWz3gcq7FMriLAWYcVEnRKiMdzOmShIdY8MShECZjAc1oJGwDuyC8BwbrGwQ1IVc
	 w+/Tk0SrDAEITU8gCCnmTYTW6jjRxrLflbv+kG98+vzleS4nNKrBQHemUtpXdWpXF7M6s
	 gX8K1sb/3MQ/D5UyT6xfSPBa1UFUfciqEybL7GK80KP7W+1elJ8rHcJPILuIzQBgZ9Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 322681F01565;
	Fri, 11 Dec 2026 15:21:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797002475;
	bh=bpVG5rHOVA0rsogBNhjsczDNAuceBL+aofwD75AUTEA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VgeXAu2SpykUAUIhw1Jea4E7DOhX9DB+esjAI9jGM5C2rJUPtg1XgZ1ZU6eSh9CvB
	 4ihmItWyihR3Ds5jRa/cNBuToM3UcQx9QJl6R8kuWVypR7rzn682Wmj2x5Ps0NXgpL
	 zrRSzf0I9fwz0lxgY+7kLRu96FHcyk02WccMVHr5UW1fKMrpWSddDPSfmwxmSTJBTm
	 mmWkS6plAUnkK5/SeCGg0eknGZzWp9ABzqmxnODU9nkSeQoEOnjaUbZaXxR8LFWT6T
	 82s0tQNG6eBzYLZH1QenBnHwwqA/04qNIZ/T3jXmI3Sx0plkWU5MIGZN+3RUtLnkMn
	 kOM831O3WjQ5w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B365C4D864;
	Fri, 11 Dec 2026 15:21:13 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Fri, 11 Dec 2026 23:21:57 +0800
Subject: [PATCH v2 2/3] iio: adc: add NXP PCF8591 driver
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
Message-Id: <20261211-iio-pcf8591-v1-v2-2-803462724b7a@qq.com>
References: <20261211-iio-pcf8591-v1-v2-0-803462724b7a@qq.com>
In-Reply-To: <20261211-iio-pcf8591-v1-v2-0-803462724b7a@qq.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 Guenter Roeck <linux@roeck-us.net>, Aurelien Jarno <aurelien@aurel32.net>, 
 Maxwell Doose <maxwell@maxwelld.cc>, Joshua Crofts <crofts@kernel.org>, 
 Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797002519; l=12776;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=GMAMYC/q4F9k4IsO7Q5nkO7fC6iYSpGbrkun+ngAlKw=;
 b=ZqIuLSql+FL5yb2RKQ4kzNJVv1pd3XOjqH6wvDqVEoZxl2YldOi6WQM21YCOIPu8+OWxE1rR4
 VJVxuihL6spA/LJ63C4TxlZcYa5tbvupPMX7Xeor4O6W9T0585EYZbG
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

The driver is based on the old hwmon driver, which is referenced in the
file header together with its copyright.

The driver exposes all input configurations as channels: the four
single-ended inputs and the differential pairs AIN0-AIN1, AIN0-AIN3,
AIN1-AIN3 and AIN2-AIN3. The analog output is exposed as an output
voltage channel; its powerdown state is available as an attribute.

The reference voltage is taken from vref-supply; if it is not available
(for example when the device is instantiated from sysfs), only raw
values are exposed. The optional vdd-supply is enabled when present.

The module is named pcf8591-adc so that it does not conflict with the
existing hwmon module, which is marked as deprecated in a following
patch.

Signed-off-by: Miao Tianzhong <3514767322@qq.com>
---
 drivers/iio/adc/Kconfig       |  10 ++
 drivers/iio/adc/Makefile      |   1 +
 drivers/iio/adc/pcf8591-adc.c | 358 ++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 369 insertions(+)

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
index 000000000000..2317e7fea985
--- /dev/null
+++ b/drivers/iio/adc/pcf8591-adc.c
@@ -0,0 +1,358 @@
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
+#include <linux/cleanup.h>
+#include <linux/dev_printk.h>
+#include <linux/err.h>
+#include <linux/i2c.h>
+#include <linux/kstrtox.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/regulator/consumer.h>
+#include <linux/sysfs.h>
+#include <linux/types.h>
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
+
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
+	case IIO_CHAN_INFO_RAW: {
+		if (chan->output) {
+			guard(mutex)(&st->lock);
+
+			*val = st->aout;
+			return IIO_VAL_INT;
+		}
+
+		ret = pcf8591_read_adc(st, chan, val);
+		if (ret)
+			return ret;
+
+		return IIO_VAL_INT;
+	}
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
+		return -ERANGE;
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
+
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
+MODULE_AUTHOR("Miao Tianzhong <3514767322@qq.com>");
+MODULE_DESCRIPTION("NXP PCF8591 8-bit ADC/DAC IIO driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


