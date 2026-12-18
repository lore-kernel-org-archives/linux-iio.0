Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618366;
	b=hVD5J93kltuZymRChuSI8HTAoYKPnmbepm+uEfUdCLPRb7e+g0hw3jmo2lhw+BTlz0tW
	 TeYcTP36S+FOkrdN8hZyAVs1GhuN9m3lxkjFgMjmJQQvI4ySTzTUA0X5FDnD35k6vAibS
	 qNxu2BFdd6XFXmRPCzjKeSZ1uo3bcnzxY/XAhunZ9rMX4mnOvSq+49ojRTF9EdCCUml0J
	 WYRCC3mbWDhcnfqbisHUc+q5VOQyWGyZMokidBstu+mUU+Kw1JAGSfWff+aC+aZ1Ka/rG
	 Yp1LG/RP/S4X9XovlwZXJvZYQ4OfEvmkPOahnAAGefnW8AjnEZ8B/ltc0Nl96fO9aww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618366;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kR5Bm2m/nfHF1tn9x8D8PdS0NqHJyxq5eB1i2/NgeAM=;
	b=vQpu59rSRQtO8LMMatuUKX58yRKB5PDkaPMsXS/ePytYsaHDUc7nzBc85dbX6Vm/xrqm
	 KBKA49k0FXPaOQhbhmo6qE7GB+fazVgY95/mNslLYRHk100WO+Qv1nMSkbmYvZ300XvO8
	 S1BbU1nbW1BMAEtVE5xjDL6fZHfV9okjpUqznag8IYsc6fC9LB53PQcjU+vphc4YdFeS1
	 5j67Yx3ZFL1enHFedM2qUVG5PUYYtjfqZEa6SNtTqNZtE3QUVQe7yYLxR1v82VjguGW58
	 gmrVj5T2mfE904FsZ5tFym19Im7L4eo6jQfVOkNKHCXHPIA0PbcRco1tr9FgWa+Hohg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ezCbYb6c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACE91606A32D;
	Fri, 18 Dec 2026 18:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ezCbYb6c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 282331F000D9;
	Fri, 18 Dec 2026 18:26:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797618366;
	bh=kR5Bm2m/nfHF1tn9x8D8PdS0NqHJyxq5eB1i2/NgeAM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ezCbYb6cnP3YqKHQ03TLEISH4cTwbBYxq1FHAhdrGQzy8mo/jX4a2/Kk4L0vbPNN2
	 CFmLuwxUIny1V/4FTXn9M7zpvC1sh63ASiesJWXzanjjTpYu68KY/iyiCsSE4ma7cS
	 /1QhjJwiF1qtroKwrmc6Ls+WNtbPtr0cRaglSpjOtdxJ/On7jlY5LXvd6b005UjMCb
	 zT5tdWuF4eC+JX78fDZaG78mF6fFytZbUaXI460Puw7DQYwVBECe3iI9/QjTqBBZHA
	 EtVd3wx7YNbdiiGym0sk5JupcCxqxDwDFLy1ZHK1ILz6DhmW9zpGP/w4vJ8KH00BnT
	 seYLh7oB4Zlaw==
Date: Fri, 18 Dec 2026 18:25:58 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-iio@vger.kernel.org, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, Daniel Lezcano
 <daniel.lezcano@kernel.org>
Subject: Re: [PATCH v2] iio: adc: nxp-sar-adc: request the IRQ after clock
 enable
Message-ID: <20261218182558.5dc9200c@jic23-hlaptop>
In-Reply-To: <20261213-b187-v2-v2-1-95152df831e0@stu.pku.edu.cn>
References: <20261213-b187-v2-v2-1-95152df831e0@stu.pku.edu.cn>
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

On Sun, 13 Dec 2026 16:21:34 +0800
Yuanfu Xie <yuanfuxie@stu.pku.edu.cn> wrote:

> The IRQ is requested before the clock is enabled and before the
> completion is initialized, so the handler can read the ISR register
> with the clock off and complete an uninitialized completion.  Move the
> IRQ request after devm_clk_get_enabled() and init_completion() next to
> spin_lock_init().
> 
> Fixes: 4434072a893e ("iio: adc: Add the NXP SAR ADC support for the s32g2/3 platforms")

Without a path confirmed to the spurious interrupt, given we aren't even
talking external wires here, I'd treat this as a nice to have bit of hardening
rather than a fix suitable for backporting.

It seems likely the only way we'd get an interrupt in this driver is from
userspace interaction that can't happen until usespace interfaces are exposed
long after these various calls.

> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Request the IRQ after the clock is enabled and initialize the completion next to the spinlock.
> ---
>  drivers/iio/adc/nxp-sar-adc.c | 13 ++++++-------
>  1 file changed, 6 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/iio/adc/nxp-sar-adc.c b/drivers/iio/adc/nxp-sar-adc.c
> index 2f716a2f97b8..399b0cb3af4d 100644
> --- a/drivers/iio/adc/nxp-sar-adc.c
> +++ b/drivers/iio/adc/nxp-sar-adc.c
> @@ -917,6 +917,7 @@ static int nxp_sar_adc_probe(struct platform_device *pdev)
>  	info = iio_priv(indio_dev);
>  	info->vref_mV = data->vref_mV;
>  	spin_lock_init(&info->lock);
> +	init_completion(&info->completion);
>  	info->regs = devm_platform_get_and_ioremap_resource(pdev, 0, &mem);
>  	if (IS_ERR(info->regs))
>  		return dev_err_probe(dev, PTR_ERR(info->regs),
> @@ -928,19 +929,17 @@ static int nxp_sar_adc_probe(struct platform_device *pdev)
>  	if (irq < 0)
>  		return irq;
>  
> -	ret = devm_request_irq(dev, irq, nxp_sar_adc_isr, 0, dev_name(dev),
> -			       indio_dev);
> -	if (ret < 0)
> -		return ret;
> -
>  	info->clk = devm_clk_get_enabled(dev, NULL);
>  	if (IS_ERR(info->clk))
>  		return dev_err_probe(dev, PTR_ERR(info->clk),
>  				     "Failed to get the clock\n");
>  
> -	platform_set_drvdata(pdev, indio_dev);
> +	ret = devm_request_irq(dev, irq, nxp_sar_adc_isr, 0, dev_name(dev),
> +			       indio_dev);
> +	if (ret < 0)
> +		return ret;
>  
> -	init_completion(&info->completion);
> +	platform_set_drvdata(pdev, indio_dev);
>  
>  	indio_dev->name = data->model;
>  	indio_dev->info = &nxp_sar_adc_iio_info;
> 
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261213-b187-v2-227ec1bad51c
> 
> Best regards,

