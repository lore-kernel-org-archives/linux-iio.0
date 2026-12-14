Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218610;
	b=A2zMDV5b75VzjcVihAFnU/h4iEO0mekK/KKY8oWPgkBCC0eMXFSXxCSBFVo499LQ2mPP
	 Zpi7+WSSB2HNS03N1i5lWHC6O9HX7FPOpJHIoGkJBr29QMm5nBcR824WulxlUVv/krvN1
	 NEGhBqK9vv5D+kMV7NK67Wetf16Ehme/NY6374UZ/p14qdf6OG2EMOJDOhNEv0cjS+s/b
	 j6krPnWFArfqjL32m0lzycWPNNa+ZknMstT4oQ3ht+JxSs/fRKH6Tot6M2vxVmM0UI/lH
	 ntN/UmuuWkeZhnd9tXhHRSe68o6i+AmtgexVRRbxKYa0183FxQ6wYMsMvakmVQ4tGHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218610;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=t9qhVm0Bnxx6wbHmA6xbikke/uUWmesUHEWSGCn2rIQ=;
	b=ZZjCxfwzoMoty/VNz2jgagQ5DuTFF+YOyejksXHfQ9ZkdBg6tm0d/mkKv+FeJER5hqmk
	 cWmtYZ4k1NHV0CBgimH06B+1DNaVHDBoM5NgazuU+7djE3NpJPM3owJ4MVMBl9QfF5y/N
	 D31v9+A/hsv0YIIOj+t0Fql8XjUhk6l0SKSdvUlAA/xbDSaiH7LjNtQLsRKT3je2I25GP
	 j7MqMqBe9ZLUruQ/j6oNTFl8gMjj0J30ls+aSucZvAjS1gZbgLWVQhkIotdcizveeUveK
	 7yBWzt7d3oy7gN7c4jBjiIxySFenwu1Sl/WtFTOAmwP2umQJqKpKsw/3F2LI7zERjAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bEBCrTNA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC63B606A31D
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 03:23:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bEBCrTNA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81E611F00936;
	Mon, 14 Dec 2026 03:23:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797218610;
	bh=t9qhVm0Bnxx6wbHmA6xbikke/uUWmesUHEWSGCn2rIQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=bEBCrTNARJVODLOHzpCZDkiSoXnCSbcM/YCS79ct7no1VvejbWni3Y0+LQzSpKduR
	 rtgiU1Lg4sJTXGzHsEOXeoFNAiGnv14H79Mj2q8OWuVDey+A5+hCg2zrwpFSY6wEzA
	 LIer5mDYXHARHFnzmE2l2sZqcRJBTTnsyq0fViAXgJ7f6cggmpYmvByBKl3WoP78/t
	 l7AKgEd3PwHwgsVzO+7khE9APfLA7gzOJFGvuFjZtxLx+HaEklZ09lplQHa3Qnh1JZ
	 oixUY1EG6aa3nSbCyM85ole17N1X0UvSkq1vNjFb2ioTne66fZH44CoxW2CkrbGTan
	 FhzZC8E/STDJQ==
Date: Mon, 14 Dec 2026 03:23:23 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jakkapong Saksrisuwan <me@jakkapong.dev>
Cc: linux-iio@vger.kernel.org, nuno.sa@analog.com,
 Michael.Hennerich@analog.com, eblanc@baylibre.com, dlechner@baylibre.com,
 andy@kernel.org, linux@analog.com
Subject: Re: [PATCH] iio: adc: ad4030: Add support for AD4032-24
Message-ID: <20261214032323.7d8a37e9@jic23-hlaptop>
In-Reply-To: <20261209025523.80747-1-me@jakkapong.dev>
References: <20261209025523.80747-1-me@jakkapong.dev>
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

On Wed,  9 Dec 2026 09:55:23 +0700
Jakkapong Saksrisuwan <me@jakkapong.dev> wrote:

> The AD4032-24 is the 500 kSPS version of the 2 MSPS AD4030-24. The
> binding and Documentation/iio/ad4030.rst already list it.
> 
> Add it to the driver, with its chip grade, a 2000 ns conversion cycle
> time and a maximum sampling frequency of 500 kHz.
> 
> Datasheet: https://www.analog.com/media/en/technical-documentation/data-sheets/ad4030-24-4032-24.pdf
> Signed-off-by: Jakkapong Saksrisuwan <me@jakkapong.dev>
> ---
> 
> Notes:
>     The chip grade, cycle time and maximum rate were checked against
>     datasheet Rev. B. Build-tested (W=1, C=1) only; I do not have the
>     hardware.
I'm nervous about taking patches like this.  Sure it is common to
support a superset of what people have to hand for testing but that
is normally the original author who is hopefully very familiar with
the datasheets for the family.

