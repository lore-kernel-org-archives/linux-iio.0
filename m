Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781481;
	b=KwGGeWCoELQNDIOI1a9QVwZJ0iuGngMkWx59v/PTpksyU49Uhi4YtwW4h5XfDgbzXT2n
	 MlhAVopkwN0NPdtF0dR7EP8/9NXv6yd4PAlc1buKzlkPs/vYtigyJ64uQZS4QwhjqAFJf
	 Blf5ZejM8FqPYVtsd+D3NZjcfV+2xHXdsa5JRfndZbmFPWA0QjEC7CWNGQNxU5iwlB/DU
	 FcPwGFc+rL1hPy0K8cPVqkSsddCE1O5/MTTCt+xrIZ15Bdek6PMRQFinzmqWRA3OQ47B4
	 gT8PrXypMQg8U+PDwoU8ZM75b1KOdwWPVwvMhIb+vd3ReHgeMXWXbe/TtsR/vd5b9LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781481;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HTKC1hQ2YXqwZJ21+ntUnd77Xa7GNJQpk0ZcCvKmYZM=;
	b=0si4KYeBaQslpTxs8+32I1wgDn/QFlwJ+A6gjrrWKGVbixApZJX81wm5C1S6i7PLEs4j
	 wHR7j7va5LbZx6mFfEKXc4s6rFgrmjEXDSqtOyoiVLGUtuUHh20c8opsS8fGe55SBNiVp
	 3GyTwUChN4/b+vlBz/E7Gks++BJdiIxr5WVqwUXuk7C+bfLPAAOpHAnuZ8uOOqSTDA1n4
	 jLlJ8+RPcKM2+37Ei/FvqPV3D+XztgQseLXBuVn7j3hw+QwlrI3h6ISdwDR2NaYv6vQa5
	 hKOpc1f22MSmM4IicDmRpeuaxrAf7kJz6iQyA+7+s78lSWjJv9fuZV3P+HSjgH6dHCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cm5XAFrG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F326606A31A;
	Sun, 20 Dec 2026 15:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cm5XAFrG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C67D1F000D9;
	Sun, 20 Dec 2026 15:44:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797781480;
	bh=HTKC1hQ2YXqwZJ21+ntUnd77Xa7GNJQpk0ZcCvKmYZM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=cm5XAFrGdf7uPE+LrUcW2zR98ekCbXmQffVzjRPtTHxgQO2uRm4B5tOeuWqp8waE5
	 pz6zfm6fZkB4imAlgCHRhHXxOWfX586VNge7MxiYP90Tts1QTomfxA9PhKmAUnJnRC
	 jmCB+roYeMviCiWFBpUK6Qgz7Lkwi0z125oMS+HZ2s9OIMw5A29swC8vZUT9PO2puM
	 2Ch2h0+T71LNIJ3G7aV8Sd5ybnzV0b91rGPPa84EC8o5z3yoQGyqIqbLciqwfr/ot8
	 B9DfQnm4v86NYLi2D0sbj2pqOLyFt41lrsf3E6BX6WfJKSvF74KEFfFjtatzWWuvwq
	 +yaVTDbOEq4AA==
Date: Sun, 20 Dec 2026 15:44:29 +0000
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
Subject: Re: [PATCH v3 07/21] iio: adc: ad4170-4: Fix output data rate on
 AD4190-4 and AD4195-4
Message-ID: <20261220154429.1bdf9dea@jic23-hlaptop>
In-Reply-To: <20261218-ad419x-release-v3-7-8c0cc98464b5@analog.com>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
	<20261218-ad419x-release-v3-7-8c0cc98464b5@analog.com>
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

On Fri, 18 Dec 2026 16:10:27 +0100
Janani Sunil <janani.sunil@analog.com> wrote:

> The main clock divider (CLOCKDIV in CLOCK_CTRL) defaults to divide-by-1
> on the AD4170-4, but to divide-by-2 on the AD4190-4 and AD4195-4. The
> driver uses the undivided input clock for the sample rate table and the
> conversion timeout. On AD4190-4 and AD4195-4 this doubles the reported
> sampling frequencies and halves the calculated settling time.
> 
> Add a per-device clock_div to chip_info and divide the main clock by it.
> Initialize each channel's FILTER_FS to its reset value of 4. A fixed
> default sampling frequency assumes a 16 MHz clock and can make probe fail
> with -EINVAL for a valid external clock. For example, with a 12 MHz clock
> the default filter on AD4190-4 runs at 46875 samples per second.
> 
> Fixes: 5731f2a06c0f ("iio: adc: Add basic support for AD4170-4")
> Signed-off-by: Janani Sunil <janani.sunil@analog.com>
> ---
> 
You addressed the sashiko review comment on this previous version thread.
To link things together it would be helpful to either have a Link here under
the --- or just repeat what you said there about the reset value being safe.

