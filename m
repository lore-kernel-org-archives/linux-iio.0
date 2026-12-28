Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798487069;
	b=RulKgPTByBkNhfhIkGksf1mIPGc6QIYxmDszBwt6rVTy7xYNo/FKHdCY2x7Qc+/1XPns
	 n3KGL5HfT6sBJukhYrNrE4UNm0ZizmhxB4X1yEJmLsXS0WJVc7idCvVC1YFN9Xd221l7t
	 XiDgHPblBYWS100xwgwDTgEQbpiwczmfE94BmIMU8b+9HfJpbXhISnQWlKS0Ywh3L8gzV
	 /2SBHR/KPeDin5qmIqHt3JWUcR+fHTCJ6E+9F6NxImvHFcJi44/D9Y2w8BzMk7v+/y7NX
	 OYqJup792H5qigxh7SxzDazC0tPDxJ53zHKoL08jbi2zaQrysB5dXuVnrrzL7v23EEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798487069;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=L2BcN2871Mnl18YkNBwmTPXzJWg+FarVe7ZmNsqAXBU=;
	b=klS78iZd1TZXRhje5WNubjbp5oR1hX8JpLrlF0x53taCLQe/tQgZhc1r73ZBIhgJfcdd
	 hSCQ9oMcihjzOsHjaGCM1GQcJL+55eYIznjthF6jkBx76I67g09yN+sWg3HHYhenp5CfK
	 Es7TBKIqtCO1y8DjLP+j2uYJr7fVKJ81gTopJSIBOdyKktCfn22o2gxaRh1Sk44dubJkY
	 rsdUucspz7siHZrh1wzRljm4eqjMu8wtokVtfa+M8nrtnJDiPSQr8+26F97XSbDoKApxP
	 VkxjZK+Il59yW2UbgOSagCvhlxJYptnAy048IaOa1Mks2cc+xagNcBjphXJX4JHFuFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXsa6S7U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60C27606A682;
	Mon, 28 Dec 2026 19:44:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXsa6S7U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 204441F000D9;
	Mon, 28 Dec 2026 19:44:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798487069;
	bh=L2BcN2871Mnl18YkNBwmTPXzJWg+FarVe7ZmNsqAXBU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=cXsa6S7UI+YHTkXGpLOMY9q1wjsixg1XAVIdKlfV69sFLIXMAHh4jGgvR0IlPn/pD
	 m5Jc0fM8yq2FuJ1QUjn9O6R601XpaXm1/bC5kKBL9QxjLnNfIKkR2vlWQqLpJBMQqG
	 0aaX8MzwbLBIsLFXpzm0xo+7XLkmJJD6demxQnW/NyF7YnSbp1tEOqRXQ5p6sB9FxZ
	 WhhkwZ7x5VumJivL3VuZmivPJGcaRNlE56xOQqDLHj3skZvm4YJqCkmxVnhEuOO5Ah
	 R+DGJLqnOz4PGdNBPDcAU81v3EEykKnn+aPzmNK1aKHBiS90a0KW9BH6wUCX3q1zS+
	 MDFaMIdeb38Nw==
Date: Mon, 28 Dec 2026 19:44:22 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Chang Yu <marcus.yu.56@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: light: as7343: add support for configurable gain
Message-ID: <20261228194422.1ef3f5bf@jic23-hlaptop>
In-Reply-To: <20261216055253.33825-1-marcus.yu.56@gmail.com>
References: <20261216055253.33825-1-marcus.yu.56@gmail.com>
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

On Tue, 15 Dec 2026 21:52:53 -0800
Chang Yu <marcus.yu.56@gmail.com> wrote:

> The AS7343 sensor supports 13 gain settings ranging from 0.5x to
> 2048x, controlled by the AGAIN bits of the CFG1 register. The driver
> currently hardcodes the gain to 64x during device setup and does not
> expose it to userspace.
> 
> Implement IIO_CHAN_INFO_HARDWAREGAIN for reading and writing the gain,
> along with the corresponding available attribute listing all supported
> values. The gain is calculated as 2^(AGAIN - 1), with AGAIN values
> from 0 to 12.

Does changing the gain result in a change in values read for each channel.
I.e. If I double gain does the _raw value halve? If so they should be handled
via scale.  Now this gets complicated as when you add integration time that
will likely have a similar affect.  The GTS helpers in IIO are there to help
with this complexity. Note that they are applicable to _SCALE and _INTEGRATION_TIME
though sometimes hardware gain is exposed as a read only control.

