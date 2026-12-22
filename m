Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952730;
	b=mUvQA7nC6y4jqAPlMZB9fXnfrD1xpdNE/Qw2x4Ji8PKoC/0ioCA1Hsva86RdLS9risWA
	 XVa0GKKQVWgeSQVRogly1gD2FzcQOGVfo7mdcqiHta72EAuQ8hjdtovRcDj0nJ8W9+mpH
	 6/zi9OY6VmOrKxyez98KKSDY6c7CwX7RZSt1reas3/aCAdqmU1pvJkw0BJTp46fCbcna8
	 hVOVoDiBucGwclwnolNTNKSA6vVuupZcxmQb3cYK4xoeJRxpGgDIi22oI2kuYqXnYt1/K
	 aNVCOPmg915tbEDTqbFlVyCMV25xk9i74r4+dg5rpgxzlENUX+VGMbxSLVNfckl+yfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952730;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rPa+JCRkJAUzsoXXtQsI2zUEhJbK/rnKX0R21HDxmts=;
	b=IJFL1lanRUo7OJfqCJLo/zbA6wWphmN69IYXi/PthykWxxONOJbRYpKEZPrBgyClMKBh
	 KUq5+R5txemTvAsj2o306zYWQ8SU71RbvSdG6FQ7yOCGPGifcQe5VEAcfaD8xbu7PcW+z
	 8GGCFz2MMKvUANB8F0Gu5Xrva7ynOq7sfCz401PlhBNFVcau54MWC+u1F4N5VAllbRHe0
	 ih7zadsYCLXtDMNWdxpRbOGpaFLa6OKPAfrPFEZj0dVUnJhxpNvwxI54V8N6dDJ84J1RW
	 V/WQoRZ8gxDis2sqeOLJZBkxJIhCgDUjoX6JUUQl3QhsGJMdGZBFqeB5TkIf//OwiMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=al7JctKR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B23DA606A31A
	for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 15:18:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=al7JctKR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B48C51F000DB;
	Tue, 22 Dec 2026 15:18:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797952730;
	bh=rPa+JCRkJAUzsoXXtQsI2zUEhJbK/rnKX0R21HDxmts=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=al7JctKRXCVPlBIMEwco4/jhTUIsfblrQT7VOEV+8WhZe+QnYBwer9bEAKyU6RQh0
	 es36dhHtNBWZqnAVGWYX9Li8c/sl6KV9TKMQ5dN4vvHw3xH3dZyvP8KAetSYD7B9qy
	 C2mlHbaTAypvr+G10DyXymHqHkC/9vAL/Bwjo/Xulps8VRKm5MjyFqyxbmO0ONm3pL
	 C1W5cOBrALxULHjs05PPd30AnryIyp3eBRFvesCNYk6c22CI7glcctGsLCUNOtGQhL
	 /EUZ2ZHeh6kTO8lnRwSORlzsLg79GyAyAFHajh2X0W+0C99d/iiETLre8/Kf1pUjwS
	 EZcOLWOqpv09Q==
Date: Tue, 22 Dec 2026 15:18:44 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Viral Patel <viral8854@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: magnetometer: tle493d: Wait for power-up after
 enabling vdd
Message-ID: <20261222151844.4fadd48d@jic23-hlaptop>
In-Reply-To: <20261222-tle493d-vdd-delay-v1-1-9f5f9a13f7ea@gmail.com>
References: <20261222-tle493d-vdd-delay-v1-1-9f5f9a13f7ea@gmail.com>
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

On Tue, 22 Dec 2026 20:35:27 +0530
Viral Patel <viral8854@gmail.com> wrote:

> Wait tAPC (400 us max, per the datasheet) after enabling vdd so the
> sensor is ready before it is reset.

It is a somewhat confusing definition but tAPC is not the time from power on
to device ready, it is the time from prior power down to being ready.
The closest we have for power on to ramped is tUP and that is a maximum
value.

Having the longer sleep here does enforce the necessary timing (as for that matter
would sleeping any time before this point, including before power on) but
the patch description implies it is something very different from that so
the patch description needs to be more accurate.

Jonathan



> 
> Signed-off-by: Viral Patel <viral8854@gmail.com>
> ---
> This applies on top of the testing branch, where the driver was added
> in 22e29c7007ef ("iio: magnetometer: add Infineon TLE493D-W2B6 driver").
> Jonathan, feel free to fold it into that commit instead.
> 
> Build-tested only (W=1, sparse), as my board is not available right
> now. vdd is always on there, so it would not show the difference
> anyway.
> 
> AI disclosure: Claude (via Claude Code) wrote the patch and the commit
> message at my request. The delay is the datasheet's tAPC figure I
> pointed to on the list, and I reviewed the change.
> ---
>  drivers/iio/magnetometer/tle493d.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/iio/magnetometer/tle493d.c b/drivers/iio/magnetometer/tle493d.c
> index 6d9765ec0559..b8954295ed59 100644
> --- a/drivers/iio/magnetometer/tle493d.c
> +++ b/drivers/iio/magnetometer/tle493d.c
> @@ -91,6 +91,8 @@
>  #define TLE493D_ADDR_REG	GENMASK(4, 0)
>  
>  #define TLE493D_RESET_DELAY_US	30
> +/* tAPC in the datasheet: time until the sensor is available after power-up */
> +#define TLE493D_POWER_UP_US	400
>  /* A full range conversion takes about 175 us */
>  #define TLE493D_CONV_US		175
>  #define TLE493D_POLL_US		50
> @@ -535,6 +537,8 @@ static int tle493d_probe(struct i2c_client *client)
>  	if (ret)
>  		return dev_err_probe(dev, ret, "failed to enable vdd regulator\n");
>  
> +	fsleep(TLE493D_POWER_UP_US);
> +
>  	tle493d_reset(data);
>  
>  	ret = tle493d_init(data, iicadr);
> 
> ---
> base-commit: 0531f18b3cf9074eba0455214951a50fda55ea2a
> change-id: 20261222-tle493d-vdd-delay-4a9480b3f811
> 
> Best regards,

