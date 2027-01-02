Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798899564;
	b=IR6TgJKlMgOYpprFtCHkCMEvjzdsLVwAqBubj+6N4KB7S1TU2owmXokIXRTZ3ucWBJcm
	 fCn3uujeO0L5umpqBuNqbPRogIfN4yLlh9Q7scD9V8nSlqeTpKqfgMItAoMeVwko+lMq8
	 LVVYojzT0y0YiFxT4Iq3k7DyDE1APb886bXiP0KfhaYupqW61mX9+2LC8uuHsCximWyTl
	 fzBNRPaCTSzdUpkuPtDk8z7Rh6l2pseb3EMw7UOhQZGewxUurP+AlFiyIUYFb1if5hFq3
	 BljYToge6ksHwqOBzBjUbtKbEWj0tI/uIt7od7NZSDTdKJ7QKAtN9q8tzIuCK7Ao2Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899564;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NwZ09AVHqITgMQT4ZfkZ0vLM37lmnpQy2ytLe92mEYU=;
	b=ad/ZxdYIsVJT93VjILSQZ6ip4U7YUVwgOrzghgo5mch4Dy6tQi/bGMfb1SqhZOd9MQDx
	 /HpJyf4u+nGCwBBa07NYYtK5/qXRsFBjTKtSb4mM4FLeE0REwy6R2mJFZAAXtBaANXIZ5
	 b7i/Z8AZW0xpkr0jb6DnEF5eb2Yty54FaZodCqNvuc8B7q37lzZuBjWzyHP4uum/Z2l/H
	 MbjJcelS+pGgzmSd0IxiK9HGlkAfLHzX7/Mk34rAEmbanUYBcMO1Ee7G7nMx7JzKHsBys
	 FZ3nYGxAAfhwzoZzLZFrO8Dwpm8Luai5wNFbuVVQelUl36487YCe1XJ72MkoGqpZWjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XiIKmSnD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0BE7606A31F
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 14:19:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XiIKmSnD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFB8B1F000C4;
	Sat,  2 Jan 2027 14:19:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798899564;
	bh=NwZ09AVHqITgMQT4ZfkZ0vLM37lmnpQy2ytLe92mEYU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=XiIKmSnDWpSqRV1LoyALV6KdV7Z6WkIR196pGLusCeCNa7QbSrVZRzJViiCHe8v3x
	 PpSxZ/BHMrj4/VBBWUcLipruggLAdLwd/AvlZrwxd5xqRcOee+w2oKn3EIgUdNSY0+
	 fTIslGvv0Qi1QSOc6d5xF1GC85hlcE5p1lmk/BkaXJh8uUoZp1vLqUD1xmASRJvbKc
	 AYkl3RSxYNqsbP21RRJy0DGFQlDQv66+ywb+eqd44/v42bBG8YScfcA4egqz8GU4aQ
	 x8tl5cGaeJfnJbUTQetN+MZuFXWGXo8xvJLfaAl59Q0nnorjq9fyPoV1XdRForUFYb
	 rhJgauKrKc28Q==
Date: Sat, 2 Jan 2027 14:19:15 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Carson White <carsonwhite060@gmail.com>
Cc: linux-iio@vger.kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
 andy@kernel.org, paresh.chaudhary@rockwellcollins.com,
 patrick.havelange@essensium.com, matthew.weber@rockwellcollins.com, Andrea
 Merello <andrea.merello@gmail.com>
Subject: Re: [PATCH] iio: temperature: max31856: Avoid applying the cold
 junction offset twice
Message-ID: <20270102141915.4eb1c653@jic23-hlaptop>
In-Reply-To: <20270101121413.826-1-carsonwhite060@gmail.com>
References: <20270101121413.826-1-carsonwhite060@gmail.com>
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

On Fri,  1 Jan 2027 21:14:13 +0900
Carson White <carsonwhite060@gmail.com> wrote:

> When the internal cold junction sensor is enabled, the MAX31856
> already includes the offset programmed in CJTO in the temperature
> reported by CJTH and CJTL. The driver adds the offset a second time,
> treating the signed byte in units of 1/16 degree C as an unsigned
> value in units of 1/64 degree C.
> 
> For example, with CJTO set to 0xf0 (-1 degree C) and CJTH:CJTL
> reporting 0x1800 (24 degrees C), the driver adds 240 to the raw
> value of 1536 and reports 27.75 degrees C instead.
> 
> Read just CJTH and CJTL in one transfer and sign-extend the result
> before discarding the two unused low bits. This leaves the
> thermocouple channel unchanged.
> 
> Fixes: fb55a51310d1 ("iio:temperature: Add MAX31856 thermocouple support")
> Signed-off-by: Carson White <carsonwhite060@gmail.com>

+CC Andrea who contributed various fixes and features to this driver.

I took a very quick look at the datasheet and agree with your interpretation
that the value is added by the device.  So it's a calibbias type signal in 
IIO terms, not an offset one.

It is an odd one as I guess all known boards out there leave the register set to
0 and so it has no effect as you call out below.  Still that only effects
whether we call it out as something to backport or not.

Anyhow, hopefully someone familiar with the part can take a look.

Jonathan



> ---
> The MAX31856 data sheet describes registers 0x09 to 0x0b on pp. 23-24:
> https://www.analog.com/media/en/technical-documentation/data-sheets/max31856.pdf#page=23
> 
> I found this by code inspection. The driver does not program CJTO and
> the reset value is zero, so the default configuration is unaffected.
> I have no hardware report or known board firmware setting a nonzero
> offset. I am not requesting an expedited backport.
> 
> I cross-compiled max31856.o for ARM and ran the extracted C function
> with simulated register reads under QEMU. I checked zero, positive
> and negative offsets, negative temperatures, the thermocouple channel
> and open-circuit fault handling. I have not tested on hardware.
> 
> I used Coevon to trace the read path. Codex assisted with the analysis,
> patch, tests and write-up.
> 
>  drivers/iio/temperature/max31856.c | 18 +++---------------
>  1 file changed, 3 insertions(+), 15 deletions(-)
> 
> diff --git a/drivers/iio/temperature/max31856.c b/drivers/iio/temperature/max31856.c
> index 061f6fe6d..45ea48ff9 100644
> --- a/drivers/iio/temperature/max31856.c
> +++ b/drivers/iio/temperature/max31856.c
> @@ -157,7 +157,7 @@ static int max31856_thermocouple_read(struct max31856_data *data,
>  				      struct iio_chan_spec const *chan,
>  				      int *val)
>  {
> -	int ret, offset_cjto;
> +	int ret;
>  	u8 reg_val[3];
>  
>  	switch (chan->channel2) {
> @@ -177,22 +177,10 @@ static int max31856_thermocouple_read(struct max31856_data *data,
>  		break;
>  
>  	case IIO_MOD_TEMP_AMBIENT:
> -		/*
> -		 * Multibyte Read
> -		 * MAX31856_CJTO_REG, MAX31856_CJTH_REG, MAX31856_CJTL_REG
> -		 */
> -		ret = max31856_read(data, MAX31856_CJTO_REG, reg_val, 3);
> +		ret = max31856_read(data, MAX31856_CJTH_REG, reg_val, 2);
>  		if (ret)
>  			return ret;
> -		/* Get Cold Junction Temp. offset register value */
> -		offset_cjto = reg_val[0];
> -		/* Get CJTH and CJTL value and skip last 2 dead bits of CJTL */
> -		*val = get_unaligned_be16(&reg_val[1]) >> 2;
> -		/* As per datasheet add offset into CJTH and CJTL */
> -		*val += offset_cjto;
> -		/* Check 7th bit of CJTH reg. value for sign */
> -		if (reg_val[1] & 0x80)
> -			*val -= 0x4000;
> +		*val = (s16)get_unaligned_be16(reg_val) >> 2;
>  		break;
>  
>  	default:

