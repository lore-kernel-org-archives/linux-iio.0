Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797775404;
	b=f4JiWMQONYj0zXz2b1mBtgOwgZNRnhof8KaDJG81G2CoBWenU+fyPEVZRztsvzACKKcj
	 1I9aznWH+iExEZ81l8v/5syCIgPVqg+PPISFp7hLCWYiRnUyxvoUfHenYzhKQhBuRkQLW
	 Alg5fdwOJbM5T2jXG2TTUy6ZupAw/YNvuZ1jBUBzqNcl4Udfv5mjFHvPtnSgexQAb2sOO
	 zMYRbsA3vJlhvFnWHyarU18Kj1sOWTZWsLIeBOiAAVTkbwIbo/6odJyjd9l9R70+It1ZH
	 WhAP8OgWYhIBPoNyxuOA2Jxji4aIxPomPtwz+FOgLGBO7rfZz+HkhrdQ2GXhOwKpAng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775404;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=faSzAOefD6BDtsHTefduA+jlIQTupoLOjDIIEK1Mh+8=;
	b=ISD9+ChumFIkY/l1yyjbWWzdMQn7wha1P4/eKZDXjXYjpQ7IqHLV1UBUREIy1CmtCXjx
	 W8OfsCpqP7okvK0hdF/b29klLPn3AJQdDHepQDz7IuGJ9t2rZf2Epc0AKyPkorC1Vo8XY
	 6MdDLCN60E6K6eW7zUAY/p1VFh1Ni2EwkQZxkGBeNmnWtI9qJYMfBU9d4aZsX0N8FCtdZ
	 V8VFe4DT4DCcT3QaHQ7UClvvfOu6BaKiyC+qMxZnBgT48LMi5tDd2Y+ZJjeH5TDsY55Jz
	 cuk4m1c/nnyd/MWvcKPWLiCYBT8j5uInFOne5AVnta32HVtWgELmn1uzOwyZ4BUoh3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUXbTPai;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 633A3606A325
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 14:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUXbTPai
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 348161F000D9;
	Sun, 20 Dec 2026 14:03:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797775404;
	bh=faSzAOefD6BDtsHTefduA+jlIQTupoLOjDIIEK1Mh+8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=GUXbTPaiHCC15gzQ9Zw3QocbnLjUxz04z/2biVUw7jTM9+CNJ/19+7k+ivbQHzZVr
	 NN4COAcFtD1jhHryVP5yFgcM+vcmH5589ONozp8ThXT4KrmgykqUbyVlfM2S3BehK1
	 u8/CrRj255kaYXX9Yjif2DZ3h9VC0CBI8wRJjtBWeFnFq3j/w70eDHX02zLmD7YPxE
	 e41+6DWZZSwkoxDm91z1UUJlGmKrTn4YSrhrH/NCqf2GKPGPK1xaB+jcI0jvR3cf78
	 1OTTx29219bGjYYbyRkEQDxzMdoU+DGS56IUczvqqP4ICIXcDs7bMss+VcTH0iW2TS
	 2ViJpQaZDcp8Q==
Date: Sun, 20 Dec 2026 14:03:15 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Esteban Blanc <eblanc@baylibre.com>,
 linux-iio@vger.kernel.org, linux@analog.com
Subject: Re: [PATCH] iio: adc: ad7768-1,ad4030: do not divide by a
 zero-rounded PGA gain
Message-ID: <20261220140315.1ce642b4@jic23-hlaptop>
In-Reply-To: <20261219181335.348114-1-vineet789thakran@gmail.com>
References: <20261219181335.348114-1-vineet789thakran@gmail.com>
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

On Sat, 19 Dec 2026 18:13:35 +0000
Vineet Thakran <vineet789thakran@gmail.com> wrote:

