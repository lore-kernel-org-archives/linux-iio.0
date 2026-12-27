Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798404399;
	b=Xl9RKq16OizRSMmNf8donFdJtpktyTkPwLgpd0zE9LW/R9ePcnyuM6muAhOIGPuz0wWW
	 yLsl6eH32n94d7RSKFozXy6nK2ZayBi5Yo6bEYsfr+eWDD1cLQ2cbo8AeyhIhGse/XC6Q
	 U9L26NpUcijH9+CnUNx9DlECqfRLzdTK/dFk/PYPYCB0/cwGtB8Ywby+Xw+Kd6qX5K8Xy
	 8dZrPcIgHmZMOoyHzr+D4EAIssESRr0vrJNT4FHiVSDOOm9vXVwNBic6oualJCZaQquiK
	 n1sH/4t0ZLf3wm3qzIbn+6F17IBw7BOjrlB0RCbHKFZnCOis38KxeaTxuGIH9sYbDwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798404399;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=GiR1GOFUnh4lvr4sQWAOT8ChB0C5+OahXrexxgAZmpM=;
	b=FkNYRqDcB8siMwWVbqmMnIMtVnKBZWrNigHYwOp7yvkLHTeou9ZHyUkA5dgmTA5ma+bE
	 6m2KidqAbTVM7nMO+4/XEmeuOOBffG4EE/fim5oJEr21efAyE1BgEGOawAvrh38COiDHH
	 O61MlWUlCoRkWWjnnguKOiOoZjksSJvCT0/tk1i+4Z1PqwF7YNrYrXIyHMF8DAt/q6tC2
	 6mfIWrVnW6zeQ8pztsrXNUIMTElMKXnv4OuUSkSVUlYa/77YCG0TFsM66LJ/Bhf8R/R9K
	 kmDKphXQa0899S4Vc7htMi9W5SFphFwiaSzoifvwh/qjyeO70FS7iB/MvGxO6GoS5UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kwzWG4IK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 169B4606A31A;
	Sun, 27 Dec 2026 20:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kwzWG4IK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B212F1F000D9;
	Sun, 27 Dec 2026 20:46:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798404398;
	bh=GiR1GOFUnh4lvr4sQWAOT8ChB0C5+OahXrexxgAZmpM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=kwzWG4IKFCCTpVnRF02pGaS4gunwkEx6ptznWwUCXfQn2AkeF6v/YyTJXTW/+vsuc
	 +g/LfvFUTUth4BzAQYCy92ERbBJc4tnx1ClVUFGUO6zXF465rECMug+anA/9oG5H+n
	 0O+Kq7NCc59XvfJQG45RtpicHCCenY46RFDjVB50N97wq5NQ0M8PwLa/p5lrCEfE2q
	 SDa6BulcgxkmkVT4uU7E7g/eKcJVG189Boc8Qaiej+IDdeS0U4GVgU53JSHUGzblEx
	 +wg8+e6hNsi3SU6Qs7EDKzJDjZDUkJsk8lvuGMLZ6MiZgzapo3pLQboYaPqd+6eW6u
	 esbyrwENHPjWA==
Message-ID: <d70a8a7e-03ae-496a-b2ea-f029dcddc385@kernel.org>
Date: Sun, 27 Dec 2026 22:46:20 +0200
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] iio: adc: at91-sama5d2_adc: skip the touch mask
 for unsupported devices
To: Varshini Rajendran <varshini.rajendran@microchip.com>,
 Jonathan Cameron <jic23@kernel.org>
Cc: Andy Shevchenko <andy@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, linux-iio@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261223100052.3089935-1-varshini.rajendran@microchip.com>
 <20261223100052.3089935-2-varshini.rajendran@microchip.com>
From: Eugen Hristev <ehristev@kernel.org>
Content-Language: en-US
In-Reply-To: <20261223100052.3089935-2-varshini.rajendran@microchip.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 12:00, Varshini Rajendran wrote:
> The SAMA7G5 and SAMA7D65 ADCs have no resistive touchscreen interface
> (no TSMR, XPOSR, YPOSR or PRESSR registers), so their platform data
> leaves touch_chan_x/y/p at 0. Probe still sets those indices in
> touch_st.channels_bitmask, which puts bit 0 there, and the driver then
> treats buffered capture of channel 0 as touchscreen use:
> 
> - channel 0 alone: at91_adc_current_chan_is_touch() returns true, the
>   buffer takes the touchscreen path and at91_adc_configure_touch() writes
>   the touchscreen settings to layout->TSMR, which is not defined for these
>   SoCs and so is offset 0x00, the control register CR. No data is
>   delivered.
> - channel 0 with any other channel: at91_adc_update_scan_mode() rejects
>   the mix of "touch" and regular channels with -EINVAL.
> 
> The same happens whenever the lower max_index + 1 bits of the scan mask
> are empty, e.g. for the temperature channel (scan index 31) with the
> timestamp.
> 
> Add a touch_supported flag, set it for SAMA5D2, and disable for
> unsupported devices - SAMA7G5 and SAMA7D65.
> 
> Fixes: 840bf6cb983f ("iio: adc: at91-sama5d2_adc: add support for sama7g5 device")
> Signed-off-by: Varshini Rajendran <varshini.rajendran@microchip.com>
> ---
>  drivers/iio/adc/at91-sama5d2_adc.c | 20 ++++++++++++++------
>  1 file changed, 14 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/iio/adc/at91-sama5d2_adc.c b/drivers/iio/adc/at91-sama5d2_adc.c
> index 78081cbfde5e..0467fe25aad0 100644
> --- a/drivers/iio/adc/at91-sama5d2_adc.c
> +++ b/drivers/iio/adc/at91-sama5d2_adc.c
> @@ -463,6 +463,7 @@ static const struct at91_adc_reg_layout sama7g5_layout = {
>   * @chan_realbits:	realbits for registered channels
>   * @temp_chan:		temperature channel index
>   * @temp_sensor:	temperature sensor supported
> + * @touch_supported:	the ADC has a resistive touchscreen interface

nit: I would write this like the ADC has touchscreen hardware support,
rather than interface

Otherwise
Reviewed-by: Eugen Hristev <ehristev@kernel.org>

>   */
>  struct at91_adc_platform {
>  	const struct at91_adc_reg_layout	*layout;
> @@ -480,6 +481,7 @@ struct at91_adc_platform {
>  	unsigned int				chan_realbits;
>  	unsigned int				temp_chan;
>  	bool					temp_sensor;
> +	bool					touch_supported;
>  };
>  
>  /**
> @@ -711,6 +713,7 @@ static const struct at91_adc_platform sama5d2_platform = {
>  	.touch_chan_y = AT91_SAMA5D2_TOUCH_Y_CHAN_IDX,
>  #define AT91_SAMA5D2_TOUCH_P_CHAN_IDX	(AT91_SAMA5D2_TOUCH_Y_CHAN_IDX + 1)
>  	.touch_chan_p = AT91_SAMA5D2_TOUCH_P_CHAN_IDX,
> +	.touch_supported = true,
>  #define AT91_SAMA5D2_MAX_CHAN_IDX	AT91_SAMA5D2_TOUCH_P_CHAN_IDX
>  	.max_channels = ARRAY_SIZE(at91_sama5d2_adc_channels),
>  	.max_index = AT91_SAMA5D2_MAX_CHAN_IDX,
> @@ -1280,6 +1283,9 @@ static bool at91_adc_current_chan_is_touch(struct iio_dev *indio_dev)
>  {
>  	struct at91_adc_state *st = iio_priv(indio_dev);
>  
> +	if (!st->soc_info.platform->touch_supported)
> +		return false;
> +
>  	return !!bitmap_subset(indio_dev->active_scan_mask,
>  			       &st->touch_st.channels_bitmask,
>  			       st->soc_info.platform->max_index + 1);
> @@ -2327,12 +2333,14 @@ static int at91_adc_probe(struct platform_device *pdev)
>  	indio_dev->channels = *st->soc_info.platform->adc_channels;
>  	indio_dev->num_channels = num_channels;
>  
> -	bitmap_set(&st->touch_st.channels_bitmask,
> -		   st->soc_info.platform->touch_chan_x, 1);
> -	bitmap_set(&st->touch_st.channels_bitmask,
> -		   st->soc_info.platform->touch_chan_y, 1);
> -	bitmap_set(&st->touch_st.channels_bitmask,
> -		   st->soc_info.platform->touch_chan_p, 1);
> +	if (st->soc_info.platform->touch_supported) {
> +		bitmap_set(&st->touch_st.channels_bitmask,
> +			   st->soc_info.platform->touch_chan_x, 1);
> +		bitmap_set(&st->touch_st.channels_bitmask,
> +			   st->soc_info.platform->touch_chan_y, 1);
> +		bitmap_set(&st->touch_st.channels_bitmask,
> +			   st->soc_info.platform->touch_chan_p, 1);
> +	}
>  
>  	st->oversampling_ratio = 1;
>  

