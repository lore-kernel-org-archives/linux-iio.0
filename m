Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797133594;
	b=W93nfCk1iXbmbxaO1sAWKhGGBc7p5k2iNfNI9B9ANtuJSKSMFcYBJ4XqhUA2u/mEsZq0
	 R3pgQH9e70Ek9+4odw5M5TuIBy5u4c7Z7PWUuFHx8EEbdAVyAhY25Qd42jn7Rl+Owulgv
	 gE4Cd/3XJLbEoWKMGzYN6o4fdXmx6AoGvG5YjIn1PnhDwyovTraFhDXqq+tTiFsErmMmL
	 aVbkJuCgn11guJSz4YAlL/lJ7lrGjpQp8ApRunr3ulXo3y1lFHEs+wF1eF6m0qn009GOJ
	 YiLC55s0L8o244LCP6fEok5StFpxeesBG9l7I4BGELXrB/YtqzvE9zqxEQsPsWrQ0ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797133594;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=blEzKXLDydziNTi/on9bvAG+t9C08PAziZsDhUoRJSQ=;
	b=eH7k9CNpwy7VAt/pTaUIROa3/en8AQscVJXmKQtQkxTmYpLQprRsC4cqGbB2AIkXIBMQ
	 6P1ROS/LttXqsankv5YJKtJOkxkv+EUr9RaTqvvtum/0+YMRRGY//AubBDMrV4FtdQZRl
	 eBHp4homJNKjxbx4fCiLylYIQiYntF4Bs295qDG34NwuI6G3LAnAhKnhYj9s07TVbbV6M
	 +gCVvlJH5LvHPgRCBZ/FWb2FYhBgXhxUV+k9FHmD1ZqNiV3909JdIPLiMButuRFCO/jnr
	 u386GTTRPgvjMc5vdZCC8oLb3Zm7YUfFLrgwJt/qKPbOFOvHoJ7Xq+L/QEuTRuY5KiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFSTf15T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71390606A31D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 03:46:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFSTf15T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDF421F00936;
	Sun, 13 Dec 2026 03:46:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797133594;
	bh=blEzKXLDydziNTi/on9bvAG+t9C08PAziZsDhUoRJSQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=OFSTf15TZq2eZTjrqbObK7L/QtCEhzoZYIzXy0xsAaM2we6Vtt8BZ8iFxvnaBZnI2
	 Nh7yJd+ytXVv/oRS8Cp9LDwRtJYr/ZZSneiTDkGE3Yq6tLQh5rN/3ZDocrSpSz/edU
	 xcfxW87ge/Ey/bnCFrqnvg6v13RqEIGwyHUF+cKU0rBRKVdR9T2MbSQef1meqcmjGK
	 XsTrNVCVuAKb/JbZ0JWS7eK3BFoe6qdY1RpiO4ZYgwq/1vmos61qtd5bFdkO6qZCVi
	 7mZgAXGyZEEQDZuBr7Imvkilpz7tkoapuDWPgJazQHbDkpdayA64q9uY4scEDtphL6
	 48i2gzP9lEGeQ==
Date: Sun, 13 Dec 2026 03:46:30 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: "David Lechner (TI)" <dlechner@baylibre.com>
Cc: Kurt Borja <kuurtb@gmail.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, Chris Hall <c-hall@ti.com>, Patrick Edwards
 <pedwards@ti.com>
Subject: Re: [PATCH] iio: adc: ti-ads1018: allow reading attributes while
 buffering
Message-ID: <20261213034630.0725718f@jic23-hlaptop>
In-Reply-To: <20261210-ti-ads1018-attrs-while-buffering-v1-1-a0f870d176f6@baylibre.com>
References: <20261210-ti-ads1018-attrs-while-buffering-v1-1-a0f870d176f6@baylibre.com>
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

On Thu, 10 Dec 2026 16:44:36 -0600
"David Lechner (TI)" <dlechner@baylibre.com> wrote:

> Only claim direct mode for reading in_*_raw.
> 
> Previously, ads1018_read_raw() claimed direct mode for every attribute,
> so reading scale or sampling_frequency returned -EBUSY while the buffer
> was enabled. These attributes only read cached values and do not touch
> the hardware.
> 
> Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>

