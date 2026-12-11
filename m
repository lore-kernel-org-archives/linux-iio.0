Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998998;
	b=qouNr2TJZSlRW1LeD1JsZ/hHSdks2DnURlKFp4VchjSYYGCXVAylqKmE2kOP975G2zvJ
	 pTItQi7VIYTOul1RPfX+Ff6mzQx1aXvYoMQqE1bGRUf52pa9MgxUt0443gw0TOphXbKWD
	 kgCoS3YeslMku3axRg1C5tYnmOAQHeAhzfMJ3c7KpC82RPSC8Qbj4FJE0/7+OpGj7ypSR
	 XcYAtk0zNr7m6zdu/5hDuNNxxmBvWPOOqjfdI/6qidxEsuLbx5+1JGGvhAnlVPjf5tsfR
	 iRR/Xu4KVvftjkO+OBiAu4Jw6kmkza9+ZN8+5+L6kpM0Spvc7wgzxUoJLQAuiXAuA3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998998;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=rXej2miOcwRsu6WlCvROukQ7s4874lmFLZ/qjXVKnto=;
	b=w+AzGqpEVVrN+T2lCev5JuRNWd2uoUZdHFreqLcguYbHTjwEon45IVVGuZxbQdmxN/cx
	 1Aj344XeeZjL1477twXZcTsGA3WMMHe8dNba1IToe1rxJS0wF4ddmsiyJcaX+CRR2k+EU
	 zmZMOAWmVzeqbGmPnOTbm001Eyxm0uOoX0YT+z2jt12dCzOY+EMTp07+Hx9fSpSQ74NMQ
	 fdidCJpAqc8Q96BJEg8GW4kWBVMEMjuhdd2ErU6kfD+H3QIW2m+lXxz/dOur3MzT8vNxS
	 9I2nBYULcV0kQgfdGjo1/+AduYko1Gq6t6S+MQ4m5uXPrx6oWLnGNnbTMs1dQWkOPpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=A6Wnp+OC;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CCDD606A32D
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 14:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CCDD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=A6Wnp+OC
Received: from eig-obgw-6003b.ext.cloudfilter.net ([10.0.30.175])
	by cmsmtp with ESMTPS
	id bwaBxsMLtAR1ic1Wnx5hFF; Fri, 11 Dec 2026 14:23:17 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id c1WmxRpuWXduOc1WmxF46U; Fri, 11 Dec 2026 14:23:16 +0000
X-Authority-Analysis: v=2.4 cv=Xe2JzJ55 c=1 sm=1 tr=0 ts=6b1c0755
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=8AirrxEcAAAA:8
 a=dZbOZ2KzAAAA:8 a=hXZgYZo4AAAA:8 a=6OekXGgZdgseygVYXmsA:9 a=QEXdDO2ut3YA:10
 a=ST-jHhOKWsTCqRlWije3:22 a=37BJPeUnzxYkbV1yBC-1:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=rXej2miOcwRsu6WlCvROukQ7s4874lmFLZ/qjXVKnto=; b=A6Wnp+OCFBNM
	U5WeszfUiK2lLgfLxSgkk94+5nRNQgzsah8HYX6mjNahrzhkATEpHNLeb0R6GnLjjHaOYdiOrs1tY
	gtR8QHve5077nQgTk4JIIQXUyemhc4HBXGT8Va92q1hQsXIJO1zciCs30WUKIZH/Y7LySAb65sIQJ
	HQjAnuGFw3LUw1W7r7m3KN6Dm6YJ5gy3TnPfzfqcyo1Gqa2G7Kt16f4gZN37l9aLJgR6Ex4W4vnj/
	hGV1v/IMoTIalvWI4qSXxEi9aimLSlA4ZlqEvyFCbP0gna0ee6jMj6+Ok68HHBh5MX27jV5qXyG43
	rmEnqPkEBuCyl+5Q/zRybA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:36524)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xc1Wm-00000001U9g-0NPM;
	Fri, 11 Dec 2026 19:53:16 +0530
Message-ID: <399d1df3-85e9-4d4f-a45a-7aaaaea7d672@roeck-us.net>
Date: Fri, 11 Dec 2026 06:23:14 -0800
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] iio: adc: add NXP PCF8591 driver
To: Joshua Crofts <crofts@kernel.org>, 3514767322@qq.com,
 Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 Aurelien Jarno <aurelien@aurel32.net>, Maxwell Doose <maxwell@maxwelld.cc>
References: <20261211-iio-pcf8591-v1-v1-0-916dc73e6190@qq.com>
 <20261211-iio-pcf8591-v1-v1-2-916dc73e6190@qq.com>
 <bf3a5f90-cf3a-4808-a649-a0739b49356d@kernel.org>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <bf3a5f90-cf3a-4808-a649-a0739b49356d@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xc1Wm-00000001U9g-0NPM
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:36524
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 41
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfEd9PRl7l/hKjFUAnQ1Gj4lQTeACB1+8vDC90NBGquPAysYen6i0zKgHtudEScorlrothgOonF3Hh1NAaZC2vx2zqlfT1HQx0N+8iwnquAmBoY3vqWHb
 LBNS1CyrKGfULGMdHFDnhEA6etczPoefFkDoyTOXcotTbwWDlywbruEKqVeqhyeT8TRtblodMXlSt0cgrfIE2kgG39DA+nVF551rsKxnH5OyEtI7ePj25cpG

