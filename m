Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915941;
	b=KHBEeb5nHCUE0ZGTIIVmojerQ0oZ0xRqszJo5aCTKpm1ijCvElLVzk09FMf31KrjU+80
	 anKbKDlFXolsFqgBUhvPbbI9ZNCC+yvMQy5H7IEuUxntREZwuNqqFCi+f9diOmIaC6CQz
	 vad5CQnZjx3kbBxED5l3fr7EMNNPCysZxyGOAJjOppbuaXTFkWPyqiNgGEsuM+QdVoGRX
	 0k6fMwuFdWINf/aNIkvaKQrvcAVJgs/lUn6MVt5e69bp/cz01T+hAWcRk5oT6BJW6YRFP
	 9nE5JjUfCVX3JaQEOgjESYlaPJJY4GH8xMZ/xhc43nSzvjjXasvJyspxDFmq/g723hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915941;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=T7PO7BU58rjufma1Hmh7Q5JB8jgWLuFvDpoYrnH7cno=;
	b=LcgDF4XPv/Wf2BE2Y2pfyOfCNrEvprGrWc2IKn9zsfbFcYMAUtBISZ8bHHx/KnSS9QAw
	 aVcQCMthYVRJGpfj/pAyEk32zjUPyVs60xGOVo8LIw8ZJUv3Wcqh4H7+VVzEZvBjc6kK4
	 2iqanjmjWoDw2Ko6Zxmtpr7FKM3YBznCmEIwgFjleWpKHnSiE4O3JbZpV6ppo06YCo7ct
	 O/5Gcf+cAQzGAz4SpHoKY7fkvlMDkEyGloxgkfmEI3f41bgcQNKOQCI+q0uM8ellIzLyI
	 3P5agfKLgBjskATZgUSfwuDo66V9FXhVaJAPTwamhiZY/H2u7wVAWyXpDBUi5xZl9FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JmTXMshV;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 272BE606A329;
	Thu, 10 Dec 2026 15:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 272BE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JmTXMshV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796915941; x=1828451941;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=T7PO7BU58rjufma1Hmh7Q5JB8jgWLuFvDpoYrnH7cno=;
  b=JmTXMshV3pO2sTmulzP+1FKPlEMdayVI30q8dMzHDTHTgXAXmAjsD2O7
   +sddTkkKZORd8GuVzsKGPYbLcf6QZXT+njaS8zHi1Wo6nE4RAtxrvPANi
   7KOn4z7lG8atnhUrrYvD+s4Y6Oey3+//cJUiLTe4+ccLtj09uwo1JXoBj
   9IUkimgTucvP+ectRfOpRiqXZChGkHdVgiRzC952bQyZL+ZWzDUOp9+8F
   Th7dcTq1ZBMcBPQ1D0OG54OnaV0Xi7y/RunSvqWZDQRxtIP7vHhgPIEgZ
   SO9/FIEDfmhhLQaj5FBHy6wxjhqyVHLESip0XM8mTD/zz5JC2tK68lkax
   Q==;
X-CSE-ConnectionGUID: ujb2MF+zSE+oydDUAOyKqg==
X-CSE-MsgGUID: jvQ9nTQZThCD03MBnFd+Cw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5842678"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5842678"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:19:00 -0800
X-CSE-ConnectionGUID: mScq5GjOSHCSWd3403jg+Q==
X-CSE-MsgGUID: V5YWcLgKRomSYONd9ErTcA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="16211751"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:18:56 -0800
Date: Thu, 10 Dec 2026 17:18:53 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Ariana Lazar <ariana.lazar@microchip.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Guenter Roeck <linux@roeck-us.net>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Marius Cristea <marius.cristea@microchip.com>
Subject: Re: [PATCH v6 4/4] iio: adc: add support for PAC1711
Message-ID: <axrC3Ym5PhOrVUFz@ashevche-desk.local>
References: <20261210-pac1711-v6-0-2be708c1376d@microchip.com>
 <20261210-pac1711-v6-4-2be708c1376d@microchip.com>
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
In-Reply-To: <20261210-pac1711-v6-4-2be708c1376d@microchip.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 10, 2026 at 04:34:08PM +0200, Ariana Lazar wrote:
> This is the iio driver for Microchip PAC1711, PAC1721, PAC1811 and
> PAC1821 single-channel power monitors with accumulator. The PAC1711 and
> PAC1721 devices use 12-bit resolution for voltage and current measurements
> and 24 bits for power calculations, while PAC1811 and PAC1821 have 16-bit
> resolution and use 32 bits for power calculations. The 56-bit accumulator
> register accumulates power (energy) or current (Coulomb counter).
> 
> PAC1711 and PAC1811 measure up to 42V Full-Scale Range, respectively 9V for
> PAC1721 and PAC1821.

