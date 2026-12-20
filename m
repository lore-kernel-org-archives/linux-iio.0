Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781976;
	b=0PFifOXxUcBFlupYbAr2+fvXS47bZ8eq5JtdjTH3XgAcsLfRTR6l0x0PS5zpTrKeeQHU
	 hzVHE6V6hxXMMTQpViUeuG63VCIxH9Fgupbxcq63RoQD38VagYygFZRh/WcFfo1CTz2LP
	 OfFGJzW7ue8bVUUztSKg5aQatUMF7YKPBVcFLCek3hD5MLhtbbLwlLieNx1Taq3Cio4n2
	 FvAS/kymEevdpzXKjn6swahlR4fHg+1FZh6lKwX3Nke5xWE62FiiQKi5FkdS1I6u1duTa
	 JJUI114XKV9fXS3bwb+li1IvfMVdzZwLgKlIqDsSmBqOKksiiL8tkDXk/jg9NlnOYJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781976;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LCULfIEEKIjsAc2BB7JRRHdXF0c13OD2Is+9HufDI6U=;
	b=d2qlJHiZABqd4h3y5vU0Qi+KBTZU+lgMeqX8jcukLCYUCt9YCDnNXJ5if53j1rUhKHHx
	 zTRQdCjtCD1edwNt2LM5fs8z5Z/OJoDuPHd6G8qnq+Y8/eA0lEofbn878GmWCmObFh5Gy
	 T36apqG/v+nBeUD2uxEJUucWbfg7rsOQ50tQyz1PfVHToZs/S5lVqbvB39GvQgLcjGJAO
	 ilPI84fwDIJXcKYn78FCXuWCUvk5zHmvosfLgqpPCYfNzEAv2szugSpsa/YkhZUs7RSyq
	 iHESs0zUU3mwvQMosWzgHyaSSF0+EKYEEwOGom5/wSgx1gtWHF6I8S+U623342Assfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nyCkNnrC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3439606A31A;
	Sun, 20 Dec 2026 15:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nyCkNnrC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6E911F000D9;
	Sun, 20 Dec 2026 15:52:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797781975;
	bh=LCULfIEEKIjsAc2BB7JRRHdXF0c13OD2Is+9HufDI6U=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=nyCkNnrCcaHkk8lrW2LuOGx44HthCDv+BkfSc0VL7AA+Gfkq8Ol7kcJjzqHjeHKmZ
	 lT3zUR3pyH6t/aW9yTCnMyyc5tUl+9U4skmzSugTzVRas5tUtvng7SDipBqsAZeZNq
	 1g8fid2p40qdEU/Ii8b6J0AGQAbnbut3YIScEkaPO008OjNNT8lNI4G7jXb9jKgsBP
	 wa6PGO0r64ufio1G0tO2PI1zF+zD5RntG4EwYx7xs4t/iZK6KyM/NGA6ytKtHdVUri
	 nGEsL+a4+ZB951ZQ07HDTRKXnZCX2/vEDrkn3JkOITwWy/RydUhPkeyF2Jy2rEdk18
	 6/sp+lLIoaNlw==
Date: Sun, 20 Dec 2026 15:52:45 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Janani Sunil <janani.sunil@analog.com>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Ana-Maria Cusco
 <ana-maria.cusco@analog.com>, Conor Dooley <conor.dooley@microchip.com>,
 <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux@analog.com>, <devicetree@vger.kernel.org>, Janani Sunil
 <jananisunil.dev@gmail.com>
Subject: Re: [PATCH v3 13/21] iio: adc: ad4170-4: Restrict current sources
 and AC excitation to supported parts
Message-ID: <20261220155245.0dd2ca2f@jic23-hlaptop>
In-Reply-To: <20261218-ad419x-release-v3-13-8c0cc98464b5@analog.com>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
	<20261218-ad419x-release-v3-13-8c0cc98464b5@analog.com>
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

On Fri, 18 Dec 2026 16:10:33 +0100
Janani Sunil <janani.sunil@analog.com> wrote:

> The AD4190-4 and AD4195-4 have two excitation current sources instead
> of four, and their CHOP_ADC field reserves the GPIO AC excitation codes
> 10 and 11. The driver allocates current sources across all channels
> from four slots regardless of the device, so a third current-excited
> channel programs the absent CURRENT_SOURCE2, and an AC-excited bridge
> without excitation currents programs a reserved CHOP_ADC value.
> 
> Add the number of current sources and GPIO AC excitation support to
> chip_info, bound the allocation by the former and reject the GPIO AC
> excitation mode on devices without it.
> 
> Fixes: 6098df897d13 ("iio: adc: ad4170-4: Add support for weigh scale, thermocouple, and RTD sens")
> Signed-off-by: Janani Sunil <janani.sunil@analog.com>
Applied.

> ---
>  drivers/iio/adc/ad4170-4.c | 15 +++++++++++++--
>  1 file changed, 13 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
> index 7188850ab462..bd4f70cbf7cc 100644
> --- a/drivers/iio/adc/ad4170-4.c
> +++ b/drivers/iio/adc/ad4170-4.c
> @@ -380,6 +380,8 @@ struct ad4170_chip_info {
>  	const unsigned int *sinc5_filt_fs_tbl;
>  	unsigned int sinc5_filt_fs_tbl_size;
>  	unsigned int clock_div;
> +	unsigned int num_current_src;
> +	bool has_gpio_ac_excitation;
>  };
>  
>  static const struct ad4170_chip_info ad4170_chip_info = {
> @@ -387,6 +389,8 @@ static const struct ad4170_chip_info ad4170_chip_info = {
>  	.sinc5_filt_fs_tbl = ad4170_sinc5_filt_fs_tbl,
>  	.sinc5_filt_fs_tbl_size = ARRAY_SIZE(ad4170_sinc5_filt_fs_tbl),
>  	.clock_div = 1,
> +	.num_current_src = 4,
> +	.has_gpio_ac_excitation = true,
>  };
>  
>  static const struct ad4170_chip_info ad4190_chip_info = {
> @@ -394,6 +398,7 @@ static const struct ad4170_chip_info ad4190_chip_info = {
>  	.sinc5_filt_fs_tbl = ad4190_sinc5_filt_fs_tbl,
>  	.sinc5_filt_fs_tbl_size = ARRAY_SIZE(ad4190_sinc5_filt_fs_tbl),
>  	.clock_div = 2,
> +	.num_current_src = 2,
>  };
>  
>  static const struct ad4170_chip_info ad4195_chip_info = {
> @@ -401,6 +406,7 @@ static const struct ad4170_chip_info ad4195_chip_info = {
>  	.sinc5_filt_fs_tbl = ad4190_sinc5_filt_fs_tbl,
>  	.sinc5_filt_fs_tbl_size = ARRAY_SIZE(ad4190_sinc5_filt_fs_tbl),
>  	.clock_div = 2,
> +	.num_current_src = 2,
>  };
>  
>  /*
> @@ -1935,11 +1941,11 @@ static int ad4170_setup_current_src(struct ad4170_state *st,
>  		unsigned int pin = exc_pins[i];
>  		unsigned int current_src = 0;
>  
> -		for (j = 0; j < AD4170_NUM_CURRENT_SRC; j++)
> +		for (j = 0; j < st->chip->num_current_src; j++)
>  			if (st->cur_src_pins[j] == AD4170_CURRENT_SRC_DISABLED)
>  				break;
>  
> -		if (j == AD4170_NUM_CURRENT_SRC)
> +		if (j == st->chip->num_current_src)
>  			return dev_err_probe(&st->spi->dev, -EINVAL,
>  					     "Too many excitation current sources\n");
>  
> @@ -2013,6 +2019,7 @@ static int ad4170_setup_bridge(struct ad4170_state *st,
>  			       unsigned int *exc_curs, int num_exc_pins,
>  			       bool ac_excited)
>  {
> +	struct device *dev = &st->spi->dev;
>  	unsigned long gpio_mask;
>  	unsigned int i;
>  	int ret;
> @@ -2028,6 +2035,10 @@ static int ad4170_setup_bridge(struct ad4170_state *st,
>  							exc_curs, num_exc_pins,
>  							ac_excited);
>  
> +	if (!st->chip->has_gpio_ac_excitation)
> +		return dev_err_probe(dev, -EINVAL,
> +				     "AC excitation through GPIOs not supported\n");
> +
>  	/*
>  	 * Else, use predefined ACX1, ACX1 negated, ACX2, ACX2 negated signals
>  	 * to AC excite the bridge. Those signals are output on GPIO2, GPIO0,
> 

