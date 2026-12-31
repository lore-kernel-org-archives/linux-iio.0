Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798719143;
	b=j8DurCew0r9amsrb0nQULXKJdocr1vfCANCpxdoCSf1C2tc0p9PZxKHIoV1C/ZRP6K/y
	 QywGYY65oGnVp+jR1zN7YksUI8+Wd6S8AEjSP6zniCDKtloBCiJhWCnoYKYJO1rtGoZId
	 4EsgVPFyys0b8Y2No9v61WrKXrifJN4vvz++UMUMgtL/jxyEI4dlvvPvhzt/3pTlUzzuY
	 uVNSFnQVGhtsuaq+yr3q7ndbwp2Q6Ijh1Ws0bqQc4KF7bXeaAm7AroB1Hao1gu7vlXwn0
	 SKxxzmskbU1ToFn04l59CtYFfO1uLNL+025G9nESzkjEO/vSqzefs/W0JivOQgDXA3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798719143;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5qMOL6QCeyOHK8+nj3imu4d7MtcppPZLrEEKRl9MP64=;
	b=rIGZNsOetYU22jU8Cnx+24jpQIkhRK7yZEh2PuL+pDUb+mqoVQqOWgiaT2oze5DPZPiP
	 IWlPfGfYwogH/uPNcO2DBgow3LPUYYujKt6EUozwErQP4VLdIYAN6sfZ8wsVtrrhz+OKu
	 RAROo4dF/4uF67rN0DXjrqVAQGZ6Lhp3fTvjd3NGUMxTeieYHUCo1OVfvyeWINRj9MNOm
	 wkUZfDObQaWgluExdjxv9XZmgkT0+Jvojsl8Qygi8UHvNGiAKQj6eui6mKye3rSMqDTP9
	 HkvS3M0fWTUMIkvQD5Nal5e0PLArzpC6ExX/pBcYnSZE29garx8ZKYRHsMLs6M/k2Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E13Butlo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71EFD606A31F;
	Thu, 31 Dec 2026 12:12:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E13Butlo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFBEA1F000DD;
	Thu, 31 Dec 2026 12:12:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798719143;
	bh=5qMOL6QCeyOHK8+nj3imu4d7MtcppPZLrEEKRl9MP64=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=E13ButloPJTgI4LDfOt2gumFvEM2d+VLViW4sDAsQKIPsuOnMu8VrqBI7QDlf/A9e
	 5XKa1JjMJxFTB5SHD19MLKtz70AYwyu4S2X9Xtu7ZqyP3+9Cc2MKQdWySuNPfL6Pbr
	 bGmv1APoKVj8XSLplqss3ZBcnvOSnOMrTms45FwP7tD5c68Uie4UGlya+EdgZdKOSq
	 iAj+5yFJYN/li9VEI2oFkdvG8lfuX8hXuqD/YsEqg+9wBYlF4CW+PMpAJ0HTTRiTTy
	 ToxlxaBKC02ghJLsavXvg9a5xmxVvqrOKgHVoAJUGhfSnewFh4PY7nz3gXBmFosGP8
	 dKLSA4eacBrsg==
Date: Thu, 31 Dec 2026 12:12:12 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Cc: maoyixie.tju@gmail.com, David Lechner <dlechner@baylibre.com>,
 Pengutronix Kernel Team <kernel@pengutronix.de>, imx@lists.linux.dev, Cai
 Huoqing <cai.huoqing@linux.dev>, Sascha Hauer <s.hauer@pengutronix.de>,
 Frank Li <Frank.Li@nxp.com>, Haibo Chen <haibo.chen@nxp.com>,
 linux-arm-kernel@lists.infradead.org, linux-iio@vger.kernel.org, Fabio
 Estevam <festevam@gmail.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>
Subject: Re: [PATCH] iio: adc: imx8qxp-adc: clamp the FIFO count in
 imx8qxp_adc_isr()
Message-ID: <20261231121212.4ec537f8@jic23-hlaptop>
In-Reply-To: <20261231-imx8qxp-adc-fifo-count-v1-1-ca11d576d67d@gmail.com>
References: <20261231-imx8qxp-adc-fifo-count-v1-1-ca11d576d67d@gmail.com>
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

On Thu, 31 Dec 2026 14:41:20 +0800
Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org> wrote:

> From: Maoyi Xie <maoyixie.tju@gmail.com>
> 
> imx8qxp_adc_isr() reads the 5-bit FCOUNT field of the FCTRL register
> and stores that many RESFIFO entries in adc->fifo[]. The array has
> IMX8QXP_ADC_MAX_FIFO_SIZE (16) entries and is the last member of the
> private data, so a count of 17 to 31 writes up to 60 bytes past it.
> This needs an ADC that reports more than 16 entries.
> 
> Clamp the count to the size of adc->fifo.
> 
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
Sashiko is assuming that there are devices that have large fifos, but given
the naming of the define, I'm going to assume that's not true.

So applied.

> ---
> Found with a CodeQL-based static analysis tool and compile-tested only
> with W=1.
> 
> I used an LLM to help write the harness and this patch.
> ---
>  drivers/iio/adc/imx8qxp-adc.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/iio/adc/imx8qxp-adc.c b/drivers/iio/adc/imx8qxp-adc.c
> index d7cc9774359e..b5ef5cc6a87c 100644
> --- a/drivers/iio/adc/imx8qxp-adc.c
> +++ b/drivers/iio/adc/imx8qxp-adc.c
> @@ -269,6 +269,7 @@ static irqreturn_t imx8qxp_adc_isr(int irq, void *dev_id)
>  
>  	fifo_count = FIELD_GET(IMX8QXP_ADC_FCTRL_FCOUNT_MASK,
>  			       readl(adc->regs + IMX8QXP_ADR_ADC_FCTRL));
> +	fifo_count = min(fifo_count, ARRAY_SIZE(adc->fifo));
>  
>  	for (i = 0; i < fifo_count; i++)
>  		adc->fifo[i] = FIELD_GET(IMX8QXP_ADC_RESFIFO_VAL_MASK,
> 
> ---
> base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
> change-id: 20261231-imx8qxp-adc-fifo-count-68cf0f9340a6
> 
> Best regards,

