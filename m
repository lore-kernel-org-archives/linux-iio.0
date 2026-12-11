Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993606;
	b=kbDhHRBc81t0V7x5J7iYJSO8U8QgSk64Fwf6qFOQiBn8Z1z2a03ufN+7qO2jB0UqJ6Hj
	 TjoF2jU2iTCjGwJVCJLFf7KLAV6rsLjx5KIQ53O1sEsmKDT4gHPihwJvPLUWuU7VkfId8
	 hBjHpDGFFS5daW+emdCKd3W4CZ7GFf+HhiGUJ/9lfnKkaer51yepcFuYzaCyxyaOG1s4H
	 tfolleKdBS+j58k4PR3GwDH8dMfjfXZ/+kdHs5bQjd5iHRRIHZ4m01N9QSWPzI3aATi2F
	 WjZ1zjN740ejD0M5eayD5I2rMQDhBnjPe011wbuEMkcD150UnAWr+y5kNdg21ciSsFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993606;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:In-Reply-To:Subject:From:To:X-Mailer:
	 References;
	bh=UZct7ZSfAvJd0P6cPno1BSZ/aHYHGk+Hp3elGTXDV7A=;
	b=AodwrZhqh23lqyFXBhwTEX2RfZcCpzrTJYrPVo5pggJkJx201RggbJdXpzDKe+FQ1xOq
	 ZCSnPcvlUMnCbAYS6SH/BqzJ4/+CTQOaiIkmaX31MURNkyfVkimUWjj5g18EhYui3Cmxf
	 QapyXxNCqOdKA2U2jLNIqyV7WCKAucDZ+tVmjW60Bf4rn7R1lf8LbaoIABULMvq3Whi7+
	 lSgrp24vZSxDr54YuRCx+pOM6P9MwvtPaXxE6eulwqlqSCaTa+m3jaTf2ufwGMjGHzh76
	 YN4HX//amTCil1dGA64OwXKoWGZBSfgVZnwXy7PWPrPO6gYFfvW3BjLQ7VT3jglnJVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maxwelld.cc;
	spf=pass smtp.mailfrom=maxwelld.cc;
	dkim=pass header.d=maxwelld.cc header.i=@maxwelld.cc header.a=rsa-sha256 header.s=purelymail2 header.b="d7/HpYsl";
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=v8gmFFb1;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8030606A31A
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 12:53:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8030606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=maxwelld.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maxwelld.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maxwelld.cc header.i=@maxwelld.cc header.a=rsa-sha256 header.s=purelymail2 header.b=d7/HpYsl;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=v8gmFFb1
DKIM-Signature: a=rsa-sha256; b=d7/HpYsl0x2qQTDhwYDcBTTcZ1d5uiwlTWTcNVzkhW0kDJliH9isUbMBz5MkdjZ2WVvhbdQd1KzC56OPS8aBBHbDp8NEqQBnIxqZiEiJHoWagponRFiAef+3+g6Ve45F2oTGMvgR7j2k+qexgnbTFZYAOj+ZsvIedbnOnSrMGMVGc1mVV5d+W89Cn0zrVJNQaufCMnx25JCWPp55KEM+Tp9RLHfsm6pAQXRDyNYm4sp+rElMUzlsqj4D7UeHseRgVA1lnMEHSDcaZ8SycrQANYsa8RGMJnFRDwC2kml8c3fEX1l7fFBe+1LsB3IIXs0UyCpDvwV0YRPnaHU9iaEyaQ==; s=purelymail2; d=maxwelld.cc; v=1; bh=xZsqJdoc/x6SK2CPkfc5SM8HlrlCOdX+/3CFxlnP9QQ=; h=Received:Date:Message-Id:Subject:From:To;
DKIM-Signature: a=rsa-sha256; b=v8gmFFb1OmwV/o+0tU0Iwy7npF64EbEizu2cMx3DURQQvfEVnlthKan7wh9hTGbace5E0BGsBqv/h/mqFyRlzK/1u2Yx3bt2YwF7Y/Z3XX3nL5Lws/z5CJDmt1DzEx7zre5kjXM/m7YxU1WnHffRJOZeUxAS9GRmZEpSqdvbw4agCRX1YISgUp5X8qCI9EIUrNpn5OlOD+anr4pEFfoafG5+tfCPal9ueAxN7RInLxlwkCiEX7hhX95X6D5lxAHDHbMz7M8oaiqlNmKud7BO8nABQ6NQcxIbCqe/eG5UsO1Fl8/Puh6Zwo6yr3LpYbcIvs8VcfZ23D82MWu1hz6lFQ==; s=purelymail2; d=purelymail.com; v=1; bh=xZsqJdoc/x6SK2CPkfc5SM8HlrlCOdX+/3CFxlnP9QQ=; h=Feedback-ID:Received:Date:Message-Id:Subject:From:To;
Feedback-ID: 1013395:40550:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1006974932;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Fri, 11 Dec 2026 12:53:06 +0000 (UTC)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 06:53:05 -0600
Message-Id: <DNHX28NG7AG9.221N6RRJAH8X6@maxwelld.cc>
Cc: <linux-iio@vger.kernel.org>, <devicetree@vger.kernel.org>, "Guenter
 Roeck" <linux@roeck-us.net>, "Aurelien Jarno" <aurelien@aurel32.net>,
 "Maxwell Doose" <maxwell@maxwelld.cc>