Sashiko has a plausible report that this reveals an underlying
locking issue because the driver was relying on the lock hidden in the direct
mode claim (something it should not have been doing!)

https://sashiko.dev/#/patchset/20261210-ti-ads1018-attrs-while-buffering-v1-1-a0f870d176f6%40baylibre.com

> ---
>  drivers/iio/adc/ti-ads1018.c | 48 ++++++++++++++++++++++----------------------
>  1 file changed, 24 insertions(+), 24 deletions(-)
> 
> diff --git a/drivers/iio/adc/ti-ads1018.c b/drivers/iio/adc/ti-ads1018.c
> index 8f2d03eee77b6..3b5d885e8bf32 100644
> --- a/drivers/iio/adc/ti-ads1018.c
> +++ b/drivers/iio/adc/ti-ads1018.c
> @@ -289,26 +289,40 @@ static int ads1018_single_shot(struct ads1018 *ads1018,
>  
>  static int
>  ads1018_read_raw_direct_mode(struct iio_dev *indio_dev,
> -			     struct iio_chan_spec const *chan, int *val, int *val2,
> -			     long mask)
> +			     struct iio_chan_spec const *chan, int *val)
> +{
> +	struct ads1018 *ads1018 = iio_priv(indio_dev);
> +	u16 cnv;
> +	int ret;
> +
> +	ret = ads1018_single_shot(ads1018, chan, &cnv);
> +	if (ret)
> +		return ret;
> +
> +	cnv >>= chan->scan_type.shift;
> +	*val = sign_extend32(cnv, chan->scan_type.realbits - 1);
> +
> +	return IIO_VAL_INT;
> +}
> +
> +static int
> +ads1018_read_raw(struct iio_dev *indio_dev, struct iio_chan_spec const *chan,
> +		 int *val, int *val2, long mask)
>  {
>  	struct ads1018 *ads1018 = iio_priv(indio_dev);
>  	const struct ads1018_chip_info *chip_info = ads1018->chip_info;
>  	u8 addr = chan->scan_index;
>  	u8 pga_mode, drate_mode;
> -	u16 cnv;
>  	int ret;
>  
>  	switch (mask) {
>  	case IIO_CHAN_INFO_RAW:
> -		ret = ads1018_single_shot(ads1018, chan, &cnv);
> -		if (ret)
> -			return ret;
> -
> -		cnv >>= chan->scan_type.shift;
> -		*val = sign_extend32(cnv, chan->scan_type.realbits - 1);
> +		if (!iio_device_claim_direct(indio_dev))
> +			return -EBUSY;
> +		ret = ads1018_read_raw_direct_mode(indio_dev, chan, val);
> +		iio_device_release_direct(indio_dev);
>  
> -		return IIO_VAL_INT;
> +		return ret;
>  
>  	case IIO_CHAN_INFO_SCALE:
>  		switch (chan->type) {
> @@ -337,20 +351,6 @@ ads1018_read_raw_direct_mode(struct iio_dev *indio_dev,
>  	}
>  }
>  
> -static int
> -ads1018_read_raw(struct iio_dev *indio_dev, struct iio_chan_spec const *chan,
> -		 int *val, int *val2, long mask)
> -{
> -	int ret;
> -
> -	if (!iio_device_claim_direct(indio_dev))
> -		return -EBUSY;
> -	ret = ads1018_read_raw_direct_mode(indio_dev, chan, val, val2, mask);
> -	iio_device_release_direct(indio_dev);
> -
> -	return ret;
> -}
> -
>  static int
>  ads1018_read_avail(struct iio_dev *indio_dev, struct iio_chan_spec const *chan,
>  		   const int **vals, int *type, int *length, long mask)
> 
> ---
> base-commit: 3d5fc6629ce1a906615410a86a5410d2722693ec
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/jic23/iio.git togreg
> change-id: 20261210-ti-ads1018-attrs-while-buffering-1bf03508db03
> 
> Best regards,
> --  
> David Lechner (TI) <dlechner@baylibre.com>
> 