On 12/11/26 01:21, Joshua Crofts wrote:
> On 11-Dec-26 6:54, Miao Tianzhong via B4 Relay wrote:
>> From: Miao Tianzhong <3514767322@qq.com>
>>
>> The PCF8591 is currently supported by the hwmon driver, although it is
>> an A/D converter with a single D/A output. Add an IIO driver for it, so
>> that the support can move to the IIO subsystem.
>>
>> The driver exposes all input configurations as channels: the four
>> single-ended inputs and the differential pairs AIN0-AIN1, AIN0-AIN3,
>> AIN1-AIN3 and AIN2-AIN3. The analog output is exposed as an output
>> voltage channel; its powerdown state is available as an attribute.
>>
>> The reference voltage is taken from the optional vref-supply; without it
>> only raw values are exposed. The optional vdd-supply is enabled when
>> present.
>>
>> The module is named pcf8591-adc so that it does not conflict with the
>> existing hwmon module. The hwmon driver will be marked as deprecated
>> and removed separately once this driver is accepted.
>>
>> Signed-off-by: Miao Tianzhong <3514767322@qq.com>
>> ---
>>   drivers/iio/adc/Kconfig       |  10 ++
>>   drivers/iio/adc/Makefile      |   1 +
>>   drivers/iio/adc/pcf8591-adc.c | 357 ++++++++++++++++++++++++++++++++++++++++++
>>   3 files changed, 368 insertions(+)
>>
>> diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
>> index a802d8ee4dd9..3ac74385ac74 100644
>> --- a/drivers/iio/adc/Kconfig
>> +++ b/drivers/iio/adc/Kconfig
>> @@ -1391,6 +1391,16 @@ config PALMAS_GPADC
>>   	  is used in smartphones and tablets and supports a 16 channel
>>   	  general purpose ADC.
>>   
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
> !SENSORS_INA2XX) or SENSORS_PCF8591=n to the depends line would avoid the
> conflict until the hwmon driver is removed.
> 

I'd suggest the opposite here: Let's add a patch which makes SENSORS_PCF8591
depend on !PCF8591_ADC, and at the same time add a note to the hwmon
Kconfig symbol and to the hwmon driver documentation, declaring the hwmon
driver obsolete, to be replaced by the IIO driver. Then I can remove the
hwmon driver in a year or so.

Thanks,
Guenter

