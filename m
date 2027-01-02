Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897155;
	b=4QdVIjMv4xorGfwqR3ofRvgTxSOm5UQGWfAKzBwTqMXZ/f92EGI/a4quo/lL2k1hgw02
	 6h4aKRY/N+JHXHli9kyUEDhK310v3pCXSAwbjGutm9hvLRBkbDd5i5lMXcFfir41Bn7x4
	 pQt29EJQrIHIqu1Pw96/b0+nI2a2a6LxwPAltufOKRiXk0TjxgI6y52XUGXLYb6mRDVH8
	 Sd1moyutYNpz+Xqs/I0RpKUEqBzCdhDE8r5aAXsw8h4sekOMIII2PGAWq6kwX0P19r3+Z
	 cARcHtLb94Oal6Mt7Kr8gRvI8aoitcDjmFkAjhIwomBbqF4iT1rk05vajVG7wQntxLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897155;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fwqDBSItOw2Hpmaa0AwAb7JdtjGq43QYjqwySVdpOyI=;
	b=Vw+e96h2kCvF7JMEyTaS3PA1LrQYn8VA5+5ccukvC+RishEHUBUbdRRND5I1oq+IJc83
	 rXZIMglb4BK0XTCP85QmsqChT6aCXdaE0aS0cS5sf27aLEVwoui+BrFqc0Z2pPj7qJCMF
	 FCdzphZ72/16C4nkcaX3pdHrLxiF+AcoAI1irWPMEGPRyXTXmBq0Vcirk+imupxSi1uk1
	 FmteK1625dNm2UecjVrh7r3zE7IVx/X0rmW+B2X9NYEKgMF73a2klV1fQGN+TkTTyxyxS
	 Lx57E/IIxNZrKonCiPT1BeTzIkDmucraQKTAbtVh6WBXN2rktbpDxNWRRp+0e5XLscA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmB03H9z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 250A1606A31F;
	Sat,  2 Jan 2027 13:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmB03H9z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A7411F000C4;
	Sat,  2 Jan 2027 13:39:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798897154;
	bh=fwqDBSItOw2Hpmaa0AwAb7JdtjGq43QYjqwySVdpOyI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=PmB03H9zOHyi8cUTa592hkKA70WCpEJk13iAk4U6/nkbVs6yhm8x2pMKEdQpvO7Uj
	 9M45SfjIcrPA53lqdnaDd0+Y0g0A7W39SuYTvCjYuo/cm/r24MhHWeEcZ3m2bTU3h2
	 GLorL7MIMc+W+4+/hupBrucKhKMBzNSnXtTQXRJnb36wrG4Gu0FGLKb8JAK9gkW4ak
	 Ll/UiuxZmLCw9f08+ZUrWp9iHP3Ld8r873V7vrvsCDNBOrzc9P7cwAmcv3juxnSPz+
	 IHrpuLg2aWAp35YljrtKL5SmGHPIhHFqzkXZFNnpYqNfyplZ4F4EBJ3ceDMO2+L1mM
	 sjHPE2mSzDffA==
Date: Sat, 2 Jan 2027 13:39:04 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: Haibo Chen <haibo.chen@nxp.com>, David Lechner <dlechner@baylibre.com>,
 Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko
 <andy@kernel.org>, Frank Li <Frank.Li@nxp.com>, Sascha Hauer
 <s.hauer@pengutronix.de>, linux-iio@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 1/2] iio: adc: imx93: handle runtime resume errors
Message-ID: <20270102133904.0529b187@jic23-hlaptop>
In-Reply-To: <20270101074555.110-2-liu1298662399@gmail.com>
References: <20270101074555.110-1-liu1298662399@gmail.com>
	<20270101074555.110-2-liu1298662399@gmail.com>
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

On Fri,  1 Jan 2027 11:45:54 +0400
Jiawen Liu <liu1298662399@gmail.com> wrote:

> An SCMI IPG clock error can make the i.MX95 ADC runtime resume
> fail. A raw read still starts a conversion, and remove still accesses
> registers and releases resources that the failed resume may have
> released already.
> 
> Enable runtime PM before IIO registration. Stop raw reads on resume
> failure, and avoid a second powered-resource teardown in remove. On
> registration failure, clear the PM active-child state after shutdown.
> 
> AI helped review and draft the changes. QEMU injected resume failure
> into read and remove; no ADC was tested.

This belongs below the ---

Various comments below. Similar applies to the next patch so I'll leave
reviewing that for v2.

This runtime pm stuff is tricky and I keep meaning to try and write
up some general notes on preferred patterns for typical IIO flows, but
to much review to do so I never get time :(


> 
> Fixes: 7d02296ac8b8 ("iio: adc: add imx93 adc support")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
> 
> diff --git a/drivers/iio/adc/imx93_adc.c b/drivers/iio/adc/imx93_adc.c
> index 1ced0c59609c..e231da42129e 100644
> --- a/drivers/iio/adc/imx93_adc.c
> +++ b/drivers/iio/adc/imx93_adc.c
> @@ -255,7 +255,10 @@ static int imx93_adc_read_raw(struct iio_dev *indio_dev,
>  
>  	switch (mask) {
>  	case IIO_CHAN_INFO_RAW:
> -		pm_runtime_get_sync(dev);
> +		ret = pm_runtime_resume_and_get(dev);
> +		if (ret < 0)
> +			return ret;
> +
>  		mutex_lock(&adc->lock);
>  		ret = imx93_adc_read_channel_conversion(adc, chan->channel, val);
>  		mutex_unlock(&adc->lock);
> @@ -314,6 +317,7 @@ static int imx93_adc_probe(struct platform_device *pdev)
>  	struct imx93_adc *adc;
>  	struct iio_dev *indio_dev;
>  	struct device *dev = &pdev->dev;
> +	bool pm_active = false;
>  	int ret;
>  
>  	indio_dev = devm_iio_device_alloc(dev, sizeof(*adc));
> @@ -379,20 +383,25 @@ static int imx93_adc_probe(struct platform_device *pdev)
>  
>  	imx93_adc_config_ad_clk(adc);
>  
> +	ret = pm_runtime_set_active(dev);
> +	if (ret)
> +		goto error_adc_power_down;
> +	pm_active = true;
> +	pm_runtime_set_autosuspend_delay(dev, 50);
> +	pm_runtime_use_autosuspend(dev);
> +	pm_runtime_enable(dev);
This stuff is fiddly. Sashiko had some views
https://sashiko.dev/#/patchset/20270101074555.110-1-liu1298662399%40gmail.com

The first one about a plausible runtime suspend mid way through iio_device_register()
seems unlikely but it is possible and the suggested status check would prevent
it (better than holding a reference which was the other suggestion).


> +
>  	ret = iio_device_register(indio_dev);
>  	if (ret) {
>  		dev_err_probe(dev, ret,
>  			      "Failed to register this iio device.\n");
> -		goto error_adc_power_down;
> +		goto error_pm_disable;
>  	}
>  
> -	pm_runtime_set_active(dev);
> -	pm_runtime_set_autosuspend_delay(dev, 50);
> -	pm_runtime_use_autosuspend(dev);
> -	pm_runtime_enable(dev);
> -
>  	return 0;
>  
> +error_pm_disable:
> +	pm_runtime_disable(dev);
>  error_adc_power_down:
>  	imx93_adc_power_down(adc);
>  error_free_adc_irq:
> @@ -401,6 +410,8 @@ static int imx93_adc_probe(struct platform_device *pdev)
>  	clk_disable_unprepare(adc->ipg_clk);
>  error_regulator_disable:
>  	regulator_disable(adc->vref);
> +	if (pm_active)
> +		pm_runtime_set_suspended(dev);

This ordering strongly + flag implies that the set active should be earlier in the probe()
routine such that there is no need for the pm_active flag.

>  
>  	return ret;
>  }
> @@ -410,18 +421,25 @@ static void imx93_adc_remove(struct platform_device *pdev)
>  	struct iio_dev *indio_dev = platform_get_drvdata(pdev);
>  	struct imx93_adc *adc = iio_priv(indio_dev);
>  	struct device *dev = adc->dev;
> +	int ret;
>  
>  	/* adc power down need clock on */
> -	pm_runtime_get_sync(dev);
> +	ret = pm_runtime_resume_and_get(dev);
> +	if (ret < 0)
> +		dev_warn(dev, "Failed to resume ADC for removal: %d\n", ret);

It's an error so dev_err() even though trying to muddle on.

>  
>  	pm_runtime_disable(dev);
> -	pm_runtime_put_noidle(dev);
> +	if (ret >= 0)

I think we can drop these conditionals. The worst that should happen is
an error print and things are already wrong...

I don't really mind prints from this, or clk or regulator under those
circumstances.  An alternative is to just check the status to see if it
is runtime suspended or not.  It can get a bit fiddly but there have
been recent IIO examples doing this and it ends up neater than this.
Sashiko called out that this was probably the way to go as well.


The clock one is the biggest pain here as in theory might disable a clock
someone else is using.  If you want to keep this basic scheme then at least
use a bool for is_resumed rather than using ret through so many lines of code.

Jonathan


> +		pm_runtime_put_noidle(dev);
>  
>  	iio_device_unregister(indio_dev);
> -	imx93_adc_power_down(adc);
> +	if (ret >= 0)
> +		imx93_adc_power_down(adc);
>  	free_irq(adc->irq, adc);
> -	clk_disable_unprepare(adc->ipg_clk);
> -	regulator_disable(adc->vref);
> +	if (ret >= 0) {
> +		clk_disable_unprepare(adc->ipg_clk);
> +		regulator_disable(adc->vref);
> +	}
>  }
>  
>  static int imx93_adc_runtime_suspend(struct device *dev)
> 

