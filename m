Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980878;
	b=QeOvr+hCNPeO4N/Z4A5ega9+XbPtv9OLCOyoZWkiQWD01P3dj6lbhFCV+cpPDxwnAz05
	 pk+NQ/X0CeLUb302Prb7RXR+JNGZwAvzBhc0OJpA5kELgMUzaWMFujxv12UZpOV/h58Hh
	 cNAZ3s5MrYhXnMH5lVo5hLAvmVeRSWttfLh+g/plrHWkq4UcEe2ozrmSwyVbkGibvSqvZ
	 h1k3ShGPgBYl7YcIU1slo6RH220pvY5AQri1jge5PqRNiLox64L+0iFtoWTHpoM3K8C/G
	 5C0ESk1F5FnR/Ht16vCZ80hOmi7mTh/gmtUCnOw+JDNQhAewXuRITaqcQzWR24FrCuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980878;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9aKajNhl+5y6zB/A7fcaK5aE5UZQy5KEOcu4gveDm+Y=;
	b=BtVWq733UXk0Keep5OkPTNz2u7ESkGfQ0r3p53D5H8ziKRdSCUOoM5G/mf82xdPrEU+d
	 lo86UAlcLtwFmKP8YYv5vO2QwlHdFW4ex5Aim/W1dNcvllqQoh819bCv+oeqbEaJfBgB8
	 p5n++AuUdOTpX702caPo31VlcW+KNE7qjjzzVT3uWZOg4YNNUyoCrOZT+09n3KpTCw/J1
	 IkM3q3LjmctB9tX9x9x0NAxq/9InPBXsPI3zdZYabo5CVOwGkvmWMUek/00o3/+R1GTc+
	 p07HHUhOC88o8oUoM7IhQyYCxOj/I2BRiHIs6P/9trq66IFdIaBp+puk3GQViho+gPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfGXqg1C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3387A606A31D;
	Fri, 11 Dec 2026 09:21:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfGXqg1C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A9E81F00A04;
	Fri, 11 Dec 2026 09:21:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796980877;
	bh=9aKajNhl+5y6zB/A7fcaK5aE5UZQy5KEOcu4gveDm+Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=mfGXqg1COKkYB5u6/Y1ZU+KAHew7oqFbNdgmomtJKyDYVJDdX9DBPEGmM0Tu3EWVu
	 g/NEJgI5F/86nUfkD5kamB57U5m/Dw7UwNj6dBe5zwXYyiEtncqLKS4jbTST4NvJ25
	 eUSgDjqNap2KqK8eHxOUK5kT4/kMdjUX6Uq0KAyA4wUAWeLWTDB9y7R/FI2zmb4nas
	 NlssALbFEwNc5HMxE+OobRwN6SgIcXK3lS9lUQvqdG4uTyg3ofi6bzyIdmoLvGyEwZ
	 C/UZPVDQFowcyxAdtcGUXcZ4uT1be0klpOiu0dajIENnAAHer7TBJ++jhk5WQcadIe
	 h9fLGjOg/fXJw==
Message-ID: <bf3a5f90-cf3a-4808-a649-a0739b49356d@kernel.org>
Date: Fri, 11 Dec 2026 10:21:14 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH 2/2] iio: adc: add NXP PCF8591 driver
To: 3514767322@qq.com, Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 Guenter Roeck <linux@roeck-us.net>, Aurelien Jarno <aurelien@aurel32.net>,
 Maxwell Doose <maxwell@maxwelld.cc>
References: <20261211-iio-pcf8591-v1-v1-0-916dc73e6190@qq.com>
 <20261211-iio-pcf8591-v1-v1-2-916dc73e6190@qq.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261211-iio-pcf8591-v1-v1-2-916dc73e6190@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11-Dec-26 6:54, Miao Tianzhong via B4 Relay wrote:
