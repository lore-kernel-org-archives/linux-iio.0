Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796514839;
	b=0pOeEys2wFmqa6hugdd1iW1KcVq9WhT88Ujqa4FgBROsr73PH251P59JgZwIVcNt50mL
	 TPFSPLqOaou/+rNUg2DyIj6Aqn6L9f+bpqvZxOzRJHAui7+4IJcz6LykA85mnyxz/w9+t
	 DZ+QIopu4/x5NL1hzqo9MjEKIRXr9IcEFYGoNljbjPesmt2OV92Uhqo54CuuXA0MhebwF
	 QIW5NExSi4dLMLls4AlHikI1CK1ibVKXpQM/02p7L3Rkv7/E/DyZ5UPZB+BqqrWWAaxm6
	 6PbB9DGtqF/J9pRhh4wUhdxa6SVANqH2rKBu9gIsRwtCrj0MX78RlctY14qGP3mlRIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796514839;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2t9hKuU8vXSOm655+/rM3ogumqNjZbZgmG+kd3v1wOw=;
	b=A0swn3Y+XPjyl7hME7d/ztBwZtIrT5AQ074WtUtbcNv1uOw0CX7lxb+OCrGiWTW+3ayy
	 R3QWLSlGQCH8NrZ4zOCObZL5U12C3jSXMBwqcOzUxdiHtRZhCRDurO7pInpnYt28IhvZh
	 Eb9dT1JHKyKwWq7VZ6IoMA1ciJnqz963HZEsj/JH4BddCwEC2TQdlwgwFPvK8RMpYxHkt
	 Mrxq896BJkgKF9N/EOX6s1TjtDnyGpRsJckNrER6TjRAtm30cnzT/zH04E8Asx3Rh9VOL
	 xZ+662bZ4esSDToobU7Vegk2syTevtQIbOsehI3tcXavye5UTUq7f+eJyx2Ivtrnz5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LcYQI+bN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEAC9606A31F;
	Sat,  5 Dec 2026 23:53:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LcYQI+bN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 411C61F0092B;
	Sat,  5 Dec 2026 23:53:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796514838;
	bh=2t9hKuU8vXSOm655+/rM3ogumqNjZbZgmG+kd3v1wOw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=LcYQI+bNYcVTO6yzz9dkz0nLTKxr9T3u8/YSYI184TwA2miq8vZ2DSQckhx4IjUUV
	 ChiiXjcR7CR0Mxifs+zLthodNbgRzMxbcuHFfRM+zeng+3DGEaW7Ndz1PagnVG8fQN
	 0aPgRAroOSsaUpEDjJlpDSrbIX38VbXs+Zk3P98j6W2eS6Hp7/mVCn1xwwuG4hPH5u
	 QzlRSSOav9K2CBch+n15FHJCtLfbYyh5vNkMOYHK+I8ztPFq0olaRKI0h5OhCXzQ5p
	 MJ6Y4K6KrvHCCiNByqAde15WQ9a8tWWErK5IM7V6sI8JZ2LYmja+r5M4B7jL7JMDNR
	 DlPqfd97PKvNA==
Date: Sat, 5 Dec 2026 23:53:51 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Varshini Rajendran <varshini.rajendran@microchip.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Claudiu Beznea
 <claudiu.beznea@tuxon.dev>, Eugen Hristev <ehristev@kernel.org>, David
 Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, "Nicolas Ferre" <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 <linux-iio@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v7 08/18] iio: adc: at91-sama5d2_adc: adapt the driver
 for sama7d65
Message-ID: <20261205235351.62799059@jic23-hlaptop>
In-Reply-To: <20261202070458.87970-9-varshini.rajendran@microchip.com>
References: <20261202070458.87970-1-varshini.rajendran@microchip.com>
	<20261202070458.87970-9-varshini.rajendran@microchip.com>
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

On Wed, 2 Dec 2026 12:34:46 +0530
Varshini Rajendran <varshini.rajendran@microchip.com> wrote:

