Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733087;
	b=AgDnACU9pkO75qlELKnd2/MDCGbqwH0rbZztcxaf0/RV3M4Lz7FERJuq6wO8VuWUsWuQ
	 YoSWMN8apoxqqWaV0JGtD1RWR53CVwnnog2XEW8AFrmm6Kziwlq3+oemR5ARG82iCc944
	 lMvB/5kefjV05mxLYjhVQuQGhPXj5VZtbl0vjxVXaWC5oP0l7llLFxGt/NYLsSKTMQqdX
	 yQxTY4a7wM7lRLU5RZcXVTkykIyHtKfUeHOgD1EH9N2KfkhVShkIJzVinxWwk0ebYkdeb
	 dPU/m4PoQv8piYo9wpTVAAVWeuqeRaVlowD/gGFyy/IuS8UpngF7FoSX3IYDrc4qwAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733087;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hcAhI7/kXTzjuIAqhl96E3Aqm3RciHvO+A4xZ8EoP1w=;
	b=WK9RbErMtyhUERCpwD+uuQxaYZNLJaDoY+9y9KP1daOVff1F7qeJU/RFWwz0iYLoOCDH
	 Zg6yKcgoh6bOAfNtEE63JTQTC3H6EB4zdi/L2N+zngxRRZEM6yJy4Mr45VfnTLecZ8o4v
	 8O5YkqBwg+0FPWKIhQLiA4WJHZx/Q4K4zvkX5snlExTqlLukKxMgExN/i98J9LhQ6MVl0
	 7qmMKN1NS/FT/oS89W/aFhrVNRJ0UG+8HAbtjNwCizxwaWZhELdP8vxfymSmJQiQgiqQD
	 vwg7Lhh2owbOuE2KcDyPT8B1xUhmI7xeKncJG9g2L+blnPESnhob/9mHSzjpkXvh79w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ax3tTYwh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B61C8606A31F;
	Thu, 31 Dec 2026 16:04:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ax3tTYwh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B8B61F000C4;
	Thu, 31 Dec 2026 16:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798733087;
	bh=hcAhI7/kXTzjuIAqhl96E3Aqm3RciHvO+A4xZ8EoP1w=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ax3tTYwhF8fe9PxsykMtX9cpSUxQJjmzrheTP19dmOPoHK6KPVQ3k95ntRfvAdoLN
	 GrybHkDavLsL9REVbWjU3jT1ORSTppMqp2X+oG1FWaPWOY1BI4AKGtLdhtg3ynvgSd
	 +jMeg5no3sUjFTUn4ZAsftbfByWlx4gmIpuO2+DTQsN84f7FaxNGSRP237mjnUmmF3
	 /+bkav4gU+UP9AQBBkOUyXF0n5MkpY5ettSGUUno42wK0c3FCAfu2TzGFXJQDCD9U0
	 Wf5T9SsRmc5Yf3htgYedht+ZOM/veLGVBtS/IKWNlMfacNf62DjxGVi4SDosR/VC7G
	 CqpEp9rK0Vang==
Date: Thu, 31 Dec 2026 16:04:39 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Gabriel Rondon <grondon@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Maxwell Doose
 <m32285159@gmail.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/3] iio: imu: kmx61: fix deadlock between runtime
 suspend and resume
Message-ID: <20261231160439.3340f5ec@jic23-hlaptop>
In-Reply-To: <20261230094856.66025-2-grondon@gmail.com>
References: <20261230094856.66025-1-grondon@gmail.com>
	<20261230094856.66025-2-grondon@gmail.com>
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

On Wed, 30 Dec 2026 06:48:54 -0300
Gabriel Rondon <grondon@gmail.com> wrote:

> kmx61_set_power_state() is called with data->lock held, and resumes the
> device with pm_runtime_resume_and_get(). If an autosuspend has already
> started by then, the runtime PM core waits for it to finish, but
> kmx61_runtime_suspend() itself waits for data->lock, so neither makes
> progress. Everything that needs the lock after that hangs as well.
> 
> The window is widest when reading one sensor while the other is still
> powered, as kmx61_set_power_state() then writes the operating mode over
> I2C before taking the runtime PM reference.
> 
> Do not wait for the lock in the runtime suspend callback. If it is taken,
> return -EBUSY and update the last busy time, so that the runtime PM core
> schedules another autosuspend.
> 
> Fixes: aff8609addd0 ("iio: imu: kmx61: Add PM runtime support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gabriel Rondon <grondon@gmail.com>
> ---
>  drivers/iio/imu/kmx61.c | 15 +++++++++++++--
>  1 file changed, 13 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iio/imu/kmx61.c b/drivers/iio/imu/kmx61.c
> index b181484..f7e44a9 100644
> --- a/drivers/iio/imu/kmx61.c
> +++ b/drivers/iio/imu/kmx61.c
> @@ -1454,10 +1454,21 @@ static int kmx61_resume(struct device *dev)
>  static int kmx61_runtime_suspend(struct device *dev)
>  {
>  	struct kmx61_data *data = i2c_get_clientdata(to_i2c_client(dev));
> +	int ret;
>  
> -	guard(mutex)(&data->lock);
> +	/*
> +	 * The lock is held across pm_runtime_resume_and_get(), which waits for
> +	 * a suspend in progress to finish, so do not wait for the lock here.
> +	 */
> +	if (!mutex_trylock(&data->lock)) {

Try lock is not a good solution. Sashiko points out one reason why:
https://sashiko.dev/#/patchset/20261230094856.66025-1-grondon%40gmail.com

I'd look instead at whether the lock should be held at all in the runtime_suspend / runtime_resume()
In general I'd not expect those to be able to race with anything else.

What condition actually requires the locking that is in here?


> +		pm_runtime_mark_last_busy(dev);
> +		return -EBUSY;
> +	}
> +
> +	ret = kmx61_set_mode(data, KMX61_ALL_STBY, KMX61_ACC | KMX61_MAG, true);
> +	mutex_unlock(&data->lock);
>  
> -	return kmx61_set_mode(data, KMX61_ALL_STBY, KMX61_ACC | KMX61_MAG, true);
> +	return ret;
>  }
>  
>  static int kmx61_runtime_resume(struct device *dev)

