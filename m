Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798885352;
	b=AMsObXySQwrtso8wjy8dyofFRYdtYsv6IKqMTZEzWc+YD2IBVZn1P7/biaso+PFnbl46
	 Gl6IDNlWPYKYeJt6EIDZDfUKRFzG7sSGlhaBQf75bBQvabsQBeBNdS2+L97M1g2TzOng6
	 K5saqOyY91/7n0uOLxJyrV7y7HuyaqXhKzCWrPDsSDfxgBN9HWPFrOnw0OZaFuwBpyImB
	 VM92LTsjPVXrkTItCvrKeixdPvIVKagfIV29h870OZmuBV3b0n0rwzxdxhrM40ub6lKip
	 SKd0AAH42gdEwHRSRgvH4gpbXETcFTs/uJvWaUw50dtI4fmho57FMxBfC24Q/HwqZXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798885352;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5UDzYZvIFHCXZLwBOCJdFsMjSUJUQXqy8HyHIOob7Ks=;
	b=JytlCyROGdW2Z9QX6+DYDBIloPYseyYADahD+r0sKueLy3C978wL75vnHRGD8Y2tXkrI
	 aXP4Y7f0StBsyzD/dypDBIpa2AtIcuigBDydsX+WR4lS/PDAq+aez6Dd66RClR+VJjBpJ
	 X+seNomSji8YDzikYM5BSL8eCSAIbFqmgn1oabnJZ77a0X9L/EiZSc7PIBxQ4IqQE4dRk
	 sJSeH4ImzkF5XeGiHGdigyg0I4+qtXPONy4WEoZfCTqM53kX1JgNBv0BD2gO+6nXW/LK8
	 RVQrpyChYrjKZB5Yp3O5GbB/JixFczmR3wuVRKm1BnKsc1oaXP7Yz9+bylyrd1wk1hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ASXae8rI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8542606A31F;
	Sat,  2 Jan 2027 10:22:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ASXae8rI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 560701F000C4;
	Sat,  2 Jan 2027 10:22:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798885352;
	bh=5UDzYZvIFHCXZLwBOCJdFsMjSUJUQXqy8HyHIOob7Ks=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ASXae8rICI290GxfClvBSC1yc0WW8hwGkzcqwZInRgpkzJydkzP/PMB3zaq3hTlLp
	 2LLk5S/yeVtsekwKRYXarNFUiq18Ium+xDdBq6ngayRjt4NahUFDF8sLyon20hsxw2
	 F1PI5xSineP4bcGvWeDQqP2aQc1ihQl6wT1fFRcCcijLp8EqoKUzbSCYl0NQKOx/9K
	 doj56cW14H88SKK+xnm5KUto97C1ypn2QjVq3cA6UzUGCZBYslNQeNt9ffOqhBAdEt
	 qSX5MsobCpEGUf++8R7HuzClqfCN5zfdpO+ev/jBKCcGeNbbssbNGGDMB52y7AIYhL
	 nO+2ibyTaFNkw==
Date: Sat, 2 Jan 2027 10:22:24 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Yu-Ti Kuo <yuti@eastwillow.dev>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, Marc Titinger
 <mtitinger@baylibre.com>
Subject: Re: [PATCH 3/3] iio: adc: ina2xx: Use regmap_fields for config
Message-ID: <20270102102224.76fac538@jic23-hlaptop>
In-Reply-To: <20270101034835.3000344-4-yuti@eastwillow.dev>
References: <20270101034835.3000344-1-yuti@eastwillow.dev>
	<20270101034835.3000344-4-yuti@eastwillow.dev>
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

On Fri,  1 Jan 2027 11:48:32 +0800
Yu-Ti Kuo <yuti@eastwillow.dev> wrote:

> Replace INA219_DEFAULT_BRNG (1, the hardwaregain denominator) and the
> hardcoded 16/32 bus voltage range values with INA219_VBUS_RANGE_16V,
> INA219_VBUS_RANGE_32V, and INA219_DEFAULT_RANGE_VBUS. Userspace
> hardwaregain input/output stays 1 or 2 unchanged.
> 
> Fix the INA226_DEFAULT_IT typo (1110 -> 1100 us) so the default values
> match INA219_CONFIG_DEFAULT (0x399F) and INA226_CONFIG_DEFAULT (0x4327).
> 
> Replace the manual INA2XX_CONFIG bit masks and shifts with per-family
> reg_field tables in ina2xx_config[], aliasing F_PGA to F_AVG so the
> arrays stay dense for devm_regmap_field_bulk_alloc().
> 
> Update the config setters to call regmap_field_write() before updating
> chip->* fields so a failed I2C write does not leave stale cached state,
> and let invalid writes in ina2xx_write_raw() return -EINVAL before
> touching I2C.

I was thinking maybe enabling regcache would be simpler, but perhaps
it isn't worth it given how few registers this device has.

A few minor comments inline.

