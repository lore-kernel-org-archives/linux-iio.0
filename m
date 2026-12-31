Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739640;
	b=ul4tKjG7mZHqq1xDtwyuOkwMUAfjdslPfEaWFeyBxnSEPpPJbTtMalXkS9yQrMSIvVP4
	 /ojLdgMO1JPdbGTjEe8mNRQryv3CPUjZPsIPRfmq/sPftEq921+z33coB1kaXTtNo8ZBA
	 V9Rb1kmIKjxKp8RuVpAb0g4XfmDDNlJRhoy3c+7sTQX92bHYF85OL8j20aKNvPU2mZPr6
	 fS7Ts3xLZvyVzXnlgWfEDb+q3XWWIkV6pJHwfSMDh4e7SeABu2tgOXYJKlQs7viuXgseT
	 5JhvMzA+DbZXVxonbelgw8tmIcpe05w3vPhDyowl9Pnjp5f2pGNhVdMn3ihLZ6/4zWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739640;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ci9TyvcuqU8gb/aYij9zT/KslvRY29laDdoHE4db5DU=;
	b=cc6ll6yoLYhta7f21bQCFD+at6dtBL3Xrjff6Oq0/RXnWHVhGlmPQKyYMDomGGlTVqFL
	 Fp4n3v+68yMQyWK/drs4zkm2x+pIrILx2MjIwv71A+yNa4HLZdP/Brj4Hq7yN3irZg7Kq
	 hDiSKhHNCFU7qCECalK7JV+DSzNc0wDa0tdRVgLJSw9knd8il05I/8QRjCc1n82vFNEem
	 VJxjWRw/9X9hhTp66h/iPu8EaY4PfZp5SoxVKBDETIL2pgXCXBjXEES1vfFSJASolcsxN
	 fG5yGKigDPgwQ8dJy7T2gTX7gYWQdakXGp63pTuxQjpbO0EznuCNFdGmWtFIPKt7rbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k68YHNqW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A266606A31F;
	Thu, 31 Dec 2026 17:54:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k68YHNqW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADCC51F000C4;
	Thu, 31 Dec 2026 17:53:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798739639;
	bh=Ci9TyvcuqU8gb/aYij9zT/KslvRY29laDdoHE4db5DU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=k68YHNqWNScxKngIbCWAw/UxinIdQzBtkT6i+085Jrv9Lwg+e78JojXQgQafuLWFZ
	 gCnoJ8efnsLLgk/mXenfUvz7+HkOUeAdVyfLh9mMC5zN93Pwl4inhia0rntbFrsFN+
	 BkZv8CBSk2/EEvJl+v1UjArYiDAOyNcjSeEstuFF1zlM4ILDKl0bfq3nKCeYGqL7ay
	 qemycVfmy/NppmXTYZj4v9trN3kuH9R364IwZymU7SNs2ltyjUC4FfauU/yxDfxg4c
	 syw0GSjrbaNUthYSLgdSk+UzDLMPIeXtXemjVjOo7NO1U/D1QQL6jdKYUECm3+Ijjm
	 x9OcB5XBu8V9A==
Date: Thu, 31 Dec 2026 17:53:52 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Salah Triki <salah.triki@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: adc: ti_am335x_adc: check dmaengine_submit() error
 and propagate DMA start failure
Message-ID: <20261231175352.1e332d8a@jic23-hlaptop>
In-Reply-To: <20261229213756.34264-1-salah.triki@gmail.com>
References: <20261229213756.34264-1-salah.triki@gmail.com>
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

On Tue, 29 Dec 2026 22:37:55 +0100
Salah Triki <salah.triki@gmail.com> wrote:

> Check dma_submit_error() on the cookie returned by dmaengine_submit() in
> tiadc_start_dma() before issuing pending transfers, and check the return
> value of dmaengine_slave_config().
> 
> Propagate tiadc_start_dma() errors from tiadc_buffer_postenable() and
> reset buffer_en_ch_steps and total_ch_enabled so adc_dev is not left in an
> inconsistent state when DMA setup fails.
> 
> Fixes: f438b9da75eb ("drivers: iio: ti_am335x_adc: add dma support")
> Signed-off-by: Salah Triki <salah.triki@gmail.com>

https://sashiko.dev/#/patchset/20261229213756.34264-1-salah.triki%40gmail.com
Suggests there is more to do here. If its wrong reply to say why.

Thanks,

Jonathan


> ---
>  drivers/iio/adc/ti_am335x_adc.c | 19 ++++++++++++++++---
>  1 file changed, 16 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/iio/adc/ti_am335x_adc.c b/drivers/iio/adc/ti_am335x_adc.c
> index 79885f50f3d1..c296a9298827 100644
> --- a/drivers/iio/adc/ti_am335x_adc.c
> +++ b/drivers/iio/adc/ti_am335x_adc.c
> @@ -232,6 +232,7 @@ static int tiadc_start_dma(struct iio_dev *indio_dev)
>  	struct tiadc_device *adc_dev = iio_priv(indio_dev);
>  	struct tiadc_dma *dma = &adc_dev->dma;
>  	struct dma_async_tx_descriptor *desc;
> +	int ret;
>  
>  	dma->current_period = 0; /* We start to fill period 0 */
>  
> @@ -250,7 +251,9 @@ static int tiadc_start_dma(struct iio_dev *indio_dev)
>  				     (dma->fifo_thresh + 1) * sizeof(u16));
>  
>  	dma->conf.src_maxburst = dma->fifo_thresh + 1;
> -	dmaengine_slave_config(dma->chan, &dma->conf);
> +	ret = dmaengine_slave_config(dma->chan, &dma->conf);
> +	if (ret)
> +		return ret;
>  
>  	desc = dmaengine_prep_dma_cyclic(dma->chan, dma->addr,
>  					 dma->period_size * 2,
> @@ -262,6 +265,9 @@ static int tiadc_start_dma(struct iio_dev *indio_dev)
>  	dmaengine_desc_set_callback(desc, tiadc_dma_rx_complete, NULL, indio_dev);
>  
>  	dma->cookie = dmaengine_submit(desc);
> +	ret = dma_submit_error(dma->cookie);
> +	if (ret)
> +		return ret;
>  
>  	dma_async_issue_pending(dma->chan);
>  
> @@ -301,6 +307,7 @@ static int tiadc_buffer_postenable(struct iio_dev *indio_dev)
>  	unsigned int irq_enable;
>  	unsigned int enb = 0;
>  	u8 bit;
> +	int ret;
>  
>  	tiadc_step_config(indio_dev);
>  	for_each_set_bit(bit, indio_dev->active_scan_mask, adc_dev->channels) {
> @@ -309,8 +316,14 @@ static int tiadc_buffer_postenable(struct iio_dev *indio_dev)
>  	}
>  	adc_dev->buffer_en_ch_steps = enb;
>  
> -	if (dma->chan)
> -		tiadc_start_dma(indio_dev);
> +	if (dma->chan) {
> +		ret = tiadc_start_dma(indio_dev);
> +		if (ret) {
> +			adc_dev->buffer_en_ch_steps = 0;
> +			adc_dev->total_ch_enabled = 0;
> +			return ret;
> +		}
> +	}
>  
>  	am335x_tsc_se_set_cache(adc_dev->mfd_tscadc, enb);
>  