> From: Miao Tianzhong <3514767322@qq.com>
> 
> The PCF8591 is currently supported by the hwmon driver, although it is
> an A/D converter with a single D/A output. Add an IIO driver for it, so
> that the support can move to the IIO subsystem.
> 
> The driver exposes all input configurations as channels: the four
> single-ended inputs and the differential pairs AIN0-AIN1, AIN0-AIN3,
> AIN1-AIN3 and AIN2-AIN3. The analog output is exposed as an output
> voltage channel; its powerdown state is available as an attribute.
> 
> The reference voltage is taken from the optional vref-supply; without it
> only raw values are exposed. The optional vdd-supply is enabled when
> present.
> 
> The module is named pcf8591-adc so that it does not conflict with the
> existing hwmon module. The hwmon driver will be marked as deprecated
> and removed separately once this driver is accepted.
> 
> Signed-off-by: Miao Tianzhong <3514767322@qq.com>
> ---
>  drivers/iio/adc/Kconfig       |  10 ++
>  drivers/iio/adc/Makefile      |   1 +
>  drivers/iio/adc/pcf8591-adc.c | 357 ++++++++++++++++++++++++++++++++++++++++++
>  3 files changed, 368 insertions(+)
> 
> diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
> index a802d8ee4dd9..3ac74385ac74 100644
> --- a/drivers/iio/adc/Kconfig
> +++ b/drivers/iio/adc/Kconfig
> @@ -1391,6 +1391,16 @@ config PALMAS_GPADC
>  	  is used in smartphones and tablets and supports a 16 channel
>  	  general purpose ADC.
>  
> +config PCF8591_ADC
> +	tristate "NXP PCF8591 8-bit ADC/DAC driver"
> +	depends on I2C

Sashiko points out the following:

Should PCF8591_ADC exclude SENSORS_PCF8591 in Kconfig?

Both pcf8591-adc.c and drivers/hwmon/pcf8591.c declare the same pcf8591
i2c_device_id entry.  When both drivers are built-in, drivers/hwmon/
initializes ahead of drivers/iio/, so the hwmon driver binds first to
every PCF8591 device.

This includes DT nxp,pcf8591 nodes, because i2c_device_match() falls
through to i2c_match_id() against the stripped client->name when
of_match_table is NULL.  That leaves pcf8591-adc unreachable and the
vdd/vref supplies unmanaged.

When both are built as modules, both also export the i2c:pcf8591 modalias
and race on autoload.  Adding !SENSORS_PCF8591 (as INA2XX_ADC does with
!SENSORS_INA2XX) or SENSORS_PCF8591=n to the depends line would avoid the
conflict until the hwmon driver is removed.

> +	help
> +	  Say yes here to build support for the NXP (formerly Philips)
> +	  PCF8591 4-channel 8-bit ADC and 1-channel 8-bit DAC over I2C.
> +
> +	  To compile this driver as a module, choose M here: the module
> +	  will be called pcf8591-adc.
> +
>  config QCOM_VADC_COMMON
>  	tristate
>  
> diff --git a/drivers/iio/adc/Makefile b/drivers/iio/adc/Makefile
> index 9e82c21dbd37..99fa4521ffb4 100644
> --- a/drivers/iio/adc/Makefile
> +++ b/drivers/iio/adc/Makefile
> @@ -120,6 +120,7 @@ obj-$(CONFIG_NXP_SAR_ADC) += nxp-sar-adc.o
>  obj-$(CONFIG_PAC1921) += pac1921.o
>  obj-$(CONFIG_PAC1934) += pac1934.o
>  obj-$(CONFIG_PALMAS_GPADC) += palmas_gpadc.o
> +obj-$(CONFIG_PCF8591_ADC) += pcf8591-adc.o
>  obj-$(CONFIG_QCOM_PM8XXX_XOADC) += qcom-pm8xxx-xoadc.o
>  obj-$(CONFIG_QCOM_SPMI_ADC5) += qcom-spmi-adc5.o
>  obj-$(CONFIG_QCOM_SPMI_ADC5_GEN3) += qcom-spmi-adc5-gen3.o
> diff --git a/drivers/iio/adc/pcf8591-adc.c b/drivers/iio/adc/pcf8591-adc.c
> new file mode 100644
> index 000000000000..e7613652d0b3
> --- /dev/null
> +++ b/drivers/iio/adc/pcf8591-adc.c
> @@ -0,0 +1,357 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/*
> + * NXP PCF8591 8-bit A/D and D/A converter IIO driver
> + *
> + * Based on drivers/hwmon/pcf8591.c:
> + * Copyright (C) 2001-2004 Aurelien Jarno <aurelien@aurel32.net>
> + *
> + * Datasheet: https://www.nxp.com/docs/en/data-sheet/PCF8591.pdf
> + */
> +
> +#include <linux/array_size.h>
> +#include <linux/bitfield.h>
> +#include <linux/bitops.h>
> +#include <linux/bits.h>

You don't need to include bits.h as it's pulled in from bitops.h

> +#include <linux/cleanup.h>
> +#include <linux/dev_printk.h>
> +#include <linux/err.h>
> +#include <linux/i2c.h>
> +#include <linux/kstrtox.h>
> +#include <linux/mod_devicetable.h>

Remove this, device_id headers are now pulled from the respective bus
header (in this case i2c.h)

> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/regulator/consumer.h>
> +#include <linux/sysfs.h>
> +#include <linux/units.h>
> +

+ types.h

> +#include <linux/iio/iio.h>
> +
> +#define PCF8591_ADC_RESOLUTION		8
> +
> +/*
> + * The PCF8591 control byte:
> + *      7    6    5    4    3    2    1    0
> + *   |  0 |AOEF|   AIP   |  0 |AINC|  AICH   |
> + */
> +#define PCF8591_CONTROL_AOEF		BIT(6)
> +#define PCF8591_CONTROL_AIP_MASK	GENMASK(5, 4)
> +#define PCF8591_CONTROL_AICH_MASK	GENMASK(1, 0)
> +#define PCF8591_CONTROL_MUX_MASK	(PCF8591_CONTROL_AIP_MASK | \
> +					 PCF8591_CONTROL_AICH_MASK)
> +
> +/* Analog input programming modes */
> +#define PCF8591_AIP_4_SINGLE		0
> +#define PCF8591_AIP_3_DIFF		1
> +#define PCF8591_AIP_MIXED		2
> +#define PCF8591_AIP_2_DIFF		3
> +
> +/* Combined AIP and AICH fields selecting one input configuration */
> +#define PCF8591_MUX(_aip, _aich) \
> +	(FIELD_PREP_CONST(PCF8591_CONTROL_AIP_MASK, _aip) | (_aich))
> +
> +struct pcf8591_state {
> +	struct i2c_client *client;
> +	struct mutex lock;	/* protects control/aout and I2C transfers */
> +	int vref_mv;

Recently there was a little spat on the list about whether this should be marked
mv or mV (to preserve SI convention). Up to you if you want to change this.

Personally I'm for mV.

> +	u8 control;
> +	u8 aout;
> +};
> +
> +static int pcf8591_read_adc(struct pcf8591_state *st,
> +			    const struct iio_chan_spec *chan, int *val)
> +{
> +	u8 control;
> +	int ret;
> +
> +	guard(mutex)(&st->lock);
> +
> +	control = (st->control & ~PCF8591_CONTROL_MUX_MASK) | chan->address;
> +	if (control != st->control) {
> +		ret = i2c_smbus_write_byte(st->client, control);
> +		if (ret)
> +			return ret;

+ blank line.

> +		st->control = control;
> +	}
> +
> +	/*
> +	 * The first byte read is the result of the previous conversion
> +	 * cycle; the second one belongs to the channel selected above.
> +	 */
> +	ret = i2c_smbus_read_byte(st->client);
> +	if (ret < 0)
> +		return ret;
> +	ret = i2c_smbus_read_byte(st->client);
> +	if (ret < 0)
> +		return ret;
> +
> +	if (chan->differential)
> +		*val = sign_extend32(ret, PCF8591_ADC_RESOLUTION - 1);
> +	else
> +		*val = ret;
> +
> +	return 0;
> +}
> +
> +static int pcf8591_read_raw(struct iio_dev *indio_dev,
> +			    const struct iio_chan_spec *chan, int *val,
> +			    int *val2, long mask)
> +{
> +	struct pcf8591_state *st = iio_priv(indio_dev);
> +	int ret;
> +
> +	switch (mask) {
> +	case IIO_CHAN_INFO_RAW:

Wrap the case with brackets, as guard() needs a scope for it to work.

Additionally, you'll probably get an email from the kernel test robot
warning you about this.

> +		if (chan->output) {
> +			guard(mutex)(&st->lock);

+ blank line here.

> +			*val = st->aout;
> +			return IIO_VAL_INT;
> +		}
> +
> +		ret = pcf8591_read_adc(st, chan, val);
> +		if (ret)
> +			return ret;
> +
> +		return IIO_VAL_INT;
> +
> +	case IIO_CHAN_INFO_SCALE:
> +		*val = st->vref_mv;
> +		*val2 = PCF8591_ADC_RESOLUTION;
> +		return IIO_VAL_FRACTIONAL_LOG2;
> +
> +	default:
> +		return -EINVAL;
> +	}
> +}
> +
> +static int pcf8591_write_raw(struct iio_dev *indio_dev,
> +			     const struct iio_chan_spec *chan, int val,
> +			     int val2, long mask)
> +{
> +	struct pcf8591_state *st = iio_priv(indio_dev);
> +	int ret;
> +
> +	if (mask != IIO_CHAN_INFO_RAW || !chan->output)
> +		return -EINVAL;
> +
> +	if (val < 0 || val > U8_MAX || val2 != 0)
> +		return -EINVAL;

-ERANGE

> +
> +	guard(mutex)(&st->lock);
> +
> +	ret = i2c_smbus_write_byte_data(st->client, st->control, val);
> +	if (ret)
> +		return ret;
> +
> +	st->aout = val;
> +	return 0;
> +}
> +
> +static ssize_t pcf8591_dac_powerdown_show(struct iio_dev *indio_dev,
> +					  uintptr_t private,
> +					  const struct iio_chan_spec *chan,
> +					  char *buf)
> +{
> +	struct pcf8591_state *st = iio_priv(indio_dev);
> +	bool powerdown;
> +
> +	scoped_guard(mutex, &st->lock)
> +		powerdown = !(st->control & PCF8591_CONTROL_AOEF);
> +
> +	return sysfs_emit(buf, "%d\n", powerdown);
> +}
> +
> +static ssize_t pcf8591_dac_powerdown_store(struct iio_dev *indio_dev,
> +					   uintptr_t private,
> +					   const struct iio_chan_spec *chan,
> +					   const char *buf, size_t len)
> +{
> +	struct pcf8591_state *st = iio_priv(indio_dev);
> +	bool powerdown;
> +	u8 control;
> +	int ret;
> +
> +	ret = kstrtobool(buf, &powerdown);
> +	if (ret)
> +		return ret;
> +
> +	guard(mutex)(&st->lock);
> +
> +	if (powerdown)
> +		control = st->control & ~PCF8591_CONTROL_AOEF;
> +	else
> +		control = st->control | PCF8591_CONTROL_AOEF;
> +
> +	ret = i2c_smbus_write_byte_data(st->client, control, st->aout);
> +	if (ret)
> +		return ret;
> +
> +	st->control = control;

+ blank line.

> +	return len;
> +}
> +
> +static const struct iio_chan_spec_ext_info pcf8591_dac_ext_info[] = {
> +	{
> +		.name = "powerdown",
> +		.read = pcf8591_dac_powerdown_show,
> +		.write = pcf8591_dac_powerdown_store,
> +		.shared = IIO_SEPARATE,
> +	},
> +	{ }
> +};
> +

