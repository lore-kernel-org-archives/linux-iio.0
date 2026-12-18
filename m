Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612985;
	b=IwcZtxy/fM1wdw6XtTYT4Mc64xvrq/fAha848+PQATP/B4c6TVS49wLW+0ULsEGa48MA
	 Yvz3DS2j6vb9bAfacOW2coVzsfe2h3jzbwf+n0GeOfygvdu2dHkuErrmwMKttdhxetZBI
	 VapwdtT6rQ1LAW9L2UEcoL1lW0P4QpoNdO16kMMYKb8wIqlrLUvIYIkq2icHEREZG4tFc
	 DEeNgw2R/3qjcPWp16G45X4kyCXp8cZjmf3OIJXunnkcQ83uFxKT5CMFUB6ZMwzfTmydS
	 oHAI737sujSy6Z6A5DKB9pYwFutBFovsKapcc1qObBbdtqa3WuCR3dinq5KIlyNOheQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:Cc:To:
	 References:Subject:In-Reply-To:From:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hl51Y3EQ9clrzLQNp8I2bl7MVNgRUwLEutaKOif4yJM=;
	b=ngN3/v1/0Og8lRbqonXwitLL5kPy+soCC5wI3T9864C0yMaY5JrplyylxPlXnnZKaKcN
	 GE9DYTvwuYXdNTqs7LMHtyS/OIqjZOc1z8iknEkhw2B6AV9x1h8iCyN0iIElfbFYq6eQ/
	 d4pwOutxWEbzeNGRD8N6cJqulwaZnC4iUSIEeLP+vUg59XuUGXPxjUhM/hvBXoSs/bsQp
	 PH/I2saOQ9B2SQ59XSg61RpBOvYrUk2uHQcOAg3mmmzM8qAg2a3LS2vGxmFY9mIUX9bVL
	 lXbihWy/6YI1Hr8gqy9UzHUoweMCnygVsKv7w/1UDUb9ue6D28AfPPk5bYf++0lH2xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FRm0W+sw;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED73606A32D
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 16:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ED73606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FRm0W+sw
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so1561156f8f.0
        for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 08:56:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797612984; x=1798217784; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:from
         :in-reply-to:subject:references:to:cc:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hl51Y3EQ9clrzLQNp8I2bl7MVNgRUwLEutaKOif4yJM=;
        b=FRm0W+swLtbFd5fqufeBDtkNHUn/FKUk5RWn2ZUKcRmOQHShDtC8F4IcBK9wpUzG36
         pKBT/X4sxaJNbjGn6IEqVb4euD8XQnHusfRI8WsfnM1IWsFa1wWDpVS+gcz4HFrrqWBd
         OK23ZhTYaNq81gGwRwj/zQNfBzle2vdAF4tjYuz5SGv35ZpJuPRVt54mhIO0GASH3+yY
         t8hVPrXdBQLZyjJpwaH80GWP2benXFL/qf5hE9FqMvu5dW3+qDi/bgTF64h5hXzRYC4t
         cI7PnPclxhu7rtUIldpap+wKt1/eKvkJ14AiZ1u4wA5aK6UB3fu1iAt2UKKQhqL1QZZ9
         sAAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612984; x=1798217784;
        h=content-transfer-encoding:content-type:mime-version:from
         :in-reply-to:subject:references:to:cc:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hl51Y3EQ9clrzLQNp8I2bl7MVNgRUwLEutaKOif4yJM=;
        b=BKFgSK5+WWPyNGDICGUgMnkt0KCslr+aFlrlMJODtQajQ5mNc6IC7lkTN7/YGhc6h6
         I2sketUKg1UK+Zwh3DgaO+IXmLJLEvkLkE0F19WeSPTi/L68tCj37HzbSJ7EFzBlgBsS
         i5ic5jM1KOedwpT/hirwkEu16yMl0PV1ftLy48gfEmZAUdyHlhkgk9eYwBB5Mf7G/B6G
         iEl7H0mtMKl0k7zXTnVMGT7QoA6OfQfuZ0dzizgYQLIcEWQabVOr3AUYMvxIfUHLKsVj
         lVfQio8tVMcN/+TVUM5VQeaENhf54pJXB0Dg0JUXmbm5W/xZzBLRAL/3lzWUYkAJ5PjS
         j20Q==
X-Gm-Message-State: AB4q+uG8O84VVfTLhpRj0l1Mql5bfXfS5Rldh+dZQ4X4fJKhM+E7h9Ws
	4fZBX6zS41m50odYLTBBjW3YIbAXKOM2LDX46eV2CJzW4F2OyEsyPT+O7M84w+jzju8=
X-Gm-Gg: AZFdTZckIqc16lxuz3m1GKmhr9TeO4uSwU5t6GjBwDqIdZx2QmImGd0njS4iPAfS3TC
	FDctw849cILG0crG9UkOsrGhnqEhTKOeEX+G10E4vYAA36jw5HCwEidN/zOT84/0T51roLGRG/1
	5B+SluiDYU/gEn5ZFOty+AM1KAUJbtK7vXthEBjWmJvKDMpeBa0FXmMv3Gvriic8jJiiQUik83w
	UyH0Ccl8cGjosbFOGuuW/OrwiWkX/iHYcYvuJMxov11LDp8c+eX4oxNrU+3kLvIehD37Xfy8ovw
	uxb4ATGW31UKCdkUQBVG3EDKYMwf5mm/DSiH4YbtYfDxgXqNabxMl2Ptm0bpsweSjUY3DU6pfhC
	8yW+RWTW3r/cEVk/2oUg+7Dxtzutyf6mS9VRj7/VE0ijxthdG9GbdCEUJL6OhzlpLqLwFGhIrg3
	V+n/1A/TyjnoJHbhZoLCieFQU7+W226cArufBx1rLJcquU1HG6HcRWBgs/1eucLmKeTB3HBbjp2
	VmbeQ+Mf155Yt1BNkISQwBiZVmEKm31fBn+AglN3sL8vJqh/wZJ2FSU4vdx90GiAMPL+qKsJAig
	quBydz3Fi+D6/Q65Jtt5pINMLJdymJnqfC45o5Kb1EcJ9o/d4Q9ppRi1t7zjcECoF/sufW3SEsn
	QztZ2MNt8kg==
X-Received: by 2002:a05:6000:4202:b0:4a5:33ad:8721 with SMTP id ffacd0b85a97d-4ec1821b1a9mr10020095f8f.0.1797612983480;
        Fri, 18 Dec 2026 08:56:23 -0800 (PST)
Received: from localhost ([167.98.27.226])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecab643c23sm9486739f8f.12.2026.12.18.08.56.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:56:22 -0800 (PST)
Date: Fri, 18 Dec 2026 17:56:21 +0100
Message-ID: <6c42e2edeb2bc0a7c2e07d2209e23d10@gmail.com>
Cc: linux-iio@vger.kernel.org, Andy Shevchenko <andy@kernel.org>, Andy Shevchenko <andriy.shevchenko@intel.com>, David Lechner <dlechner@baylibre.com>, Nuno =?iso-8859-1?b?U+E=?= <nuno.sa@analog.com>, Victor Duicu <victor.duicu@microchip.com>, Andre Sciarra Goncalves <andrescgoncalves@gmail.com>
To: Andre Sciarra Goncalves <andrescgoncalves@gmail.com>, Jonathan Cameron <jic23@kernel.org>
References: <20261209235109.34360-1-andrescgoncalves@gmail.com>
Subject: Re: [PATCH v3] iio: adc: pac1921: Reject negative fractional shunt resistance
In-Reply-To: <20261209235109.34360-1-andrescgoncalves@gmail.com>
From: Matteo Martelli <matteomartelli3@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit


On Wed,  9 Dec 2026 20:51:09 -0300, Andre Sciarra Goncalves <andrescgoncalves@gmail.com> wrote:
> pac1921_write_shunt_resistor() already rejects values with a negative
> integer part. It still accepts values with a zero integer part and a
> negative fractional part, such as -0.120 ohms. This results in
> negative current and power scales.
> 
> The scale calculation (pac1921_calc_scale()) uses the shunt resistance
> in micro-ohms as an int divisor, so the value must be greater than zero
> and fit in an int. Keep returning -EINVAL for zero. Store the computed
> resistance in an s64 and return -ERANGE for negative values or values
> above INT_MAX.
> 
> Tested in x86_64 QEMU with i2c-stub. Zero is rejected with EINVAL,
> while -1, -0.120 and 2147.483648 ohms are rejected with ERANGE.
> The rejected writes leave the shunt and scales unchanged.
> Values of 0.000001, 0.120 and 2147.483647 ohms are accepted.
> 
> Fixes: 9fdf1d033316 ("iio: adc: pac1921: Add ACPI support to Microchip pac1921")
> Signed-off-by: Andre Sciarra Goncalves <andrescgoncalves@gmail.com>
> ---
> Changes in v3:
> - Keep -EINVAL for zero and return -ERANGE for out-of-range values.
> - Use a single cast when computing the resistance in micro-ohms.
> - Reorder the declarations, use the uOhm suffix, and update the comments.
> - Verify the error codes and range boundaries in QEMU with i2c-stub.
> 
> I used an AI coding assistant to help identify the issue.
> I reviewed and tested the fix myself.
> 
> v2: https://lore.kernel.org/r/20261208235550.58780-1-andrescgoncalves@gmail.com/
> v1: https://lore.kernel.org/r/20261206215639.104032-1-andrescgoncalves@gmail.com/
> 
>  drivers/iio/adc/pac1921.c | 22 ++++++++++++----------
>  1 file changed, 12 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/iio/adc/pac1921.c b/drivers/iio/adc/pac1921.c
> index 730416ba147b..c550d65faa5a 100644
> --- a/drivers/iio/adc/pac1921.c
> +++ b/drivers/iio/adc/pac1921.c
> @@ -792,8 +792,8 @@ static ssize_t pac1921_write_shunt_resistor(struct iio_dev *indio_dev,
>  					    const char *buf, size_t len)
>  {
>  	struct pac1921_priv *priv = iio_priv(indio_dev);
> -	u32 rshunt_uohm;
>  	int val, val_fract;
> +	s64 rshunt_uOhm;

I would have personally avoided changing the suffix to uOhm. It seems all other
drivers still uses lower case for these kind of suffixes in variables. Also it
is inconsistent with the other variable priv->rshunt_uohm of this driver.

Beside that the rest of the patch looks good to me. Thanks for the fix!

Acked-by: Matteo Martelli <matteomartelli3@gmail.com>

>  	int ret;
>  
>  	if (chan->channel != PAC1921_CHAN_CURRENT)
> @@ -803,20 +803,22 @@ static ssize_t pac1921_write_shunt_resistor(struct iio_dev *indio_dev,
>  	if (ret)
>  		return ret;
>  
> -	/*
> -	 * This check validates the shunt is not zero and does not surpass
> -	 * INT_MAX. The check is done before calculating in order to avoid
> -	 * val * MICRO overflowing.
> -	 */
> -	if ((!val && !val_fract) || val > INT_MAX / MICRO ||
> -	    (val == INT_MAX / MICRO && val_fract > INT_MAX % MICRO))
> +	/* This check validates the shunt is not zero */
> +	if (!val && !val_fract)
>  		return -EINVAL;
>  
> -	rshunt_uohm = val * MICRO + val_fract;
> +	rshunt_uOhm = (s64)val * MICRO + val_fract;
> +
> +	/*
> +	 * The scale calculation uses the shunt resistance as a positive
> +	 * integer divisor.
> +	 */
> +	if (rshunt_uOhm < 0 || rshunt_uOhm > INT_MAX)
> +		return -ERANGE;
>  
>  	guard(mutex)(&priv->lock);
>  
> -	priv->rshunt_uohm = rshunt_uohm;
> +	priv->rshunt_uohm = rshunt_uOhm;
>  
>  	pac1921_calc_current_scales(priv);
>  
> 
> base-commit: 27bae9cc834c13108eb5f362da8f3fa5904a4955
> -- 
> 2.56.1
> 