There are a few light sensor drivers where hardware gain is writable but those
all also update scale.

Note that the exact meaning of scale is complex for intensity channels but none
the less it is expected that if it doubles then the raw values will halve.

For this reason I'd suggesting bringing in both gain and integration time in one
patch and looking at whether the gts helpers will work for you.

A few comments inline.

Jonathan


> 
> Store the CFG1 register value in the driver's private data so that the
> current gain can be reported without issuing an I2C read on each query.
> 
> Signed-off-by: Chang Yu <marcus.yu.56@gmail.com>
> ---
>  drivers/iio/light/as7343.c | 164 ++++++++++++++++++++++++++++++++++++-
>  1 file changed, 160 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/iio/light/as7343.c b/drivers/iio/light/as7343.c
> index aff0cba2239c..5a435893493f 100644
> --- a/drivers/iio/light/as7343.c
> +++ b/drivers/iio/light/as7343.c
> @@ -12,7 +12,7 @@
>   *   https://look.ams-osram.com/m/5f2d27fff9a874d2/original/AS7343-14-Channel-Multi-Spectral-Sensor.pdf
>   *
>   * TODO:
> - *   - Support for configurable gain and integration time
> + *   - Support for configurable integration time
>   *   - Interrupt support
>   *   - Add support for reading the VIS channel
>   *   - Flicker detection
> @@ -26,6 +26,7 @@
>  #include <linux/dev_printk.h>
>  #include <linux/err.h>
>  #include <linux/i2c.h>
> +#include <linux/log2.h>
>  #include <linux/minmax.h>
>  #include <linux/module.h>
>  #include <linux/mutex.h>
> @@ -120,6 +121,10 @@
>  	{							\
>  		.type = IIO_INTENSITY,				\
>  		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),	\
> +		.info_mask_shared_by_type =			\
> +			BIT(IIO_CHAN_INFO_HARDWAREGAIN),	\
> +		.info_mask_shared_by_type_available =		\
> +			BIT(IIO_CHAN_INFO_HARDWAREGAIN),	\
>  		.address = AS7343_DATA_##_chan##_REG,		\
>  		.indexed = 1,					\
>  		.channel = AS7343_CHAN_IDX_##_chan,		\
> @@ -158,9 +163,47 @@ static int as7343_astep_x2780ns(unsigned int n, __le16 *astep)
>  	return 0;
>  }
>  
> +struct as7343_gain_entry {
> +	int val;
> +	int val2;

Those don't add a log over just having a 2 d array which is how we tend
to handle these.  Particularly as you are going to end up casting oddly
anyway for read_avail.


> +};
> +
> +static const struct as7343_gain_entry as7343_gain_table[] = {
> +	[AS7343_CFG1_AGAIN_X0_5]  = {.val = 0,		.val2 = 500000},
> +	[AS7343_CFG1_AGAIN_X1]    = {.val = 1,		.val2 = 0},
> +	[AS7343_CFG1_AGAIN_X2]    = {.val = 2,		.val2 = 0},
> +	[AS7343_CFG1_AGAIN_X4]    = {.val = 4,		.val2 = 0},
> +	[AS7343_CFG1_AGAIN_X8]    = {.val = 8,		.val2 = 0},
> +	[AS7343_CFG1_AGAIN_X16]   = {.val = 16,		.val2 = 0},
> +	[AS7343_CFG1_AGAIN_X32]   = {.val = 32,		.val2 = 0},
> +	[AS7343_CFG1_AGAIN_X64]   = {.val = 64,		.val2 = 0},
> +	[AS7343_CFG1_AGAIN_X128]  = {.val = 128,	.val2 = 0},
> +	[AS7343_CFG1_AGAIN_X256]  = {.val = 256,	.val2 = 0},
> +	[AS7343_CFG1_AGAIN_X512]  = {.val = 512,	.val2 = 0},
> +	[AS7343_CFG1_AGAIN_X1024] = {.val = 1024,	.val2 = 0},
> +	[AS7343_CFG1_AGAIN_X2048] = {.val = 2048,	.val2 = 0},
				    { .val = 2048,	.val2 = 0 },

For consistency with IIO preferred style.

> +};

