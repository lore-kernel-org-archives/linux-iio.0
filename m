Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798725084;
	b=QHgzQodZCPiHOWeZj3hDn0mc0UhT2Q6HxT32PhUckCZsyAMPHDJnOyPCOPBFuEPdhrNG
	 ItM1amxb8DD69yw0iQEu+2qxXWwZTxie7stYrczlgDmijD612iPwPQul5+Z4MmK0rM6e7
	 V4eXGtiVX6SaeiFx3ZJJKxjvyPy4mlnuYOQ7cWans439Cn5wFGbCl8B5neNlF35x2RnxA
	 wq3EslUzMFCaIvuclcsgGSC8sOlM1Wlu1tCleBnS17sVc4kUFcRDzWYqn14LrwfSNrsb8
	 pl6MwrJjEbM9ct4g2m7HiJdukZ/ULNeGkHYPCdSODZSmsSdxtj/jmXd+psPBbtwM9jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798725084;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TeX5Fe+6yAy4clvI9aU1GGOfVDvFnvymeIH9XorErsY=;
	b=CY9h6T90w5nMdx1lyPZbvyjJ3S7ui8jnjJoCzJIygJU+hyKY9m5Elsa9b9IChbnCIeyW
	 WyD/wg8P6HqS7io1ZBYvzaaVb8jzFV4dB0Oj9ESVL8z5rzuahHzDPoV0sSRsGiUMrUs3a
	 ja63FbrcFAd85MaVhh2qzRLB3Z2X5Mz7/zv4+J/lEx3oeoy9+A5vRZv4ycjhWQuOymDPc
	 UkFsNmAGNCnCH/1gHv8GuobUPw2VMP2PB6t6EtJoWWu3l28Ix4FZskvwCQhRZX0KqFfXs
	 NZpX38pkZz7qTKOPIX3a//QIOHtua8eAbuMKMS96Ct8mcR2PisBDA0ZmyPYv6aEfKwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2xhAOg1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FF73606A31F
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 13:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2xhAOg1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 520801F000DA;
	Thu, 31 Dec 2026 13:51:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798725084;
	bh=TeX5Fe+6yAy4clvI9aU1GGOfVDvFnvymeIH9XorErsY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=O2xhAOg1mkDDY+o2v4VlhmxhmHYFTHnP3NwUpApg2HuRsYFWLHdlPozGlUHPawcGt
	 0k8DTynSrVEc1s6IeEajKqIqIOqliDAUzBBVavFhQPRdZpbpn3Y+AS94mUpSTSYH17
	 BqYgsT4k+YimJZPIQQ4d4/EVooIe0pcLRPDbA4nwt/QUzI0ikcHeVJVWIK2TwNlZQE
	 oWrLJf5wPcndiDgSonxtC8jYKBwBaKyROCGFcQr3uxkEIk83Ahwu1kpcdalTDyIdhK
	 Y0JOp4jU/OErJd8HeDmlU958mXNX1Kj7wLuyeYoaDINNOnIqwZhBmhRaNvZtLK86CT
	 xTbkxth0ttWXA==
Date: Thu, 31 Dec 2026 13:51:15 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Alexandra Diupina <adiupina@astralinux.ru>
Cc: Mudit Sharma <muditsharma.info@gmail.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Javier Carrasco
 <javier.carrasco.cruz@gmail.com>, Ivan Orlov <ivan.orlov0322@gmail.com>,
 linux-iio@vger.kernel.org, lvc-project@linuxtesting.org
Subject: Re: [PATCH] iio: light: bh1745: validate gain and integration time
 selectors
Message-ID: <20261231135115.22f54bf8@jic23-hlaptop>
In-Reply-To: <20261230110038.22794-1-adiupina@astralinux.ru>
References: <20261230110038.22794-1-adiupina@astralinux.ru>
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

On Wed, 30 Dec 2026 14:00:38 +0300
Alexandra Diupina <adiupina@astralinux.ru> wrote:

> BH1745_CTRL1_MEASUREMENT_TIME_MASK is 3 bits wide (values 0-7),
> while bh1745_itimes[] only defines selectors 0-5. Values 6 and 7
> are marked as forbidden in the datasheet. If the device returns
> one of them, iio_gts_find_itime_by_sel() returns NULL and
> bh1745_get_scale() dereferences it unconditionally.
> 
> A gain selector missing from bh1745_gain[] is currently only
> rejected indirectly inside iio_gts_get_scale().
> 
> Use iio_gts_find_int_time_by_sel() and check both selector lookups
> for errors, returning the lookup error for unsupported register
> values.
> 
> Found by Linux Verification Center (linuxtesting.org) with SVACE.
> 
> Fixes: eab35358aae7 ("iio: light: ROHM BH1745 colour sensor")

Unless correctly functioning hardware actually returns the problem values
we don't consider it a fix (in IIO anyway). 

I don't mind hardening a driver against bad / malicious hardware where it
is relatively simple and doesn't add maintenance burden though so the
patch is reasonable (just no fixes tag)

Given it is a fairly recent driver, hopefully Mudit is still around and
can take a look.  However seems simple enough I'll queue it up now.
Applied to the testing branch of iio.git which I'll rebase on rc1 once
available.

Thanks,

Jonathan


> Signed-off-by: Alexandra Diupina <adiupina@astralinux.ru>
> ---
>  drivers/iio/light/bh1745.c | 12 +++++++-----
>  1 file changed, 7 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/iio/light/bh1745.c b/drivers/iio/light/bh1745.c
> index 68baf5cc14b5..b2e3186ed2cf 100644
> --- a/drivers/iio/light/bh1745.c
> +++ b/drivers/iio/light/bh1745.c
> @@ -255,8 +255,7 @@ static int bh1745_get_scale(struct bh1745_data *data, int *val, int *val2)
>  	int ret;
>  	int value;
>  	int gain_sel, int_time_sel;
> -	int gain;
> -	const struct iio_itime_sel_mul *int_time;
> +	int gain, int_time;
>  
>  	ret = regmap_read(data->regmap, BH1745_MODE_CTRL2, &value);
>  	if (ret)
> @@ -264,16 +263,19 @@ static int bh1745_get_scale(struct bh1745_data *data, int *val, int *val2)
>  
>  	gain_sel = FIELD_GET(BH1745_CTRL2_ADC_GAIN_MASK, value);
>  	gain = iio_gts_find_gain_by_sel(&data->gts, gain_sel);
> +	if (gain < 0)
> +		return gain;
>  
>  	ret = regmap_read(data->regmap, BH1745_MODE_CTRL1, &value);
>  	if (ret)
>  		return ret;
>  
>  	int_time_sel = FIELD_GET(BH1745_CTRL1_MEASUREMENT_TIME_MASK, value);
> -	int_time = iio_gts_find_itime_by_sel(&data->gts, int_time_sel);
> +	int_time = iio_gts_find_int_time_by_sel(&data->gts, int_time_sel);
> +	if (int_time < 0)
> +		return int_time;
>  
> -	return iio_gts_get_scale(&data->gts, gain, int_time->time_us, val,
> -				 val2);
> +	return iio_gts_get_scale(&data->gts, gain, int_time, val, val2);
>  }
>  
>  static int bh1745_set_scale(struct bh1745_data *data, int val)

