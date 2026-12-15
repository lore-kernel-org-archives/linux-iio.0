Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363934;
	b=JP8q8c+G2vKcs415drE44GPx/GOVsoQ5d/23ZLBVe2IkdKTlS5O4VyDi2WK5Ng+mPpc+
	 2oXCw7gR1JA1BGJtTGFhEkgQXlNEuuE/z7FJgDBSIk4NbYgxdwUFvREy8dFhqWUrYa4Sz
	 L8Z1VvC45SivxtSjlbVlHgTOLDdKAfeaq0uciIZmFepu6MrSNj6f7U3y/Xgtcy3uhmTM8
	 lv1QUxbz5CSx6iK9HbHP/w2vXWQ/xqx5BUMUpgbLlq24iJaOnPXwm6jtQfYYODqYG42w+
	 oZmbuG9xDSSz7H7Z4ztIb+r0m4yKgfEycehOxVjWbL6dxghg+Wj54HiuXdhHGQV51xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363934;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mluWcsVuXkSfCvjlRlcXE2qktewVnlWYLVfsonfbagg=;
	b=DxAhPsmFXAzrI5JRD9gKJuw40s7+I1CoEoefEGttel7TrWXeJoXX8w8jm48HtCxgphzK
	 XTkls6NUm1yZcD8it3ThaGX7cqVDZnKEvuBPbwDFbNGk0Ax5FO+dGbLUMaS0Coak94ZU9
	 92irFD/JThgybiGOt2aZp5d3MkRR8ISNuI3mfCdWH59SiNM8b6Ve3ArYMD9S3lU0ADRF3
	 iqZvFCr3qVJclbucRfxB1/xBsIwi1EwpdL4DqK2eUUTwJWb1mbSc5uYsT9y/KWONTu/px
	 Ttp61da1ZNwkqilNudqPe0R6e2EqC5wHAXIP0xN3P8elEmcFfV/B902k3ygdG4z4cxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QrC9ef3q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD32606A31D;
	Tue, 15 Dec 2026 19:45:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QrC9ef3q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98A6E1F00936;
	Tue, 15 Dec 2026 19:45:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363934;
	bh=mluWcsVuXkSfCvjlRlcXE2qktewVnlWYLVfsonfbagg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=QrC9ef3q7TwEdWSFTjdWySaglNxqk9ZbdT3OW6MvM5tb2o/bsw0mkExNTPjmFqfdv
	 yqR30CsKNPPgwSzb45VrAzUX8+kTjn5+0UZDLXLHHlwo0lG4kJASGfAKr5QVPPqUm2
	 u0ZR/YwgFsTwAfQF4vut6dbQ5obv+aZ+jxZNDheQK4HRuL6sXHBEJgPCsZh86v0VNJ
	 skUBJrc4uxL/YR8GT+ixwahCA4iw5ykO29LDkljpZW5rboAvFkDl6282XS87j/WC4q
	 HDmlJNaam44prthAnZWHckft8paxCyPNK0+2xnmCv1XJRaufYa9/sl3Fwojf0fN+h0
	 GkzmEbI5hsbRw==
Date: Tue, 15 Dec 2026 19:45:27 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Arnav Kapoor <kapoorarnav43@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Andy Shevchenko
 <andriy.shevchenko@intel.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: proximity: aw96103: reject fractional event values
Message-ID: <20261215194527.140965f1@jic23-hlaptop>
In-Reply-To: <20261207224205.390948-1-kapoorarnav43@gmail.com>
References: <20261207224205.390948-1-kapoorarnav43@gmail.com>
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

On Tue,  8 Dec 2026 04:12:01 +0530
Arnav Kapoor <kapoorarnav43@gmail.com> wrote:

> aw96103_write_event_val() ignores val2. The threshold, debounce period
> and hysteresis are all integers and are read back as IIO_VAL_INT, but
> the core parses writes as IIO_VAL_INT_PLUS_MICRO, so a write like 1.5
> is silently stored as 1 and -0.999999 is taken as 0.
> 
> Return -EINVAL when val2 is not zero. The sx9310, sx9324 and sx9360
> drivers got the same check.
> 
> Fixes: 07b241262dca ("iio: proximity: aw96103: Add support for aw96103/aw96105 proximity sensor")
> Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
> ---
> Same check as the sx93xx fix Jonathan applied, but returning -EINVAL,
> since he'd rather not see -ERANGE used for this across the tree:
> https://lore.kernel.org/all/20261206160718.219937-1-kapoorarnav43@gmail.com/

I think it is a bit marginal if this is a fix or a useability improvement.
So I've queued it for the testing branch of iio.git and dropped the fixes
tag.

Thanks,

Jonathan

> 
> Compile-tested only (W=1, checkpatch --strict clean); I don't have
> AW96103 hardware.
> 
>  drivers/iio/proximity/aw96103.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/iio/proximity/aw96103.c b/drivers/iio/proximity/aw96103.c
> index 2ab92fac9a0e..d6e1d892b313 100644
> --- a/drivers/iio/proximity/aw96103.c
> +++ b/drivers/iio/proximity/aw96103.c
> @@ -396,6 +396,10 @@ static int aw96103_write_event_val(struct iio_dev *indio_dev,
>  	if (chan->type != IIO_PROXIMITY)
>  		return -EINVAL;
>  
> +	/* All event values are integers */
> +	if (val2 != 0)
> +		return -EINVAL;
> +
>  	switch (info) {
>  	case IIO_EV_INFO_VALUE:
>  		return regmap_write(aw96103->regmap,
> 
> base-commit: 27bae9cc834c13108eb5f362da8f3fa5904a4955