...

> +config PAC1711
> +	tristate "Microchip PAC1711 DC current/power monitor with accumulator driver"

Make this...

> +	depends on I2C
> +	help
> +	  Say yes here to build support for Microchip Technology's PAC1711,
> +	  PAC1721, PAC1811 and PAC1821 Single-Channel Power Monitors with
> +	  Accumulator.
> +
> +	  This driver can also be built as a module. If so, the module
> +	  will be called pac1711.

...

> +/*
> + * IIO driver for PAC1711 DC current/power monitor with accumulator

...this and...

> + *
> + * Copyright (C) 2026 Microchip Technology Inc. and its subsidiaries
> + *
> + * Author: Ariana Lazar <ariana.lazar@microchip.com>
> + *
> + * Datasheet links:
> + * [PAC1711]: https://ww1.microchip.com/downloads/aemDocuments/documents/MSLD/ProductDocuments/PAC1711-Data-Sheet-DS20007058.pdf
> + * [PAC1721]: https://ww1.microchip.com/downloads/aemDocuments/documents/MSLD/ProductDocuments/PAC1721-Single-Channel-Power-Monitor-with-Accumulator-DS20007088.pdf
> + * [PAC1811]: https://ww1.microchip.com/downloads/aemDocuments/documents/MSLD/ProductDocuments/DataSheets/PAC1811-Data-Sheet-DS20007066.pdf
> + * [PAC1821]: https://ww1.microchip.com/downloads/aemDocuments/documents/MSLD/ProductDocuments/DataSheets/PAC1821-Data-Sheet-DS20007097.pdf
> + */

> +MODULE_DESCRIPTION("IIO driver for PAC1711 DC current/power monitor with accumulator");

...have the same or quite similar text?

...

> +#include <linux/array_size.h>
> +#include <linux/bitops.h>

> +#include <linux/bits.h>

No need, the bitops.h guarantees this one.

> +#include <linux/bitfield.h>
> +#include <linux/cleanup.h>
> +#include <linux/delay.h>
> +#include <linux/dev_printk.h>
> +#include <linux/i2c.h>
> +#include <linux/jiffies.h>
> +#include <linux/limits.h>
> +#include <linux/module.h>
> +#include <linux/math64.h>
> +#include <linux/minmax.h>
> +#include <linux/mutex.h>
> +#include <linux/overflow.h>
> +#include <linux/property.h>
> +#include <linux/regulator/consumer.h>
> +#include <linux/time.h>
> +#include <linux/types.h>
> +#include <linux/unaligned.h>
> +#include <linux/units.h>
> +#include <linux/workqueue.h>

...

> +/* VBUS full-scale ranges, expressed in millivolts. */
> +#define PAC1711_VBUS_FSR_mV		(42 * MILLI)
> +#define PAC1721_VBUS_FSR_mV		(9 * MILLI)
> +
> +/* VSENSE FSR: 100mV and 50mV */
> +#define PAC1711_VSENSE_FSR_uV		(100 * MILLI)
> +#define PAC1711_VSENSE_FSR_HALF_uV	(50 * MILLI)
> +
> +/* Convert the full-scale ranges to microvolts for firmware range matching. */
> +#define PAC1711_VBUS_FSR_uV		(PAC1711_VBUS_FSR_mV * MILLI)
> +#define PAC1711_VBUS_FSR_HALF_uV	((PAC1711_VBUS_FSR_mV / 2) * MILLI)
> +#define PAC1721_VBUS_FSR_uV		(PAC1721_VBUS_FSR_mV * MILLI)
> +#define PAC1721_VBUS_FSR_HALF_uV	((PAC1721_VBUS_FSR_mV / 2) * MILLI)

