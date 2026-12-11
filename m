Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.154.119.183
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011992;
	b=xcya7Ima6RglQYAbjmYpuFVLgGFaMNJ9V29K+9bz3GuHgGCNtF1H5QoADEjoOcV+WAFF
	 NtF8Ml9Js9Yfnao3XQet7XpXFMHmeN4lMwhGQ8N/j59wGF/XeQPxsy/Z3MSquPC7iZ2o6
	 ySu3F+LsbJLkamqoMdykbznd7LT1NFs8h78uw7tHMCWoAsxG7fmiP74RDs135bDlMYjJo
	 +YTXPfF7uisg0QlyiPQvqmHK1oSJ+lsOKFdI9SsAMmtsQiGDpWtyyirX+6CyuQlP9MWoZ
	 3N/R1HruWNQ8hLg3CYlkiVt6vU2X06y8It7buwNPPnf+QqGaznmavU8FaPmk9uTd3BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011992;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:User-Agent;
	bh=nZBqxrp+fZhAmOUnGEEkE8NbPRCgK9V27xAIaTsP/3I=;
	b=02ww5duqRr0j14fNt5W0ZJxh/XHrpuPzSVOFPYN6OMlihj3a2rTYWWPusvJBH6/skHHs
	 k77OTpzC0xUa5YHTHH1NJfA6kmxJfbniTT/lZkgPrn76jDmG2Hv7v8gFg7IviNlc9llOE
	 PeOksPjbo7RDhT411XC55I10dNIoO/wgRw6Bv2cO+FU25xtFZ9wzJJRFfN9i0e4WFGUWN
	 dB81BmxkBBb6VnM6tcXN3arVC5wqko+z92jrINSEORYayDk9EmQxULIeiVDc9TuJ8SaCN
	 YeSfGvqePcIocBjAqv9jIjyb780YqiNvESw8hSuluj41t80EzrUuDY8BYHuiyP79r2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aurel32.net;
	spf=pass smtp.mailfrom=aurel32.net;
	dkim=pass header.d=aurel32.net header.i=@aurel32.net header.a=rsa-sha256 header.s=202004.hall header.b=Ngj8aRTG;
	arc=none smtp.remote-ip=195.154.119.183