As such I'm going to leave this one until Esteban or one of the Analog
Devices folk has time to take a look.

Jonathan

>     
>     AI assistance: Claude analysed the problem, checked the datasheet
>     with my confirmation, wrote the commit message, and a local Qwen
>     model applied the edit.
> 
>  drivers/iio/adc/ad4030.c | 21 +++++++++++++++++++++
>  1 file changed, 21 insertions(+)
> 
> diff --git a/drivers/iio/adc/ad4030.c b/drivers/iio/adc/ad4030.c
> index d619501290831..beebddacfb336 100644
> --- a/drivers/iio/adc/ad4030.c
> +++ b/drivers/iio/adc/ad4030.c
> @@ -44,6 +44,7 @@
>  #define AD4030_REG_PRODUCT_ID_H				0x05
>  #define AD4030_REG_CHIP_GRADE				0x06
>  #define     AD4030_REG_CHIP_GRADE_AD4030_24_GRADE	0x10
> +#define     AD4030_REG_CHIP_GRADE_AD4032_24_GRADE	0x12
>  #define     AD4030_REG_CHIP_GRADE_AD4630_16_GRADE	0x03
>  #define     AD4030_REG_CHIP_GRADE_AD4630_24_GRADE	0x00
>  #define     AD4030_REG_CHIP_GRADE_AD4632_16_GRADE	0x05
> @@ -1646,6 +1647,24 @@ static const struct ad4030_chip_info ad4030_24_chip_info = {
>  	.max_sample_rate_hz = 2 * HZ_PER_MHZ,
>  };
>  
> +static const struct ad4030_chip_info ad4032_24_chip_info = {
> +	.name = "ad4032-24",
> +	.available_masks = ad4030_channel_masks,
> +	.channels = {
> +		AD4030_CHAN_DIFF(0, ad4030_24_scan_types),
> +		AD4030_CHAN_CMO(1, 0),
> +		IIO_CHAN_SOFT_TIMESTAMP(2),
> +	},
> +	.offload_channels = {
> +		AD4030_OFFLOAD_CHAN_DIFF(0, ad4030_24_offload_scan_types),
> +	},
> +	.grade = AD4030_REG_CHIP_GRADE_AD4032_24_GRADE,
> +	.precision_bits = 24,
> +	.num_voltage_inputs = 1,
> +	.tcyc_ns = AD4632_TCYC_ADJUSTED_NS,
> +	.max_sample_rate_hz = 500 * HZ_PER_KHZ,
> +};
> +
>  static const struct ad4030_chip_info ad4630_16_chip_info = {
>  	.name = "ad4630-16",
>  	.available_masks = ad4630_channel_masks,
> @@ -1770,6 +1789,7 @@ static const struct ad4030_chip_info adaq4224_chip_info = {
>  
>  static const struct spi_device_id ad4030_id_table[] = {
>  	{ .name = "ad4030-24", .driver_data = (kernel_ulong_t)&ad4030_24_chip_info },
> +	{ .name = "ad4032-24", .driver_data = (kernel_ulong_t)&ad4032_24_chip_info },
>  	{ .name = "ad4630-16", .driver_data = (kernel_ulong_t)&ad4630_16_chip_info },
>  	{ .name = "ad4630-24", .driver_data = (kernel_ulong_t)&ad4630_24_chip_info },
>  	{ .name = "ad4632-16", .driver_data = (kernel_ulong_t)&ad4632_16_chip_info },
> @@ -1782,6 +1802,7 @@ MODULE_DEVICE_TABLE(spi, ad4030_id_table);
>  
>  static const struct of_device_id ad4030_of_match[] = {
>  	{ .compatible = "adi,ad4030-24", .data = &ad4030_24_chip_info },
> +	{ .compatible = "adi,ad4032-24", .data = &ad4032_24_chip_info },
>  	{ .compatible = "adi,ad4630-16", .data = &ad4630_16_chip_info },
>  	{ .compatible = "adi,ad4630-24", .data = &ad4630_24_chip_info },
>  	{ .compatible = "adi,ad4632-16", .data = &ad4632_16_chip_info },
> 
> base-commit: b9e48c71faf371d5866a7ac3eeb7bcc2779ad95b

