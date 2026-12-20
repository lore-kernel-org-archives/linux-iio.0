Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764459;
	b=VDJXxynLJcKX2Ftq+R4Efef9jkScVWeWc/XcDHlvs5pNBebDG7G3zFadnOZIb1zNiY4r
	 pil7z4IfQdSSLinwV4eWLucgU/XkeIVomgkb5TcC5AQDDGE14S8nhdxDHS3A0bLqu7QTZ
	 YiAcptkD3RQhBX+LmykcDNOfjCRd8ZJ5Mi76KINK42JMUJFluCZQiKZoi6pq9/84S1bPM
	 eHVvC8DManGnh8gjtQUlOZAqq/jx0liArthyrF7vE7dTfOIKIoZSSKjaRne8+qiO8lp20
	 Ves1DFQKvjtRtDN8xSjZM52ebjB2wmgkZiyb/TQeb+S7qnsJCrdPrvhX44KL7fYbSlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764459;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=piDsoBG2/oSOrbnno2PIkyYUdJ0HMXiqG1uZJ6AIBuc=;
	b=tdNZa5+60GqyVR87TEZSDkOMa2PLjNprPV13Bv4yiizm2p+Irds34rgfdRkw6NxF10+u
	 qoNkuH/M2v0kkQw5Cg6/bv3jojmwBSgX9CBaLYFotFOz8bomJEwbn2ZgNDNHY+h0FDQ8e
	 gd7OH0QkcBb69rxElQYRtDkTlFCF2jLpUgJbfS3IPE2NiZAVmjikeEFptwvHt8aSqbUPr
	 BpJuGGv6IaYPnanpTtIXY0Ngq51SRaIv3tZcxKWJAxC3Cp7pi7PamtN1gepI+e2ZDSLRW
	 CMRAHqVgMC2Htl1KBfNSh8CJkoqiCM2aR4Xomz9fL5zg8n+W+L5zE1p0RLbPBInngog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VXXMZJ6k;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27378606A31A;
	Sun, 20 Dec 2026 11:00:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27378606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VXXMZJ6k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797764459; x=1829300459;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=piDsoBG2/oSOrbnno2PIkyYUdJ0HMXiqG1uZJ6AIBuc=;
  b=VXXMZJ6kpX2aR9c2U6pxuO2egikzA31mwzfjiSam5CP2Del1O+hzaKqS
   qRTR1wsde1Hhv6LIjpASqdfPhlDdkm8x/Opw3BNZivpbAobWpKI6CYssf
   vs5SiqV/Avz5NJN8FFGDPPnyQDKqIjcIJF3kKnRfRMskFi2tOvMHCl+15
   59itY8FsNH/m2ytcF9ITMzvjTosxveiKacrn1w32ecUyVXw0hBqGlwS2w
   eeGbq/JHAbJVxRZkODsaC7ovXo9sLTW0qfAEW2q40Hd2IT2B/jOobAX0v
   vOOFTUsQo5ed9gRbTbhlBFj/E9omujxDTdEpcVncEoxluRdxUaNVCsUlE
   Q==;
X-CSE-ConnectionGUID: 7ASOwnBLTiazNbSLr5+t8Q==
X-CSE-MsgGUID: Ebckdyd5SneEsBqJq/P89Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6865140"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6865140"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 03:00:58 -0800
X-CSE-ConnectionGUID: YkTk8KCXToWQ6xHQi7AvDw==
X-CSE-MsgGUID: l+gNqqtGS2q0C0XEg27PVA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18175177"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.48])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 03:00:53 -0800
Date: Sun, 20 Dec 2026 13:00:51 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: bruce.tsao@analog.com
Cc: Jonathan Cameron <jic23@kernel.org>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Philipp Zabel <p.zabel@pengutronix.de>, linux-iio@vger.kernel.org,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux@analog.com
Subject: Re: [PATCH v2 4/4] iio: dac: ad5758: add support for AD5413
Message-ID: <aye1Y3fSy4EvO_pX@ashevche-desk.local>
References: <20261220-ad5413-upstream-v2-0-d4ec64d1431c@analog.com>
 <20261220-ad5413-upstream-v2-4-d4ec64d1431c@analog.com>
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
In-Reply-To: <20261220-ad5413-upstream-v2-4-d4ec64d1431c@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 20, 2026 at 01:20:08AM +0800, Bruce Tsao via B4 Relay wrote:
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

...

>  config AD5758
> -	tristate "Analog Devices AD5758 DAC driver"
> +	tristate "Analog Devices AD5758 and AD5413 DAC driver"

> - * AD5758 Digital to analog converters driver
> + * AD5758 and AD5413 Digital to analog converters driver

> -MODULE_DESCRIPTION("Analog Devices AD5758 DAC");
> +MODULE_DESCRIPTION("Analog Devices AD5758 and AD5413 DAC");

Make these three texts the very similar. Also keep the list ordered, but the
preference to have something "and similar" instead of listing all of them in a
short line.


>  	depends on SPI_MASTER
> +	select CRC8
>  	help
> -	  Say yes here to build support for Analog Devices AD5758 single channel
> -	  Digital to Analog Converter.
> +	  Say yes here to build support for Analog Devices AD5758 and AD5413
> +	  single channel Digital to Analog Converters.

See how we do recently in the drivers that gained a support of new chips.
We list them like one per line with some crucial details, for hypothetical
example,

	  Say yes here to build support for Analog Devices single channel
	  Digital to Analog Converters:

	  - AD5413 (CRC, ...)
	  - AD5758 (...)

>  	  To compile this driver as a module, choose M here: the
>  	  module will be called ad5758.

...