I would introduce eventually MICROVOLT_PER_MILLIVOLT 1000 (signed!) in units.h
and use it everywhere. I'll give my tag to such a patch.

...

> +struct pac1711_reg_data {
> +	s64		acc_val;
> +	s64		vpower;
> +	unsigned long	jiffies_tstamp;

> +	s32		vsense;
> +	s32		vbus;

In which units those are?

> +	u16		ctrl_lat_reg;
> +	u8		meas_regs[PAC1711_MEAS_REG_SNAPSHOT_LEN];
> +};

...

> +/**
> + * struct pac1711_chip_info - information about the chip
> + * @chip_reg_data:		measurement/control/accumulator output device registers
> + * @features:			device features pointer
> + * @client:			the I2C client attached to the device
> + * @work_chip_refresh:		work queue used for refresh commands
> + * @lock:			synchronize access to driver's state members
> + * @shunt:			shunt resistor value
> + * @vbus_mode:			Full Scale Range (FSR) mode for VBus
> + * @vsense_mode:		Full Scale Range (FSR) mode for VSense
> + * @accumulation_mode:		accumulation mode for hardware accumulator
> + * @sample_rate_idx:		sampling frequency index
> + * @enable_acc:			true means that accumulation channel is enabled
> + * @snapshot_is_read:		false while the registers latched by the last refresh were not read
> + */
> +struct pac1711_chip_info {
> +	struct pac1711_reg_data		chip_reg_data;
> +	const struct pac1711_features	*features;
> +	struct i2c_client		*client;
> +	struct delayed_work		work_chip_refresh;
> +	/* Prevents concurrent writes into control, voltage measurement or accumulator registers. */
> +	struct mutex			lock;
> +	u32				shunt;

Which units? Ohm? mOhm?

> +	u8				vbus_mode;
> +	u8				vsense_mode;
> +	u8				accumulation_mode;
> +	u8				sample_rate_idx;
> +	bool				enable_acc;
> +	bool				snapshot_is_read;
> +};

...

> +static ssize_t pac1711_read_shunt_resistor(struct iio_dev *indio_dev, uintptr_t private,
> +					   const struct iio_chan_spec *ch, char *buf)
> +{
> +	struct pac1711_chip_info *info = iio_priv(indio_dev);
> +	int vals[2];
> +
> +	guard(mutex)(&info->lock);
> +
> +	vals[0] = info->shunt;
> +	vals[1] = MICRO;

We have already MICROOHM_PER_MILLIOHM, add MICROOHM_PER_OHM 1000000UL to
units.h in a separate patch, I will give my tag.

> +	return iio_format_value(buf, IIO_VAL_FRACTIONAL, ARRAY_SIZE(vals), vals);
> +}

...

> +static ssize_t pac1711_write_shunt_resistor(struct iio_dev *indio_dev, uintptr_t private,
> +					    const struct iio_chan_spec *ch, const char *buf,
> +					    size_t len)
> +{
> +	struct pac1711_chip_info *info = iio_priv(indio_dev);
> +	int ret, val, val_fract;
> +	u64 sh_val_uohm;

	u64 shunt_uOhm ?

> +	ret = iio_str_to_fixpoint(buf, MICRO / 10, &val, &val_fract);
> +	if (ret < 0)
> +		return ret;
> +
> +	if (val < 0 || val_fract < 0)
> +		return -EINVAL;
> +
> +	sh_val_uohm = (u64)val * MICRO + val_fract;
> +	if (!sh_val_uohm || sh_val_uohm > INT_MAX)
> +		return -EINVAL;
> +
> +	guard(mutex)(&info->lock);
> +
> +	if (info->shunt == sh_val_uohm)
> +		return len;
> +
> +	info->shunt = sh_val_uohm;
> +
> +	return len;
> +}

...

