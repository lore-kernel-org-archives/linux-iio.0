Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871296;
	b=kURxPgcE0bc96PSsSCUdZ+Dud5iFGklld3icy2/zX61GEYtcJNjqXcfy8GLqNCF0OzLI
	 6IOTZJy4Tev+a69gG9rR6kqgJGxXlK1bN5DnjJt3qBNX10o1Sd0irKLNCziluz/mhaOtq
	 J/4HiD8EDdGzL26i/PmtFf72kQAyjz48JSAq6gvGhdu7Ti0W3Y3krr4QPyqs0Ul3dl1ut
	 CoolQnqCony5uS8iu3d+cklWn/S8zmz7v6bJ3ztFQ/rMQRkqWkTAR+WSo0Rsqyyq4EWSA
	 7DdNQDKT5fvQQkUyh7inOvqCZ/hlwuZpM1JvRykHKwSXRz1CTjVLOLjUpQ1XA8Tx+2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871296;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LFN6YAfrmLvPC7FqdBmqxmyLs7QG8qCykZwOFKzFozo=;
	b=3JNAX7oCR0vQorqDlKbnQNzJRPxRRpe7V+8KtJ+u/HaH2TiedrIxJ+qg0NF3gSVp9Mzw
	 H73nImcztp7jqgzZW/fTe2ESKR3TwbmLKK/QBvw5TFV6ugynyDqD7NA3362WvWdyQomqh
	 G5YFrBbPPJKrv93xskCan0onF64gjIc8DcGF86JRcVRdhMGI26JzP1LWfdr4JDngH1V/w
	 hbZPG/X6NlJ3PC2j8u3BqVv7l8qjt8hk5Nz5EpfbaNFVpQLwhfm0qMuIcnnnXoZ9AmLI3
	 EicY2Dn6UVjdyIykpWfL7e6wtlB629JfliGlmu5MncGc1Qn8Vl6WbM1X9TirnhpOG2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIKShggE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 063AF606A31A;
	Mon, 21 Dec 2026 16:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIKShggE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF9B81F000D9;
	Mon, 21 Dec 2026 16:41:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797871295;
	bh=LFN6YAfrmLvPC7FqdBmqxmyLs7QG8qCykZwOFKzFozo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=GIKShggE5gigOrSbJvOEyitVkX97Wm9UQ0SwT2RCNij/M/P5L6nQb5RiaxzeHptxU
	 G1vYg8LIJzEARqZOTPUtw8oEvFz5sHrGbxeEAqxgZ5nF/2BZWZfVoENT8BNWCayXay
	 +nQ2JADaOL8aWHPI/AlJ9q7pcmDJRZyEEGj73+r9iR/Uhj9tjxzvRSU7TAq6cZybds
	 mMoYYZilT8DVmNqjqzFaofEMban2m3LfjIJjQ1mDxmPNSGoV+c5lOxAPJEWiy1WSPA
	 tZFqMm/C+wGMYR/Ol41JKFIqIoutwoC/Gl4A+8+rT2ltTdbV7VfYe2CUGmnA6izLG+
	 vfWxdqqMmwgUg==
Message-ID: <7fd58022-2fa3-4df8-be4e-74a5fb87a2a7@kernel.org>
Date: Mon, 21 Dec 2026 17:41:31 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH] iio: adc: ingenic: request IRQ with IRQF_NO_AUTOEN after
 setup
To: Yuansheng Yang <0xbeac@gmail.com>, Paul Cercueil <paul@crapouillou.net>,
 Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-mips@vger.kernel.org, linux-iio@vger.kernel.org, stable@vger.kernel.org
References: <20261221161034.557248-1-0xbeac@gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261221161034.557248-1-0xbeac@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 21-Dec-26 17:10, Yuansheng Yang wrote:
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

+ blank line here.

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts

