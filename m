Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960732;
	b=BBvXW5x73nFOy9Sl1cWYiy1+ZIjZ/DcjOOzocBXJDgXQa5JJU4QhDMy9JzC1G8dSo+l0
	 PQkUybXQrvRa8+FclKvUMQPg+Y+m2TRIA9quUcjSlooRMcjH7Q2Lj7F4/poDLTAg+70+i
	 A3JXa0k5WzEcLUGmzKLnoS4PNMvWHsz8eS/+49j1J1vB9cCQVJwCb29QZOynPnMychyZm
	 ZSlVMbNLsxrcZWOnNuASlZ1lVhoUk4j+/CJ+xB73UlBU9lQXbVT/vY/r+qWRhwSd/2R5h
	 zOr+nLK5FyKnNaWMPSIM2Jo7B1chMSHK11vduwukjHkG6RiAOZ+kGND0y3X9tY1GF0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960732;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=3SQk10tzWYgnPJQnajOoDeYCPf8viVDo3/wFSJ7fWQU=;
	b=IzFFYoiWQt5N8RHMoSkDArGZ2ZsBSecw6W3aSOsHJdmishFy2+nVrFR36PgnYzEPCHK6
	 1b+7kkcTUK81/I+Xr5SRxEU9MFG2X1Pr2AWUn50AKrAUwYozmrV4LZonpf+CRlX0lJ0Re
	 u7yb3gLAcd9w4siPGAeurOjcGeEr4w+fi/dumPlOvyDzNxFjAA+nHlHbNdezYjL2pbcaD
	 HBo2c3ObRDbQxMkv7BdPBnGrxHoF6gZEdPoZX17BIAvMbcmW8Dd3Q4WTVG6vp7OBV38rl
	 FnZY6dhdYj/VHtSbiaKUSUnH+ePx9/vRP2NgmhyI2GPqK4vu9/Ync5e0zXRNJXTvUZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=CYLSGXP0;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D02606A31A
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 03:45:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5D02606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=CYLSGXP0
Received: from eig-obgw-5007b.ext.cloudfilter.net ([10.0.29.167])
	by cmsmtp with ESMTPS
	id bljPxTMQU4vCDbrZVxeLRN; Fri, 11 Dec 2026 03:45:25 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id brZUxKUKD4QrnbrZVxCg9E; Fri, 11 Dec 2026 03:45:25 +0000
X-Authority-Analysis: v=2.4 cv=PJAP+eqC c=1 sm=1 tr=0 ts=6b1b71d5
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=8AirrxEcAAAA:8
 a=_jlGtV7tAAAA:8 a=dZbOZ2KzAAAA:8 a=hXZgYZo4AAAA:8 a=KP36hLkKHSpPjP2yMh0A:9
 a=CjuIK1q_8ugA:10 a=ST-jHhOKWsTCqRlWije3:22 a=nlm17XC03S6CtCLSeiRr:22
 a=37BJPeUnzxYkbV1yBC-1:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=3SQk10tzWYgnPJQnajOoDeYCPf8viVDo3/wFSJ7fWQU=; b=CYLSGXP0fctG8DtFUAZq39KptE
	o40rCIYEdANFTxJGSf3BtmRTeeQg63PxQlIOSVSHDczbU+7Y4rOy5/THJoMXDun5y570hTiU+hooF
	8OdXxOZbLGHxniKhjQ7lEkofK9CYxMJyX/c7+YVDpwgoH9Y57Vq6iWe+I/TRNs1+hArN0cjywnfDj
	SfLjzW9cOnuIbMkD/P6KUsVzgqlRLkS1R8IjDTO3e0hHiThee+kjRz/4LegsA+axdklBLp6Pza7lI
	SbmuYLcFG6CwCVwYdcpvIvMlUoFjsxmj7np0DMNJy/A5SsfBHnVY966VouA7ejQwvSPK5MYZIAPcu
	fKBW95vQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:58230 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xbrZU-00000000Mfi-0vdj;
	Fri, 11 Dec 2026 09:15:24 +0530