> ad7768_calc_pga_gain() and ad4030_set_pga() both round the requested
> gain to a fixed-point divisor with DIV_ROUND_CLOSEST_ULL() and then use
> that divisor on the right of a division:
> 
> 	tmp = DIV_ROUND_CLOSEST_ULL(gain_nano << precision, NANO);
> 	gain_nano = DIV_ROUND_CLOSEST(st->vref_uv, tmp);
> 
> A small enough gain_nano (including 0, which the IIO scale ABI lets
> userspace write directly, and small non-zero values that ad4030's own
> in_range() check still lets through) rounds tmp down to 0, and the
> following division is by zero. arm64 does not trap integer division by
> zero; it silently returns 0, so the division corrupts gain_nano and,
> through ad7768_set_pga_gain()'s unchecked gain_mode parameter, the PGA
> GPIO bitmap, instead of crashing.
> 
> Reject a zero divisor before dividing by it, and propagate the error
> out of ad7768_write_raw() instead of feeding it to
> ad7768_set_pga_gain() unchecked.
> 
> This PGA support exists only in linux-next and has not been part of
> any released kernel, so there is no Fixes: commit to cite.

Definitely seems to be there in 7.3
https://elixir.bootlin.com/linux/v7.3.6/source/drivers/iio/adc/ad4030.c#L493
https://elixir.bootlin.com/linux/v7.3.6/source/drivers/iio/adc/ad7768-1.c#L713

Kernel release doesn't matter anyway, simply being in Linus' tree or
a stable tree such as char-misc is enough.  My togreg tree is a little more
unstable as I occasionally rebase + anything queued on that goes in together
anyway so the fixes tags tend to be less necessary.

As Andy says, split them.

Jonathan