> +static int pac1711_get_nano_shift(struct pac1711_chip_info *info,
> +				  const struct iio_chan_spec *chan, u64 *scale,
> +				  unsigned int *raw_shift)
> +{
> +	u64 fsr, divisor, nano;
> +	int bits, shift;
> +
> +	divisor = info->shunt;
> +	switch (chan->type) {
> +	case IIO_POWER:
> +		fsr = info->features->power_fsr_mW_uOhm;
> +		bits = 32;
> +		break;
> +	case IIO_ENERGY:
> +		fsr = info->features->power_fsr_mW_uOhm;
> +		divisor *= MILLI;
> +		bits = info->features->has_16bit_resolution ? 32 : 24;

The name of flag variable is confusing.

> +		break;
> +	case IIO_CHARGE:
> +		fsr = PAC1711_VSENSE_FSR_uV * MILLI;

uV * MILLI * NANO in the below... Wouldn't it be too big?
u64 can hold only 1 * 10^19 (approx), NANO*MILLI is 10^12
which leaves PAC1711_VSENSE_FSR_uV to be not more than 1V (approx).

> +		bits = info->features->has_16bit_resolution ? 16 : 12;
> +		break;
> +	default:
> +		return -EINVAL;
> +	}
> +
> +	if (info->vsense_mode == PAC1711_FULL_RANGE_BIPOLAR)
> +		bits--;
> +
> +	if (chan->type != IIO_CHARGE && info->vbus_mode == PAC1711_FULL_RANGE_BIPOLAR)
> +		bits--;
> +
> +	/* Retain scale precision. Split the resolution shift between the scale and raw value. */
> +	nano = div64_u64(fsr * NANO, divisor);
> +	shift = clamp(fls64(nano) - fls64(100000), 0, bits);

100 * KILO?

> +
> +	*scale = nano >> shift;
> +	*raw_shift = bits - shift;
> +
> +	return 0;
> +}
> +
> +static int pac1711_read_value(struct pac1711_chip_info *info, const struct iio_chan_spec *chan,
> +			      int *val, int *val2)
> +{
> +	unsigned int raw_shift;
> +	u64 scale;
> +	s64 raw;
> +	int ret;
> +
> +	guard(mutex)(&info->lock);
> +
> +	ret = pac1711_retrieve_data(info);
> +	if (ret < 0)
> +		return ret;
> +
> +	switch (chan->type) {
> +	case IIO_VOLTAGE:
> +		*val = info->chip_reg_data.vbus;
> +		return IIO_VAL_INT;
> +	case IIO_CURRENT:
> +		*val = info->chip_reg_data.vsense;
> +		return IIO_VAL_INT;
> +	case IIO_POWER:
> +	case IIO_ENERGY:
> +	case IIO_CHARGE:
> +		ret = pac1711_get_nano_shift(info, chan, &scale, &raw_shift);
> +		if (ret < 0)
> +			return ret;
> +
> +		if (chan->type == IIO_POWER)
> +			raw = info->chip_reg_data.vpower;
> +		else
> +			raw = info->chip_reg_data.acc_val;
> +
> +		iio_val_s64_decompose(raw >> raw_shift, val, val2);
> +		return IIO_VAL_INT_64;
> +	default:
> +		return -EINVAL;
> +	}
> +}

...

> +	scoped_guard(mutex, &info->lock)
> +		ret = pac1711_reg_snapshot(info, NULL);

> +	if (ret < 0)
> +		dev_err(dev, "refresh failed: %d\n", ret);

Move this conditional into scope of the scoped_guard(). It will group tighten
code lines.

> +	schedule_delayed_work(&info->work_chip_refresh,
> +			      msecs_to_jiffies(PAC1711_MAX_RFSH_LIMIT_MS));

...

> +static int pac1711_check_range(s32 *vals, bool is_vbus, unsigned int voltage_range_idx)
> +{
> +	int num_ranges = ARRAY_SIZE(pac1711_vbus_range_tbl[PAC1711_VOLTAGE_RANGE_IDX]);
> +	const int (*ranges)[3][2];

3 and 2 are magic numbers. Can they use existing defines? Why do we care about
dimensions at all? Wouldn't simply a double pointer suffice?

> +	if (!is_vbus)
> +		ranges = &pac1711_vsense_range_tbl;
> +	else if (voltage_range_idx <= PAC1721_VOLTAGE_RANGE_IDX)
> +		ranges = &pac1711_vbus_range_tbl[voltage_range_idx];
> +	else
> +		return -EINVAL;
> +
> +	for (unsigned int i = 0; i < num_ranges; i++) {
> +		if (vals[0] == (*ranges)[i][0] && vals[1] == (*ranges)[i][1])
> +			return i;
> +	}
> +
> +	return -EINVAL;
> +}

...

> +static int pac1711_get_fsr_mode(struct pac1711_chip_info *info, const char *prop_name,
> +				bool is_vbus)
> +{
> +	struct device *dev = &info->client->dev;
> +	u32 raw_vals[2];
> +	s32 vals[2];
> +	int ret;
> +
> +	if (!device_property_present(dev, prop_name))
> +		return PAC1711_FULL_RANGE_UNIPOLAR;
> +
> +	ret = device_property_read_u32_array(dev, prop_name, raw_vals, ARRAY_SIZE(raw_vals));
> +	if (ret < 0)
> +		return dev_err_probe(dev, ret, "cannot read %s\n", prop_name);
> +
> +	/*
> +	 * For bipolar FSR the lower limit is a negative number. Since firmware
> +	 * properties are read as u32 arrays, casting them to s32 is required to
> +	 * correctly handle these signed values.
> +	 */
> +	vals[0] = (s32)raw_vals[0];
> +	vals[1] = (s32)raw_vals[1];

The castings here are not needed actually.

You may directly read to s32 with a casting. Yes, it might look a bit uglier,
but the types are fixed-width, so there is no side effects except the sign.

	/* ...a variant of a comment as you put above... */
	ret = device_property_read_u32_array(dev, prop_name, (u32 *)vals, ARRAY_SIZE(vals));

> +	ret = pac1711_check_range(vals, is_vbus, info->features->voltage_range_idx);
> +	if (ret < 0)
> +		return dev_err_probe(dev, ret, "invalid range %d, %d for %s\n",
> +				     vals[0], vals[1], prop_name);
> +
> +	return ret;
> +}

...

> +static int pac1711_parse_fw(struct i2c_client *client, struct pac1711_chip_info *info)
> +{
> +	struct device *dev = &client->dev;
> +	int ret;
> +
> +	ret = device_property_read_u32(dev, "shunt-resistor-micro-ohms", &info->shunt);
> +	if (ret < 0)

Drop ' < 0' everywhere where the returned value may not be positive.

> +		return dev_err_probe(dev, ret, "cannot read shunt-resistor-micro-ohms\n");
> +
> +	if (!info->shunt || info->shunt > INT_MAX)
> +		return dev_err_probe(dev, -EINVAL, "invalid shunt resistor value\n");
> +
> +	ret = pac1711_init_vbus_vsense_ranges(info, true);
> +	if (ret < 0)
> +		return ret;
> +
> +	ret = pac1711_init_vbus_vsense_ranges(info, false);
> +	if (ret < 0)
> +		return ret;
> +
> +	ret = PAC1711_ACCMODE_VPOWER;
> +	if (device_property_present(dev, "microchip,accumulation-source"))
> +		ret = device_property_match_property_string(dev, "microchip,accumulation-source",
> +							    pac1711_acc_sources,
> +							    ARRAY_SIZE(pac1711_acc_sources));
> +	if (ret < 0)
> +		return dev_err_probe(dev, ret, "invalid accumulation-source value\n");
> +
> +	info->accumulation_mode = ret;
> +
> +	dev_dbg(dev, "accumulation source: %s\n",
> +		pac1711_acc_sources[info->accumulation_mode]);
> +
> +	return 0;
> +}

...

