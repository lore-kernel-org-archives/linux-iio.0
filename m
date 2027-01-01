Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818432;
	b=FPzA0tZoRY/+fTbZ3GptLCcgGAvpot88O10Nf9CoGRMi2+xxHXe3JalTxjmdMF7DvY26
	 9sEDhHTYwgiXxvnGY50qCYJUmuEIt38xnkp3u1a4ejxJs8XWg/Pg5mJDa8DU1qJ869IvV
	 O8WxD8SkENTY0p4qlcyB+3CWRMOCiDWnGgAgnotoz5IemkQHMlNeh+HX3hlHlndVDz3VH
	 00miKs6gZ5prGKBaAGz7GWQuYz9cJOEznvYxMr0IUwbvwCBRdG4mZpn4KhBmGut76NsLy
	 91NC0vz+E4nd+7RvN9J2YKCf9blAWsCYdjw54U7tFgZxynl2q0mQQ9FUiMLduZmL6Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818432;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ufqC3K5B8adOslpqH5nYQ5DSFpQ0GWVt3OcPMX0oNDA=;
	b=Ee5fpXRkCrpR/apa4em9HL3U3vTyrFnVWvQ2gURmwt7b6IYAVBTpEYrDSWRNLsT+taGg
	 lEkl+Fgc20jqCUcgaxbx8fs+MNIKi6/1EzA4KhfFcsemOWVKRbAxIxdEKduMR8eCOGcyE
	 YsHLhsCssplJBJSWL7PGPJSUm6I8hHfGywyfu85b6k4fUQjyfdwO8RdV6oCzACbhW8qgE
	 LyMP8UU/Y86cFvq1PL3NSXqyWsierosGEFT34b0s5VIs4eM5kQW/QHxlDbe7gkrjwhu29
	 6e41Lt57mGGMZXktVsGeMIGSiqxphz24XIGyfq53FPWU+/teXk5PxHRE8bVXbJ1dTBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JlMc8AkC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC4C606A31F;
	Fri,  1 Jan 2027 15:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JlMc8AkC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C8E31F000C4;
	Fri,  1 Jan 2027 15:47:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798818431;
	bh=ufqC3K5B8adOslpqH5nYQ5DSFpQ0GWVt3OcPMX0oNDA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=JlMc8AkCIDbP1Wd0v4JVIZgcPU+bTVdYgUj3+R/Rvb2PSA3b6ieSg7jYQ0P2+kODL
	 j7eGaZ3MtUsgGZSkCsKV8OSwt6f9lmaqiZDBenHQ4hCsa9NjZzS94CnRtyDo9B+W24
	 s6Q9F57MjMhls8YMe2PtV4EhvpWtCZ5Z7ixxeRle6LANOdNGCAan8K7eGySgztf1KG
	 dzEl4fJUn5uVr22H90medG64LXtLcRFxsNkPKhfoOZdZRj0pA0+r9KeO7JSZ/xHErL
	 iXowhjbhW41aYxAth6nFfIzYByQCeYGZEHtDyGsCkOYGy0Ewdwk7+iLR2sdRj1H7AD
	 cmSD/0Ag7pG3g==
Date: Fri, 1 Jan 2027 15:47:00 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Bruce Tsao via B4 Relay <devnull+bruce.tsao.analog.com@kernel.org>
Cc: bruce.tsao@analog.com, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>,
 Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner
 <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 linux@analog.com, linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 9/9] iio: dac: ad5758: add support for AD5413
Message-ID: <20270101154700.58ffe425@jic23-hlaptop>
In-Reply-To: <20261231-ad5413-upstream-v3-9-cdb880ce3280@analog.com>
References: <20261231-ad5413-upstream-v3-0-cdb880ce3280@analog.com>
	<20261231-ad5413-upstream-v3-9-cdb880ce3280@analog.com>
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

On Thu, 31 Dec 2026 22:45:45 +0800
Bruce Tsao via B4 Relay <devnull+bruce.tsao.analog.com@kernel.org> wrote:

> From: Bruce Tsao <bruce.tsao@analog.com>
> 
> The AD5413 is a single-channel, 14-bit current and voltage output DAC
> with the register map and the SPI protocol of the AD5758. The
> differences handled here:
> 
> - 14-bit resolution; the DAC code is left-justified in the 16-bit
>   register field.
> - No dc-to-dc converter. The output function is selected with
>   adi,ch-func and each function has one range, +/-10.5 V or 0 mA to
>   24 mA.
> - The SPI CRC is enabled after reset and is kept enabled, so every
>   frame carries a CRC-8. The AD5758 keeps the CRC disabled as before.
> - The reset line is handled through the reset controller framework,
>   with the software reset as fallback. The reset control is requested
>   before the supplies are enabled, so that a probe deferral does not
>   switch the supplies on and off.
> - The DAC input register is written before the output is enabled, with
>   the code for 0 V or 0 mA. The data sheet asks for this write in the
>   power-up sequence; without it the output on the evaluation board was
>   -10.69 V or 25.72 mA until the first write from user space. The slew
>   rate control is enabled after this write. The data sheet lists the
>   slew rate in the step before it; in that order the write itself is
>   slewed, and with adi,slew-time-us set the output went to -10.4 V at
>   probe and took half the slew time to reach 0 V on the evaluation
>   board. The AD5758 sequence is not changed.
> 
> The parsing of adi,slew-time-us moves into a helper, as the property
> applies to both devices. The helper now fails the probe when the
> property is present but cannot be read, instead of silently using the
> default. This also applies to the AD5758.
> 
> The slew rate step of the AD5413 counts LSBs of the 16-bit register,
> as on the AD5758, so the full scale used for the slew time is the same
> for both devices. Measured on the evaluation board: with 16 s
> requested, half the range takes 8 s.
> 
> A failing ad5758_init() is now reported with dev_err_probe(), so that a
> probe deferral is not logged as an error.
> 
> Signed-off-by: Bruce Tsao <bruce.tsao@analog.com>

There is one new (I think) sashiko comment that I'll be looking for
a response to.

One trivial thing below.  I guess I don't mind that much about
that given it's just 1 case of it, but generally all cleaning up like
that should be in different patches to adding new stuff.

> diff --git a/drivers/iio/dac/ad5758.c b/drivers/iio/dac/ad5758.c
> index 7fb416f2875e..207b7d625d7d 100644
> --- a/drivers/iio/dac/ad5758.c
> +++ b/drivers/iio/dac/ad5758.c



> @@ -934,10 +1069,8 @@ static int ad5758_probe(struct spi_device *spi)
>  		DO_ONCE_SLEEPABLE(crc8_populate_msb, ad5758_crc8_table, 0x07);
>  
>  	ret = ad5758_init(st);
> -	if (ret < 0) {
> -		dev_err(&spi->dev, "AD5758 init failed\n");
> -		return ret;
> -	}
> +	if (ret < 0)
> +		return dev_err_probe(&spi->dev, ret, "AD5758 init failed\n");

That's not related to the new device being added so precursor patch preferred.

>  
>  	return devm_iio_device_register(&st->spi->dev, indio_dev);
>  }
> @@ -949,13 +1082,33 @@ static const struct ad5758_chip_info ad5758_chip_info = {
>  	.has_crc = false,
>  };
