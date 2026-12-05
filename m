Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796511017;
	b=xdvbU0Ne6Sm7px/+53zSP3+mZSjmnrT0hmegFUPJo52AhmT+BE9Sd9u2z8r9FF24CY/Y
	 FnH0U3VAqYM4C1Ge5W9QnRW2QVH9CjhT95PkcYd7JFxb9qPuBjfHheI6frxf7OQCdjkCi
	 c/lHbQ+vJOgOyIHk39Rf9H7g4yrUAcAGHaD+aaLSBecy0dP7rz5e1e5fiF4013fwJLIWC
	 D4SP36w5vC130m2j6KQMQsZOEcvLzhl2LuV/HtmSEPfMABTwEYoxE6XjkjtVNRKx/XL7z
	 ZOeU+djoFNNGliy3ECHu8yzliQLcBvwftBjE4JpJaHijRxZ5E6Hw9QK3ZEIbdTTMYUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796511017;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=c3c9E7I2Qpaxr9IrvyBwgdhneKOCpITsQwRRHK3MYPY=;
	b=0Z5rnvVDFCoS2jRshf++8h9li8swDmzTL1LR/JiZ3iF+y/CD3LeswwXwwo17SjLR1R6q
	 F6J9SF6DqXFAx/XkIySAChghFyyr4RouR37fm5EeCOThHHe1Rf35QiBrUeIiSBKMUiKAj
	 DPtfzPaalrrBFh0k7Sxw3ua2RzxLPQNdtL8wkwkIKrHR8IoeK0k3oMqvMfobBcC+0Ms5V
	 ZKFlmMaZ4U5LRqUSLlN851otomdWaVRj83VtR9bRegcMVK5wobalRHCmnJdaV4JEblrTj
	 xLRPkeQePMEUblz//qwytIcPtQexfM/QUdiRMvlQt6zuaKH8ZiBbi+0BqWZ4A2W5A9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QG7C8x1J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 808B7606A31F;
	Sat,  5 Dec 2026 22:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QG7C8x1J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 282B51F0092B;
	Sat,  5 Dec 2026 22:50:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796511017;
	bh=c3c9E7I2Qpaxr9IrvyBwgdhneKOCpITsQwRRHK3MYPY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=QG7C8x1JrKwrGPJqW6sJCrYvGCcCa2jwshCOw2FbLXzdLxao3eL65zSQZlpkA9JMz
	 EPgoW+JpnJo7utZt711neuMRMEYKhjqJkRYKrdUhXL69za/2x4wKrI7SjapCifrM5N
	 zjdnqCuaHRFhSH5v5vfGvEBsru/3PeA7V/lgepU+PmZaJsUW4XyEKWs8lAijPQG1Ds
	 +x4dB3GpM5ZCETQsLFoEfFroXgqNmYmkev3ZfodlwOj0FQjXiJFSSwmMaPH4l3puWi
	 7brTlF7CQyELvrKF1Sji/krcWq72rg58tvDH9SRrx9udwvnelq6ogEtP3AhRKRyq5k
	 Av1ZCgR1UkE3g==
Date: Sat, 5 Dec 2026 22:50:14 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, Michael Hennerich
 <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Arnd
 Bergmann <arnd@arndb.de>, linux@analog.com
Subject: Re: [PATCH 04/16] iio: frequency: ad9523: fix GPIO polarity
 handling
Message-ID: <20261205225014.4b5a210a@jic23-hlaptop>
In-Reply-To: <20261130-iio-ad9523-fw-v1-4-9aee15b7a7a2@analog.com>
References: <20261130-iio-ad9523-fw-v1-0-9aee15b7a7a2@analog.com>
	<20261130-iio-ad9523-fw-v1-4-9aee15b7a7a2@analog.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Mon, 30 Nov 2026 17:37:02 +0000
Nuno S=C3=A1 <nuno.sa@analog.com> wrote:

> The PD, RESET and SYNC pins are all active low, but the driver handles
> the GPIOs as if they were active high: it drives powerdown and sync
> high to keep the device running, and drives reset low and then high to
> reset it. This only works if the GPIOs are described as active high,
> which is the opposite of what the hardware does.
>=20
> Use logical values instead, so that the GPIOs can be described with
> their real polarity: keep powerdown and sync de-asserted, and assert
> reset before de-asserting it again.
>=20
> There are no in-tree users of this driver, so nothing relies on the
> inverted logic. Out of tree users need to flag the GPIOs as active low.
>=20
> Signed-off-by: Nuno S=C3=A1 <nuno.sa@analog.com>
Hi Nuno,

This is a slightly odd one.  You've called it 'fix' but then not
added a fixes tag.  I'd add a tiny bit to the patch description to say why.
+ if you really don't want it backported, remove the word fix from the patch
title.

Thanks

Jonathan

> ---
>  drivers/iio/frequency/ad9523.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/iio/frequency/ad9523.c b/drivers/iio/frequency/ad952=
3.c
> index e6913ef36fb0..92bbe4d196b5 100644
> --- a/drivers/iio/frequency/ad9523.c
> +++ b/drivers/iio/frequency/ad9523.c
> @@ -982,22 +982,22 @@ static int ad9523_probe(struct spi_device *spi)
>  		return ret;
> =20
>  	st->pwrdown_gpio =3D devm_gpiod_get_optional(dev, "powerdown",
> -		GPIOD_OUT_HIGH);
> +						   GPIOD_OUT_LOW);
>  	if (IS_ERR(st->pwrdown_gpio))
>  		return PTR_ERR(st->pwrdown_gpio);
> =20
>  	st->reset_gpio =3D devm_gpiod_get_optional(dev, "reset",
> -		GPIOD_OUT_LOW);
> +						 GPIOD_OUT_HIGH);
>  	if (IS_ERR(st->reset_gpio))
>  		return PTR_ERR(st->reset_gpio);
> =20
>  	if (st->reset_gpio) {
>  		udelay(1);
> -		gpiod_direction_output(st->reset_gpio, 1);
> +		gpiod_set_value_cansleep(st->reset_gpio, 0);
>  	}
> =20
>  	st->sync_gpio =3D devm_gpiod_get_optional(dev, "sync",
> -		GPIOD_OUT_HIGH);
> +						GPIOD_OUT_LOW);
>  	if (IS_ERR(st->sync_gpio))
>  		return PTR_ERR(st->sync_gpio);
> =20
>=20