Date: Thu, 10 Dec 2026 19:45:23 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Maxwell Doose <maxwell@maxwelld.cc>
Cc: Miao Tianzhong <3514767322@qq.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Aurelien Jarno <aurelien@aurel32.net>, linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH 1/2] hwmon: (pcf8591) convert to
 hwmon_device_register_with_info()
Message-ID: <0e1281f9-4c58-40d3-99af-37bd49d0cf27@roeck-us.net>
References: <20261210-hwmon-pcf8591-v1-v1-0-c68a0f3b769b@qq.com>
 <20261210-hwmon-pcf8591-v1-v1-1-c68a0f3b769b@qq.com>
 <947c659e-f88a-49ba-8d65-cfab70f16378@roeck-us.net>
 <DNHJR9WACMLN.3M4CPHTUNQF8L@maxwelld.cc>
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
In-Reply-To: <DNHJR9WACMLN.3M4CPHTUNQF8L@maxwelld.cc>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xbrZU-00000000Mfi-0vdj
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:58230
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 4
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfDKQthIN5Ix/Dpw26QJzronegofo/2tHpra5iIIizjr7OX/y5lkLCLEmBH61IL6mWVMYki95z2Y0oQnDWo2/bkN6tWVtsrXNV8PxmjsL/j6voC1s3vnw
 WLG9GMNbreXqk+D+5clZaDqRF8J9YVgJFSaSIyZ+HzKcPCwGLfQ/o5gRpZEIBvvYjnwTj5GCgzSpfSfMdibkjTfpZcU4gwg26yX71CMnp4b39NDuZNBIhS2r

On Thu, Dec 10, 2026 at 08:27:31PM -0600, Maxwell Doose wrote:
> Hi Guenter,
> 
> On Thu Dec 10, 2026 at 11:04 AM CST
> Guenter Roeck <linux@roeck-us.net> wrote:
> 
> > Hi,
> >
> > On Thu, Dec 10, 2026 at 08:24:21PM +0800, Miao Tianzhong wrote:
> >> From: Miao Tianzhong <3514767322@qq.com>
> >> 
> >> The pcf8591 driver registers its hwmon device with
> >> hwmon_device_register() and creates the in*_input attributes by hand on
> >> the i2c client device, so the attributes are not available in the
> >> standard /sys/class/hwmon directory.
> >> 
> >> Convert the driver to devm_hwmon_device_register_with_info(). The ADC
> >> channels are described with HWMON_CHANNEL_INFO() and their attributes
> >> are created by the hwmon core. is_visible() is used to keep the number
> >> of exposed channels in sync with the input_mode module parameter. The
> >> custom out0_enable and out0_output attributes are kept as an extra
> >> attribute group on the hwmon device.
> >> 
> >> While converting, check the return value of the initial control byte
> >> write and of the SMBus helpers. A chip which does not answer now makes
> >> probe fail instead of registering an unusable device.
> >
> > Do you have a hardware monitoring use case for this chip ? It is a pure
> > A/D converter which should really reside in iio. The only reason for it
> > to exist as hwmon driver is that the IIO subsystem did not exist when the
> > driver was written.
> >
> > I would very much prefer a rewrite as IIO driver if that is possible,
> > and declare the hwmon driver as deprecated / to be removed.
> >
> > Thanks,
> > Guenter
> >
> 
> I would be up for rewriting this for IIO. Anything to note about this
> specific driver that might make this complicated?
> 

I don't think so, except you'd want to have the hardware for testing.
This is an old ADC, nothing complicated about it.
Jonathan would probably be able to provide better guidance, though.

Actually, just for fun, I asked Gemini (using neon-high) to convert
the driver to an iio driver. A few minutes later I had the code below.
Feel free to use it (or not) as starting point.

Thanks,
Guenter

---
Subject: [PATCH] pcf8591 IIO driver prototype

---
 drivers/iio/adc/Kconfig       |  10 +
 drivers/iio/adc/Makefile      |   1 +
 drivers/iio/adc/pcf8591-adc.c | 375 ++++++++++++++++++++++++++++++++++
 3 files changed, 386 insertions(+)
 create mode 100644 drivers/iio/adc/pcf8591-adc.c

diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
index a802d8ee4dd9c..3ac74385ac747 100644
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
index 9e82c21dbd374..99fa4521ffb48 100644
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
index 0000000000000..a160abd2a25a2
--- /dev/null
+++ b/drivers/iio/adc/pcf8591-adc.c
@@ -0,0 +1,375 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * NXP (Philips) PCF8591 8-bit A/D and D/A converter IIO driver
+ *
+ * Based on drivers/hwmon/pcf8591.c:
+ * Copyright (C) 2001-2004 Aurelien Jarno <aurelien@aurel32.net>
+ *
+ * Datasheet:
+ * https://www.nxp.com/docs/en/data-sheet/PCF8591.pdf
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
+#include <linux/limits.h>
+#include <linux/mod_devicetable.h>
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
+#define PCF8591_CONTROL_AINC		BIT(2)
+#define PCF8591_CONTROL_AICH_MASK	GENMASK(1, 0)
+#define PCF8591_CONTROL_MUX_MASK	(PCF8591_CONTROL_AIP_MASK | \
+					 PCF8591_CONTROL_AICH_MASK)
+
+/* Analog Input Programming modes */
+#define PCF8591_AIP_4_SINGLE		0
+#define PCF8591_AIP_3_DIFF		1
+#define PCF8591_AIP_MIXED		2
+#define PCF8591_AIP_2_DIFF		3
+
+/* Combined AIP and AICH fields for each supported input channel */
+#define PCF8591_MUX_AIN0 \
+	(FIELD_PREP_CONST(PCF8591_CONTROL_AIP_MASK, PCF8591_AIP_4_SINGLE) | 0)
+#define PCF8591_MUX_AIN1 \
+	(FIELD_PREP_CONST(PCF8591_CONTROL_AIP_MASK, PCF8591_AIP_4_SINGLE) | 1)
+#define PCF8591_MUX_AIN2 \
+	(FIELD_PREP_CONST(PCF8591_CONTROL_AIP_MASK, PCF8591_AIP_4_SINGLE) | 2)
+#define PCF8591_MUX_AIN3 \
+	(FIELD_PREP_CONST(PCF8591_CONTROL_AIP_MASK, PCF8591_AIP_4_SINGLE) | 3)
+#define PCF8591_MUX_AIN0_AIN1 \
+	(FIELD_PREP_CONST(PCF8591_CONTROL_AIP_MASK, PCF8591_AIP_2_DIFF) | 0)
+#define PCF8591_MUX_AIN0_AIN3 \
+	(FIELD_PREP_CONST(PCF8591_CONTROL_AIP_MASK, PCF8591_AIP_3_DIFF) | 0)
+#define PCF8591_MUX_AIN1_AIN3 \
+	(FIELD_PREP_CONST(PCF8591_CONTROL_AIP_MASK, PCF8591_AIP_3_DIFF) | 1)
+#define PCF8591_MUX_AIN2_AIN3 \
+	(FIELD_PREP_CONST(PCF8591_CONTROL_AIP_MASK, PCF8591_AIP_3_DIFF) | 2)
+
+struct pcf8591_state {
+	struct i2c_client *client;
+	struct mutex lock; /* Protects control/aout state and I2C transfers */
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
+	 * The first byte read returns the result of the previous conversion
+	 * cycle and triggers a new conversion on the selected channel.
+	 */
+	ret = i2c_smbus_read_byte(st->client);
+	if (ret < 0)
+		return ret;
+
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
+			    const struct iio_chan_spec *chan,
+			    int *val, int *val2, long mask)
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
+			     const struct iio_chan_spec *chan,
+			     int val, int val2, long mask)
+{
+	struct pcf8591_state *st = iio_priv(indio_dev);
+	int ret;
+
+	switch (mask) {
+	case IIO_CHAN_INFO_RAW:
+		if (!chan->output)
+			return -EINVAL;
+
+		if (val < 0 || val > U8_MAX || val2 != 0)
+			return -EINVAL;
+
+		guard(mutex)(&st->lock);
+
+		ret = i2c_smbus_write_byte_data(st->client, st->control, val);
+		if (ret)
+			return ret;
+
+		st->aout = val;
+		return 0;
+
+	default:
+		return -EINVAL;
+	}
+}
+
+static ssize_t pcf8591_read_dac_powerdown(struct iio_dev *indio_dev,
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
+static ssize_t pcf8591_write_dac_powerdown(struct iio_dev *indio_dev,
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
+		.read = pcf8591_read_dac_powerdown,
+		.write = pcf8591_write_dac_powerdown,
+		.shared = IIO_SEPARATE,
+	},
+	{ }
+};
+
+#define PCF8591_CHAN_SE(_chan, _addr, _shared) {			\
+	.type = IIO_VOLTAGE,						\
+	.indexed = 1,							\
+	.channel = (_chan),						\
+	.address = (_addr),						\
+	.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),			\
+	.info_mask_shared_by_type = (_shared),				\
+	.datasheet_name = "AIN" #_chan,					\
+}
+
+#define PCF8591_CHAN_DIFF(_chan, _chan2, _addr, _shared) {		\
+	.type = IIO_VOLTAGE,						\
+	.differential = 1,						\
+	.indexed = 1,							\
+	.channel = (_chan),						\
+	.channel2 = (_chan2),						\
+	.address = (_addr),						\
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
+	PCF8591_CHAN_SE(0, PCF8591_MUX_AIN0, 0),
+	PCF8591_CHAN_SE(1, PCF8591_MUX_AIN1, 0),
+	PCF8591_CHAN_SE(2, PCF8591_MUX_AIN2, 0),
+	PCF8591_CHAN_SE(3, PCF8591_MUX_AIN3, 0),
+	PCF8591_CHAN_DIFF(0, 1, PCF8591_MUX_AIN0_AIN1, 0),
+	PCF8591_CHAN_DIFF(0, 3, PCF8591_MUX_AIN0_AIN3, 0),
+	PCF8591_CHAN_DIFF(1, 3, PCF8591_MUX_AIN1_AIN3, 0),
+	PCF8591_CHAN_DIFF(2, 3, PCF8591_MUX_AIN2_AIN3, 0),
+	PCF8591_CHAN_DAC(0),
+};
+
+static const struct iio_chan_spec pcf8591_channels_with_scale[] = {
+	PCF8591_CHAN_SE(0, PCF8591_MUX_AIN0, BIT(IIO_CHAN_INFO_SCALE)),
+	PCF8591_CHAN_SE(1, PCF8591_MUX_AIN1, BIT(IIO_CHAN_INFO_SCALE)),
+	PCF8591_CHAN_SE(2, PCF8591_MUX_AIN2, BIT(IIO_CHAN_INFO_SCALE)),
+	PCF8591_CHAN_SE(3, PCF8591_MUX_AIN3, BIT(IIO_CHAN_INFO_SCALE)),
+	PCF8591_CHAN_DIFF(0, 1, PCF8591_MUX_AIN0_AIN1, BIT(IIO_CHAN_INFO_SCALE)),
+	PCF8591_CHAN_DIFF(0, 3, PCF8591_MUX_AIN0_AIN3, BIT(IIO_CHAN_INFO_SCALE)),
+	PCF8591_CHAN_DIFF(1, 3, PCF8591_MUX_AIN1_AIN3, BIT(IIO_CHAN_INFO_SCALE)),
+	PCF8591_CHAN_DIFF(2, 3, PCF8591_MUX_AIN2_AIN3, BIT(IIO_CHAN_INFO_SCALE)),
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
+			return dev_err_probe(dev, -EINVAL,
+					     "invalid vref voltage\n");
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
+	st->control = PCF8591_CONTROL_AOEF | PCF8591_MUX_AIN0;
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
+MODULE_DESCRIPTION("NXP PCF8591 8-bit ADC/DAC IIO driver");
+MODULE_LICENSE("GPL");
-- 
2.56.0