> 
> Allocate chip->fields in ina2xx_probe(), initialize the cached defaults
> directly instead of calling the setters before ina2xx_init(), and use
> regmap_field_write(chip->fields[F_MODE], 0) in ina2xx_remove().
> 
> Signed-off-by: Yu-Ti Kuo <yuti@eastwillow.dev>
> ---
> Compile-tested with ARCH=arm64 W=1 (0 warnings) stacked atop patches
> 1 and 2 and tested on Orange Pi 5 Plus (RK3588) i2c-5 with TI INA219
> (0x40), INA226 (0x41), and INA236B (0x48): probe defaults matched
> 0x399F (532 us) and 0x4327 (1100 us, avg=4), non-default sysfs writes
> matched CONFIG readbacks, invalid writes returned -EINVAL, and raw
> plus 4ch+ts buffered capture passed.
> 
> Note: this series keeps the existing REGCACHE_NONE configuration, so
> ina2xx_is_volatile_reg() is intentionally left unchanged.
> 
>  drivers/iio/adc/ina2xx-adc.c | 212 ++++++++++++++++++-----------------
>  1 file changed, 109 insertions(+), 103 deletions(-)
> 
> diff --git a/drivers/iio/adc/ina2xx-adc.c b/drivers/iio/adc/ina2xx-adc.c
> index c0d6ab8e54a3..6798e91a7ae7 100644
> --- a/drivers/iio/adc/ina2xx-adc.c
> +++ b/drivers/iio/adc/ina2xx-adc.c
> @@ -48,43 +48,30 @@
>  /* settings - depend on use case */
>  #define INA219_CONFIG_DEFAULT           0x399F	/* PGA=1/8, BRNG=32V */
>  #define INA219_DEFAULT_IT		532
> -#define INA219_DEFAULT_BRNG             1   /* 32V */
> +#define INA219_VBUS_RANGE_16V           16
> +#define INA219_VBUS_RANGE_32V           32

I'd rename the variable where this is used to include the units
then just use the values inline.

> +#define INA219_DEFAULT_RANGE_VBUS       INA219_VBUS_RANGE_32V
>  #define INA219_DEFAULT_PGA              125 /* 1000/8 */
>  #define INA226_CONFIG_DEFAULT           0x4327
>  #define INA226_DEFAULT_AVG              4
> -#define INA226_DEFAULT_IT		1110
> +#define INA226_DEFAULT_IT		1100


> @@ -498,7 +513,6 @@ static int ina2xx_write_raw(struct iio_dev *indio_dev,
>  			    int val, int val2, long mask)
>  {
>  	struct ina2xx_chip_info *chip = iio_priv(indio_dev);
> -	unsigned int config, tmp;
>  	int ret;
>  
>  	if (iio_buffer_enabled(indio_dev))
> @@ -506,15 +520,9 @@ static int ina2xx_write_raw(struct iio_dev *indio_dev,
>  
>  	mutex_lock(&chip->state_lock);

Switching this to guard(mutex)(&chip->state_lock);
whilst you are here would allow direct returns an errors 
and generally simpler code flow.

It would require various if (ret) return ret; to be added but better
to make it clear where errors are handled than have that if (!ret) dance
and the end.

>  
> -	ret = regmap_read(chip->regmap, INA2XX_CONFIG, &config);
> -	if (ret)
> -		goto err;
> -
> -	tmp = config;
> -
>  	switch (mask) {
>  	case IIO_CHAN_INFO_OVERSAMPLING_RATIO:
> -		ret = ina226_set_average(chip, val, &tmp);
> +		ret = ina226_set_average(chip, val);
>  		break;
>  
>  	case IIO_CHAN_INFO_INT_TIME:
> @@ -522,19 +530,15 @@ static int ina2xx_write_raw(struct iio_dev *indio_dev,
>  		case ina226:
>  		case ina236:
>  			if (chan->address == INA2XX_SHUNT_VOLTAGE)
> -				ret = ina226_set_int_time_vshunt(chip, val2,
> -								 &tmp);
> +				ret = ina226_set_int_time_vshunt(chip, val2);
>  			else
> -				ret = ina226_set_int_time_vbus(chip, val2,
> -							       &tmp);
> +				ret = ina226_set_int_time_vbus(chip, val2);
>  			break;
>  		case ina219:
>  			if (chan->address == INA2XX_SHUNT_VOLTAGE)
> -				ret = ina219_set_int_time_vshunt(chip, val2,
> -								 &tmp);
> +				ret = ina219_set_int_time_vshunt(chip, val2);
>  			else
> -				ret = ina219_set_int_time_vbus(chip, val2,
> -							       &tmp);
> +				ret = ina219_set_int_time_vbus(chip, val2);
>  			break;
>  		default:
>  			ret = -EINVAL;
> @@ -544,18 +548,15 @@ static int ina2xx_write_raw(struct iio_dev *indio_dev,
>  	case IIO_CHAN_INFO_HARDWAREGAIN:
>  		if (chan->address == INA2XX_SHUNT_VOLTAGE)
>  			ret = ina219_set_vshunt_pga_gain(chip, val * 1000 +
> -							 val2 / 1000, &tmp);
> +							 val2 / 1000);

Fine to go longer on this line for readability.

>  		else
> -			ret = ina219_set_vbus_range_denom(chip, val, &tmp);
> +			ret = ina219_set_vbus_range_denom(chip, val);
>  		break;
>  
>  	default:
>  		ret = -EINVAL;
>  	}
>  
> -	if (!ret && (tmp != config))
> -		ret = regmap_write(chip->regmap, INA2XX_CONFIG, tmp);
> -err:
>  	mutex_unlock(&chip->state_lock);
>  
>  	return ret;