Anyhow, I went looking and found it.

Applied.

Thanks,

Jonathan

> AI-assisted review identified the probe failure with a valid external clock.
> ---
>  drivers/iio/adc/ad4170-4.c | 19 +++++++++++--------
>  1 file changed, 11 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
> index f36d4bc2af29..d4a7654bb28b 100644
> --- a/drivers/iio/adc/ad4170-4.c
> +++ b/drivers/iio/adc/ad4170-4.c
> @@ -194,7 +194,6 @@
>  #define AD4170_SPI_INST_PHASE_LEN			2
>  #define AD4170_SPI_MAX_XFER_LEN				6
>  #define AD4170_NUM_CURRENT_SRC				4
> -#define AD4170_DEFAULT_SAMP_RATE			(125 * HZ_PER_KHZ)
>  
>  #define AD4170_INT_REF_2_5V				2500000
>  
> @@ -211,6 +210,7 @@
>  #define AD4170_SINC5_MIN_FS				1
>  #define AD4170_SINC5_MAX_FS				256
>  
> +#define AD4170_FILTER_FS_REG_DEFAULT			4
>  #define AD4170_GAIN_REG_DEFAULT				0x555555
>  
>  #define AD4170_ADC_CTRL_CONT_READ_EXIT			0xA5
> @@ -374,18 +374,22 @@ static const char * const ad4170_sensor_type[] = {
>  
>  struct ad4170_chip_info {
>  	const char *name;
> +	unsigned int clock_div;
>  };
>  
>  static const struct ad4170_chip_info ad4170_chip_info = {
>  	.name = "ad4170-4",
> +	.clock_div = 1,
>  };
>  
>  static const struct ad4170_chip_info ad4190_chip_info = {
>  	.name = "ad4190-4",
> +	.clock_div = 2,
>  };
>  
>  static const struct ad4170_chip_info ad4195_chip_info = {
>  	.name = "ad4195-4",
> +	.clock_div = 2,
>  };
>  
>  /*
> @@ -437,6 +441,7 @@ static const char * const ad4170_filt_names[] = {
>  
>  struct ad4170_state {
>  	struct mutex lock; /* Protect read-modify-write and multi write sequences */
> +	const struct ad4170_chip_info *chip;
>  	int vrefs_uv[AD4170_MAX_SUP];
>  	u32 mclk_hz;
>  	struct ad4170_setup_info setup_infos[AD4170_MAX_SETUPS];
> @@ -2471,7 +2476,7 @@ static int ad4170_clock_select(struct iio_dev *indio_dev)
>  
>  	if (!ext_clk) {
>  		/* Use internal clock reference */
> -		st->mclk_hz = AD4170_INT_CLOCK_16MHZ;
> +		st->mclk_hz = AD4170_INT_CLOCK_16MHZ / st->chip->clock_div;
>  		st->clock_ctrl |= FIELD_PREP(AD4170_CLOCK_CTRL_CLOCKSEL_MSK,
>  					     AD4170_CLOCK_CTRL_CLOCKSEL_INT_OUT);
>  
> @@ -2498,6 +2503,8 @@ static int ad4170_clock_select(struct iio_dev *indio_dev)
>  				     st->mclk_hz);
>  	}
>  
> +	st->mclk_hz /= st->chip->clock_div;
> +
>  	return 0;
>  }
>  
> @@ -2614,6 +2621,7 @@ static int ad4170_initial_config(struct iio_dev *indio_dev)
>  		chan_info = &st->chan_infos[chan->address];
>  
>  		setup = &chan_info->setup;
> +		setup->filter_fs = AD4170_FILTER_FS_REG_DEFAULT;
>  		setup->gain = AD4170_GAIN_REG_DEFAULT;
>  		ret = ad4170_write_channel_setup(st, chan->address, false);
>  		if (ret)
> @@ -2628,12 +2636,6 @@ static int ad4170_initial_config(struct iio_dev *indio_dev)
>  			return dev_err_probe(dev, ret,
>  					     "Failed to write CHAN_MAP_REG\n");
>  
> -		ret = ad4170_set_channel_freq(st, chan,
> -					      AD4170_DEFAULT_SAMP_RATE, 0);
> -		if (ret)
> -			return dev_err_probe(dev, ret,
> -					     "Failed to set channel freq\n");
> -
>  		ret = ad4170_fill_scale_tbl(indio_dev, chan);
>  		if (ret)
>  			return dev_err_probe(dev, ret,
> @@ -2926,6 +2928,7 @@ static int ad4170_probe(struct spi_device *spi)
>  	if (!chip)
>  		return -EINVAL;
>  
> +	st->chip = chip;
>  	indio_dev->name = chip->name;
>  	indio_dev->info = &ad4170_info;
>  
> 