>  
> @@ -208,11 +251,89 @@ static int as7343_read_raw(struct iio_dev *indio_dev,
>  		return IIO_VAL_INT;
>  	}
>  
> +	case IIO_CHAN_INFO_HARDWAREGAIN: {
> +		ret = as7343_gain(FIELD_GET(AS7343_CFG1_AGAIN, data->cfg1),
> +				  val, val2);
> +		if (ret)
> +			return ret;
> +
> +		return IIO_VAL_INT_PLUS_MICRO;
> +	}
> +
>  	default:
>  		return -EINVAL;
>  	}
>  }
>  
> +static int as7343_write_config(struct as7343_data *data, struct regmap *map,
> +			       int val, int val2, long mask)
> +{
> +	switch (mask) {
> +	case IIO_CHAN_INFO_HARDWAREGAIN: {
> +		const struct as7343_gain_entry *entry;
> +		u8 reg_val;
> +
> +		if (val < 0 || (val != 0 && !is_power_of_2(val)))
> +			return -EINVAL;
> +
> +		/*
> +		 * Gain is calculated as 2^(AGAIN - 1).
> +		 * Therefore AGAIN is log2(gain) + 1.
> +		 */
> +		if (val == 0)
> +			reg_val = AS7343_CFG1_AGAIN_X0_5;
> +		else
> +			reg_val = ilog2(val) + 1;
> +		if (reg_val >= ARRAY_SIZE(as7343_gain_table))
> +			return -EINVAL;
> +
> +		entry = &as7343_gain_table[reg_val];
> +		if (entry->val != val || entry->val2 != val2)
> +			return -EINVAL;
> +
> +		data->cfg1 &= ~AS7343_CFG1_AGAIN;
> +		data->cfg1 |= FIELD_PREP(AS7343_CFG1_AGAIN, reg_val);

FIELD_MODIFY() Though see comments below on enabling the regmap cache instead.

> +		return regmap_update_bits(map,
> +					  AS7343_CFG1_REG, AS7343_CFG1_AGAIN,
> +					  data->cfg1);
> +	}
> +
> +	default:
> +		return -EINVAL;
> +	}
> +}
> +
> +static int as7343_write_raw(struct iio_dev *indio_dev,
> +			    struct iio_chan_spec const *chan,
> +			    int val, int val2, long mask)
> +{
> +	struct as7343_data *data = iio_priv(indio_dev);
> +	struct regmap *map = data->regmap;
> +	struct device *dev = regmap_get_device(map);
> +	int write_ret;
> +	int ret;
> +
> +	PM_RUNTIME_ACQUIRE_AUTOSUSPEND(dev, pm);
> +	ret = PM_RUNTIME_ACQUIRE_ERR(&pm);
> +	if (ret)
> +		return ret;
> +
> +	guard(mutex)(&data->mutex);
> +
> +	// Must enter IDLE state before configuration.

/* */

> +	ret = regmap_clear_bits(map, AS7343_ENABLE_REG, AS7343_ENABLE_SP_EN);
> +	if (ret)
> +		return ret;
> +
> +	write_ret = as7343_write_config(data, map, val, val2, mask);
> +
> +	ret = regmap_set_bits(map, AS7343_ENABLE_REG, AS7343_ENABLE_SP_EN);
> +	if (ret)
> +		return ret;

return the earlier error if you get two.

> +
> +	return write_ret;
> +}

>  static const struct iio_info as7343_info = {
>  	.read_raw = as7343_read_raw,
>  	.read_label = as7343_read_label,
> +	.read_avail = as7343_read_avail,
> +	.write_raw = as7343_write_raw,
>  };
>  
>  static const struct regmap_range as7343_volatile_ranges[] = {
> @@ -356,9 +512,9 @@ static int as7343_setup_device(struct device *dev, struct as7343_data *data)
>  	if (ret)
>  		return ret;
>  
> +	data->cfg1 = FIELD_PREP(AS7343_CFG1_AGAIN, AS7343_CFG1_AGAIN_X64);

If you are caching manually do it only after successful write. However,
generally speaking it is better to use the regmap cache for this than
do it by hand.  

>  	return regmap_update_bits(map, AS7343_CFG1_REG, AS7343_CFG1_AGAIN,
> -				  FIELD_PREP(AS7343_CFG1_AGAIN,
> -					     AS7343_CFG1_AGAIN_X64));
> +				  data->cfg1);

cfg1 sounds like the whole register but you are only updating a corner of it.

>  }
>  
>  static int as7343_suspend(struct device *dev)

