Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938707;
	b=stbBayJEWty4g0nzIrwOK4OysJDIy2VckEahXsMV1TbtyIaeVYLB6dY5YCPOC3BEV/g6
	 kHuJUMIjjs6DDRujo3apsHDkflTXvGAtXuE7uKS7OxIHYzXz0m760a33nWt99hHpHWjOn
	 chCb3NFrls089Q6A+e3Kc2wbnxajZVRES1iiS1DDPGEthCayRcEqkVUgLxK5PhGE3tKef
	 0uBlVy8ymD83fVZbn5x7yXRS/632/VaPdrqtVI6y8F6YxJZjPTX7OTYnSG0wLlDm1xYqW
	 NqflRfhXqZz8cNeQuM2bHolXdaKMryQ+bHxQ+537ReFvZUaVu8694N+dkqkj5VukXaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938707;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=iFPKvD0bH8QqMMXwpBNmVLbCio3T2gn9bWDEM+7ZPEE=;
	b=DXaVrPCR0hJC/w7Mjx2IMmB1pYeaHdUG301iaPiQzc1hZ6iErj7UrID20nR/HIkW60iu
	 lmvKe2hYBP/Ecf75eJ/p8VdKnOGN7QSA77RP3nCOtHpqfWQ9pisJwbIcx9jFa23wW+2uM
	 B62gt9aTojZxW9O70FzptO9MikOLQegBkGKSr2ras/AA1Eaylv6NdVKhkPvsllwWeGxJP
	 1+wDy09sNpjAASxMOQ9HGYj+4BHY1tjC/EvV5hk3seQdCwI6o7DKJstqQ3v7yx0Cc+Qsz
	 XeFrKaMvAbQ9zpVGdyLwGWmkWsmwJ4VlEcIqiqXVwUOzsDTNpKplqg4ImNpFtLMCWRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DaC+UBU3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E585D606A33E;
	Tue, 22 Dec 2026 11:25:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DaC+UBU3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B9ED1F000DA;
	Tue, 22 Dec 2026 11:25:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797938706;
	bh=iFPKvD0bH8QqMMXwpBNmVLbCio3T2gn9bWDEM+7ZPEE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=DaC+UBU3ebMDmtLxFshzjw9uW0WfHVXiVxYdXcuLQyN+fxntWDU/me9NNb2POtIRy
	 N4g7WvnEEg9qhUcyt5+6CQ35gQnMmjPDnMjGl+7dz5JCkbQG1kEKKuKPHvnGUZI6gX
	 oYQj2J+64610wD5I62UB5GU6Si77gSe/3Txo5ngietIfbYmIl3BWBH0V+wUjh89DAQ
	 bBUkGVqUlVimAOrJHBGXaDVheGI36D1IIW0ArEj/aWmNDMEyKsCIT+6RYsUyk5S8WU
	 1xtq+ZWTep7owfKe+Zgd2I0OSn1tZBojDe+Hai+8gGLtuVWuPcUtu2uo3VBFBUNsyQ
	 rXGoywLasNGEg==
Date: Tue, 22 Dec 2026 11:24:58 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: Paul Cercueil <paul@crapouillou.net>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, linux-mips@vger.kernel.org,
 linux-iio@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] iio: adc: ingenic: request IRQ with IRQF_NO_AUTOEN
 after setup
Message-ID: <20261222112458.0fc8ec5c@jic23-hlaptop>
In-Reply-To: <20261221161034.557248-1-0xbeac@gmail.com>
References: <20261221161034.557248-1-0xbeac@gmail.com>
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

On Tue, 22 Dec 2026 00:10:34 +0800
Yuansheng Yang <0xbeac@gmail.com> wrote:

> ingenic_adc_probe() calls devm_request_irq() before mapping MMIO
> registers, putting the hardware in a passive state, or enabling the
> IIO buffer. If an interrupt arrives during probe before
> devm_platform_ioremap_resource(), ingenic_adc_irq() accesses an
> unmapped adc->base; if it fires before buffer enable, it dereferences
> a NULL iio_dev->active_scan_mask:
> 
>   KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
>   ingenic_adc_irq
>   __handle_irq_event_percpu
> 
> Save the IRQ number in struct ingenic_adc, request it with
> IRQF_NO_AUTOEN after hardware initialization and IIO device setup, and
> enable/disable it in ingenic_adc_buffer_enable() and
> ingenic_adc_buffer_disable().
> 
> Fixes: b96952f498db ("IIO: Ingenic JZ47xx: Add touchscreen mode.")
> Cc: stable@vger.kernel.org # v5.13+
> Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>

Generally where we can block the irq at the source end we try to do that
rather than relying on the somewhat variable results of enable_irq / disable_irq
at the sink end. For example you can see any left over interrupts when you
reeenble which gives you spurious data.
For an internal interrupt like this, I don't care about
spurious interrupts, they aren't something that can happen, so the question
becomes races with disabling.

Moving the irq registration later has dealt with most of the problems here.
The exception is the use of the active_scan_mask and potential paths where
the irq is in flight when we are tearing down buffered capture.
Nice way to handle that is if we actually have a check in the interrupt
handler for the irq source having fired, but there isn't one of those here.
So we'd need a flag to indicate it is enabled.  Given the irq is all we care
about here is the buffer related stuff, check iio_buffer_enabled() in
the irq handler.

The device clocks etc are stopped in predisable so I'm not sure if an irq
hitting just after the clock is turned off, but before the buffer is disabled
will cause problems.  That might want a call synchronize_irq() after the
interrupt source is disabled, but before the clocks are.  If you can find
a datasheet that answers the question of whether registers can be read
with clocks off that would let us know if that bit is necessary.

Having said that I just checked the ordering of the update that drives
iio_buffer_enabled() going to false and seems we might have a very
narrow race though the synchronize irq would make that even harder to hit.
I'll look at some more general improvements in this area in the near future.

Starting point being to not allocate the scan mask on demand but instead
copy the new mask in. That should cut off many of the null pointer problems
in this area though drivers would possibly have to be careful that they might
see torn values none the less.  The corner where that will cause a problem
bigger than bad data is very very small..  Anyhow, I'll address that in
a future patch set.

Jonathan


> ---
>  drivers/iio/adc/ingenic-adc.c | 18 +++++++++++-------
>  1 file changed, 11 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/iio/adc/ingenic-adc.c b/drivers/iio/adc/ingenic-adc.c
> --- a/drivers/iio/adc/ingenic-adc.c
> +++ b/drivers/iio/adc/ingenic-adc.c
> @@ -109,6 +109,7 @@ struct ingenic_adc {
>  	struct mutex lock;
>  	struct mutex aux_lock;
>  	const struct ingenic_adc_soc_data *soc_data;
> +	int irq;
>  	bool low_vref_mode;
>  };
>  
> @@ -770,6 +771,7 @@ static int ingenic_adc_buffer_enable(str
>  	ingenic_adc_set_adcmd(iio_dev, iio_dev->active_scan_mask[0]);
>  
>  	ingenic_adc_enable(adc, 2, true);
> +	enable_irq(adc->irq);
>  
>  	return 0;
>  }
> @@ -778,6 +780,7 @@ static int ingenic_adc_buffer_disable(st
>  {
>  	struct ingenic_adc *adc = iio_priv(iio_dev);
>  
> +	disable_irq(adc->irq);
>  	ingenic_adc_enable(adc, 2, false);
>  
>  	ingenic_adc_set_config(adc, JZ_ADC_REG_CFG_CMD_SEL, 0);
> @@ -842,13 +845,7 @@ static int ingenic_adc_probe(struct plat
>  	irq = platform_get_irq(pdev, 0);
>  	if (irq < 0)
>  		return irq;
> -
> -	ret = devm_request_irq(dev, irq, ingenic_adc_irq, 0,
> -			       dev_name(dev), iio_dev);
> -	if (ret < 0) {
> -		dev_err(dev, "Failed to request irq: %d\n", ret);
> -		return ret;
> -	}
> +	adc->irq = irq;
>  
>  	adc->base = devm_platform_ioremap_resource(pdev, 0);
>  	if (IS_ERR(adc->base))
> @@ -896,6 +893,13 @@ static int ingenic_adc_probe(struct plat
>  	iio_dev->num_channels = soc_data->num_channels;
>  	iio_dev->info = &ingenic_adc_info;
>  
> +	ret = devm_request_irq(dev, adc->irq, ingenic_adc_irq, IRQF_NO_AUTOEN,
> +			       dev_name(dev), iio_dev);
> +	if (ret < 0) {
> +		dev_err(dev, "Failed to request irq: %d\n", ret);
> +		return ret;
> +	}
> +
>  	ret = devm_iio_device_register(dev, iio_dev);
>  	if (ret)
>  		dev_err(dev, "Unable to register IIO device\n");