> +/**
> + * struct ad5758_chip_info - chip specific information
> + * @name:		device name
> + * @realbits:		DAC resolution in bits
> + * @full_scale_micro:	full scale DAC code multiplied by 1000000, used for the
> + *			slew rate calculation
> + * @has_dcdc:		the device has a dc-to-dc converter
> + * @uses_crc:		the SPI frames carry a CRC
> + * @reset_use_reset_ctrl: the reset line is handled by a reset controller
> + * @write_dac_before_enable: the DAC code is written before the output is
> + *			enabled
> + * @supply_names:	names of the supplies to enable
> + * @num_supplies:	number of entries in @supply_names
> + * @voltage_range:	fixed voltage output range, for devices without a
> + *			dc-to-dc converter
> + * @current_range:	fixed current output range, for devices without a
> + *			dc-to-dc converter
> + */
>  struct ad5758_chip_info {
>  	const char *name;
>  	u8 realbits;
>  	u64 full_scale_micro;
>  	bool has_dcdc;
>  	bool uses_crc;
> -};
> -
> -struct ad5758_range {
> -	int reg;
> -	int min;
> -	int max;
> +	bool reset_use_reset_ctrl;
> +	bool write_dac_before_enable;
> +	const char * const *supply_names;
> +	unsigned int num_supplies;
> +	struct ad5758_range voltage_range;
> +	struct ad5758_range current_range;
>  };

So, the kernel-doc should be started gradually in the first patch that adds
the chip_info. Then in the following patches you extend that.

Also when modifying data structures always check with `pahole`.

...

> -	ad5758_spi_fill_frame(st->d8[0], AD5758_TWO_STAGE_READBACK_SELECT,
> +	ad5758_spi_fill_frame(st, st->d8[0], AD5758_TWO_STAGE_READBACK_SELECT,
>  			      addr);

Still a single line is okay.

> -	ad5758_spi_fill_frame(st->d8[1], AD5758_NOP, 0);
> +	ad5758_spi_fill_frame(st, st->d8[1], AD5758_NOP, 0);

...

>  static int ad5758_reset(struct ad5758_state *st)
>  {

	struct device *dev = &st->spi->dev;

> +	if (st->chip->reset_use_reset_ctrl) {
> +		struct reset_control *reset;
> +		int ret;
> +
> +		reset = devm_reset_control_get_optional_exclusive(&st->spi->dev,
> +								  NULL);

		reset = devm_reset_control_get_optional_exclusive(dev, NULL);

> +		if (IS_ERR(reset))
> +			return dev_err_probe(&st->spi->dev, PTR_ERR(reset),
> +					     "Failed to get reset control\n");

			return dev_err_probe(dev, PTR_ERR(reset),
					     "Failed to get reset control\n");

...and so on...


> +		if (!reset)
> +			return ad5758_soft_reset(st);
> +
> +		ret = reset_control_assert(reset);
> +		if (ret)
> +			return ret;
> +
> +		/* Minimum RESET pulse width low is 5 us (t15 in the datasheet) */
> +		fsleep(100);
> +
> +		ret = reset_control_deassert(reset);
> +		if (ret)
> +			return ret;
> +
> +		/* No SPI access within 100 us of a reset (t17 in the datasheet) */
> +		fsleep(100);
> +
> +		return 0;
> +	}

...

> +	return div_s64(-(s64)min * (1 << st->chip->realbits), max - min);

Hmm... this is interesting. Can we rather have some other temporary variables
(and better not name them as 'max' and 'min' because it clashes with macros
 from minmax.h) and assign negative value there?

...

>  	case IIO_CHAN_INFO_RAW:
> -		if (val < 0 || val > (1 << st->chip->realbits) - 1)
> +		if (val < 0 || val >= BIT(st->chip->realbits))
>  			return -EINVAL;

Yes, make this happen in the previous patch.

...

> +static void ad5758_parse_slew_time(struct ad5758_state *st)
> +{

	const char *propname = "adi,slew-time-us";
	struct device *dev = &st->spi->dev;

> +	unsigned int tmp;
> +	int ret;
> +
> +	ret = device_property_read_u32(&st->spi->dev, "adi,slew-time-us", &tmp);

	ret = device_property_read_u32(dev, propname, &tmp);

> +	if (ret) {

> +		dev_dbg(&st->spi->dev, "Missing \"slew-time-us\" property\n");

		dev_dbg(dev, "Missing \"%s\" property\n", propname);

> +		st->slew_time = 0;
> +	} else {
> +		st->slew_time = tmp;
> +	}
> +}

Same approach may be used elsewhere for the consistency.

...

> +	if (!st->chip->reset_use_reset_ctrl) {
> +		st->gpio_reset = devm_gpiod_get_optional(&st->spi->dev, "reset",
> +							 GPIOD_OUT_HIGH);
> +		if (IS_ERR(st->gpio_reset))
> +			return PTR_ERR(st->gpio_reset);
> +	}

Why can't we rely on reset framework completely? As Jonathan said elsewhere
since the chip has SW reset capability, we may switch to reset APIs without
requiring reset-gpio driver to be enabled.

...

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
>  	}

This should be a separate patch.

>  static const struct spi_device_id ad5758_id[] = {
>  	{ .name = "ad5758", .driver_data = (kernel_ulong_t)&ad5758_chip_info },
> +	{ .name = "ad5413", .driver_data = (kernel_ulong_t)&ad5413_chip_info },

Keep it sorted.

>  	{ }
>  };
>  MODULE_DEVICE_TABLE(spi, ad5758_id);
>  
>  static const struct of_device_id ad5758_of_match[] = {
>  	{ .compatible = "adi,ad5758", .data = &ad5758_chip_info },
> +	{ .compatible = "adi,ad5413", .data = &ad5413_chip_info },
>  	{ }

Ditto.

>  };

-- 
With Best Regards,
Andy Shevchenko


