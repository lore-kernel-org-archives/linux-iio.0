Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942498;
	b=0qG5vBaK3TC/kPHhEk3BZKZ2XIxbQmiAi1dHMHWipCHaIoDEsHFFhe4yBMzeR9CHuD6f
	 YgLlU6GHclRx7iQGf5gaXlheWYCE0W+I7ETZkcwqp7ar9yBcCLobZFgVZOgDzYNomou22
	 qdGq9iObNX344Ha2/a6g2hastto3NQBq56OHWcPWlxGpBXggzcm5NPXqNlC3xOQS6bt+j
	 NkhPHUxXqIUh94bQJsKIvD68yoZwkZQbNK/cSsVjU0ibJlwzwbPgYlcXtiAqwv0o3zeK+
	 yr69ukYPlZcESTWiaihzaC93jV/K4xK/FSJv9LZGhEmBMC3o1moreKXhBAU3F0iRKAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942498;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RXGzKtwzQE3IOvW3RbrxoJjAcmG63BwaW7c4lkknqQg=;
	b=IlEoiYmzg4t6clsDK8I+josbAgfz8rdMoW/AzBXBnwzIHEytYz7zoYJjBjsvc6hxVzDE
	 H/Dj9FQLMyv7kMgCerusdzYoNd9dyLzAV5dW4TnHxwWo6qvpY+e8aa2DpDFStemZOOFXJ
	 s3QijbMVuBtS5xsGa/Hau7gxk6jHpyJrkaxyUbrcNbLL9pV/PLJTwtjyIaKRCbvY0qn1W
	 3FY4YMP8LMG1UmEHY5X7PYZj8hNH1KLM8BRJpLC00lAKpmaY8CchZT/lHSIC92ZTKK2BQ
	 uOAGwc/whYiFTGxHGwIv2aWPKBfbQlDUc0uroLiR3YLfZgY6qyHynQRqKDzAf6di9bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gOywgQUL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD5A606A31A
	for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 12:28:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gOywgQUL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 093D41F000D9;
	Tue, 22 Dec 2026 12:28:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797942498;
	bh=RXGzKtwzQE3IOvW3RbrxoJjAcmG63BwaW7c4lkknqQg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=gOywgQUL7c1rnxjH4Hrx9Va4t/kfTlZsgCBcJslesgFEjjSqhsBW9mdoYmEuJr8uw
	 cF3+QwR0a031ILuYREOmsEAOjHPNvRQ1EfZualTdKdrFTfGtXw+Q2vttfyPYS6rx3Q
	 sQknQFTzRImp5b3GFUZgiLmmjYj63A52zdQJiM5p0iKMYnWMsToi1CCFCgq3JT0WLl
	 ldfgnjb1DeWEv955KjEPet3s/+LsQdQMk+rLdh67gPSOW3QORSggbDYFd4GNLaJBxC
	 wtV27M6Y4IpeIzNtP9h3ZXdND7s7PiuSjEsynatrNLc1n6xy7223kcuYb5g+9oN8vo
	 NbefOuZJ0lcng==
Message-ID: <5da73ebc-4b4a-413d-8df5-c56a225f5884@kernel.org>
Date: Tue, 22 Dec 2026 13:28:13 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v4] iio: light: apds9960: Use modern guard wrappers for
 locking
To: "Ponomariov Pavel (XC-CP/ESD2)" <Pavel.Ponomariov@de.bosch.com>,
 Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org
References: <20261222113524.4012099-1-Pavel.Ponomariov@de.bosch.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261222113524.4012099-1-Pavel.Ponomariov@de.bosch.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 22-Dec-26 12:35, Ponomariov Pavel (XC-CP/ESD2) wrote:
> Replace manual mutex_lock() and mutex_unlock() calls with modern guard()
> wrapper. This simplifies locking and ensures that mutex is automatically
> unlocked when exiting the scope, including on early returns.
> 
> Compiled with arm-linux-gnueabihf-gcc 13.3.0 (ARM 32) and gcc 12.4.0 (x86)

