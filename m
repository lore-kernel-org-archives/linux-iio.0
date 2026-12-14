Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220301;
	b=o8BXlThdsOGI6kPehpDyvnCBNGrRp6gqycbvBMX03O2n82Wu6ezmkm5PMb9BcVXnD6WP
	 qYvu9Ng8N2hmW8+JUQ8ooPjCKPXY9h5RgJSUi0QJAYTIkPXmyM4WulCRfx3rRqxtnMvPb
	 c/IzYZVuc5pDxKaE1LdMSknu1jBu/6uP5p0uRPLhSgvkc3xhOveOSEOxivlzFMphduEgK
	 ZXsCA7Mr8vO+FeaWLKjOpag9DJsH7nh9ZBI4ZQ8L+xwH5Y/Y8PwwPuayoy/GfOBxXbBC5
	 NIsp9FkEOaXc4Cpr6aDSAOjcnhq9glqMXD9KOY89t4SmwVZd5o2HQp9MwJBu3ixf+ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220301;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kFMIXX9i+JZr8c3DKNapcg1Nr+4kmwZ5UxiN7lJnRjQ=;
	b=ZHlwjro1Aq+uQWmpTNtWb2G2FfD65sNrOjgIW7mz3Hkh+s5o+gqoptDnsmONsYXgNdjh
	 7+C/oomvMu+VC92KdJfaGjYYmob1AZVtk837fp781H6KTPQGVOrrONejLA0bQI/sUNe4d
	 wzpgT3GZ46jMjTf7F7dFvJp1Nyqcg62lnCfxECKKWKczhxSZbMZfLzQD6YkeuclPbcB7a
	 rU8/icOq2ppMXZ8tjVMm1MoendifYOARLVKiT1siyK9AM3JRia044RNuQc2X/vi1d/Tk9
	 lQ5Pd5t+DtVCoH79j2nETrs5gYoWHVoLPjbMn5ui7Xyv+JJLxvv6WnV2u5uuzOQb+wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GBG7r7lG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B605606A31D
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 03:51:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GBG7r7lG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 213791F00936;
	Mon, 14 Dec 2026 03:51:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797220301;
	bh=kFMIXX9i+JZr8c3DKNapcg1Nr+4kmwZ5UxiN7lJnRjQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=GBG7r7lGutEDheMng+CT0aiH88s2nhtkWpI95fZvzbkaPotyas37qmGnm9qTe6cRh
	 RP8xarOKYlccHacRAmyMEh179vWH7BnrYN/f3DKjwHAJmsGj47L6vEIk7okgXhV/w5
	 SQ/foAKEvEPDXGcOtYqNP6WBerDv1uWxUNDVaYtPPckYQMd5MQP8zwsc2zyou3b/6v
	 ctUVFZ9WhgMXsIPu+GIgjsTncbxfdfYNQ21edxs8GMzC46B4/Ccl9xcUi0FRH+sBu5
	 J0FUeSDVk5BP5ldun2RIhUJLGyOX1Xl4T5XqxiIfb07d2qJHMH6j3wZuyxf6h1rDXb
	 d+QHwUjoKRMCw==
Date: Mon, 14 Dec 2026 03:51:31 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Radu Sabau via B4 Relay <devnull+radu.sabau.analog.com@kernel.org>
Cc: radu.sabau@analog.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Michael Hennerich <Michael.Hennerich@analog.com>,
 linux-iio@vger.kernel.org, linux@analog.com
Subject: Re: [PATCH v2 1/6] iio: imu: adis: Add a kfifo buffer setup helper
 for FIFO devices
Message-ID: <20261214035131.195d6de6@jic23-hlaptop>
In-Reply-To: <20261208-adis-fifo-v2-1-7641a629553d@analog.com>
References: <20261208-adis-fifo-v2-0-7641a629553d@analog.com>
	<20261208-adis-fifo-v2-1-7641a629553d@analog.com>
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