Received: from hall.aurel32.net (hall.aurel32.net [195.154.119.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F9E6606A681;
	Fri, 11 Dec 2026 17:59:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F9E6606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aurel32.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aurel32.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aurel32.net header.i=@aurel32.net header.a=rsa-sha256 header.s=202004.hall header.b=Ngj8aRTG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=aurel32.net
	; s=202004.hall; h=In-Reply-To:Content-Type:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Content-Transfer-Encoding:From:Reply-To:
	Subject:Content-ID:Content-Description:X-Debbugs-Cc;
	bh=nZBqxrp+fZhAmOUnGEEkE8NbPRCgK9V27xAIaTsP/3I=; b=Ngj8aRTGj0XoGN4Ie0GC1wyBQB
	MKFrKEgaO3MqoVrfN4BLkugfzuco30C0/PsBzSISGC1crhI4rKfi1U98lVIHoD5Xt3nkhaf0FbuRA
	vAjV5aBDVckL7RLjRkhmMHVo2kdXPWzqK65bk8XgovZyUxpE2KhjcNntGjX9S00Ul5BdYAu9fcVpc
	VYOIk5xTW8fqmeQHppwLdPBlZVJIsd7+Fi5KG9IycH+lwhsreaKOxm+TVCpEqc4hq8zbCkZylwmmS
	UCci3YdR3oD4xA2u+DJY7kNRCiaoYXmKFmExSi9nlI555CPouAlhFfuLhs417OvbU22ooe1EbZab+
	t3ZvLfEg==;
Received: from authenticated user
	by hall.aurel32.net with esmtpsa  (TLS1.3)  tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <aurelien@aurel32.net>)
	id 1xc4uC-000000040pn-0iEA;
	Fri, 11 Dec 2026 18:59:40 +0100
Date: Fri, 11 Dec 2026 18:59:39 +0100
From: Aurelien Jarno <aurelien@aurel32.net>
To: Maxwell Doose <maxwell@maxwelld.cc>
Cc: Joshua Crofts <crofts@kernel.org>, 3514767322@qq.com,
	Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, Guenter Roeck <linux@roeck-us.net>
Subject: Re: [PATCH 2/2] iio: adc: add NXP PCF8591 driver
Message-ID: <axw6CzCO2yZ2tQWD@aurel32.net>
References: <20261211-iio-pcf8591-v1-v1-0-916dc73e6190@qq.com>
 <20261211-iio-pcf8591-v1-v1-2-916dc73e6190@qq.com>
 <bf3a5f90-cf3a-4808-a649-a0739b49356d@kernel.org>
 <DNHX28NG7AG9.221N6RRJAH8X6@maxwelld.cc>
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
In-Reply-To: <DNHX28NG7AG9.221N6RRJAH8X6@maxwelld.cc>
User-Agent: Mutt/2.4.1 (2026-07-04)

Hi,

On 2026-12-11 06:53, Maxwell Doose wrote:
> On Fri Dec 11, 2026 at 3:21 AM CST
> Joshua Crofts <crofts@kernel.org> wrote:
> 
> > On 11-Dec-26 6:54, Miao Tianzhong via B4 Relay wrote:
> >> From: Miao Tianzhong <3514767322@qq.com>
> >> 
> >> The PCF8591 is currently supported by the hwmon driver, although it is
> >> an A/D converter with a single D/A output. Add an IIO driver for it, so
> >> that the support can move to the IIO subsystem.
> >> 
> >> The driver exposes all input configurations as channels: the four
> >> single-ended inputs and the differential pairs AIN0-AIN1, AIN0-AIN3,
> >> AIN1-AIN3 and AIN2-AIN3. The analog output is exposed as an output
> >> voltage channel; its powerdown state is available as an attribute.
> >> 
> >> The reference voltage is taken from the optional vref-supply; without it
> >> only raw values are exposed. The optional vdd-supply is enabled when
> >> present.
> >> 
> >> The module is named pcf8591-adc so that it does not conflict with the
> >> existing hwmon module. The hwmon driver will be marked as deprecated
> >> and removed separately once this driver is accepted.
> >> 
> >> Signed-off-by: Miao Tianzhong <3514767322@qq.com>
> >> ---
> >>  drivers/iio/adc/Kconfig       |  10 ++
> >>  drivers/iio/adc/Makefile      |   1 +
> >>  drivers/iio/adc/pcf8591-adc.c | 357 ++++++++++++++++++++++++++++++++++++++++++
> >>  3 files changed, 368 insertions(+)
> >> 
> >> diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
> >> index a802d8ee4dd9..3ac74385ac74 100644
> >> --- a/drivers/iio/adc/Kconfig
> >> +++ b/drivers/iio/adc/Kconfig
> >> @@ -1391,6 +1391,16 @@ config PALMAS_GPADC
> >>  	  is used in smartphones and tablets and supports a 16 channel
> >>  	  general purpose ADC.
> >>  
> >> +config PCF8591_ADC
> >> +	tristate "NXP PCF8591 8-bit ADC/DAC driver"
> >> +	depends on I2C
> >
> > Sashiko points out the following:
> >
> > Should PCF8591_ADC exclude SENSORS_PCF8591 in Kconfig?
> >
> > Both pcf8591-adc.c and drivers/hwmon/pcf8591.c declare the same pcf8591
> > i2c_device_id entry.  When both drivers are built-in, drivers/hwmon/
> > initializes ahead of drivers/iio/, so the hwmon driver binds first to
> > every PCF8591 device.
> >
> > This includes DT nxp,pcf8591 nodes, because i2c_device_match() falls
> > through to i2c_match_id() against the stripped client->name when
> > of_match_table is NULL.  That leaves pcf8591-adc unreachable and the
> > vdd/vref supplies unmanaged.
> >
> > When both are built as modules, both also export the i2c:pcf8591 modalias
> > and race on autoload.  Adding !SENSORS_PCF8591 (as INA2XX_ADC does with
> > !SENSORS_INA2XX) or SENSORS_PCF8591=n to the depends line would avoid the
> > conflict until the hwmon driver is removed.
> >
> >> +	help
> >> +	  Say yes here to build support for the NXP (formerly Philips)
> >> +	  PCF8591 4-channel 8-bit ADC and 1-channel 8-bit DAC over I2C.
> >> +
> >> +	  To compile this driver as a module, choose M here: the module
> >> +	  will be called pcf8591-adc.
> >> +
> >>  config QCOM_VADC_COMMON
> >>  	tristate
> >>  
> >> diff --git a/drivers/iio/adc/Makefile b/drivers/iio/adc/Makefile
> >> index 9e82c21dbd37..99fa4521ffb4 100644
> >> --- a/drivers/iio/adc/Makefile
> >> +++ b/drivers/iio/adc/Makefile
> >> @@ -120,6 +120,7 @@ obj-$(CONFIG_NXP_SAR_ADC) += nxp-sar-adc.o
> >>  obj-$(CONFIG_PAC1921) += pac1921.o
> >>  obj-$(CONFIG_PAC1934) += pac1934.o
> >>  obj-$(CONFIG_PALMAS_GPADC) += palmas_gpadc.o
> >> +obj-$(CONFIG_PCF8591_ADC) += pcf8591-adc.o
> >>  obj-$(CONFIG_QCOM_PM8XXX_XOADC) += qcom-pm8xxx-xoadc.o
> >>  obj-$(CONFIG_QCOM_SPMI_ADC5) += qcom-spmi-adc5.o
> >>  obj-$(CONFIG_QCOM_SPMI_ADC5_GEN3) += qcom-spmi-adc5-gen3.o
> >> diff --git a/drivers/iio/adc/pcf8591-adc.c b/drivers/iio/adc/pcf8591-adc.c
> >> new file mode 100644
> >> index 000000000000..e7613652d0b3
> >> --- /dev/null
> >> +++ b/drivers/iio/adc/pcf8591-adc.c
> >> @@ -0,0 +1,357 @@
> >> +// SPDX-License-Identifier: GPL-2.0-or-later
> >> +/*
> >> + * NXP PCF8591 8-bit A/D and D/A converter IIO driver
> >> + *
> >> + * Based on drivers/hwmon/pcf8591.c:
> >> + * Copyright (C) 2001-2004 Aurelien Jarno <aurelien@aurel32.net>
> >> + *
> >> + * Datasheet: https://www.nxp.com/docs/en/data-sheet/PCF8591.pdf
> >> + */
> >> +
> >> +#include <linux/array_size.h>
> >> +#include <linux/bitfield.h>
> >> +#include <linux/bitops.h>
> >> +#include <linux/bits.h>
> >
> > You don't need to include bits.h as it's pulled in from bitops.h
> >
> >> +#include <linux/cleanup.h>
> >> +#include <linux/dev_printk.h>
> >> +#include <linux/err.h>
> >> +#include <linux/i2c.h>
> >> +#include <linux/kstrtox.h>
> >> +#include <linux/mod_devicetable.h>
> >
> > Remove this, device_id headers are now pulled from the respective bus
> > header (in this case i2c.h)
> >
> >> +#include <linux/module.h>
> >> +#include <linux/mutex.h>
> >> +#include <linux/regulator/consumer.h>
> >> +#include <linux/sysfs.h>
> >> +#include <linux/units.h>
> >> +
> >
> > + types.h
> >
> >> +#include <linux/iio/iio.h>
> >> +
> >> +#define PCF8591_ADC_RESOLUTION		8
> >> +
> >> +/*
> >> + * The PCF8591 control byte:
> >> + *      7    6    5    4    3    2    1    0
> >> + *   |  0 |AOEF|   AIP   |  0 |AINC|  AICH   |
> >> + */
> >> +#define PCF8591_CONTROL_AOEF		BIT(6)
> >> +#define PCF8591_CONTROL_AIP_MASK	GENMASK(5, 4)
> >> +#define PCF8591_CONTROL_AICH_MASK	GENMASK(1, 0)
> >> +#define PCF8591_CONTROL_MUX_MASK	(PCF8591_CONTROL_AIP_MASK | \
> >> +					 PCF8591_CONTROL_AICH_MASK)
> >> +
> >> +/* Analog input programming modes */
> >> +#define PCF8591_AIP_4_SINGLE		0
> >> +#define PCF8591_AIP_3_DIFF		1
> >> +#define PCF8591_AIP_MIXED		2
> >> +#define PCF8591_AIP_2_DIFF		3
> >> +
> >> +/* Combined AIP and AICH fields selecting one input configuration */
> >> +#define PCF8591_MUX(_aip, _aich) \
> >> +	(FIELD_PREP_CONST(PCF8591_CONTROL_AIP_MASK, _aip) | (_aich))
> >> +
> >> +struct pcf8591_state {
> >> +	struct i2c_client *client;
> >> +	struct mutex lock;	/* protects control/aout and I2C transfers */
> >> +	int vref_mv;
> >
> > Recently there was a little spat on the list about whether this should be marked
> > mv or mV (to preserve SI convention). Up to you if you want to change this.
> >
> > Personally I'm for mV.
> >
> >> +	u8 control;
> >> +	u8 aout;
> >> +};
> >> +
> >> +static int pcf8591_read_adc(struct pcf8591_state *st,
> >> +			    const struct iio_chan_spec *chan, int *val)
> >> +{
> >> +	u8 control;
> >> +	int ret;
> >> +
> >> +	guard(mutex)(&st->lock);
> >> +
> >> +	control = (st->control & ~PCF8591_CONTROL_MUX_MASK) | chan->address;
> >> +	if (control != st->control) {
> >> +		ret = i2c_smbus_write_byte(st->client, control);
> >> +		if (ret)
> >> +			return ret;
> >
> > + blank line.
> >
> >> +		st->control = control;
> >> +	}
> >> +
> >> +	/*
> >> +	 * The first byte read is the result of the previous conversion
> >> +	 * cycle; the second one belongs to the channel selected above.
> >> +	 */
> >> +	ret = i2c_smbus_read_byte(st->client);
> >> +	if (ret < 0)
> >> +		return ret;
> >> +	ret = i2c_smbus_read_byte(st->client);
> >> +	if (ret < 0)
> >> +		return ret;
> >> +
> >> +	if (chan->differential)
> >> +		*val = sign_extend32(ret, PCF8591_ADC_RESOLUTION - 1);
> >> +	else
> >> +		*val = ret;
> >> +
> >> +	return 0;
> >> +}
> >> +
> >> +static int pcf8591_read_raw(struct iio_dev *indio_dev,
> >> +			    const struct iio_chan_spec *chan, int *val,
> >> +			    int *val2, long mask)
> >> +{
> >> +	struct pcf8591_state *st = iio_priv(indio_dev);
> >> +	int ret;
> >> +
> >> +	switch (mask) {
> >> +	case IIO_CHAN_INFO_RAW:
> >
> > Wrap the case with brackets, as guard() needs a scope for it to work.
> >
> > Additionally, you'll probably get an email from the kernel test robot
> > warning you about this.
> >
> >> +		if (chan->output) {
> >> +			guard(mutex)(&st->lock);
> >
> > + blank line here.
> >
> >> +			*val = st->aout;
> >> +			return IIO_VAL_INT;
> >> +		}
> >> +
> >> +		ret = pcf8591_read_adc(st, chan, val);
> >> +		if (ret)
> >> +			return ret;
> >> +
> >> +		return IIO_VAL_INT;
> >> +
> >> +	case IIO_CHAN_INFO_SCALE:
> >> +		*val = st->vref_mv;
> >> +		*val2 = PCF8591_ADC_RESOLUTION;
> >> +		return IIO_VAL_FRACTIONAL_LOG2;
> >> +
> >> +	default:
> >> +		return -EINVAL;
> >> +	}
> >> +}
> >> +
> >> +static int pcf8591_write_raw(struct iio_dev *indio_dev,
> >> +			     const struct iio_chan_spec *chan, int val,
> >> +			     int val2, long mask)
> >> +{
> >> +	struct pcf8591_state *st = iio_priv(indio_dev);
> >> +	int ret;
> >> +
> >> +	if (mask != IIO_CHAN_INFO_RAW || !chan->output)
> >> +		return -EINVAL;
> >> +
> >> +	if (val < 0 || val > U8_MAX || val2 != 0)
> >> +		return -EINVAL;
> >
> > -ERANGE
> >
> >> +
> >> +	guard(mutex)(&st->lock);
> >> +
> >> +	ret = i2c_smbus_write_byte_data(st->client, st->control, val);
> >> +	if (ret)
> >> +		return ret;
> >> +
> >> +	st->aout = val;
> >> +	return 0;
> >> +}
> >> +
> >> +static ssize_t pcf8591_dac_powerdown_show(struct iio_dev *indio_dev,
> >> +					  uintptr_t private,
> >> +					  const struct iio_chan_spec *chan,
> >> +					  char *buf)
> >> +{
> >> +	struct pcf8591_state *st = iio_priv(indio_dev);
> >> +	bool powerdown;
> >> +
> >> +	scoped_guard(mutex, &st->lock)
> >> +		powerdown = !(st->control & PCF8591_CONTROL_AOEF);
> >> +
> >> +	return sysfs_emit(buf, "%d\n", powerdown);
> >> +}
> >> +
> >> +static ssize_t pcf8591_dac_powerdown_store(struct iio_dev *indio_dev,
> >> +					   uintptr_t private,
> >> +					   const struct iio_chan_spec *chan,
> >> +					   const char *buf, size_t len)
> >> +{
> >> +	struct pcf8591_state *st = iio_priv(indio_dev);
> >> +	bool powerdown;
> >> +	u8 control;
> >> +	int ret;
> >> +
> >> +	ret = kstrtobool(buf, &powerdown);
> >> +	if (ret)
> >> +		return ret;
> >> +
> >> +	guard(mutex)(&st->lock);
> >> +
> >> +	if (powerdown)
> >> +		control = st->control & ~PCF8591_CONTROL_AOEF;
> >> +	else
> >> +		control = st->control | PCF8591_CONTROL_AOEF;
> >> +
> >> +	ret = i2c_smbus_write_byte_data(st->client, control, st->aout);
> >> +	if (ret)
> >> +		return ret;
> >> +
> >> +	st->control = control;
> >
> > + blank line.
> >
> >> +	return len;
> >> +}
> >> +
> >> +static const struct iio_chan_spec_ext_info pcf8591_dac_ext_info[] = {
> >> +	{
> >> +		.name = "powerdown",
> >> +		.read = pcf8591_dac_powerdown_show,
> >> +		.write = pcf8591_dac_powerdown_store,
> >> +		.shared = IIO_SEPARATE,
> >> +	},
> >> +	{ }
> >> +};
> >> +
> >
> > ...
> >
> >> +	ret = devm_regulator_get_enable_read_voltage(dev, "vref");
> >> +	if (ret < 0 && ret != -ENODEV)
> >> +		return dev_err_probe(dev, ret, "failed to get vref voltage\n");
> >> +
> >> +	if (ret >= 0) {
> >> +		st->vref_mv = ret / (MICRO / MILLI);
> >> +		if (!st->vref_mv)
> >> +			return dev_err_probe(dev, -EINVAL, "invalid vref voltage\n");
> >
> > +blank line.
> >
> >> +		indio_dev->channels = pcf8591_channels_with_scale;
> >> +		indio_dev->num_channels = ARRAY_SIZE(pcf8591_channels_with_scale);
> >> +	} else {
> >> +		indio_dev->channels = pcf8591_channels;
> >> +		indio_dev->num_channels = ARRAY_SIZE(pcf8591_channels);
> >> +	}
> >> +
> >> +	indio_dev->name = "pcf8591";
> >> +	indio_dev->modes = INDIO_DIRECT_MODE;
> >> +	indio_dev->info = &pcf8591_info;
> >> +
> >
> > ...
> >
> >> +module_i2c_driver(pcf8591_driver);
> >> +
> >> +MODULE_AUTHOR("Aurelien Jarno <aurelien@aurel32.net>");
> >
> > Hmm, I don't see Aurelien's Co-developed-by + Signed-off-by. If he's listed as
> > an author here, then I assume he also worked on these patches with you? It
> > should be documented with the afformentioned tags in the commits.
> 
> He's the author of the HWMON driver. This driver was likely written

Indeed. I originally wrote it as part of the lm_sensors source at the 
time of kernel 2.4, and then ported it to kernel 2.6. It was merged in 
kernel 2.6.7.

I do not actively use that chip anymore, although maybe I can find one 
in one of my drawers for some testing.

> using the old one as a base, and if that's the case then we ought to
> keep him on there and add Miao as an author.

It sounds significantly different than the hwmon one, so I don't think 
my name should be kept.

> Thread of us discussing an IIO rewrite:
> https://lore.kernel.org/linux-hwmon/20261210-hwmon-pcf8591-v1-v1-0-c68a0f3b769b@qq.com/T/#m5aef5787a65cda73fa110c00aa4057672d686429

I agree that using the IIO framework is the way to got. This rewrite is 
way more modern, and doesn't require to unload and reload the module to 
change the input configuration.
 
Regards
Aurelien

-- 
Aurelien Jarno                          GPG: 4096R/1DDD8C9B
aurelien@aurel32.net                     http://aurel32.net
