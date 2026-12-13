Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797186449;
	b=V4CzUW8UkiHA+CPdF8ajbRkDcI8esdZ1WRGOKSJLOq8772Wf+RN2bxf7q4WXRkmvcDkf
	 kEdJAvvYQzwrHmNaD+Li62OafFlF0oJlLf/TGaCzMsme87cPYkT5CxuY4H5PKD62vmjdb
	 +CVl6sy0Rw3wQb0D5zA6tj8kekMsUVC12az8QndQib57uRvm02nS8tN8VIsvgxSFPqqFf
	 DmnhVxmaje26A9zt6AOw0GYGNGoggbMUiVACJ9uPnLDYOHCJGjByHsO3CZyOGLOkX844d
	 WwnQ3AwUPshYBgAhhxljHmHZFMenW62Zfhsxx2U5cfMF6E0p1i9NYSoZIqVSC6b6qDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797186449;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dPsi5C9z7ntHnDGMpgl4Die4+Jh5fLKxK9RZIAqTlgc=;
	b=AqXi0JmZwt2UA6WrrF32Ll5LlO3LbFwMe0TBNA9o60uyfvV5uFcdTIEeyWYM3xHkiKsT
	 FLjV8APlmanLfpFUQBLZlS1vb+QLP0fQCiTGH6ZvcH/HTtBfIN6Zrpf9XrxDFQnl4EoBT
	 m4qQht0AWXjckfemPocL7+SHUE9NQc0hGFPEZpSeyKSUn+P6bE4HidaZiupGzwrHC586Q
	 eDwWmhpQNsC/kpD8Au2vLa8uXR+kwEKnN9ftyiCpTW4XY3YOIqFOY4Fc0zxsgNrqPqPjE
	 qh7AecmIqbrtDJTHS15CIVPxPwQPAJDpSN1GFuHQnhUc/P1X0f3VaOwgPsptBdeAnZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1cV1Tor;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E33606A31D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 18:27:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1cV1Tor
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC8D61F00936;
	Sun, 13 Dec 2026 18:27:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797186448;
	bh=dPsi5C9z7ntHnDGMpgl4Die4+Jh5fLKxK9RZIAqTlgc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=L1cV1TorHG8P9x5Qg9u0llz9lXdZGj1AJWGaaHAcWGIPnMRX+cdSR7KdpP9f+vcpa
	 fVrLdTmxi7TjrtDSkvhSzaIr5xixD0oWT1vjiBQqbIkKKH0SWjVDFecEFZibgmCDLz
	 FHJJOfNpBWxwN6k+lrQB4sfH/qTO1VtjBhvRmprq0ThEUeZAzIDMdh3CSoJJeWtEuM
	 03uRsAZ4qtCHUUUaw8S7BfdHsbzgk0Bzin96SlgU+fPzDpu9M322H5kUm8ouozpnSx
	 srAYtabMtefj4anLWVHg0Y4gMUMl7CgppqK49n8B0+Qb1t923Khxc6XbnRgq8MNVDs
	 W8EMs0bHdL2Rg==
Date: Sun, 13 Dec 2026 18:27:23 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Oscar Alejandro =?UTF-8?B?U8OhbmNoZXo=?= Lucero <aleszlucero@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org
Subject: Re: [PATCH v3 5/6] iio: potentiometer: max5481: Store chip name in
 configuration struct
Message-ID: <20261213182723.013f0eba@jic23-hlaptop>
In-Reply-To: <20261210-b4-max5481-cleanups-v1-5-3a00f695be41@gmail.com>
References: <20261210-b4-max5481-cleanups-v1-0-3a00f695be41@gmail.com>
	<20261210-b4-max5481-cleanups-v1-5-3a00f695be41@gmail.com>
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

On Thu, 10 Dec 2026 21:28:22 +0000
Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com> wrote:

> Add a name field to struct max5481_cfg and use it to populate
> indio_dev->name instead of relying on spi_device_id.
>=20
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>
> ---
>  drivers/iio/potentiometer/max5481.c | 26 +++++++++++++++++++++-----
>  1 file changed, 21 insertions(+), 5 deletions(-)
>=20
> diff --git a/drivers/iio/potentiometer/max5481.c b/drivers/iio/potentiome=
ter/max5481.c
> index 4b41d677a..b9f62f71a 100644
> --- a/drivers/iio/potentiometer/max5481.c
> +++ b/drivers/iio/potentiometer/max5481.c
> @@ -31,13 +31,29 @@
>  #define MAX5481_MAX_POS    1023
> =20
>  struct max5481_cfg {
> +	const char *name;
>  	int kohms;
>  };
> =20
> -static const struct max5481_cfg max5481_cfg =3D { .kohms =3D 10 };
> -static const struct max5481_cfg max5482_cfg =3D { .kohms =3D 50 };
> -static const struct max5481_cfg max5483_cfg =3D { .kohms =3D 10 };
> -static const struct max5481_cfg max5484_cfg =3D { .kohms =3D 50 };
> +static const struct max5481_cfg max5481_cfg =3D {
> +	.name =3D "max5481",
> +	.kohms =3D 10,
> +};
> +
> +static const struct max5481_cfg max5482_cfg =3D {

To reduce churn use this formatting style in the previous patch
rather than adding code just to replace it one patch later.

> +	.name =3D "max5482",
> +	.kohms =3D 50,
> +};
> +
> +static const struct max5481_cfg max5483_cfg =3D {
> +	.name =3D "max5483",
> +	.kohms =3D 10,
> +};
> +
> +static const struct max5481_cfg max5484_cfg =3D {
> +	.name =3D "max5484",
> +	.kohms =3D 50,
> +};
> =20
>  struct max5481_data {
>  	struct spi_device *spi;
> @@ -154,7 +170,7 @@ static int max5481_probe(struct spi_device *spi)
>  	if (!data->cfg)
>  		data->cfg =3D (const struct max5481_cfg *)id->driver_data;
> =20
> -	indio_dev->name =3D id->name;
> +	indio_dev->name =3D data->cfg->name;
>  	indio_dev->modes =3D INDIO_DIRECT_MODE;
> =20
>  	/* variant specific configuration */
>=20