On Tue, 08 Dec 2026 14:05:18 +0200
Radu Sabau via B4 Relay <devnull+radu.sabau.analog.com@kernel.org> wrote:

> From: Radu Sabau <radu.sabau@analog.com>
> 
> Devices with a hardware FIFO (has_fifo) currently go through the
> triggered buffer: the FIFO interrupt is requested with
> iio_trigger_generic_data_rdy_poll() as its thread function, which calls
> iio_trigger_poll() from the IRQ thread, and the samples are read from a
> trigger handler. iio_trigger_poll() is meant to be called from hard
> interrupt context, and the FIFO then depends on whatever trigger is
> selected.
> 
> Add devm_adis_setup_kfifo_buffer() for such devices. It sets up a kfifo
> buffer and requests the FIFO interrupt as a oneshot threaded IRQ running a
> handler supplied by the driver, which reads the FIFO and pushes the
> samples. The interrupt is requested disabled, and the driver enables and
> disables it with enable_irq() and disable_irq() from its buffer setup
> functions. This is done without the adis lock, which the handler takes.
> 
> The interrupt is masked on the host and not in the device because the
> devices using this cannot mask it themselves, which is what unmasked_drdy
> says. It is a level interrupt, so nothing is lost while it is masked: the
> line is still asserted when it is enabled again. The function comment says
> that the helper is meant for such devices. It also fails without an
> interrupt, as nothing could fill the buffer then.
> 
> No driver uses the helper yet.

Not sure that sentence adds anything given can easily see that from the code.

> 
> Signed-off-by: Radu Sabau <radu.sabau@analog.com>

> diff --git a/drivers/iio/imu/adis_buffer.c b/drivers/iio/imu/adis_buffer.c
> index 9d317b627eba..cb0c39364850 100644
> --- a/drivers/iio/imu/adis_buffer.c
> +++ b/drivers/iio/imu/adis_buffer.c

> diff --git a/drivers/iio/imu/adis_trigger.c b/drivers/iio/imu/adis_trigger.c
> index 3e6a7af6ab01..1f0bad2564c7 100644
> --- a/drivers/iio/imu/adis_trigger.c
> +++ b/drivers/iio/imu/adis_trigger.c
> @@ -104,3 +104,32 @@ int devm_adis_probe_trigger(struct adis *adis, struct iio_dev *indio_dev)
>  }
>  EXPORT_SYMBOL_NS_GPL(devm_adis_probe_trigger, "IIO_ADISLIB");
>  
> +/**
> + * devm_adis_request_fifo_irq() - Requests the FIFO interrupt of an adis device
> + * @adis: The adis device
> + * @indio_dev: The IIO device
> + * @thread_fn: Threaded interrupt handler, called with @indio_dev as dev_id
> + *
> + * Requests the (level triggered) FIFO interrupt as a oneshot threaded IRQ. The
> + * IRQ is requested disabled: the driver enables it with enable_irq() once the
> + * device FIFO is running and disables it with disable_irq() before stopping
> + * it, without holding the adis lock as @thread_fn takes it.
> + *
> + * Returns 0 on success or a negative error code
> + */
> +int devm_adis_request_fifo_irq(struct adis *adis, struct iio_dev *indio_dev,
> +			       irq_handler_t thread_fn)
> +{
> +	int ret;
> +
> +	ret = adis_validate_irq_flag(adis);
> +	if (ret)
> +		return ret;
> +
> +	adis->irq_flag |= IRQF_NO_AUTOEN;
> +
> +	return devm_request_threaded_irq(&adis->spi->dev, adis->spi->irq, NULL,
> +					 thread_fn, adis->irq_flag | IRQF_ONESHOT,

Add a comment to say why IRQF_NO_AUTOEN needs to be kept around but
IRQF_ONESHOT does not.


> +					 indio_dev->name, indio_dev);
> +}
> +EXPORT_SYMBOL_NS_GPL(devm_adis_request_fifo_irq, "IIO_ADISLIB");


