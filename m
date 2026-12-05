Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512233;
	b=kFKh/jghYe7kfkxNP//IkcXtN9kiJgYjQjoyHn2AOH9XiWWX5nQVkuGq10y0thkJlnFT
	 XQkIzNOE8mqvOlMv90G4hZTXAcd70FIPSsghZPsIRkHWPvfCER1cCJfICiIMba2iaT+NR
	 WTDcrcFamn73V/c1/3ZWy4out4jBjiomca9wrRg3bKwAbxHU92xJDh2zOUGVC4/JjUYfI
	 VUjYFB0Vc6ZEJc/lNTD1iZSazn6N2wqyfvwWybXy6S5r5UiEtn9p5nW7m6LBka9JEOlFY
	 KQXiTSDxeKTPHZ0iZaoj/IqJ0fr3zoxOeR9Op0VMhjQCHeNVfpJBGrNYnjpy/oJ4Tdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512233;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9j2FMTlpbOVzTddKrvllkahd0WZPamBaDYG9iId7Eog=;
	b=NpfnhxJSn6Tk0/yEA7edwAS2tqdf63Q56QRWsMVJGSiQVVWu5wBJVGA7fnPvAxIVcd/d
	 r0GjIUsJ0eMIjIwjjtT7TfmO2r5egSB5vsOa7xRgAeZ5qmf38pB7etd7cxg9s9Vc3Z6Ur
	 cPunUeJb9HISyZZlT70jeFLeUjr2XZ8BFGqWZbcUoXp8DeC48vkyz1w4xGuOb8CZs7w5N
	 TqImz6D/meEobNC2qykQ+aI6uEIp41Ms2M71AxweYI4SywJzzZaf+NYvNOSeywnnEfRmF
	 VX/znyGdgvhoS7GOM+pSO1bBC2inexdTViqhlxSv/B9rJw0wExIqylzSJD865RDifjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7Zlv1Il;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C92B606A31F;
	Sat,  5 Dec 2026 23:10:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7Zlv1Il
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 968E71F00A10;
	Sat,  5 Dec 2026 23:10:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796512232;
	bh=9j2FMTlpbOVzTddKrvllkahd0WZPamBaDYG9iId7Eog=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=T7Zlv1IlwQTHZ9LSpZ8dyqpcPUNoTV+VAv3rLNnaeN5tnnjwYSyiU6R9lDnHdJw6T
	 ztpMZu9+FWJ5p014YObhkuA2LO5/vLxaztVZI6SQi8nOH3FK1vZa2ISaTQTz+iSD0R
	 LkKBbXGWxk4pEOfHUFs/ZsqELIx1dyFUlLJZ3kUJx2p8lobr16X9HorJLsSwOWDSlt
	 XjMAMFyFnvOqvrIswqsQkxJGfSYRGcG6+BFrMKSTdc6V+zhXmbq6mO4SjDQp1HzeiW
	 3F04l5HQmWFcZsgue72W45fogGStjQuiJqTlahXu/uzg9tU3qmmeE7mHGeshubfGER
	 RkbFGzEL0NZog==
Date: Sat, 5 Dec 2026 23:10:24 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, Michael Hennerich
 <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Arnd
 Bergmann <arnd@arndb.de>, linux@analog.com
Subject: Re: [PATCH 14/16] iio: frequency: ad9523: sync the dividers at the
 end of probe
Message-ID: <20261205231024.2b25d2e3@jic23-hlaptop>
In-Reply-To: <20261130-iio-ad9523-fw-v1-14-9aee15b7a7a2@analog.com>
References: <20261130-iio-ad9523-fw-v1-0-9aee15b7a7a2@analog.com>
	<20261130-iio-ad9523-fw-v1-14-9aee15b7a7a2@analog.com>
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

On Mon, 30 Nov 2026 17:37:12 +0000
Nuno S=C3=A1 <nuno.sa@analog.com> wrote:

> The datasheet recommends initiating a distribution sync after the VCO
> calibration, so that the outputs get the deterministic phase
> relationship given by the programmed divider phases. The driver never
> does this on its own, leaving it up to userspace through the
> sync_dividers attribute.
>=20
> Sync the dividers once everything is set up during probe.
>=20
> Signed-off-by: Nuno S=C3=A1 <nuno.sa@analog.com>
Sashiko has some views on this one.
https://sashiko.dev/#/patchset/20261130-iio-ad9523-fw-v1-0-9aee15b7a7a2%40a=
nalog.com
> ---
>  drivers/iio/frequency/ad9523.c | 4 ++++
>  1 file changed, 4 insertions(+)
>=20
> diff --git a/drivers/iio/frequency/ad9523.c b/drivers/iio/frequency/ad952=
3.c
> index f0caaae4d39a..216b1a92ce1a 100644
> --- a/drivers/iio/frequency/ad9523.c
> +++ b/drivers/iio/frequency/ad9523.c
> @@ -1409,6 +1409,10 @@ static int ad9523_probe(struct spi_device *spi)
>  	if (ret < 0)
>  		return ret;
> =20
> +	ret =3D ad9523_sync(indio_dev);
> +	if (ret < 0)
> +		return ret;
> +
>  	return devm_iio_device_register(dev, indio_dev);
>  }
> =20
>=20

