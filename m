Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045540;
	b=2eWDadkT5O7Ek9X060CqFSH6CXiLXLDKnDfEfgKWnX70KXJynSsEmOsfNrOJqNNwN+QU
	 8/gQ7nbcz0xsrRFFhs/8wKGO40jk1Pt4coUscTUlgm8d3M9wxkQ6RBaN4uB4SKoDv/3sJ
	 KvSEXk6S5P7nVV6dq6usl+EAeqx6kSYAY8Br8mbvAVPK0LaMO45ywVnRvQSPmVin27KiW
	 eXqhLDnhqbkIOSzRPIGLqyJ38zPOSSVkPNUWAl8VS3GzbXH1qKeF+RE3utVpdVXw54mit
	 2XAF3wVxCEalDc8CCjiLMJ7NQBRJ/iTEaouQ7NVu75UyRiNQJMBDSwHFFJMJXKOdYeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045540;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dYfidPfrY38nSwSBR+8D3vkYVVKFIKQakqvojBUZlbE=;
	b=UMorUHjoEyDno3IfuEwKyqBsOurKYnPwQap/QjZzjyeTugGmcXZHH9bTGp8NYbul3Df9
	 VDONW8X/2N7BBwPejuD4SUHsUdztledJYuhNnFcSXMtOE8b8KL9vGhpId9RT+cLYUeP6X
	 fZOE+fcqBlSZqySMy1vTv15+mgNNJ6ge/jIX2ginoch1VVR1p+7Xr2g1VFil6dI7lVKbw
	 OnMSbjS+0QaJfwOm02LUEgPa8kty9LLvyiyhQVulBmyKqbNMLTeWRwNtM5afAb8i65yET
	 3jSu4HLKOi3RWIqFG0+eXGBlgrUaDpJMMVbSwKr2fR5pDrv/M69WgDOMkYbtHzIXt5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odfVNaOb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D607E606A31A;
	Wed, 23 Dec 2026 17:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odfVNaOb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 270D71F000D9;
	Wed, 23 Dec 2026 17:05:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045540;
	bh=dYfidPfrY38nSwSBR+8D3vkYVVKFIKQakqvojBUZlbE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=odfVNaObuTWUKHgzZuUli6cpuI8+C+h+cl0tu50yXM51+525/WNi+6fodnHPCoDSZ
	 K4JQe9mMXMFZK6ndX8uhjckXvn5AnM3kM/yioWViOGnP48OK8ihPe8hO4MBFTSwWUz
	 saDVWEXg8ebDnDrzxUqGLCDkUz/W7k/hDQ7FAahQUQhKqrbHQUzrreYuHBNZkKmnI7
	 FkUUo1ezgmCzonvaQ6uGII4YtYgZKTDqcDZwMjCftj1bkFQVc1Pd766VqONypxpqeX
	 mrm4KCMtt4JdF4H+HNNRXYc1xwPopjJLF1k8EjAqEm7iFwdxk+KYRrCM8sSTn3h4vX
	 uKR3vV9rj0hTQ==
Date: Wed, 23 Dec 2026 17:05:31 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Varshini Rajendran <varshini.rajendran@microchip.com>
Cc: Andy Shevchenko <andy@kernel.org>, Eugen Hristev <ehristev@kernel.org>,
 David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Nicolas Ferre <nicolas.ferre@microchip.com>,
 "Alexandre Belloni" <alexandre.belloni@bootlin.com>, Claudiu Beznea
 <claudiu.beznea@tuxon.dev>, <linux-iio@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 2/2] iio: adc: at91-sama5d2_adc: do not expose the
 temperature channel to buffers
Message-ID: <20261223170531.61ea2493@jic23-hlaptop>
In-Reply-To: <20261223100052.3089935-3-varshini.rajendran@microchip.com>
References: <20261223100052.3089935-1-varshini.rajendran@microchip.com>
	<20261223100052.3089935-3-varshini.rajendran@microchip.com>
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

On Wed, 23 Dec 2026 15:30:52 +0530
Varshini Rajendran <varshini.rajendran@microchip.com> wrote:

> The temperature channel has scan_index 31, so it shows up in
> scan_elements (in_temp_en) although it cannot be captured in buffered
> mode: it has no scan_type, so with storagebits 0 a temp-only scan is
> rejected by the IIO core, temp + voltage is rejected as well, and temp +
> timestamp is accepted but delivers only the timestamp, since the trigger
> handlers only walk active_scan_mask up to num_channels. It also places a
> scan element after the timestamp (scan_index 24), while the timestamp
> must be the last one.
> 
> Set scan_index to -1 for the temperature channel so it is not offered for
> buffered capture.
> 
> at91_adc_fwnode_xlate() looks channels up by scan_index, and device trees
> refer to the temperature channel as <&adc 31>. Add a special case there
> and match it on its channel number instead.
> 
> Suggested-by: Jonathan Cameron <jic23@kernel.org>
> Signed-off-by: Varshini Rajendran <varshini.rajendran@microchip.com>
https://sashiko.dev/#/patchset/20261223100052.3089935-1-varshini.rajendran%40microchip.com

observes that doing this after the prior patches leaves
a nasty corner case. I think mark this one as a fix too and
put it before that one.

Note I don't really care about the -1 case it mentions for the patch 2.
A phandle with a negative index would be a very odd firmware bug.
So that one probably doesn't need closing down.
If you want to shut that out that's fine though.

Jonathan


> ---
>  drivers/iio/adc/at91-sama5d2_adc.c | 14 +++++++++++++-
>  1 file changed, 13 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/iio/adc/at91-sama5d2_adc.c b/drivers/iio/adc/at91-sama5d2_adc.c
> index 0467fe25aad0..cc0a4879bd99 100644
> --- a/drivers/iio/adc/at91-sama5d2_adc.c
> +++ b/drivers/iio/adc/at91-sama5d2_adc.c
> @@ -427,7 +427,7 @@ static const struct at91_adc_reg_layout sama7g5_layout = {
>  		.type = IIO_TEMP,					\
>  		.channel = num,						\
>  		.address =  addr,					\
> -		.scan_index = num,					\
> +		.scan_index = -1,					\
>  		.info_mask_separate = BIT(IIO_CHAN_INFO_PROCESSED),	\
>  		.info_mask_shared_by_all =				\
>  				BIT(IIO_CHAN_INFO_PROCESSED) |		\
> @@ -773,6 +773,18 @@ at91_adc_chan_get(struct iio_dev *indio_dev, int chan)
>  static inline int at91_adc_fwnode_xlate(struct iio_dev *indio_dev,
>  					const struct fwnode_reference_args *iiospec)
>  {
> +	/*
> +	 * The temperature channel cannot be captured in buffered mode, so it
> +	 * has scan_index -1 and at91_adc_chan_xlate() cannot find it. Device
> +	 * trees refer to it by its channel number (e.g. <&adc 31> for
> +	 * AT91_SAMA7G5_ADC_TEMP_CHANNEL), so match it on that instead.
> +	 */
> +	for (unsigned int i = 0; i < indio_dev->num_channels; i++) {
> +		if (indio_dev->channels[i].type == IIO_TEMP &&
> +		    indio_dev->channels[i].channel == iiospec->args[0])
> +			return i;
> +	}
> +
>  	return at91_adc_chan_xlate(indio_dev, iiospec->args[0]);
>  }
>  

