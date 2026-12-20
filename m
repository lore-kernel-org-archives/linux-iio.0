Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782291;
	b=Rq4WCWK+S8bHr5/RpcpUNoMGm9xWFNWJedAqAF8fwPUNBDI8M3rp/cGCBz33DztpCP02
	 WphdHrKWlmmERZnQgDMlz5dciJbBmnbcyBCjE36LFwbrULwG4L8sN+in3608lXbKMe9F2
	 ADo4DBuEwgHc2KljrV4wU0VZsuCfooqGrw9tlTBwGiI/VC8EzjVZOcFMnPz92U1KbrthY
	 9TiRwYCouJiJSckbXuLPlVnxV+iKVfX6KvqIonQCvRM86LKcF0mOZPTFowYAJE/D6PTmk
	 u5Kq4I66bpYQyMxi7QC8h40iCBpUl1uzvLPv8SkY3BZ2r3na+h0eCD/3uc4lpduCBQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782291;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vlsf8Tw3Z3bDNXp3nFJ7n3M0/6AerTgMlfXGVhFagpU=;
	b=cek0CrTVi5O8TPFE9cXWBzrIwwYOSTH/+2dKqr/ToiebMSjVzktGkWHRD1KyxetpcMTx
	 +oz4UDO/Y+JaMrwDDbr7tY7R3Olo/5tVU+Gbrh+kQRm5W+CXmjrsWhGyofDWrOttLXLke
	 IQuHnCWDPWyZqSEOFSFNp8h+SWldaxoPLXrvRNmjR8wq8nCku++viSc0RFF+WIj7HL7W6
	 mwl9AZcV4QFB7yv/U+bRWe3b0z4OWkVZDjP7ES0R83m9W5Z7pQqe17lMPRCMYH42Prsvw
	 glUvng3DFHM945ZUKTwcPOzklP+VvfVdHGL/NhQ2ZKHIDI04TAwkbCLhX9JdL8Cbpxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ncZMFida;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E277606A31A;
	Sun, 20 Dec 2026 15:58:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ncZMFida
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 212B91F008B4;
	Sun, 20 Dec 2026 15:58:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797782290;
	bh=vlsf8Tw3Z3bDNXp3nFJ7n3M0/6AerTgMlfXGVhFagpU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ncZMFidaZ3n1R5l7vSdLGdXUjHE/mfTJ8Et8W8JzOGSXOyAylCxm4xYVKunTXiT/i
	 djgMR7al/S/zLb2h4SdDNAjVmkt4PY22hjnEvKkmTZZRpyglKDwS4eJUujxcETIMGw
	 IJL3DuFkDJPWnwFFPjFGp3ePxEs0rZPM21oNk2omnNNYERW8WJQqoflPD2v9iV8Qbv
	 xjxAtoQbDbB/RNQRR5lYXmnVjjs7tWKT/b+fp2SOx8lhqLxv8+qqTsh3+MR5LPc4eK
	 9LGtUCEp7vjfNQCZitXWwFIWsg69IIjrbixh1QrDhjYlUzd4kcm3G3Bpd1bcQiWebt
	 lC3lX177kAdyw==
Date: Sun, 20 Dec 2026 15:58:00 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Janani Sunil <janani.sunil@analog.com>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Ana-Maria Cusco
 <ana-maria.cusco@analog.com>, Conor Dooley <conor.dooley@microchip.com>,
 <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux@analog.com>, <devicetree@vger.kernel.org>, Janani Sunil
 <jananisunil.dev@gmail.com>
Subject: Re: [PATCH v3 18/21] iio: adc: ad4170-4: Allow voltage bias on all
 nine analog inputs
Message-ID: <20261220155800.338e1d9d@jic23-hlaptop>
In-Reply-To: <20261218-ad419x-release-v3-18-8c0cc98464b5@analog.com>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
	<20261218-ad419x-release-v3-18-8c0cc98464b5@analog.com>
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

On Fri, 18 Dec 2026 16:10:38 +0100
Janani Sunil <janani.sunil@analog.com> wrote:

> The four-input parts expose AIN0 through AIN8, and the binding allows
> nine adi,vbias-pins entries. The driver uses the highest pin number
> as the array length and count limit, so probe rejects a list that
> applies bias to all nine pins.
> 
> Size the array by the number of analog pins and use its size to check
> the property count.
> 
> Fixes: 6098df897d13 ("iio: adc: ad4170-4: Add support for weigh scale, thermocouple, and RTD sens")
> Signed-off-by: Janani Sunil <janani.sunil@analog.com>
Should have been before the dt-binding patch with all the other fixes.

Ah well, applied to the testing branch of iio.git

I'm not yet sure if we are ready to merge the binding as not
read the rest of the thread yet!

Jonathan

> ---
>  drivers/iio/adc/ad4170-4.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
> index aea4e74b9e53..7c4a0c40fb61 100644
> --- a/drivers/iio/adc/ad4170-4.c
> +++ b/drivers/iio/adc/ad4170-4.c
> @@ -2515,7 +2515,7 @@ static int ad4170_clock_select(struct iio_dev *indio_dev)
>  
>  static int ad4170_parse_firmware(struct iio_dev *indio_dev)
>  {
> -	unsigned int vbias_pins[AD4170_MAX_ANALOG_PINS];
> +	unsigned int vbias_pins[AD4170_NUM_ANALOG_PINS];
>  	struct ad4170_state *st = iio_priv(indio_dev);
>  	unsigned int num_vbias_pins, vbias_mask = 0;
>  	struct device *dev = &st->spi->dev;
> @@ -2554,7 +2554,7 @@ static int ad4170_parse_firmware(struct iio_dev *indio_dev)
>  
>  	ret = device_property_count_u32(dev, "adi,vbias-pins");
>  	if (ret > 0) {
> -		if (ret > AD4170_MAX_ANALOG_PINS)
> +		if (ret > ARRAY_SIZE(vbias_pins))
>  			return dev_err_probe(dev, -EINVAL,
>  					     "Too many vbias pins %u\n", ret);
>  
> 

