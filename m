Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909016;
	b=NUS++QBcn7SCdXJGXmjQlMbtGoAXEIeinR1+dji24B7s0eqs2NBb/9yoqnP2Skoi3c85
	 1OaeGnA6pJVrdxYgv1ONeRol+eT34oZR+ejDIUuFNLKudhJtePvL+S+A/ii95geWYxb/J
	 Sg2dQN9VKHF6zHA5FRJObGo4iSq8YlAvXj6jBFHA3C0bAFrSPxzPeE4hzea6dHMD3KVbM
	 9WemXZ4iCEFd4K//fKMIA59LJTdXloQcCse9b6PLVD6H8VOfMezIXbmsVubjz8GWejLXl
	 +NlrIp0mxVjL2G9WTMtd6cboNSJICXgG0NSOqzyrfMeYzELJssDbB22VJQ3sNsFMc2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909016;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DUphtIXNSbGkvh9qBJ9qEpdZHvPltXYQFXSAfhhmyJ8=;
	b=smcDb62Xf4R+KjezPQV2fZ4zg5uXprhjSYtjFkgtJsOd+sWuXi5kM6qXnwh7QDcSxMyM
	 +lBU1f8t6T518WyvcHiqgS4l3uvJGMSK3blZPhsXDWVdScfcaCE4WWOE2/+QTyir8AwsT
	 QbODPjFo5oHc8sLpjD+13eqQsZ8YXKoHvxa2ntFRxNmpEXCq8aisJbarT9U5wGKop7sE0
	 eUkFyUHKsCpLpw3KYicADopq8NTVGxIah3yIqAAydPnL58T876ea1yU+PMDrqBKXpvtZV
	 z96kvcE+wzpQvtB7Asf1HtnqyA1n+IQ3YfUiJwRYKeRRIf89gihhtZtJTs7GpiG9vDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aNBlUrJm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32BFA606A31C;
	Sat, 28 Nov 2026 23:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aNBlUrJm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CD0A1F00898;
	Sat, 28 Nov 2026 23:36:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795909015;
	bh=DUphtIXNSbGkvh9qBJ9qEpdZHvPltXYQFXSAfhhmyJ8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=aNBlUrJm0u5j/pwo0y7CzVV0WWVTyrY0PYycl6k1nD7/1hy8rD09dWhmPOSKjq5wV
	 6f5blgL6qsao1V2cTgeTnwnMS5msgOk1tdUtYnD5L+ABdCjEZaZ8DfzWzb70/IFa4B
	 ButrFs+/0wFHfFg2nJ5nwPXyqmhCmB91zkgifdiTpkRng+doiBRqdHuTRwrxRYl7nH
	 CtqPAVWtmkKjFtwYovIvz1OGdVz5Xg5xIlhHN38jGrzwQjxIVMMBj6X4e7Yd0Dhpw8
	 /Ff25fvAYVGW3ikoMe+YmKjC5mfCtanH6NBdhNZXxfNVv3mo9M3v0gxT0AT+2sBZVc
	 YHQR5qoZxe2WQ==
Date: Sat, 28 Nov 2026 23:36:49 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Wanhui Fu <fuwh1120@163.com>
Cc: linux-iio@vger.kernel.org, Andreas Kemnade <andreas@kemnade.info>, David
 Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] iio: adc: twl6030-gpadc: use
 devm_add_action_or_reset() to disable IRQ
Message-ID: <20261128233649.74d80578@jic23-hlaptop>
In-Reply-To: <20261123035331.1871875-2-fuwh1120@163.com>
References: <20261123035331.1871875-1-fuwh1120@163.com>
	<20261123035331.1871875-2-fuwh1120@163.com>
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

On Mon, 23 Nov 2026 11:53:29 +0800
Wanhui Fu <fuwh1120@163.com> wrote:

> Register twl6030_gpadc_disable_irq() via devm_add_action_or_reset()
> and remove the manual call from twl6030_gpadc_remove().
> 
> Modify twl6030_gpadc_enable_irq() and twl6030_gpadc_disable_irq() to
> not take a mask argument, since the mask is always the same.

This doesn't state anywhere what is being fixed.
I want to see details on the cause and impact of the bug.

Jonathan

> 
> Fixes: 1696f36482e7 ("iio: twl6030-gpadc: TWL6030, TWL6032 GPADC driver")
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>
> ---
>  drivers/iio/adc/twl6030-gpadc.c | 14 ++++++++++----
>  1 file changed, 10 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/iio/adc/twl6030-gpadc.c b/drivers/iio/adc/twl6030-gpadc.c
> index e7fd371b3404..786059cf7513 100644
> --- a/drivers/iio/adc/twl6030-gpadc.c
> +++ b/drivers/iio/adc/twl6030-gpadc.c
> @@ -360,8 +360,9 @@ static inline int twl6030_gpadc_read(u8 reg, u8 *val)
>  	return twl_i2c_read(TWL6030_MODULE_GPADC, val, reg, 2);
>  }
>  
> -static int twl6030_gpadc_enable_irq(u8 mask)
> +static int twl6030_gpadc_enable_irq(void)
>  {
> +	u8 mask = TWL6030_GPADC_RT_SW1_EOC_MASK;
>  	int ret;
>  
>  	ret = twl6030_interrupt_unmask(mask, REG_INT_MSK_LINE_B);
> @@ -373,8 +374,10 @@ static int twl6030_gpadc_enable_irq(u8 mask)
>  	return ret;
>  }
>  
> -static void twl6030_gpadc_disable_irq(u8 mask)
> +static void twl6030_gpadc_disable_irq(void *data)
>  {
> +	u8 mask = TWL6030_GPADC_RT_SW1_EOC_MASK;
> +
>  	twl6030_interrupt_mask(mask, REG_INT_MSK_LINE_B);
>  	twl6030_interrupt_mask(mask, REG_INT_MSK_STS_B);
>  }
> @@ -921,12 +924,16 @@ static int twl6030_gpadc_probe(struct platform_device *pdev)
>  	if (ret)
>  		return ret;
>  
> -	ret = twl6030_gpadc_enable_irq(TWL6030_GPADC_RT_SW1_EOC_MASK);
> +	ret = twl6030_gpadc_enable_irq();
>  	if (ret < 0) {
>  		dev_err(dev, "failed to enable GPADC interrupt\n");
>  		return ret;
>  	}
>  
> +	ret = devm_add_action_or_reset(dev, twl6030_gpadc_disable_irq, NULL);
> +	if (ret)
> +		return ret;
> +
>  	ret = twl_i2c_write_u8(TWL6030_MODULE_ID1, TWL6030_GPADCS,
>  					TWL6030_REG_TOGGLE1);
>  	if (ret < 0) {
> @@ -967,7 +974,6 @@ static void twl6030_gpadc_remove(struct platform_device *pdev)
>  {
>  	struct iio_dev *indio_dev = platform_get_drvdata(pdev);
>  
> -	twl6030_gpadc_disable_irq(TWL6030_GPADC_RT_SW1_EOC_MASK);
>  	iio_device_unregister(indio_dev);
>  }
>  

