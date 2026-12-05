Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796514279;
	b=I4n15leF7s+KU6RlSWFl8xUVKC+OIcH7pYJzNaDaNA4kZmN+4s93cv82iql6D8cPeq91
	 t7o9s5oW2ApjL2wm+e5cFMjHdXVEt+gR9c5Qj6oQU0KqUnQcmHZRBOJE+RBeU65AGe6Ks
	 VZolT8hHTkOX8YS2BXRyOkXUfcGcANojSJbwtwhW2NVQ41nCkO0hyAUFDS8EuOHT0T5c0
	 8se/w2V0JgD1PWulNikxv8PcuUMzT8L4JWeUtVKBVwt8qguMcoQlesqzLSlk1rfwEuTCl
	 puLh9p04yn1giFwp9TGiPaQX85oK0Iv5wrIG9C46YmfWWoFO5680u1YDoHRbxdCkgoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796514279;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Cdkmx/g3afGv4P1V3M+PCawXXVVLnckriEhj3VUiXGE=;
	b=ZEoCEjQ1QnC+Z46DxHjcT1InW/sEBeymtRkLw4RswH0EJtnPjBjO4XfuKmj8qDFrMsNW
	 WWzXg3xqiJJIne5LOrtgHtKuFxvBf2ygwTXyRhFYUhAP5RkLEKkkaetyh5eQmJl8/P6SN
	 YGiTg8dMu/+2K7+zCa4V3bpqHa8fQEaYir6qRRHDNrAORtltibFGaUlOQSBT9I+NZr1QU
	 TrGpBBkaYoW1syGedSthaY1+5ZzPc53g2yE/10nb8fpXLf2r+9tcixa+MTTE5+ua0/LWy
	 l9Kuy0trSDGvHw4aGjNpc4XIgQpqm64RGfclPiMEbJJuDjEuvXGvmmqJkk6RJHCq/YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4W6gXrO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02DC1606A322;
	Sat,  5 Dec 2026 23:44:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4W6gXrO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D17C21F0092B;
	Sat,  5 Dec 2026 23:44:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796514278;
	bh=Cdkmx/g3afGv4P1V3M+PCawXXVVLnckriEhj3VUiXGE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=n4W6gXrOVwGaGXMdNBl5pEyFFjOosOYa/ZJDtm93f4kdS1x5QBfAHpj/Xy48fJRdV
	 OcJ6E88txnbinOAJaMH5my2GUFxYB5JGywj0hvAQiVO/+empWQMZYiyBQpa1O9Y4Gq
	 azAP2S8N5i6yMLeJqzcCicLnoQIgBsNKEub/d7WjEPwZ5XooW4y+7tp4aEehqVmQMv
	 i4Xc8LYG+vayVGiX4kyYcGkTXlX881t7yp+NHI05jT+cs1dDLZoko/VKBsYz2fXd0P
	 IxiTIUXHFOHO50opJMpiPj57zegvq2mZSaeJZEa82aKlgyJQaSajkBu6cL6R+C859P
	 XAsOA0IMkBNTQ==
Date: Sat, 5 Dec 2026 23:44:31 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Yu-Ti Kuo <yuti@eastwillow.dev>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Bartosz
 Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, "Uwe =?UTF-8?B?S2xl?=
 =?UTF-8?B?aW5lLUvDtm5pZw==?= (The Capable Hub)"
 <u.kleine-koenig@baylibre.com>, Matti Vaittinen <mazziesaccount@gmail.com>,
 Chuang Zhu <git@chuang.cz>, Stefan =?UTF-8?B?QnLDvG5z?=
 <stefan.bruens@rwth-aachen.de>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: adc: ina2xx: Fix capture thread delay math
Message-ID: <20261205234431.75ae2680@jic23-hlaptop>
In-Reply-To: <20261201172037.107305-1-yuti@eastwillow.dev>
References: <20261201172037.107305-1-yuti@eastwillow.dev>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Wed,  2 Dec 2026 01:20:36 +0800
Yu-Ti Kuo <yuti@eastwillow.dev> wrote:

> In ina2xx_capture_thread(), 1000 * sampling_us can evaluate to a
> negative 32-bit signed int in two cases.
> 
> First, on INA219 with allow_async_readout disabled and both
> integration times set to 84 us, SAMPLING_PERIOD() returns 168 us,
> so subtracting 200 yields -32.
> 
> Second, on INA226/INA236 with both channels at 1100 us and 1024x
> averaging, SAMPLING_PERIOD() is (1100 + 1100) * 1024 = 2,252,800 us
> (> 2,147,483 us), so 1000 * sampling_us overflows 32-bit signed int.  

These a different enough things I'd split this into two more focused
patches.  Also try and reduce the length of explanation.

> 
> A negative int sign-extends to u64 in timespec64_add_ns(). That spins
> in __iter_div_u64_rem() and advances next far into the future, so
> usleep_range() blocks the capture thread and hangs kthread_stop() when
> disabling the buffer.
> 
> Halve sampling_us when it is 200 us or less (168 -> 84 us) instead of
> subtracting 200 or skipping the sleep loop. That keeps existing > 200 us
> configurations unchanged while ensuring usleep_range() runs on every
> cycle, avoiding a non-yielding busy loop on non-sleeping adapters such
> as i2c-gpio (notably on CONFIG_PREEMPT_NONE -stable kernels). Multiply
> as (u64)sampling_us * NSEC_PER_USEC to prevent 32-bit overflow.

Put this reasoning inline - the /2 is non obvious so a very brief
explanation of why should be there as a comment.

> 
> Fixes: 8ea2a6386951 ("iio: adc: ina2xx: Use a monotonic clock for delay calculation")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yu-Ti Kuo <yuti@eastwillow.dev>
> ---
> Tested on Orange Pi 5 Plus (RK3588), 0 dmesg warnings:
> - TI INA219AID at 0x40 (84+84 us):
>   - i2c-gpio (~100 kHz, allow_async_readout=0): 567 voluntary context
>     switches/s via usleep_range(), stop 1.31 ms (vs 0/s without sleep)
>   - i2c-rk3x (400 kHz): ~2040 scans/s (sync), ~2975 scans/s (async),
>     stop 0.50 ms
> - Emulated INA226 via i2c-stub (1100+1100 us, 1024x = 2,252,800 us):
>   - Before: kthread spun, blocked in usleep_range(); kthread_stop() hung
>   - After: continuous capture + 3x stop cycles returned in 1.86-3.29 s
> 
>  drivers/iio/adc/ina2xx-adc.c | 11 ++++++++---
>  1 file changed, 8 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/iio/adc/ina2xx-adc.c b/drivers/iio/adc/ina2xx-adc.c
> index c412f5ed46a1..8ecfa2ab4ad7 100644
> --- a/drivers/iio/adc/ina2xx-adc.c
> +++ b/drivers/iio/adc/ina2xx-adc.c
> @@ -806,8 +806,12 @@ static int ina2xx_capture_thread(void *data)
>  	 * Poll a bit faster than the chip internal Fs, in case
>  	 * we wish to sync with the conversion ready flag.
>  	 */
> -	if (!chip->allow_async_readout)
> -		sampling_us -= 200;
> +	if (!chip->allow_async_readout) {
> +		if (sampling_us > 200)
> +			sampling_us -= 200;
> +		else
> +			sampling_us /= 2;

Why /2 ?

> +	}
>  
>  	ktime_get_ts64(&next);
>  
> @@ -840,7 +844,8 @@ static int ina2xx_capture_thread(void *data)
>  		 * multiple times, i.e. samples are dropped.
>  		 */
>  		do {
> -			timespec64_add_ns(&next, 1000 * sampling_us);
> +			timespec64_add_ns(&next,
> +					  (u64)sampling_us * NSEC_PER_USEC);
>  			delta = timespec64_sub(next, now);
>  			delay_us = div_s64(timespec64_to_ns(&delta), 1000);
>  		} while (delay_us <= 0);
> 
> base-commit: 2491ffb7ce9661fca8ecd40c74dd3e0e8dcef646