> +static int pac1711_chip_configure(struct pac1711_chip_info *info)
> +{
> +	struct i2c_client *client = info->client;
> +	struct device *dev = &client->dev;
> +	unsigned int active_idx;
> +	u16 val_u16;
> +	u8 val_u8;
> +	int ret;
> +
> +	/* The current/voltage can be measured unidirectional, bidirectional or half FSR. */
> +	val_u8 = FIELD_PREP(PAC1711_NEG_PWR_FSR_VS_MASK, info->vsense_mode) |
> +		 FIELD_PREP(PAC1711_NEG_PWR_FSR_VB_MASK, info->vbus_mode);
> +	ret = i2c_smbus_write_byte_data(client, PAC1711_NEG_PWR_FSR_REG_ADDR, val_u8);
> +	if (ret < 0)
> +		return dev_err_probe(dev, ret, "cannot write NEG_PWR_FSR\n");
> +
> +	ret = i2c_smbus_write_byte_data(client, PAC1711_SLOW_REG_ADDR, 0);
> +	if (ret < 0)
> +		return dev_err_probe(dev, ret, "cannot write SLOW\n");
> +
> +	ret = i2c_smbus_read_word_swapped(client, PAC1711_CTRL_REG_ADDR);
> +	if (ret < 0)
> +		return dev_err_probe(dev, ret, "cannot read CONTROL\n");
> +
> +	val_u16 = ret;
> +	info->sample_rate_idx = FIELD_GET(PAC1711_CTRL_SAMPLE_MODE_MASK, val_u16);
> +	if (info->sample_rate_idx >= ARRAY_SIZE(pac1711_samp_rate_map_tbl)) {
> +		/*
> +		 * Use default sample rate in case the chip is configured with a sample
> +		 * rate unsupported by the driver.
> +		 */
> +		info->sample_rate_idx = PAC1711_SAMP_1024SPS;
> +		FIELD_MODIFY(PAC1711_CTRL_SAMPLE_MODE_MASK, &val_u16, info->sample_rate_idx);
> +	}
> +
> +	FIELD_MODIFY(PAC1711_CTRL_ACC_MODE_MASK, &val_u16, info->accumulation_mode);
> +	ret = i2c_smbus_write_word_swapped(client, PAC1711_CTRL_REG_ADDR, val_u16);
> +	if (ret < 0)
> +		return dev_err_probe(dev, ret, "cannot write CONTROL\n");
> +
> +	/* The conversion in progress still uses the active sample mode. */
> +	ret = i2c_smbus_read_word_swapped(client, PAC1711_CTRL_ACT_REG_ADDR);
> +	if (ret < 0)
> +		return dev_err_probe(dev, ret, "cannot read active CONTROL\n");
> +
> +	active_idx = FIELD_GET(PAC1711_CTRL_SAMPLE_MODE_MASK, ret);
> +	if (active_idx >= ARRAY_SIZE(pac1711_samp_rate_map_tbl))
> +		active_idx = PAC1711_SAMP_8SPS;
> +
> +	ret = i2c_smbus_write_byte(client, PAC1711_REFRESH_REG_ADDR);
> +	if (ret < 0)
> +		return dev_err_probe(dev, ret, "cannot send refresh\n");
> +
> +	fsleep(pac1711_compute_wait_time_us(pac1711_samp_rate_map_tbl[active_idx]));
> +	info->snapshot_is_read = true;
> +	pac1711_update_tstamp(info);
> +
> +	/*
> +	 * VACC and ACC_COUNT saturate instead of rolling over, so refresh
> +	 * periodically to avoid losing data.
> +	 */
> +	INIT_DELAYED_WORK(&info->work_chip_refresh, pac1711_work_periodic_refresh);
> +	schedule_delayed_work(&info->work_chip_refresh,
> +			      msecs_to_jiffies(PAC1711_MAX_RFSH_LIMIT_MS));
> +
> +	return devm_add_action_or_reset(dev, pac1711_cancel_delayed_work,
> +					&info->work_chip_refresh);

Can't you use the helper from devm-helpers.h?

> +}

...

> +	ret = pac1711_chip_identify(info);
> +	if (ret == -ENODEV)
> +		info->features = i2c_get_match_data(client);
> +	else if (ret < 0)
> +		return dev_err_probe(dev, ret, "failed to identify chip\n");
> +
> +	if (!info->features)
> +		return dev_err_probe(dev, -EINVAL, "no device data for this chip\n");

ENODATA

But all this sounds non-standard... Why do we need a chip ID for this?
What if one of the HW variant wants the chip_info while having defined chip ID?
(Some mistakes in some chips happen IRL.)

-- 
With Best Regards,
Andy Shevchenko


