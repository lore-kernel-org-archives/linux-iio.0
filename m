Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873499;
	b=zu9zZzP6GrZB7V8MjDAY64lzux4rAxXoSIzoKELzywH7XPTn8FDimqZMT/yI9V2/Japs
	 bOu6r55RVMM8UcHJQ7/AlquX/yJw7KYykH+l4tZktJ2BCHeyYZE3KCqnv8JuOPUWe1uv0
	 JQdWKcLcwX/rYFbNLK+6MNk658X05UliTrVORd8jCHhbHYHHb4o2cd4YTxZ6iugIUjIL0
	 3PEyp1eL89XVjmUk8ZacN4PWvSyQgp1NSMB7ELTAVKSFU3myPDYH83dWOl94r4kogMFGy
	 knVuBz4LkLDYrLZgS8mbFxySMSNoNt+bgYF928brhzQkYNotAg2HRQgV6hCfRoaRDeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873499;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=C5pCB6+rj+bulgih3NbEHDqupuJ+Ofvd3nMyfdAouk8=;
	b=LJb6VXDIbDhHSPjg+8+8rN4wNOQ8dV4O6rzm+o6z9f7K++e1XDpNDaRb201uhEE8W+6c
	 bl/ZzC9wWsfbraSEUd+nO43d8qvvHOYU8kEXdbSgwDmxsXgAUNH60c0p49/h7pj/tVaCJ
	 MRhcrUW4xUzLidCQNX3yCeyPWk3DaS5KubG+lUXS075pVuiqLGdqI3lA51iKyVbv4uUeQ
	 t+R+rjiF1aVx4yLUbL5PqXYXhc7Hwv9gJRn8ctwQG0/c1JPAwam4HGwjLlQjyq9WG30gu
	 Gl3lQvsWv2I8FsiPmURJNuoFOFB/XfStudM7zy9mTBm9AkkGkb7XoKty25oEcQ/zQsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UyTXhkgK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 844DB606A31A
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 03:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UyTXhkgK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 471D71F0092B;
	Thu, 10 Dec 2026 03:31:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796873499;
	bh=C5pCB6+rj+bulgih3NbEHDqupuJ+Ofvd3nMyfdAouk8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=UyTXhkgKWuRNZItuhSp1KnSePcbpPcZIzwSPtKPOSsF1ScQyqRH+MMNYG7MXzME2U
	 55+W39zKepSA6+Y7Ri8XlAyDnWvw0l55qfnE4V8xmGCmtI2Cq6GLMYPPWPQZRArJ+i
	 UZIpEZjw3WopSkBBE/Y9YeXjTY7S+T753HfYE7eaRi+3PUGSqhkKBzk9/chJ9qvD2c
	 LVxeV3fk2bUtosFhMLnBXZyWQ0vmt4Z9jmWJNVCV0SQMr50NdobYQuDm2Wc5KB9/6h
	 lypDDmm/KjxeSHAA1i/ccjVwNeLlnDBbw48FQLu/7XIcinh4VUS8+4GTMfIO67BWNZ
	 fJ3omi94gq8PA==
Date: Thu, 10 Dec 2026 03:31:32 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Oscar Alejandro =?UTF-8?B?U8OhbmNoZXo=?= Lucero <aleszlucero@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org
Subject: Re: [PATCH 2/3] iio: potentiometer: max5481: Use
 spi_get_device_match_data() and guard id
Message-ID: <20261210033132.33dca902@jic23-hlaptop>
In-Reply-To: <20261209-max5481-cleanups-v1-2-c9a76d882c65@gmail.com>
References: <20261209-max5481-cleanups-v1-0-c9a76d882c65@gmail.com>
	<20261209-max5481-cleanups-v1-2-c9a76d882c65@gmail.com>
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

On Wed, 09 Dec 2026 03:45:29 +0000
Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com> wrote:

> When instantiated purely via firmware nodes (such as ACPI PRP0001)
> without matching spi_device_id, spi_get_device_id() may return NULL,
> leading to a NULL pointer dereference when accessing id->driver_data or
> id->name.
>=20
> Use spi_get_device_match_data() to look up the variant configuration
> and fall back to dev_name(&spi->dev) if id is NULL.
>=20
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>
> ---
>  drivers/iio/potentiometer/max5481.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>=20
> diff --git a/drivers/iio/potentiometer/max5481.c b/drivers/iio/potentiome=
ter/max5481.c
> index 4bbb7a9c1..33d17d355 100644
> --- a/drivers/iio/potentiometer/max5481.c
> +++ b/drivers/iio/potentiometer/max5481.c
> @@ -153,11 +153,11 @@ static int max5481_probe(struct spi_device *spi)
>  	if (ret)
>  		return ret;
> =20
> -	data->cfg =3D device_get_match_data(&spi->dev);
> +	data->cfg =3D spi_get_device_match_data(spi);

Check what this does with an enum value of 0 (which is what
you can have for this driver).

These conversions are not this simple!
https://sashiko.dev/#/patchset/20261209-max5481-cleanups-v1-0-c9a76d882c65%=
40gmail.com
Was more generous with explanation than I have been.


>  	if (!data->cfg)
> -		data->cfg =3D &max5481_cfg[id->driver_data];
> +		return -EINVAL;
> =20
> -	indio_dev->name =3D id->name;
> +	indio_dev->name =3D id ? id->name : dev_name(&spi->dev);
Which will lead on to a solution where this can come from the chip_info
as Andy suggested.

J
>  	indio_dev->modes =3D INDIO_DIRECT_MODE;
> =20
>  	/* variant specific configuration */
>=20