In-Reply-To: <bf3a5f90-cf3a-4808-a649-a0739b49356d@kernel.org>
Subject: Re: [PATCH 2/2] iio: adc: add NXP PCF8591 driver
From: "Maxwell Doose" <maxwell@maxwelld.cc>
To: "Joshua Crofts" <crofts@kernel.org>, <3514767322@qq.com>, "Jonathan
 Cameron" <jic23@kernel.org>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261211-iio-pcf8591-v1-v1-0-916dc73e6190@qq.com>
 <20261211-iio-pcf8591-v1-v1-2-916dc73e6190@qq.com>
 <bf3a5f90-cf3a-4808-a649-a0739b49356d@kernel.org>

On Fri Dec 11, 2026 at 3:21 AM CST
Joshua Crofts <crofts@kernel.org> wrote:

> On 11-Dec-26 6:54, Miao Tianzhong via B4 Relay wrote:
>> From: Miao Tianzhong <3514767322@qq.com>
>>=20
>> The PCF8591 is currently supported by the hwmon driver, although it is
>> an A/D converter with a single D/A output. Add an IIO driver for it, so
>> that the support can move to the IIO subsystem.
>>=20
>> The driver exposes all input configurations as channels: the four
>> single-ended inputs and the differential pairs AIN0-AIN1, AIN0-AIN3,
>> AIN1-AIN3 and AIN2-AIN3. The analog output is exposed as an output
>> voltage channel; its powerdown state is available as an attribute.
>>=20
>> The reference voltage is taken from the optional vref-supply; without it
>> only raw values are exposed. The optional vdd-supply is enabled when
>> present.
>>=20
>> The module is named pcf8591-adc so that it does not conflict with the
>> existing hwmon module. The hwmon driver will be marked as deprecated
>> and removed separately once this driver is accepted.
>>=20
>> Signed-off-by: Miao Tianzhong <3514767322@qq.com>
>> ---
>>  drivers/iio/adc/Kconfig       |  10 ++
>>  drivers/iio/adc/Makefile      |   1 +
>>  drivers/iio/adc/pcf8591-adc.c | 357 +++++++++++++++++++++++++++++++++++=
+++++++
>>  3 files changed, 368 insertions(+)
>>=20
>> diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
>> index a802d8ee4dd9..3ac74385ac74 100644
>> --- a/drivers/iio/adc/Kconfig
>> +++ b/drivers/iio/adc/Kconfig
>> @@ -1391,6 +1391,16 @@ config PALMAS_GPADC
>>  	  is used in smartphones and tablets and supports a 16 channel
>>  	  general purpose ADC.
>> =20
>> +config PCF8591_ADC
>> +	tristate "NXP PCF8591 8-bit ADC/DAC driver"
>> +	depends on I2C
>
> Sashiko points out the following:
>
> Should PCF8591_ADC exclude SENSORS_PCF8591 in Kconfig?
>
> Both pcf8591-adc.c and drivers/hwmon/pcf8591.c declare the same pcf8591
> i2c_device_id entry.  When both drivers are built-in, drivers/hwmon/
> initializes ahead of drivers/iio/, so the hwmon driver binds first to
> every PCF8591 device.
>
> This includes DT nxp,pcf8591 nodes, because i2c_device_match() falls
> through to i2c_match_id() against the stripped client->name when
> of_match_table is NULL.  That leaves pcf8591-adc unreachable and the
> vdd/vref supplies unmanaged.
>
> When both are built as modules, both also export the i2c:pcf8591 modalias
> and race on autoload.  Adding !SENSORS_PCF8591 (as INA2XX_ADC does with
> !SENSORS_INA2XX) or SENSORS_PCF8591=3Dn to the depends line would avoid t=
he
> conflict until the hwmon driver is removed.
>
>> +	help
>> +	  Say yes here to build support for the NXP (formerly Philips)
>> +	  PCF8591 4-channel 8-bit ADC and 1-channel 8-bit DAC over I2C.
>> +
>> +	  To compile this driver as a module, choose M here: the module
>> +	  will be called pcf8591-adc.
>> +
>>  config QCOM_VADC_COMMON
>>  	tristate
>> =20
>> diff --git a/drivers/iio/adc/Makefile b/drivers/iio/adc/Makefile
>> index 9e82c21dbd37..99fa4521ffb4 100644
>> --- a/drivers/iio/adc/Makefile
>> +++ b/drivers/iio/adc/Makefile
>> @@ -120,6 +120,7 @@ obj-$(CONFIG_NXP_SAR_ADC) +=3D nxp-sar-adc.o
>>  obj-$(CONFIG_PAC1921) +=3D pac1921.o
>>  obj-$(CONFIG_PAC1934) +=3D pac1934.o
>>  obj-$(CONFIG_PALMAS_GPADC) +=3D palmas_gpadc.o
>> +obj-$(CONFIG_PCF8591_ADC) +=3D pcf8591-adc.o
>>  obj-$(CONFIG_QCOM_PM8XXX_XOADC) +=3D qcom-pm8xxx-xoadc.o
>>  obj-$(CONFIG_QCOM_SPMI_ADC5) +=3D qcom-spmi-adc5.o
>>  obj-$(CONFIG_QCOM_SPMI_ADC5_GEN3) +=3D qcom-spmi-adc5-gen3.o
>> diff --git a/drivers/iio/adc/pcf8591-adc.c b/drivers/iio/adc/pcf8591-adc=
.c
>> new file mode 100644
>> index 000000000000..e7613652d0b3
>> --- /dev/null
>> +++ b/drivers/iio/adc/pcf8591-adc.c
>> @@ -0,0 +1,357 @@
>> +// SPDX-License-Identifier: GPL-2.0-or-later
>> +/*
>> + * NXP PCF8591 8-bit A/D and D/A converter IIO driver
>> + *
>> + * Based on drivers/hwmon/pcf8591.c:
>> + * Copyright (C) 2001-2004 Aurelien Jarno <aurelien@aurel32.net>
>> + *
>> + * Datasheet: https://www.nxp.com/docs/en/data-sheet/PCF8591.pdf
>> + */
>> +
>> +#include <linux/array_size.h>
>> +#include <linux/bitfield.h>
>> +#include <linux/bitops.h>
>> +#include <linux/bits.h>
>
> You don't need to include bits.h as it's pulled in from bitops.h
>
>> +#include <linux/cleanup.h>
>> +#include <linux/dev_printk.h>
>> +#include <linux/err.h>
>> +#include <linux/i2c.h>
>> +#include <linux/kstrtox.h>
>> +#include <linux/mod_devicetable.h>
>
> Remove this, device_id headers are now pulled from the respective bus
> header (in this case i2c.h)
>
>> +#include <linux/module.h>
>> +#include <linux/mutex.h>
>> +#include <linux/regulator/consumer.h>
>> +#include <linux/sysfs.h>
>> +#include <linux/units.h>
>> +
>
> + types.h
>
>> +#include <linux/iio/iio.h>
>> +
>> +#define PCF8591_ADC_RESOLUTION		8
>> +
>> +/*
>> + * The PCF8591 control byte:
>> + *      7    6    5    4    3    2    1    0
>> + *   |  0 |AOEF|   AIP   |  0 |AINC|  AICH   |
>> + */
>> +#define PCF8591_CONTROL_AOEF		BIT(6)
>> +#define PCF8591_CONTROL_AIP_MASK	GENMASK(5, 4)
>> +#define PCF8591_CONTROL_AICH_MASK	GENMASK(1, 0)
>> +#define PCF8591_CONTROL_MUX_MASK	(PCF8591_CONTROL_AIP_MASK | \
>> +					 PCF8591_CONTROL_AICH_MASK)
>> +
>> +/* Analog input programming modes */
>> +#define PCF8591_AIP_4_SINGLE		0
>> +#define PCF8591_AIP_3_DIFF		1
>> +#define PCF8591_AIP_MIXED		2
>> +#define PCF8591_AIP_2_DIFF		3
>> +
>> +/* Combined AIP and AICH fields selecting one input configuration */
>> +#define PCF8591_MUX(_aip, _aich) \
>> +	(FIELD_PREP_CONST(PCF8591_CONTROL_AIP_MASK, _aip) | (_aich))
>> +
>> +struct pcf8591_state {
>> +	struct i2c_client *client;
>> +	struct mutex lock;	/* protects control/aout and I2C transfers */
>> +	int vref_mv;
>
> Recently there was a little spat on the list about whether this should be=
 marked
> mv or mV (to preserve SI convention). Up to you if you want to change thi=
s.
>
> Personally I'm for mV.
>
>> +	u8 control;
>> +	u8 aout;
>> +};
>> +
>> +static int pcf8591_read_adc(struct pcf8591_state *st,
>> +			    const struct iio_chan_spec *chan, int *val)
>> +{
>> +	u8 control;
>> +	int ret;
>> +
>> +	guard(mutex)(&st->lock);
>> +
>> +	control =3D (st->control & ~PCF8591_CONTROL_MUX_MASK) | chan->address;
>> +	if (control !=3D st->control) {
>> +		ret =3D i2c_smbus_write_byte(st->client, control);
>> +		if (ret)
>> +			return ret;
>
> + blank line.
>
>> +		st->control =3D control;
>> +	}
>> +
>> +	/*
>> +	 * The first byte read is the result of the previous conversion
>> +	 * cycle; the second one belongs to the channel selected above.
>> +	 */
>> +	ret =3D i2c_smbus_read_byte(st->client);
>> +	if (ret < 0)
>> +		return ret;
>> +	ret =3D i2c_smbus_read_byte(st->client);
>> +	if (ret < 0)
>> +		return ret;
>> +
>> +	if (chan->differential)
>> +		*val =3D sign_extend32(ret, PCF8591_ADC_RESOLUTION - 1);
>> +	else
>> +		*val =3D ret;
>> +
>> +	return 0;
>> +}
>> +
>> +static int pcf8591_read_raw(struct iio_dev *indio_dev,
>> +			    const struct iio_chan_spec *chan, int *val,
>> +			    int *val2, long mask)
>> +{
>> +	struct pcf8591_state *st =3D iio_priv(indio_dev);
>> +	int ret;
>> +
>> +	switch (mask) {
>> +	case IIO_CHAN_INFO_RAW:
>
> Wrap the case with brackets, as guard() needs a scope for it to work.
>
> Additionally, you'll probably get an email from the kernel test robot
> warning you about this.
>
>> +		if (chan->output) {
>> +			guard(mutex)(&st->lock);
>
> + blank line here.
>
>> +			*val =3D st->aout;
>> +			return IIO_VAL_INT;
>> +		}
>> +
>> +		ret =3D pcf8591_read_adc(st, chan, val);
>> +		if (ret)
>> +			return ret;
>> +
>> +		return IIO_VAL_INT;
>> +
>> +	case IIO_CHAN_INFO_SCALE:
>> +		*val =3D st->vref_mv;
>> +		*val2 =3D PCF8591_ADC_RESOLUTION;
>> +		return IIO_VAL_FRACTIONAL_LOG2;
>> +
>> +	default:
>> +		return -EINVAL;
>> +	}
>> +}
>> +
>> +static int pcf8591_write_raw(struct iio_dev *indio_dev,
>> +			     const struct iio_chan_spec *chan, int val,
>> +			     int val2, long mask)
>> +{
>> +	struct pcf8591_state *st =3D iio_priv(indio_dev);
>> +	int ret;
>> +
>> +	if (mask !=3D IIO_CHAN_INFO_RAW || !chan->output)
>> +		return -EINVAL;
>> +
>> +	if (val < 0 || val > U8_MAX || val2 !=3D 0)
>> +		return -EINVAL;
>
> -ERANGE
>
>> +
>> +	guard(mutex)(&st->lock);
>> +
>> +	ret =3D i2c_smbus_write_byte_data(st->client, st->control, val);
>> +	if (ret)
>> +		return ret;
>> +
>> +	st->aout =3D val;
>> +	return 0;
>> +}
>> +
>> +static ssize_t pcf8591_dac_powerdown_show(struct iio_dev *indio_dev,
>> +					  uintptr_t private,
>> +					  const struct iio_chan_spec *chan,
>> +					  char *buf)
>> +{
>> +	struct pcf8591_state *st =3D iio_priv(indio_dev);
>> +	bool powerdown;
>> +
>> +	scoped_guard(mutex, &st->lock)
>> +		powerdown =3D !(st->control & PCF8591_CONTROL_AOEF);
>> +
>> +	return sysfs_emit(buf, "%d\n", powerdown);
>> +}
>> +
>> +static ssize_t pcf8591_dac_powerdown_store(struct iio_dev *indio_dev,
>> +					   uintptr_t private,
>> +					   const struct iio_chan_spec *chan,
>> +					   const char *buf, size_t len)
>> +{
>> +	struct pcf8591_state *st =3D iio_priv(indio_dev);
>> +	bool powerdown;
>> +	u8 control;
>> +	int ret;
>> +
>> +	ret =3D kstrtobool(buf, &powerdown);
>> +	if (ret)
>> +		return ret;
>> +
>> +	guard(mutex)(&st->lock);
>> +
>> +	if (powerdown)
>> +		control =3D st->control & ~PCF8591_CONTROL_AOEF;
>> +	else
>> +		control =3D st->control | PCF8591_CONTROL_AOEF;
>> +
>> +	ret =3D i2c_smbus_write_byte_data(st->client, control, st->aout);
>> +	if (ret)
>> +		return ret;
>> +
>> +	st->control =3D control;
>
> + blank line.
>
>> +	return len;
>> +}
>> +
>> +static const struct iio_chan_spec_ext_info pcf8591_dac_ext_info[] =3D {
>> +	{
>> +		.name =3D "powerdown",
>> +		.read =3D pcf8591_dac_powerdown_show,
>> +		.write =3D pcf8591_dac_powerdown_store,
>> +		.shared =3D IIO_SEPARATE,
>> +	},
>> +	{ }
>> +};
>> +
>
> ...
>
>> +	ret =3D devm_regulator_get_enable_read_voltage(dev, "vref");
>> +	if (ret < 0 && ret !=3D -ENODEV)
>> +		return dev_err_probe(dev, ret, "failed to get vref voltage\n");
>> +
>> +	if (ret >=3D 0) {
>> +		st->vref_mv =3D ret / (MICRO / MILLI);
>> +		if (!st->vref_mv)
>> +			return dev_err_probe(dev, -EINVAL, "invalid vref voltage\n");
>
> +blank line.
>
>> +		indio_dev->channels =3D pcf8591_channels_with_scale;
>> +		indio_dev->num_channels =3D ARRAY_SIZE(pcf8591_channels_with_scale);
>> +	} else {
>> +		indio_dev->channels =3D pcf8591_channels;
>> +		indio_dev->num_channels =3D ARRAY_SIZE(pcf8591_channels);
>> +	}
>> +
>> +	indio_dev->name =3D "pcf8591";
>> +	indio_dev->modes =3D INDIO_DIRECT_MODE;
>> +	indio_dev->info =3D &pcf8591_info;
>> +
>
> ...
>
>> +module_i2c_driver(pcf8591_driver);
>> +
>> +MODULE_AUTHOR("Aurelien Jarno <aurelien@aurel32.net>");
>
> Hmm, I don't see Aurelien's Co-developed-by + Signed-off-by. If he's list=
ed as
> an author here, then I assume he also worked on these patches with you? I=
t
> should be documented with the afformentioned tags in the commits.

He's the author of the HWMON driver. This driver was likely written
using the old one as a base, and if that's the case then we ought to
keep him on there and add Miao as an author.

Thread of us discussing an IIO rewrite:
https://lore.kernel.org/linux-hwmon/20261210-hwmon-pcf8591-v1-v1-0-c68a0f3b=
769b@qq.com/T/#m5aef5787a65cda73fa110c00aa4057672d686429

Also other issue is that there doesn't seem to be a maintainer entry
anywhere for this driver so we'll need to add one if it's going to IIO.

Thanks,
Max