> Add support for sama7d65 ADC. The differences are highlighted with the
> compatible. The calibration data layout is the main difference.
> 
> Update Kconfig help text to mention SAMA7 SoC family support.
> 
> Signed-off-by: Varshini Rajendran <varshini.rajendran@microchip.com>
https://sashiko.dev/#/patchset/20261202070458.87970-1-varshini.rajendran%40microchip.com

If the two comments are wrong, then just reply here to say why.
(Note I didn't look, but they sounded plausible!)

> ---
>  drivers/iio/adc/Kconfig            |  2 +-
>  drivers/iio/adc/at91-sama5d2_adc.c | 29 +++++++++++++++++++++++++++++
>  2 files changed, 30 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
> index a802d8ee4dd9..10e726b2b68f 100644
> --- a/drivers/iio/adc/Kconfig
> +++ b/drivers/iio/adc/Kconfig
> @@ -665,7 +665,7 @@ config AT91_SAMA5D2_ADC
>  	select IIO_TRIGGERED_BUFFER
>  	help
>  	  Say yes here to build support for Atmel SAMA5D2 ADC which is
> -	  available on SAMA5D2 SoC family.
> +	  available on SAMA5D2 and SAMA7 SoC families.
>  
>  	  To compile this driver as a module, choose M here: the module will be
>  	  called at91-sama5d2_adc.
> diff --git a/drivers/iio/adc/at91-sama5d2_adc.c b/drivers/iio/adc/at91-sama5d2_adc.c
> index 604434fec2ba..7403d62e8120 100644
> --- a/drivers/iio/adc/at91-sama5d2_adc.c
> +++ b/drivers/iio/adc/at91-sama5d2_adc.c
> @@ -528,6 +528,15 @@ static const struct at91_adc_temp_calib_layout sama7g5_temp_calib = {
>  	.p1_scale = { .numerator = 1000, .denominator = 1 },
>  };
>  
> +static const struct at91_adc_temp_calib_layout sama7d65_temp_calib = {
> +	.tag_idx = 1,
> +	.p1_idx = 3,
> +	.p4_idx = 2,
> +	.p6_idx = 5,
> +	.min_len = 11,
> +	.p1_scale = { .numerator = 1, .denominator = 1000 },
> +};
> +
>  /* Temperature sensor calibration - Vtemp voltage sensitivity to temperature. */
>  #define AT91_ADC_TS_VTEMP_DT		(2080U)
>  
> @@ -766,6 +775,23 @@ static const struct at91_adc_platform sama7g5_platform = {
>  	.temp_calib_layout = &sama7g5_temp_calib,
>  };
>  
> +static const struct at91_adc_platform sama7d65_platform = {
> +	.layout = &sama7g5_layout,
> +	.adc_channels = &at91_sama7g5_adc_channels,
> +	.nr_channels = AT91_SAMA7G5_SINGLE_CHAN_CNT +
> +		       AT91_SAMA7G5_DIFF_CHAN_CNT +
> +		       AT91_SAMA7G5_TEMP_CHAN_CNT,
> +	.max_channels = ARRAY_SIZE(at91_sama7g5_adc_channels),
> +	.max_index = AT91_SAMA7G5_MAX_CHAN_IDX,
> +	.hw_trig_cnt = AT91_SAMA7G5_HW_TRIG_CNT,
> +	.osr_mask = GENMASK(18, 16),
> +	.oversampling_avail = { 1, 4, 16, 64, 256 },
> +	.oversampling_avail_no = 5,
> +	.chan_realbits = 16,
> +	.temp_sensor = true,
> +	.temp_calib_layout = &sama7d65_temp_calib,
> +};
> +
>  static int at91_adc_chan_xlate(struct iio_dev *indio_dev, int chan)
>  {
>  	int i;
> @@ -2636,6 +2662,9 @@ static const struct of_device_id at91_adc_dt_match[] = {
>  	}, {
>  		.compatible = "microchip,sama7g5-adc",
>  		.data = &sama7g5_platform,
> +	}, {
> +		.compatible = "microchip,sama7d65-adc",
> +		.data = &sama7d65_platform,
>  	}, {
>  		/* sentinel */
>  	}