> 
> Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
> ---
> 
> Notes:
>     No hardware available for ad7768-1/ad4030 (ADAQ7768-1/ADAQ7769-1/ADAQ4216/
>     ADAQ4224), and no in-tree SPI slave-emulation rig exists (unlike USB's
>     raw-gadget), so per the code-read + compile-test-only standard for this case
>     (no kernel-level reproduction performed, clearly labeled as such):
>     
>     1. The bug (code reading):
>        ad7768_calc_pga_gain(): gain_nano = clamp(gain_int*NANO+gain_fract, 0,
>        ADAQ776X_GAIN_MAX_NANO) can be 0 (userspace can "echo 0 0 >
>        in_voltage0_scale"), or small enough that
>        tmp = DIV_ROUND_CLOSEST_ULL(gain_nano << precision, NANO) rounds to 0.
>        ad4030_set_pga(): gain_nano passes in_range(gain_nano, 1,
>        ADAQ4616_PGA_GAIN_MAX_NANO), which only requires gain_nano >= 1 nano;
>        tmp = DIV_ROUND_CLOSEST_ULL(gain_nano << mag_bits, NANO) still rounds to 0
>        for small values that pass this check (e.g. gain_nano=1,
>        mag_bits=19 gives tmp = round(524288/1e9) = 0).
>        In both functions, gain_nano = DIV_ROUND_CLOSEST(st->vref_uv, tmp) then
>        divides by this zero tmp.
>     
>     2. Root cause: arm64 (and arm) do not trap integer division by zero in
>        hardware (SDIV/UDIV silently return 0); this was re-confirmed in this
>        session with a standalone userspace program reimplementing the exact
>        same arithmetic with the kernel's real constants (NANO,
>        ADAQ776X_GAIN_MAX_NANO, ADAQ4616_PGA_GAIN_MAX_NANO) and macros
>        (DIV_ROUND_CLOSEST_ULL/DIV_ROUND_CLOSEST): plain compilation ran the
>        divide-by-zero case silently (returned 0, no trap), while compiling with
>        -fsanitize=undefined -fno-sanitize-recover=undefined correctly reported
>        "runtime error: division by zero" for the same inputs, and reported
>        nothing (clean exit) once the proposed `if (!tmp) return -EINVAL;` guard
>        was added. Normal, non-zero-rounding gain values (e.g. ad7768-1 default
>        gain -> tmp=16777216; ad4030 1x gain -> tmp=262144) were unaffected by
>        the guard in the same test.
>        Separately, ad7768_write_raw()'s IIO_CHAN_INFO_SCALE case previously
>        passed ad7768_calc_pga_gain()'s return value straight into
>        ad7768_set_pga_gain(st, gain_mode) with no error check; a negative errno
>        from the new guard would otherwise flow into
>        abs(gain_mode - st->chip->pgia_mode2pin_offset) and corrupt the PGA GPIO
>        bitmap write. ad4030_set_pga() needed no equivalent caller-side fix: it
>        is the gain-set entry point itself and already returns errors directly.
>     
>     3. The fix (code reading): both call sites now check `if (!tmp) return
>        -EINVAL;` before the division, and ad7768_write_raw() now checks
>        `if (gain_mode < 0) return gain_mode;` before calling
>        ad7768_set_pga_gain(). Compile-tested clean (no new warnings) with
>        REGMAP/REGMAP_SPI/SPI/SPI_MASTER (ad7768-1) and
>        PWM/SPI_OFFLOAD/SPI_OFFLOAD_TRIGGER_PWM/GPIOLIB/AD4030 (ad4030) enabled;
>        checkpatch.pl --strict -g HEAD reports only the expected "Missing
>        Signed-off-by:" line.
>     
>     Not covered: no kernel-level or hardware reproduction was performed (no
>     SPI rig available for these chips); real-hardware GPIO/pin behavior is
>     unverified; only the arithmetic path was reproduced standalone in
>     userspace.
> 
>  drivers/iio/adc/ad4030.c   | 3 +++
>  drivers/iio/adc/ad7768-1.c | 5 +++++
>  2 files changed, 8 insertions(+)
> 
> diff --git a/drivers/iio/adc/ad4030.c b/drivers/iio/adc/ad4030.c
> index d619501290831..7847d6e278b09 100644
> --- a/drivers/iio/adc/ad4030.c
> +++ b/drivers/iio/adc/ad4030.c
> @@ -504,6 +504,9 @@ static int ad4030_set_pga(struct iio_dev *indio_dev, int gain_int, int gain_frac
>  		return -EINVAL;
>  
>  	tmp = DIV_ROUND_CLOSEST_ULL(gain_nano << mag_bits, NANO);
> +	if (!tmp)
> +		return -EINVAL;
> +
>  	gain_nano = DIV_ROUND_CLOSEST(st->vref_uv, tmp);
>  	st->pga_index = find_closest(gain_nano, adaq4216_hw_gains_vpv,
>  				     ARRAY_SIZE(adaq4216_hw_gains_vpv));
> diff --git a/drivers/iio/adc/ad7768-1.c b/drivers/iio/adc/ad7768-1.c
> index 7656dcc60090f..ef6551a8d4c0e 100644
> --- a/drivers/iio/adc/ad7768-1.c
> +++ b/drivers/iio/adc/ad7768-1.c
> @@ -719,6 +719,9 @@ static int ad7768_calc_pga_gain(struct ad7768_state *st, int gain_int,
>  	gain_nano = gain_int * NANO + gain_fract;
>  	gain_nano = clamp(gain_nano, 0, ADAQ776X_GAIN_MAX_NANO);
>  	tmp = DIV_ROUND_CLOSEST_ULL(gain_nano << precision, NANO);
> +	if (!tmp)
> +		return -EINVAL;
> +
>  	gain_nano = DIV_ROUND_CLOSEST(st->vref_uv, tmp);
>  	if (st->chip->has_variable_aaf)
>  		gain_nano = DIV_ROUND_CLOSEST_ULL(gain_nano * PERMYRIAD,
> @@ -1131,6 +1134,8 @@ static int ad7768_write_raw(struct iio_dev *indio_dev,
>  		else
>  			gain_mode = ad7768_calc_pga_gain(st, val, val2,
>  							 scan_type->realbits);
> +		if (gain_mode < 0)
> +			return gain_mode;
>  
>  		return ad7768_set_pga_gain(st, gain_mode);
>  	}

