Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777045;
	b=gwEx/nfn9vrrMMJSoWNT4kzvNQsCEY7yYrhlFuaDGMQqQlMVD3+gVFnlUrq5hh/vOYb8
	 v3Aus01ZF4PUf6UocYBODHrvZ3wagWB59RCpeIUVHFPhOVT7qybd5ow08KMJQT/JJ95P+
	 RNWOtMGo5xiaG7VCZjN3a+b79DZiVAmR39jUGK9ON1MygYlFAXlZ7xhyWN3IDfghGeCba
	 fwg5lI6D9SRTAELh96J8YhCOPdXAxOts1VVCd0gneCc1gawGFIN0G9UVoNiONY630FH3/
	 7yi34Huie8PB76WBsffAZcFRlGeT28cGkQAchEYHNGyNBQNFtoEPWBWJE/hr/ummUNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777045;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3CorOS8yGNBXutEOlk5sK/RSS4XsA2UKT1frRZboHvw=;
	b=BCmjW8uMcAuHTLskou3Yw/optKEbn5ZqVNSqFS0bhA1OsDoWsZMmvs1YgyW0ntCXI9Mo
	 dEcB8b6hvMPmBOUeaPOEKhYRJe1VSJETyl4bUMUeF6E2kkVbqo7FMy+svrBw2R/yu0Hzr
	 NNFAn0rFHHwygjihlXKsoJghm+XxZyfVr+wz7VrBoiS2oKmSQfJk7NcLJA+xTzWapTwMP
	 a7IBLLVd1+f3p6/KmZVf4dRncAgY58CJiH7VHtj9GHmYtoZp2WB5FwIWNxfcRoN3WbYSE
	 6pD76SvcOSULAMfy9S2MPV2AnOLsJwvVt4v0abuhOj+L2sTQu3enRXGkSJn45G06ruA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="B2A/XZYJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74809606A325;
	Sun, 20 Dec 2026 14:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B2A/XZYJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26AC91F000E8;
	Sun, 20 Dec 2026 14:30:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797777045;
	bh=3CorOS8yGNBXutEOlk5sK/RSS4XsA2UKT1frRZboHvw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=B2A/XZYJEUrUXs/ClrDF/FekcznJ+pJGXy1TOpeRxxcPHNKLJHI48p0ZN9dqkR5Bi
	 tD1DSgTrtUOpdJvZveMYPUxWWVo9WO3DK1ZNfpqdDz9dGgR+bruI+TF8Yjb4RyTiO/
	 eyJfq7tjRqdxd+q0uBea1APWk/u3f85RjK0E+x8VCRM8/Q+mel8PTyOFYoVVeBNVyB
	 G7C+Vr1bQ36THi37Wzkjm79Db79VbjdvahWnyD4lfHnv6IuXuKQ6C6Eo1d1IQr73Yh
	 jDRR+WMRSym6AXR/O7vh+94IvAjNqS0IdOdnPSorQrYCOaxVlUegPDz/ojzKI4AFhS
	 na9NOz2Q6Ga4A==
Date: Sun, 20 Dec 2026 14:30:35 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Bruce Tsao via B4 Relay <devnull+bruce.tsao.analog.com@kernel.org>
Cc: bruce.tsao@analog.com, Michael Hennerich <Michael.Hennerich@analog.com>,
 Philipp Zabel <p.zabel@pengutronix.de>, linux-iio@vger.kernel.org, David
 Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux@analog.com
Subject: Re: [PATCH v2 4/4] iio: dac: ad5758: add support for AD5413
Message-ID: <20261220143035.3c3a7291@jic23-hlaptop>
In-Reply-To: <20261220-ad5413-upstream-v2-4-d4ec64d1431c@analog.com>
References: <20261220-ad5413-upstream-v2-0-d4ec64d1431c@analog.com>
	<20261220-ad5413-upstream-v2-4-d4ec64d1431c@analog.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 20 Dec 2026 01:20:08 +0800
Bruce Tsao via B4 Relay <devnull+bruce.tsao.analog.com@kernel.org> wrote:

> From: Bruce Tsao <bruce.tsao@analog.com>
> 
> The AD5413 is a single-channel, 14-bit current and voltage output DAC
> with the register map and the SPI protocol of the AD5758. The
> differences handled here:
> 
> - 14-bit resolution; the DAC code is left-justified in the 16-bit
>   register field.
> - No dc-to-dc converter. The output function is selected with
>   adi,ch-func and each function has one range, +/-10.5 V or 0 mA to
>   24 mA.
> - The SPI CRC is enabled after reset and is kept enabled, so every
>   frame carries a CRC-8. The CRC of the readback frame is not checked,
>   because it covers the live FAULT pin status. The AD5758 keeps the
>   CRC disabled as before.
> - The reset line is handled through the reset controller framework,
>   with the software reset as fallback.
> - The avdd1, avdd2, avss and vlogic supplies are enabled at probe.
> - The DAC input register is written before the output is enabled, with
>   the code for 0 V or 0 mA. The data sheet asks for this write in the
>   power-up sequence; without it the output on the evaluation board was
>   -10.69 V or 25.72 mA until the first write from user space. The
>   AD5758 sequence is not changed.
> 
> The parsing of adi,slew-time-us moves into a helper, as the property
> applies to both devices.
> 
> Signed-off-by: Bruce Tsao <bruce.tsao@analog.com>
Various comments inline.  Whilst I tried to not repeat too much of what
Andy said there may be some duplicates!

Jonathan

> diff --git a/drivers/iio/dac/ad5758.c b/drivers/iio/dac/ad5758.c
> index b88e1b1e528c..8199a9c37270 100644
> --- a/drivers/iio/dac/ad5758.c
> +++ b/drivers/iio/dac/ad5758.c
> @@ -1,17 +1,20 @@
>  // SPDX-License-Identifier: GPL-2.0
>  /*
> - * AD5758 Digital to analog converters driver
> + * AD5758 and AD5413 Digital to analog converters driver
>   *
>   * Copyright 2018 Analog Devices Inc.
>   *
> - * TODO: Currently CRC is not supported in this driver
> + * TODO: Currently CRC is not supported for the AD5758
>   */
>  #include <linux/bsearch.h>
> +#include <linux/crc8.h>
>  #include <linux/delay.h>
>  #include <linux/kernel.h>
>  #include <linux/math64.h>
>  #include <linux/module.h>
>  #include <linux/property.h>
> +#include <linux/regulator/consumer.h>
> +#include <linux/reset.h>
>  #include <linux/spi/spi.h>
>  #include <linux/unaligned.h>
>  #include <linux/gpio/consumer.h>
> @@ -19,6 +22,8 @@
>  #include <linux/iio/iio.h>
>  #include <linux/iio/sysfs.h>
>  
> +#include <dt-bindings/iio/addac/adi,ad74413r.h>
> +
>  /* AD5758 registers definition */
>  #define AD5758_NOP				0x00
>  #define AD5758_DAC_INPUT			0x01
> @@ -91,19 +96,47 @@
>  #define AD5758_WR_FLAG_MSK(x)		(0x80 | ((x) & 0x1F))
>  
>  #define AD5758_FULL_SCALE_MICRO	65535000000ULL
> +#define AD5413_FULL_SCALE_MICRO	16383000000ULL

Use some the multipliers to reduce zeros that need counting.  MICRO_PER_...


> +
> +/* CRC-8 polynomial x^8 + x^2 + x + 1 */
> +#define AD5758_CRC8_POLY	0x07

Just put that inline at the call. It's not much use having the define.

> @@ -712,12 +803,64 @@ static int ad5758_find_out_range(struct ad5758_state *st,
>  	return -EINVAL;
>  }
>  
> +static void ad5758_parse_slew_time(struct ad5758_state *st)
> +{
> +	unsigned int tmp;
> +	int ret;
> +
> +	ret = device_property_read_u32(&st->spi->dev, "adi,slew-time-us", &tmp);
> +	if (ret) {
> +		dev_dbg(&st->spi->dev, "Missing \"slew-time-us\" property\n");
> +		st->slew_time = 0;

Use a device_property_present() check for this. There are lots of other
possible errors that we want to return error on that aren't simply it isn't
there and we should use the default.

> +	} else {
> +		st->slew_time = tmp;
> +	}
> +}
> +
> +static int ad5758_parse_ch_func(struct ad5758_state *st)
> +{
> +	int ret;
> +
> +	ret = device_property_read_u32(&st->spi->dev, "adi,ch-func",
> +				       &st->ch_func);
> +	if (ret)
> +		return dev_err_probe(&st->spi->dev, ret,
> +				     "Missing \"ch-func\" property\n");

It failed but we have no idea if that is is because it was missing.
Might be there, but not a u32 for instance.

> +
> +	switch (st->ch_func) {
> +	case CH_FUNC_VOLTAGE_OUTPUT:
> +		st->out_range = st->chip->voltage_range;
> +		return 0;
> +	case CH_FUNC_CURRENT_OUTPUT:
> +		st->out_range = st->chip->current_range;
> +		return 0;
> +	default:
> +		return dev_err_probe(&st->spi->dev, -EINVAL,
> +				     "Invalid \"ch-func\" value %u\n",
> +				     st->ch_func);
> +	}
> +}

>  
> @@ -789,15 +924,17 @@ static int ad5758_init(struct ad5758_state *st)
>  {
>  	int regval, ret;
>  
> -	st->gpio_reset = devm_gpiod_get_optional(&st->spi->dev, "reset",
> -						 GPIOD_OUT_HIGH);
> -	if (IS_ERR(st->gpio_reset))
> -		return PTR_ERR(st->gpio_reset);
> +	if (!st->chip->reset_use_reset_ctrl) {
> +		st->gpio_reset = devm_gpiod_get_optional(&st->spi->dev, "reset",
> +							 GPIOD_OUT_HIGH);

Andy raised this. Flip to the reset controller approach with fallback to software
reset.  If it turns out there is a corner case this breaks on the older device
(would probably be a path to getting that hardware wedged so software reset isn't enough)
then we can strengthen the Kconfig dependencies to ensure we have the reset stuff
available.

> +		if (IS_ERR(st->gpio_reset))
> +			return PTR_ERR(st->gpio_reset);
> +	}
>  
>  	/* Disable CRC checks */
>  	if (!st->chip->uses_crc) {
>  		ret = ad5758_crc_disable(st);
> -		if (ret < 0)
> +		if (ret)
>  			return ret;
>  	}
>  
> @@ -809,7 +946,7 @@ static int ad5758_init(struct ad5758_state *st)
>  	/* Disable CRC checks */
>  	if (!st->chip->uses_crc) {
>  		ret = ad5758_crc_disable(st);
> -		if (ret < 0)
> +		if (ret)
>  			return ret;
>  	}
>  
> @@ -830,12 +967,12 @@ static int ad5758_init(struct ad5758_state *st)
>  	if (st->chip->has_dcdc) {
>  		/* Set the dc-to-dc current limit */
>  		ret = ad5758_set_dc_dc_ilim(st, st->dc_dc_ilim);
> -		if (ret < 0)
> +		if (ret)
>  			return ret;
>  
>  		/* Configure the dc-to-dc controller mode */
>  		ret = ad5758_set_dc_dc_conv_mode(st, st->dc_dc_mode);
> -		if (ret < 0)
> +		if (ret)
>  			return ret;

These look like worthy cleanup, but need to be in a precursor patch.

>  	}
>  
> @@ -856,6 +993,15 @@ static int ad5758_init(struct ad5758_state *st)
>  	if (ret < 0)
>  		return ret;
>  
> +	if (st->chip->write_dac_before_enable) {
> +		/* Without this write the output is wrong until the first one */
> +		ret = ad5758_spi_reg_write(st, AD5758_DAC_INPUT,
> +					   ad5758_zero_code(st) <<
> +					   ad5758_data_shift(st));

I'd go long on the line above.  We are a bit flexible in IIO these
days and where readability is improved it is fine to go above 80 chars.

> +		if (ret)
> +			return ret;
> +	}
> +
>  	/* Enable VIOUT */
>  	return ad5758_spi_write_mask(st, AD5758_DAC_CONFIG,
>  				     AD5758_DAC_CONFIG_OUT_EN_MSK,
> @@ -894,11 +1040,23 @@ static int ad5758_probe(struct spi_device *spi)
>  	if (ret < 0)
>  		return ret;
>  
> -	if (st->dc_dc_mode == AD5758_DCDC_MODE_DPC_VOLTAGE)
> +	if (ad5758_is_voltage_out(st))
>  		indio_dev->channels = ad5758_voltage_ch;
>  	else
>  		indio_dev->channels = ad5758_current_ch;
>  
> +	if (st->chip->num_supplies) {

I suspect with the older part having supplies this will go away as both
will need to call this stuff.

> +		ret = devm_regulator_bulk_get_enable(&spi->dev,
> +						     st->chip->num_supplies,
> +						     st->chip->supply_names);
> +		if (ret)
> +			return dev_err_probe(&spi->dev, ret,
> +					     "Failed to enable supplies\n");
> +	}
> +
> +	if (st->chip->uses_crc)
> +		crc8_populate_msb(ad5758_crc8_table, AD5758_CRC8_POLY);

If you have multiple instances of the device, one happens here?
There is the ONCE framwork to deal with these effectively static tables
that we runtime initialize.

> +
>  	ret = ad5758_init(st);
>  	if (ret < 0) {
>  		dev_err(&spi->dev, "AD5758 init failed\n");
> @@ -913,17 +1071,46 @@ static const struct ad5758_chip_info ad5758_chip_info = {
>  	.realbits = 16,
>  	.full_scale_micro = AD5758_FULL_SCALE_MICRO,
>  	.has_dcdc = true,
> -	.uses_crc = false,

Feels spurious..  If you want to rely on it being zero due to c structure init
rules, then push that to the patch that introduces it.  I think it probably adds
just enough 'documentation' value to keep it here though.


> +};
> +
> +static const char * const ad5413_supply_names[] = {
> +	"avdd1",
> +	"avdd2",
> +	"avss",
> +	"vlogic",
> +};
> +
> +static const struct ad5758_chip_info ad5413_chip_info = {
> +	.name = "ad5413",
> +	.realbits = 14,
> +	.full_scale_micro = AD5413_FULL_SCALE_MICRO,
> +	.uses_crc = true,
> +	.reset_use_reset_ctrl = true,
> +	.write_dac_before_enable = true,
> +	.supply_names = ad5413_supply_names,
> +	.num_supplies = ARRAY_SIZE(ad5413_supply_names),
> +	.voltage_range = {
> +		.reg = AD5758_RANGE_PLUSMINUS_10V,
> +		.min = -10500000,
> +		.max = 10500000,
> +	},
> +	.current_range = {
> +		.reg = AD5758_RANGE_0mA_24mA,
> +		.min = 0,
> +		.max = 24000,
> +	},
>  };
>  
>  static const struct spi_device_id ad5758_id[] = {
>  	{ .name = "ad5758", .driver_data = (kernel_ulong_t)&ad5758_chip_info },
> +	{ .name = "ad5413", .driver_data = (kernel_ulong_t)&ad5413_chip_info },
>  	{ }
>  };
>  MODULE_DEVICE_TABLE(spi, ad5758_id);
>  
>  static const struct of_device_id ad5758_of_match[] = {
>  	{ .compatible = "adi,ad5758", .data = &ad5758_chip_info },
> +	{ .compatible = "adi,ad5413", .data = &ad5413_chip_info },

Numeric order for these tables.

>  	{ }
>  };
