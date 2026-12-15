Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363834;
	b=w+PLyZuwRNLIX9+3eGZ1kMZwysEub6tZdazevt5VNFtRGJ1qFXAk7gia16spRwJSg804
	 xHRrJ7yS18ljw321EAHIdHzebLt1FOBjmjTIqq/M67vjCl6GqFxo3VxFJO7Yr+wgElBUv
	 9tD5O+jdzvFQAy5mELF80PEbbAArtbBOhqeCfGdArY6yi6vID8d+a12hwTPzY9fWNptcw
	 CHbFN2IUXwfzuMa0ptSMC49eSX109Owp+b+N+a81dEeMZOfzrfqbVJ326S+zQ8HjJnOOn
	 dgsOGJpH/XkBxGYICFPMTqterRqFDuO4/AkBdZSxmMmRPsKR5vWdzGwiqsdYbtkq1xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363834;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rDFfal2mPw3Y+jVmUjTlKcDecT5R46YhSAEvMae2LIk=;
	b=PGcMnW2rXj+oay93/o9xjxbCDaXWnALPmmxoN+tpwqcy/lAkBElxrsBh3p1KMlON6bY7
	 GU2g3bf4XQx/j90DxEpHPqtr09/VbTka4aAeRHaIZ/WNTVzTm4FBuCE3I6t7aEkuxqc2+
	 5Yb08hX7ozgL7cXXFd6CAyn2j7WZvNms1/zM+bA9HaO8b6gaYdlz+zfs2432p1FJ6IFlF
	 vS65cCFygN49rKirptY7iS06h7/QAh6uGRi5ro79mfIhmxR+DObI1CA3N6L2sFTTpZRp0
	 wuae5RXua+R+MGkl18xIJdPMwq5iKa7vndKfKWWQfhIY2+oZjzZjtC+llHFMeaJEDtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AAJBMVSs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE3F7606A31D;
	Tue, 15 Dec 2026 19:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AAJBMVSs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16C0C1F00936;
	Tue, 15 Dec 2026 19:43:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363834;
	bh=rDFfal2mPw3Y+jVmUjTlKcDecT5R46YhSAEvMae2LIk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=AAJBMVSs9Dq6vK/vXiYFTJGBIjlIW35foZp6FAdBKpJ89STeJv4HtG38dDTdSh756
	 ak5JMOTFCBbaU4c7Q1zE5asOUTaSvueXeFySDUXpjMbgrdaVulBLI8/8Evu+JwhPE7
	 hbYz289erAchPMb3poq/mviOrXTW19gTGjr6/q6b90U2jW/7dyBy6/WZOyVe3yuJwa
	 Fvvp+m9gDMeaS6aXgL/R8I5zCf2QKQ9ozeWS5WWa82hwj25bXhNbn95NypMabi+wiP
	 rhhIH0rzfJqNNVIdmvWlHr9xWAxqOiLLN4fOgzp5RTI86baQU+Ooh2rWxjYbv2iOLJ
	 3FlmCMqaawL+g==
Date: Tue, 15 Dec 2026 19:43:47 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Arnav Kapoor <kapoorarnav43@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Andy Shevchenko
 <andriy.shevchenko@intel.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: proximity: sx9500: fix raw reads after the trigger
 was in use
Message-ID: <20261215194347.4bc714ba@jic23-hlaptop>
In-Reply-To: <20261207224129.390760-1-kapoorarnav43@gmail.com>
References: <20261207224129.390760-1-kapoorarnav43@gmail.com>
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

On Tue,  8 Dec 2026 04:11:22 +0530
Arnav Kapoor <kapoorarnav43@gmail.com> wrote:

> sx9500_read_proximity() only reinitialises the completion at the end
> of the read, after it has dropped the mutex, so a complete() that
> arrives when no read is waiting is consumed by the next read, which
> then returns old data without waiting for a conversion that includes
> the channel it just enabled. This happens in two ways:
> 
> - The device trigger has no validate_device(), so another IIO device
>   can use it. While it does, the CONVDONE interrupt stays enabled and
>   the IRQ thread calls complete() for every conversion.
> - A read interrupted by a signal returns, but a CONVDONE interrupt
>   already raised can still complete the completion after the final
>   reinit_completion().
> 
> Reinitialise the completion before enabling the CONVDONE interrupt
> instead, as sx_common_read_proximity() now does for the other Semtech
> drivers.
> 
> Fixes: 59bd0427c01c ("iio: sx9500: optimize power usage")
> Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
Applied to the temporary fixes-togreg-for-7.5 branch and marked for stable.

Thanks

Jonathan

> ---
> Same problem as the one fixed for sx_common in 1/6 of the series queued 
> for the next cycle:
> https://lore.kernel.org/all/20261204162221.923093-1-kapoorarnav43@gmail.com/
> 
> Compile-tested only (W=1, checkpatch --strict clean); I don't have
> SX9500 hardware.
> 
>  drivers/iio/proximity/sx9500.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/iio/proximity/sx9500.c b/drivers/iio/proximity/sx9500.c
> index 510def55b47f..a2dc879ccae7 100644
> --- a/drivers/iio/proximity/sx9500.c
> +++ b/drivers/iio/proximity/sx9500.c
> @@ -311,6 +311,12 @@ static int sx9500_read_proximity(struct sx9500_data *data,
>  	if (ret < 0)
>  		goto out;
>  
> +	/*
> +	 * Forget conversions that completed before this read, e.g. while the
> +	 * trigger was in use, so that we wait for a fresh one.
> +	 */
> +	reinit_completion(&data->completion);
> +
>  	ret = sx9500_inc_data_rdy_users(data);
>  	if (ret < 0)
>  		goto out_dec_chan;
> @@ -349,7 +355,6 @@ static int sx9500_read_proximity(struct sx9500_data *data,
>  	sx9500_dec_chan_users(data, chan->channel);
>  out:
>  	mutex_unlock(&data->mutex);
> -	reinit_completion(&data->completion);
>  
>  	return ret;
>  }
> 
> base-commit: 27bae9cc834c13108eb5f362da8f3fa5904a4955