This should go under the ---.

> Tested on BBB with an APDS9960 sensor attached.
> 
> The driver loaded, probed, and executed cleanly without any locking
> regressions.

This should go under the --- too.
> 
> Signed-off-by: Ponomariov Pavel (XC-CP/ESD2) <Pavel.Ponomariov@de.bosch.com>
> ---
> Changes in v4:
>  - Replace scoped_guard() with guard() in appropriate scopes.
> 
> Changes in v3:
>   - Replace break-based control flow with early returns in
>     apds9960_set_it_time(), apds9960_set_pxs_gain(),
>     and apds9960_set_als_gain().
>   - Simplify apds9960_set_power_state() by removing redundant ret = 0
>     initialization.
> 
> 
>  drivers/iio/light/apds9960.c | 95 +++++++++++++++++++-----------------
>  1 file changed, 50 insertions(+), 45 deletions(-)
> 
> diff --git a/drivers/iio/light/apds9960.c b/drivers/iio/light/apds9960.c
> index afe520de60e2..9dc67048a85b 100644
> --- a/drivers/iio/light/apds9960.c
> +++ b/drivers/iio/light/apds9960.c
> @@ -345,6 +345,7 @@ static int apds9960_set_calibbias(struct apds9960_data *data,
>  		return -EINVAL;
>  
>  	guard(mutex)(&data->lock);
> +
>  	for (i = 0; i < 2; i++) {
>  		if (apds9960_offset_regs[chan->channel][i] == 0)
>  			break;
> @@ -405,87 +406,91 @@ static const struct reg_field apds9960_reg_field_enable_pxs =
>  
>  static int apds9960_set_it_time(struct apds9960_data *data, int val2)
>  {
> -	int ret = -EINVAL;
> +	int ret;
>  	int idx;

You can remove the definition of idx here (and in the functions that have this same
pattern and move it to the for loop for tighter scope (in a separate patch).

>  
>  	for (idx = 0; idx < ARRAY_SIZE(apds9960_int_time); idx++) {
>  		if (apds9960_int_time[idx][0] == val2) {
> -			mutex_lock(&data->lock);
> +			guard(mutex)(&data->lock);
> +
>  			ret = regmap_write(data->regmap, APDS9960_REG_ATIME,
> -						 apds9960_int_time[idx][1]);
> -			if (!ret)
> -				data->als_adc_int_us = val2;
> -			mutex_unlock(&data->lock);
> -			break;
> +					   apds9960_int_time[idx][1]);
> +			if (ret)
> +				return ret;
> +
> +			data->als_adc_int_us = val2;
> +			return 0;
>  		}
>  	}
>  
> -	return ret;
> +	return -EINVAL;
>  }
>  

...

>  static int apds9960_set_als_gain(struct apds9960_data *data, int val)
>  {
> -	int ret = -EINVAL;
> +	int ret;
>  	int idx;
>  
>  	for (idx = 0; idx < ARRAY_SIZE(apds9960_als_gain_map); idx++) {
>  		if (apds9960_als_gain_map[idx] == val) {
> -			mutex_lock(&data->lock);
> +			guard(mutex)(&data->lock);
> +
>  			ret = regmap_update_bits(data->regmap,
>  					APDS9960_REG_CONTROL,
>  					APDS9960_REG_CONTROL_AGAIN_MASK, idx);
> -			if (!ret)
> -				data->als_gain = idx;
> -			mutex_unlock(&data->lock);
> -			break;
> +			if (ret)
> +				return ret;
> +
> +			data->als_gain = idx;

+ blank line.

> +			return 0;
>  		}
>  	}
>  
> -	return ret;
> +	return -EINVAL;
>  }
>  
>  #ifdef CONFIG_PM
>  static int apds9960_set_power_state(struct apds9960_data *data, bool on)
>  {
>  	struct device *dev = &data->client->dev;
> -	int ret = 0;
>  
> -	mutex_lock(&data->lock);
> +	guard(mutex)(&data->lock);
>  
>  	if (on) {
> -		int suspended;
> +		int ret;
> +		bool suspended;

Why move it here?

Also when adding new variables, keep the reverse xmas tree ordering.

>  
>  		suspended = pm_runtime_suspended(dev);
>  		ret = pm_runtime_get_sync(dev);
> @@ -494,13 +499,10 @@ static int apds9960_set_power_state(struct apds9960_data *data, bool on)
>  		if (suspended)
>  			usleep_range(data->als_adc_int_us,
>  				     APDS9960_MAX_INT_TIME_IN_US);
> -	} else {
> -		ret = pm_runtime_put_autosuspend(dev);
> +		return ret;
>  	}
>  
> -	mutex_unlock(&data->lock);
> -
> -	return ret;
> +	return pm_runtime_put_autosuspend(dev);
>  }
>  #else
>  static int apds9960_set_power_state(struct apds9960_data *data, bool on)
> @@ -542,9 +544,10 @@ static int apds9960_read_raw(struct iio_dev *indio_dev,
>  		}
>  		apds9960_set_power_state(data, false);
>  		break;
> -	case IIO_CHAN_INFO_INT_TIME:
> +	case IIO_CHAN_INFO_INT_TIME: {
> +		guard(mutex)(&data->lock);
> +
>  		/* RGB + ALS sensors only have integration time */
> -		mutex_lock(&data->lock);
>  		switch (chan->type) {
>  		case IIO_INTENSITY:
>  			*val = 0;
> @@ -554,10 +557,11 @@ static int apds9960_read_raw(struct iio_dev *indio_dev,
>  		default:
>  			ret = -EINVAL;
>  		}
> -		mutex_unlock(&data->lock);
>  		break;
> -	case IIO_CHAN_INFO_SCALE:
> -		mutex_lock(&data->lock);
> +	}
> +	case IIO_CHAN_INFO_SCALE: {
> +		guard(mutex)(&data->lock);
> +
>  		switch (chan->type) {
>  		case IIO_PROXIMITY:
>  			*val = apds9960_pxs_gain_map[data->pxs_gain];
> @@ -570,15 +574,16 @@ static int apds9960_read_raw(struct iio_dev *indio_dev,
>  		default:
>  			ret = -EINVAL;
>  		}
> -		mutex_unlock(&data->lock);
>  		break;
> -	case IIO_CHAN_INFO_CALIBBIAS:
> -		mutex_lock(&data->lock);
> +	}
> +	case IIO_CHAN_INFO_CALIBBIAS: {
> +		guard(mutex)(&data->lock);
> +
>  		*val = data->calibbias[chan->channel];
>  		ret = IIO_VAL_INT;
> -		mutex_unlock(&data->lock);
>  		break;
>  	}
> +	}
>  
>  	return ret;
>  };
> @@ -813,7 +818,8 @@ static void apds9960_read_gesture_fifo(struct apds9960_data *data)
>  {
>  	int ret, cnt = 0;
>  
> -	mutex_lock(&data->lock);
> +	guard(mutex)(&data->lock);

You're mixing guard and goto in this function. The goto can be replaced with break.

> +
>  	data->gesture_mode_running = 1;
>  
>  	while (cnt || (cnt = apds9660_fifo_is_empty(data) > 0)) {
> @@ -829,7 +835,6 @@ static void apds9960_read_gesture_fifo(struct apds9960_data *data)
>  
>  err_read:
>  	data->gesture_mode_running = 0;
> -	mutex_unlock(&data->lock);
>  }
>  
>  static irqreturn_t apds9960_interrupt_handler(int irq, void *private)

-- 
Kind regards,
Joshua Crofts

