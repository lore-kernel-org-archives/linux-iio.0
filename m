Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797772063;
	b=Z7UjUdS7rSqUjRLh5uNv7eEIV53Xw9UgTdJJTw9hbUubvNb8ud+xzf/6YQHqNE/5rHYx
	 nTNN2zVImr+UOANoq1/NK1pgwth8pjEwx6gENbrOn42AxmBbjX+HR92XSjKV9aIS4Sv+J
	 lRC9cmqC7iQwKekuEGcjjkbZKt8LZa/5hLr8PzPHY9xINX6zDsfdrulULXQvpTGoQgy2H
	 vO1KWE+Ev/Acq/doccK06Ny2mP30foKQMaDTsl4TVnP0sCTI4vLp5QABwnVhfLWazlaYh
	 nEpQBcAd3/0re/250sbreWBlWde9vihIiGoClpYc/oy+0nfm1D6STUV8VaXa1TAFnhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797772063;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KIswBR2GxpGQn+vtCPMoNu6jqPtvrAB6n/Eq6SY2czo=;
	b=bJQqfH3dTsww1/kW7BBVmpMK410rdHCiR9prrwTVJKT1idgAEwvqs1+JA1/bEnLp9aiC
	 VQciHPH7cC0EoSfOIFPncLqv8DENVRjTj8t+61N+kzG+I1GlKAHj1HGHHJIHtUYRc4Bzr
	 CpZNeFdyAB+JTV9d5jFhXBPexbbykBYX+GXFLkbY7eM+BXsT+LnxLKs0BPNKTHiwHHMDe
	 omYpUTzM6jm3mLby2N6ZT41GNigF8QApR3nZviRANXxIICpxCWp1gpaUYDfyFOj9b/W/r
	 7Jfohz2xcN6HzYBwuEqKCj8iqSw/OfSmwZCDno2Qp6cO4g838yCmvF5pySYLyYHK5hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ba7ujN/m";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D644606A32F
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 13:07:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ba7ujN/m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88ED51F000DB;
	Sun, 20 Dec 2026 13:07:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797772063;
	bh=KIswBR2GxpGQn+vtCPMoNu6jqPtvrAB6n/Eq6SY2czo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ba7ujN/mtkzXF/dM68pFcVTslMLibHNRz6NIhQEksbQZMzmN0Q3z0LWcsgR2KHBS9
	 VlCG9NoAvhCxJ9XC6iI4BhtOUDzm62xPtIZ6Eqlfld537QN/ew28KWRRDeayTQ+yRp
	 crLgQSI05UqQJVKb8WoW8a62lgtxYUZ7Xyjd1YWQeOheN2uHgCCBEPRs1kbJXECOzG
	 3rR1/oxzShDjMC4bnqbDb/2BUZF1joGwi6m40+5qa6rk1t5sWkx6oKzBpPFT53/niV
	 mxqnOu+igGtOPRdEEaJiDnm+ATjaEd9NdqemNjSj/glf4yS3J+Q375bmYoBWCCEjUF
	 nNuU9TbMIA81w==
Date: Sun, 20 Dec 2026 13:07:33 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Nicolas Ferre
 <nicolas.ferre@microchip.com>, Alexandre Belloni
 <alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Maxime Ripard
 <mripard@kernel.org>, linux-iio@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v7 07/10] iio: adc: at91_adc: use local struct device
 pointer in probe
Message-ID: <20261220130733.2e38e340@jic23-hlaptop>
In-Reply-To: <20261220-at91-adc-v7-v7-7-9ef936d4e3d9@gmail.com>
References: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
	<20261220-at91-adc-v7-v7-7-9ef936d4e3d9@gmail.com>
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

On Sun, 20 Dec 2026 14:21:21 +0200
Abdelnasser Hussein <abdelnasserhussein11@gmail.com> wrote:

> Convert the remaining &pdev->dev and &idev->dev uses in
> at91_adc_probe() to the local dev pointer, and pass sizeof(*st) to
> devm_iio_device_alloc().
> 
> The diagnostics that used &idev->dev now use dev: at this point idev has
> not been registered with iio_device_register() yet, so its &idev->dev is
> not the device that userspace sees, while dev is the parent platform
> device that probe() runs for.  Using dev unifies the device pointer used
> across probe().
> 
> While at it, reshape the devm_request_irq() calls.
> 
> Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
There is a little bit of sashiko feedback that is possibly worth
handling. Chances of a memory allocation failure is very low and very noisy
so I'm not that bothered, but just wanted to flag it up to you.
https://sashiko.dev/#/patchset/20261220-at91-adc-v7-v7-0-9ef936d4e3d9%40gmail.com

To tighten that up, you'd need to pull the string match call into a separate
nested if statement and check specifically for -ENODATA I think.

> ---
>  drivers/iio/adc/at91_adc.c | 39 ++++++++++++++++++---------------------
>  1 file changed, 18 insertions(+), 21 deletions(-)
> 
> diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
> index 565709010ae5..b4c9bff27941 100644
> --- a/drivers/iio/adc/at91_adc.c
> +++ b/drivers/iio/adc/at91_adc.c
> @@ -1004,13 +1004,13 @@ static int at91_adc_probe(struct platform_device *pdev)
>  	struct at91_adc_state *st;
>  	u32 reg, prop;
>  
> -	idev = devm_iio_device_alloc(&pdev->dev, sizeof(struct at91_adc_state));
> +	idev = devm_iio_device_alloc(dev, sizeof(*st));
>  	if (!idev)
>  		return -ENOMEM;
>  
>  	st = iio_priv(idev);
>  
> -	st->caps = device_get_match_data(&pdev->dev);
> +	st->caps = device_get_match_data(dev);
>  	if (!st->caps)
>  		return -ENODATA;
>  
> @@ -1051,7 +1051,7 @@ static int at91_adc_probe(struct platform_device *pdev)
>  	    device_property_match_string(dev, "atmel,adc-use-res", "lowres") >= 0)
>  		st->res = st->caps->low_res_bits;
>  
> -	dev_info(&idev->dev, "Resolution used: %u bits\n", st->res);
> +	dev_info(dev, "Resolution used: %u bits\n", st->res);
>  
>  	st->registers = &st->caps->registers;
>  	st->num_channels = st->caps->num_channels;
> @@ -1065,7 +1065,7 @@ static int at91_adc_probe(struct platform_device *pdev)
>  
>  	platform_set_drvdata(pdev, idev);
>  
> -	idev->name = dev_name(&pdev->dev);
> +	idev->name = dev_name(dev);
>  	idev->modes = INDIO_DIRECT_MODE;
>  	idev->info = &at91_adc_info;
>  
> @@ -1084,24 +1084,22 @@ static int at91_adc_probe(struct platform_device *pdev)
>  	at91_adc_writel(st, AT91_ADC_IDR, 0xFFFFFFFF);
>  
>  	if (st->caps->has_tsmr)
> -		ret = devm_request_irq(&pdev->dev, st->irq,
> -				       at91_adc_9x5_interrupt, 0,
> -				       pdev->dev.driver->name, idev);
> +		ret = devm_request_irq(dev, st->irq, at91_adc_9x5_interrupt, 0,
> +				       dev->driver->name, idev);
>  	else
> -		ret = devm_request_irq(&pdev->dev, st->irq,
> -				       at91_adc_rl_interrupt, 0,
> -				       pdev->dev.driver->name, idev);
> +		ret = devm_request_irq(dev, st->irq, at91_adc_rl_interrupt, 0,
> +				       dev->driver->name, idev);
>  	if (ret)
>  		return ret;
>  
> -	st->clk = devm_clk_get_enabled(&pdev->dev, "adc_clk");
> +	st->clk = devm_clk_get_enabled(dev, "adc_clk");
>  	if (IS_ERR(st->clk))
> -		return dev_err_probe(&pdev->dev, PTR_ERR(st->clk),
> +		return dev_err_probe(dev, PTR_ERR(st->clk),
>  				     "Could not prepare or enable the clock.\n");
>  
> -	st->adc_clk = devm_clk_get_enabled(&pdev->dev, "adc_op_clk");
> +	st->adc_clk = devm_clk_get_enabled(dev, "adc_op_clk");
>  	if (IS_ERR(st->adc_clk))
> -		return dev_err_probe(&pdev->dev, PTR_ERR(st->adc_clk),
> +		return dev_err_probe(dev, PTR_ERR(st->adc_clk),
>  				     "Could not prepare or enable the ADC clock.\n");
>  
>  	/*
> @@ -1113,14 +1111,13 @@ static int at91_adc_probe(struct platform_device *pdev)
>  	adc_clk = clk_get_rate(st->adc_clk);
>  	adc_clk_khz = adc_clk / 1000;
>  
> -	dev_dbg(&pdev->dev, "Master clock is set as: %d Hz, adc_clk should set as: %d Hz\n",
> +	dev_dbg(dev, "Master clock is set as: %d Hz, adc_clk should set as: %d Hz\n",
>  		mstrclk, adc_clk);
>  
>  	prsc = (mstrclk / (2 * adc_clk)) - 1;
>  
>  	if (!st->startup_time)
> -		return dev_err_probe(&pdev->dev, -EINVAL,
> -				     "No startup time available.\n");
> +		return dev_err_probe(dev, -EINVAL, "No startup time available.\n");
>  	ticks = (*st->caps->calc_startup_ticks)(st->startup_time, adc_clk_khz);
>  
>  	/*
> @@ -1146,7 +1143,7 @@ static int at91_adc_probe(struct platform_device *pdev)
>  	/* Setup the ADC channels available on the board */
>  	ret = at91_adc_channel_init(idev);
>  	if (ret < 0)
> -		return dev_err_probe(&pdev->dev, ret,
> +		return dev_err_probe(dev, ret,
>  				     "Couldn't initialize the channels.\n");
>  
>  	init_waitqueue_head(&st->wq_data_avail);
> @@ -1160,12 +1157,12 @@ static int at91_adc_probe(struct platform_device *pdev)
>  	if (!st->touchscreen_type) {
>  		ret = at91_adc_buffer_init(idev);
>  		if (ret < 0)
> -			return dev_err_probe(&pdev->dev, ret,
> +			return dev_err_probe(dev, ret,
>  					     "Couldn't initialize the buffer.\n");
>  
>  		ret = at91_adc_trigger_init(idev);
>  		if (ret < 0) {
> -			dev_err(&pdev->dev, "Couldn't setup the triggers.\n");
> +			dev_err(dev, "Couldn't setup the triggers.\n");
>  			at91_adc_buffer_remove(idev);
>  			return ret;
>  		}
> @@ -1179,7 +1176,7 @@ static int at91_adc_probe(struct platform_device *pdev)
>  
>  	ret = iio_device_register(idev);
>  	if (ret < 0) {
> -		dev_err(&pdev->dev, "Couldn't register the device.\n");
> +		dev_err(dev, "Couldn't register the device.\n");
>  		goto error_iio_device_register;
>  	}
>  
> 

