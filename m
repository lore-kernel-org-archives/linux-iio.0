Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798718870;
	b=1NEA4Tm48LoN65qnb6zxZxEDtxvHU0+38hK8LAgQm9BY8wRMkahXHFMmwy/T+8dYcGrf
	 G3DrFrqVck8Be1pW1SdAut4Qy2unQjoaY2smFxJvxef67ttVYkxtLx6Kulp4UCAl8OF0r
	 4oTlxD07YepiF4aOEboJKHzZZzgBfmW8MBe4+29YRE9ZE9I+hX9KKztzMY6cbHsH5K8Te
	 S5xeTa6wTZRpHYLwPfwgXSuHj1R7QtR7RttlpXA2UW4j6PdAjoOjy/u2C+UxmpDTiwKk9
	 rawhZY0xRRWbMxQE+mIdGj0B1ghWz6JNKomy3l/TmOA2dKcEJ14hQWBAoz129p3ypCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798718870;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zYelNiWHAqr+ze/t18yPub4Zm71TK1tPYuHQGgBwgKc=;
	b=l5ojuRU2mcTvYvBKoHYMrNZ+YuIjz1FRz/yVb6DeLc2FRWDOK7kdrp+gV+BZ6tBaGUge
	 JvHHEfh0EXAaBL056stMXy5TsDvNdRwjiJ2Luhvn7JlPDoxXv0Xm+q0wuS+GQ7GnBsgw1
	 yBmeERe6kHCoxqP78ImySRyIXlXNbI4ZSuqfRGU3ynRRIcUoHi+0wNkPvozIs0Mqhm1MQ
	 ip7inkCPjk0ZdGTjyUtg8XNwbYPNo5TdTSQQZuqQku4kvjJNeiqCwjQ2cUiLHJkXzAa+n
	 15hNMWhO5T98hy1vwbieqBwuHaMYLEijf/8XsrGIzhHFqmhLgVT0F6Xth413Cl/GzPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=inuZDFuH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDDF6606A31F
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 12:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=inuZDFuH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F94C1F000DA;
	Thu, 31 Dec 2026 12:07:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798718870;
	bh=zYelNiWHAqr+ze/t18yPub4Zm71TK1tPYuHQGgBwgKc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=inuZDFuHwMuAn58bnwVOzJYCAVKojF/2BKmnrwB3ChURc4HKIr0O0GCBacOPt83ND
	 O6DA5NHbdY5T/vTnHwWTUghtCqV8McfgaWgnkgM0XwmmuAx2Y3BvzlvTHBpup4lzi2
	 Wn+KHq88WOOLzcMiO4WYncSmkJVsjUlfz0P977DCZX6yBvpKjjxLYHchM/9ZPmszen
	 JIUMI/rT5cYn1ZFOrK6mfY82pxf2G+JQNdkgRlMOmgHQEd+9b6ejKkq9brB3JAlIZJ
	 3VmfpeuSLvq8G5A11GRqplwnjikTqCiYdaN3Gc7G8p/PnHDepr61HIh5S+xhaMUZKH
	 HdQ0hcuri1hmw==
Date: Thu, 31 Dec 2026 12:07:42 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Congqiang Gao <2653430692@qq.com>
Cc: Andreas Klinger <ak@it-klinger.de>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH v3 1/2] iio: chemical: sgp40: fix indentation in
 sgp40_exp()
Message-ID: <20261231120742.296d2436@jic23-hlaptop>
In-Reply-To: <tencent_577A2ED88311D23BA57338F71292548D9607@qq.com>
References: <tencent_A25B89482A4CCB0757D6812669B5D228DC06@qq.com>
	<tencent_577A2ED88311D23BA57338F71292548D9607@qq.com>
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

On Thu, 31 Dec 2026 14:52:31 +0800
Congqiang Gao <2653430692@qq.com> wrote:

> Use tabs instead of spaces for indentation as reported by
> checkpatch.pl. While at it, sort local variables in reverse xmas tree
> order.
> 
> No functional change.
> 
> Signed-off-by: Congqiang Gao <2653430692@qq.com>

Don't rush to resend. Typically wait at least 48 hours and perhaps a bit
longer given some of us will probably have a hang over tomorrow ;)

Don't need two patches if both are white spaces fixes in the same driver.
One patch is fine.

Comments below are mostly other trivial style stuff that needs tidying up here.



> ---
>  drivers/iio/chemical/sgp40.c | 66 ++++++++++++++++++------------------
>  1 file changed, 33 insertions(+), 33 deletions(-)
> 
> diff --git a/drivers/iio/chemical/sgp40.c b/drivers/iio/chemical/sgp40.c
> index b2b5e32a9eb2..356ab207304e 100644
> --- a/drivers/iio/chemical/sgp40.c
> +++ b/drivers/iio/chemical/sgp40.c
> @@ -105,41 +105,41 @@ static const struct iio_chan_spec sgp40_channels[] = {
>  
>  static u32 sgp40_exp(int exp, u32 power, u32 rounds)
>  {
> -        u32 x, y, xp;
> -        u32 factorial, divider, xmax;
> -        int sign = 1;
> +	u32 factorial, divider, xmax;
> +	u32 x, y, xp;
> +	int sign = 1;
>  	int i;
>  
> -        if (exp == 0)
> -                return 1 << power;
> -        else if (exp < 0) {
> -                sign = -1;
> -                exp *= -1;
> -        }
> -
> -        xmax = 0x7FFFFFFF / exp;
> -        x = exp;
> -        xp = 1;
> -        factorial = 1;
> -        y = 1 << power;
> -        divider = 0;
> -
> -        for (i = 1; i <= rounds; i++) {
> -                xp *= x;
> -                factorial *= i;
> -                y += (xp >> divider) / factorial;
> -                divider += power;
> -                /* divide when next multiplication would overflow */
> -                if (xp >= xmax) {
> -                        xp >>= power;
> -                        divider -= power;
> -                }
> -        }
> -
> -        if (sign == -1)
> -                return (1 << (power * 2)) / y;
> -        else
> -                return y;
> +	if (exp == 0)
> +		return 1 << power;

Style wise this should have { }

however,
	if (exp == 0)
		return 1 << power;

	if (exp < 0) {
	}

probably makes more sense.

> +	else if (exp < 0) {
> +		sign = -1;
> +		exp *= -1;
> +	}
> +
> +	xmax = 0x7FFFFFFF / exp;

You already called out S32_MAX - that perhaps does belong in an additional patch.

> +	x = exp;
> +	xp = 1;
> +	factorial = 1;
> +	y = 1 << power;
> +	divider = 0;
> +
> +	for (i = 1; i <= rounds; i++) {

	for (int i = 1; ...

> +		xp *= x;
> +		factorial *= i;
> +		y += (xp >> divider) / factorial;
> +		divider += power;
> +		/* divide when next multiplication would overflow */
> +		if (xp >= xmax) {
> +			xp >>= power;
> +			divider -= power;
> +		}
> +	}
> +
> +	if (sign == -1)
> +		return (1 << (power * 2)) / y;
> +	else
> +		return y;

This if / else is fine as it really is an either or unlike the
one above where there are 3 conditions.

>  }
>  
>  static int sgp40_calc_voc(struct sgp40_data *data, u16 resistance_raw, int *voc)

