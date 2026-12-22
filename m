Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960428;
	b=OxOLSR2gFU8rrGe86TuNWcqbC1QlZjOaUhbXWOZbDiHnafNGyOgcOUCUSr9xu7tLFBel
	 3pQzb3Ka0wR0bR/69y9A6WinF0GflI3nm4boJg5mCargBshKYhSyGgF3mEbjAjRjjOgUi
	 ZXcLjDKiNzIdyireHPzL3+mxRf+OxJNrHThxbf2L/QGazSYSzXiTtfxlejFVEbN9mPjC4
	 XmKWCqXfYgquvt+fNDjKR91jbci+vRrK/uaVklQvilhWfZs+XkDTg23nbxXAnqV3s7LtL
	 btYCSYdmX6BSOPkGPqzWvNYluRyLwPs+mFckN2zKQZpGic1ZIgwenKunvzuR2P8IZkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960428;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VLQWIQeMJbQXrbZZFcreGBFgDOb6gVdGJIpk/m8EKzQ=;
	b=U0XroiuMvUb4h3euiLkFB0e1i4w5OOuL+2u8Fu+IO3wui75Dc7WpdkQx+7KRmW1A1V77
	 qr8hdAZtiXmyDBplyXb+U8f25CrzJrJX7722oequE+a8VnIgR0Mgg60lASQUHhhabQyko
	 vIFGlu/TIROw8DOCiFvAD7amAIbdhYOsOP86kjMhLTcWs0qYj8xEh1njR+OvPH6vSPp0t
	 rBU22MpfmlCbSmxE8ayN2poBx17AjJLc2NRH3na+E7Cng80zPcJ94O0iR2VM657Xce2y+
	 +2whcZdguqc6aev1O40BxUZQBvf1cLSHc8hZCjYP/eVwuFTnYEbtH8nr58McmVupn2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dKT8tdAg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C33BE606A338
	for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 17:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dKT8tdAg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A9DD1F000DB;
	Tue, 22 Dec 2026 17:27:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797960428;
	bh=VLQWIQeMJbQXrbZZFcreGBFgDOb6gVdGJIpk/m8EKzQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=dKT8tdAg50z0xHcTE5SXJZgpRr+F1V0YlegAJS5ar2aoKVOd2hTGKDWr7/2iOLkos
	 8dq1pkv3cwqczWZ5M0JLoVKC2n2ib+Yh8aMqGTbo/Q/TCxcjs4Mn8ZIBiUWDCF23AD
	 f2nrp7g/J1dYKt0NFoPaqJnqfmVLQuUyb1Yqw+/8UO9bfNrrUKNguEm/4UHwvBjmhD
	 QS52ZASezSzTUXmOirixiFFnmxduWde3C1opzg3oopr+e9BYyDHYDs9SJ2FyA/6cQE
	 cqIIqNPM7naAu4DIvDEQMjHe68WagCjll9qb+8eswCG5p+Cs+LPuHRYoij5xUPiWk9
	 OYm7EPRO5XvgA==
Date: Tue, 22 Dec 2026 17:27:01 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: "Ponomariov Pavel (XC-CP/ESD2)" <Pavel.Ponomariov@de.bosch.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 <linux-iio@vger.kernel.org>
Subject: Re: [PATCH v4] iio: light: apds9960: Use modern guard wrappers for
 locking
Message-ID: <20261222172701.322a31b4@jic23-hlaptop>
In-Reply-To: <20261222113524.4012099-1-Pavel.Ponomariov@de.bosch.com>
References: <20261222113524.4012099-1-Pavel.Ponomariov@de.bosch.com>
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

On Tue, 22 Dec 2026 12:35:24 +0100
"Ponomariov Pavel (XC-CP/ESD2)" <Pavel.Ponomariov@de.bosch.com> wrote:

> Replace manual mutex_lock() and mutex_unlock() calls with modern guard()
> wrapper. This simplifies locking and ensures that mutex is automatically
> unlocked when exiting the scope, including on early returns.
> 
> Compiled with arm-linux-gnueabihf-gcc 13.3.0 (ARM 32) and gcc 12.4.0 (x86)
> Tested on BBB with an APDS9960 sensor attached.
> 
> The driver loaded, probed, and executed cleanly without any locking
> regressions.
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

I took a look at this and tried to avoid replicating what Joshua already
called out. There is one deeper change suggestion in here that will unlock
a bunch of additional code improvements. Feel free to not do that and stick
to this easier change if you want.

Jonathan

> 
> 
>  drivers/iio/light/apds9960.c | 95 +++++++++++++++++++-----------------
>  1 file changed, 50 insertions(+), 45 deletions(-)
> 
> diff --git a/drivers/iio/light/apds9960.c b/drivers/iio/light/apds9960.c
> index afe520de60e2..9dc67048a85b 100644
> --- a/drivers/iio/light/apds9960.c
> +++ b/drivers/iio/light/apds9960.c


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
>  
>  		suspended = pm_runtime_suspended(dev);
>  		ret = pm_runtime_get_sync(dev);
> @@ -494,13 +499,10 @@ static int apds9960_set_power_state(struct apds9960_data *data, bool on)
>  		if (suspended)
>  			usleep_range(data->als_adc_int_us,
>  				     APDS9960_MAX_INT_TIME_IN_US);

FWIW I'm not sure why we need to do this here as opposed to in runtime resume.
That would add a sleep in the buffer preenable that maybe we don't want, but
it will be a minor impact given the simplification here and that we can then
avoid the weird custom racy dance with pm_runtime_suspended() return value.

Then can use the PM_RUNTIME_ACQUIRE_AUTOSUSPEND()
to deal with the read_raw() path that does that by hand and hence
has horrible code flow.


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
return -EINVAL;

etc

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
			return -EINVAL;

Same for a bunch of places in this function.

>  		}
> -		mutex_unlock(&data->lock);
>  		break;

Once all return paths converted, can't get here so drop the break.

> -	case IIO_CHAN_INFO_CALIBBIAS:
> -		mutex_lock(&data->lock);
> +	}
> +	case IIO_CHAN_INFO_CALIBBIAS: {
> +		guard(mutex)(&data->lock);
> +
>  		*val = data->calibbias[chan->channel];
>  		ret = IIO_VAL_INT;

		return IIO_VAL_INT;

> -		mutex_unlock(&data->lock);
>  		break;
>  	}
> +	}