...

> +	ret = devm_regulator_get_enable_read_voltage(dev, "vref");
> +	if (ret < 0 && ret != -ENODEV)
> +		return dev_err_probe(dev, ret, "failed to get vref voltage\n");
> +
> +	if (ret >= 0) {
> +		st->vref_mv = ret / (MICRO / MILLI);
> +		if (!st->vref_mv)
> +			return dev_err_probe(dev, -EINVAL, "invalid vref voltage\n");

+blank line.

> +		indio_dev->channels = pcf8591_channels_with_scale;
> +		indio_dev->num_channels = ARRAY_SIZE(pcf8591_channels_with_scale);
> +	} else {
> +		indio_dev->channels = pcf8591_channels;
> +		indio_dev->num_channels = ARRAY_SIZE(pcf8591_channels);
> +	}
> +
> +	indio_dev->name = "pcf8591";
> +	indio_dev->modes = INDIO_DIRECT_MODE;
> +	indio_dev->info = &pcf8591_info;
> +

...

> +module_i2c_driver(pcf8591_driver);
> +
> +MODULE_AUTHOR("Aurelien Jarno <aurelien@aurel32.net>");

Hmm, I don't see Aurelien's Co-developed-by + Signed-off-by. If he's listed as
an author here, then I assume he also worked on these patches with you? It
should be documented with the afformentioned tags in the commits.

-- 
Kind regards,
Joshua Crofts