>> +	help
>> +	  Say yes here to build support for the NXP (formerly Philips)
>> +	  PCF8591 4-channel 8-bit ADC and 1-channel 8-bit DAC over I2C.
>> +
>> +	  To compile this driver as a module, choose M here: the module
>> +	  will be called pcf8591-adc.
>> +
>>   config QCOM_VADC_COMMON
>>   	tristate
>>   
>> diff --git a/drivers/iio/adc/Makefile b/drivers/iio/adc/Makefile
>> index 9e82c21dbd37..99fa4521ffb4 100644
>> --- a/drivers/iio/adc/Makefile
>> +++ b/drivers/iio/adc/Makefile
>> @@ -120,6 +120,7 @@ obj-$(CONFIG_NXP_SAR_ADC) += nxp-sar-adc.o
>>   obj-$(CONFIG_PAC1921) += pac1921.o
>>   obj-$(CONFIG_PAC1934) += pac1934.o
>>   obj-$(CONFIG_PALMAS_GPADC) += palmas_gpadc.o
>> +obj-$(CONFIG_PCF8591_ADC) += pcf8591-adc.o
>>   obj-$(CONFIG_QCOM_PM8XXX_XOADC) += qcom-pm8xxx-xoadc.o
>>   obj-$(CONFIG_QCOM_SPMI_ADC5) += qcom-spmi-adc5.o
>>   obj-$(CONFIG_QCOM_SPMI_ADC5_GEN3) += qcom-spmi-adc5-gen3.o
>> diff --git a/drivers/iio/adc/pcf8591-adc.c b/drivers/iio/adc/pcf8591-adc.c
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
> Recently there was a little spat on the list about whether this should be marked
> mv or mV (to preserve SI convention). Up to you if you want to change this.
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
>> +	control = (st->control & ~PCF8591_CONTROL_MUX_MASK) | chan->address;
>> +	if (control != st->control) {
>> +		ret = i2c_smbus_write_byte(st->client, control);
>> +		if (ret)
>> +			return ret;
> 
> + blank line.
> 
>> +		st->control = control;
>> +	}
>> +
>> +	/*
>> +	 * The first byte read is the result of the previous conversion
>> +	 * cycle; the second one belongs to the channel selected above.
>> +	 */
>> +	ret = i2c_smbus_read_byte(st->client);
>> +	if (ret < 0)
>> +		return ret;
>> +	ret = i2c_smbus_read_byte(st->client);
>> +	if (ret < 0)
>> +		return ret;
>> +
>> +	if (chan->differential)
>> +		*val = sign_extend32(ret, PCF8591_ADC_RESOLUTION - 1);
>> +	else
>> +		*val = ret;
>> +
>> +	return 0;
>> +}
>> +
>> +static int pcf8591_read_raw(struct iio_dev *indio_dev,
>> +			    const struct iio_chan_spec *chan, int *val,
>> +			    int *val2, long mask)
>> +{
>> +	struct pcf8591_state *st = iio_priv(indio_dev);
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
>> +			*val = st->aout;
>> +			return IIO_VAL_INT;
>> +		}
>> +
>> +		ret = pcf8591_read_adc(st, chan, val);
>> +		if (ret)
>> +			return ret;
>> +
>> +		return IIO_VAL_INT;
>> +
>> +	case IIO_CHAN_INFO_SCALE:
>> +		*val = st->vref_mv;
>> +		*val2 = PCF8591_ADC_RESOLUTION;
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
>> +	struct pcf8591_state *st = iio_priv(indio_dev);
>> +	int ret;
>> +
>> +	if (mask != IIO_CHAN_INFO_RAW || !chan->output)
>> +		return -EINVAL;
>> +
>> +	if (val < 0 || val > U8_MAX || val2 != 0)
>> +		return -EINVAL;
> 
> -ERANGE
> 
>> +
>> +	guard(mutex)(&st->lock);
>> +
>> +	ret = i2c_smbus_write_byte_data(st->client, st->control, val);
>> +	if (ret)
>> +		return ret;
>> +
>> +	st->aout = val;
>> +	return 0;
>> +}
>> +
>> +static ssize_t pcf8591_dac_powerdown_show(struct iio_dev *indio_dev,
>> +					  uintptr_t private,
>> +					  const struct iio_chan_spec *chan,
>> +					  char *buf)
>> +{
>> +	struct pcf8591_state *st = iio_priv(indio_dev);
>> +	bool powerdown;
>> +
>> +	scoped_guard(mutex, &st->lock)
>> +		powerdown = !(st->control & PCF8591_CONTROL_AOEF);
>> +
>> +	return sysfs_emit(buf, "%d\n", powerdown);
>> +}
>> +
>> +static ssize_t pcf8591_dac_powerdown_store(struct iio_dev *indio_dev,
>> +					   uintptr_t private,
>> +					   const struct iio_chan_spec *chan,
>> +					   const char *buf, size_t len)
>> +{
>> +	struct pcf8591_state *st = iio_priv(indio_dev);
>> +	bool powerdown;
>> +	u8 control;
>> +	int ret;
>> +
>> +	ret = kstrtobool(buf, &powerdown);
>> +	if (ret)
>> +		return ret;
>> +
>> +	guard(mutex)(&st->lock);
>> +
>> +	if (powerdown)
>> +		control = st->control & ~PCF8591_CONTROL_AOEF;
>> +	else
>> +		control = st->control | PCF8591_CONTROL_AOEF;
>> +
>> +	ret = i2c_smbus_write_byte_data(st->client, control, st->aout);
>> +	if (ret)
>> +		return ret;
>> +
>> +	st->control = control;
> 
> + blank line.
> 
>> +	return len;
>> +}
>> +
>> +static const struct iio_chan_spec_ext_info pcf8591_dac_ext_info[] = {
>> +	{
>> +		.name = "powerdown",
>> +		.read = pcf8591_dac_powerdown_show,
>> +		.write = pcf8591_dac_powerdown_store,
>> +		.shared = IIO_SEPARATE,
>> +	},
>> +	{ }
>> +};
>> +
> 
> ...
> 
>> +	ret = devm_regulator_get_enable_read_voltage(dev, "vref");
>> +	if (ret < 0 && ret != -ENODEV)
>> +		return dev_err_probe(dev, ret, "failed to get vref voltage\n");
>> +
>> +	if (ret >= 0) {
>> +		st->vref_mv = ret / (MICRO / MILLI);
>> +		if (!st->vref_mv)
>> +			return dev_err_probe(dev, -EINVAL, "invalid vref voltage\n");
> 
> +blank line.
> 
>> +		indio_dev->channels = pcf8591_channels_with_scale;
>> +		indio_dev->num_channels = ARRAY_SIZE(pcf8591_channels_with_scale);
>> +	} else {
>> +		indio_dev->channels = pcf8591_channels;
>> +		indio_dev->num_channels = ARRAY_SIZE(pcf8591_channels);
>> +	}
>> +
>> +	indio_dev->name = "pcf8591";
>> +	indio_dev->modes = INDIO_DIRECT_MODE;
>> +	indio_dev->info = &pcf8591_info;
>> +
> 
> ...
> 
>> +module_i2c_driver(pcf8591_driver);
>> +
>> +MODULE_AUTHOR("Aurelien Jarno <aurelien@aurel32.net>");
> 
> Hmm, I don't see Aurelien's Co-developed-by + Signed-off-by. If he's listed as
> an author here, then I assume he also worked on these patches with you? It
> should be documented with the afformentioned tags in the commits.
> 

