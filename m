Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798903104;
	b=w6Xv0lfIK0FV8GTednhQ/pIoCE1UFgIWeRNRWND8ZcNm7IKyijhPJavHYD8jkDz81j34
	 DNM44n3ivcAdLPShZHuVhHXfp+vx7d43fQZpbtYUhRMs8tFoEo/3jMIHPAp/ZYtWiYpTT
	 rtDR5EbBjZiIljRWuKyRTauPNxYT0VZiHx0Ug1Ow3ClZGDGEcgOui5hv31zFhrb3qfVxM
	 WqlBzgeksDYMDXgmHnna1X/Xxj9VStPGrNCW2hEstV4Ca3UjelVjy9uq+oQ5rR31xrexQ
	 Pgr98Dj6InSx+YLij8IZlBL8vs0qwj9HIKh1/rNeHuDEF5E94ji1IdoktshwqN7UMhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798903104;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=s8iQvuRMzfhZnYM7e5mqJY21BE00RmxjIHs6gcpza1A=;
	b=20+fy7xAsD3ChcqF6VDyRGG77iRCFTUqu9CWZw8GRi4nbkWfBUEM3A7BKnYDWCkFc/9W
	 iPChwTKgjqvyYb1cS8OtLk4Y5uQvcIxeqlRIe+r9sNqbU5uZU/eLcE+McQ3X8f6b4jgEN
	 PmyHxHuRHiGVQSYs3wR9yf9fcpoV1z+pW0gxybecbsshJD7LrJWJoNLFMhisWqa3A/eWh
	 KEsHY7VkWMBJoXznV5NliU3V/jDaEOk3NC7Y6QNIj1oR2/6eRH11SW70Gq0DgrZLmcPEb
	 VzJv2+Wmc89YDBrXpkiS4Qs7phKHHIupffmxwFfJk8K9SreFd+Nf0iwYlW5X9ZtL+dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lV+VzWpo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE89606A683
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 15:18:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lV+VzWpo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1B161F000C4;
	Sat,  2 Jan 2027 15:18:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798903104;
	bh=s8iQvuRMzfhZnYM7e5mqJY21BE00RmxjIHs6gcpza1A=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=lV+VzWpoipqknpXsF/QUiyBTZ58XVFHR7WErXhCaC7phiCmSdMIiCmYO+MlpXcfJO
	 WAAC1Ez2Yt/4Dek/r59d8nGgaPKeva5qMUhfVFrvZmIndTVl/yTcOZhj84oh5OeI0L
	 k3lwlz9JBePoODf9fJ6hgPxCkFUSGPZulq6/Wn+7U4CcBPNghXqM+IL7wkoP3WUnzg
	 QsgKHt5B7vZgl9Hj9FV3IkBKZbfedMqF3JvOgzV8DGVLkWQ5mVxZKIzt2IE9xymji6
	 5BSJAlxpSpZZjec/zPUSW6W+023J14RdCP0dWdfaZPV9gZQLmGDvm6GaUaWbPEX9oD
	 Xf1jQNGD/OSKg==
Date: Sat, 2 Jan 2027 15:18:15 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
Cc: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Ramona Gradinariu
 <ramona.gradinariu@analog.com>, linux@analog.com, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: imu: adis16480: Fix build failing without
 CONFIG_IIO_ADIS_LIB_BUFFER
Message-ID: <20270102151815.750ec244@jic23-hlaptop>
In-Reply-To: <20270102-kconfig-v1-1-83ef92fddb1d@gmail.com>
References: <20270102-kconfig-v1-1-83ef92fddb1d@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Sat, 02 Jan 2027 14:53:16 +0530
Vaibhav Chahar <vaibhav.chahar26@gmail.com> wrote:

> When CONFIG_IIO_BUFFER is disabled and so CONFIG_IIO_ADIS_LIB_BUFFER too,
> include/linux/iio/imu/adis.h defines adis_update_scan_mode as NULL,
> adis16480_update_scan_mode() calls it so, compilation fails with...
>=20
>   drivers/iio/imu/adis16480.c: In function =E2=80=98adis16480_update_scan=
_mode=E2=80=99:
>   include/linux/stddef.h:8:14: error: called object is not a function or =
function pointer
>       8 | #define NULL ((void *)0)
>         |              ^
>   include/linux/iio/imu/adis.h:617:31: note: in expansion of macro =E2=80=
=98NULL=E2=80=99
>     617 | #define adis_update_scan_mode NULL
>         |                               ^~~~
>   drivers/iio/imu/adis16480.c:1522:16: note: in expansion of macro =E2=80=
=98adis_update_scan_mode=E2=80=99
>    1522 |         return adis_update_scan_mode(indio_dev, scan_mask);
>         |                ^~~~~~~~~~~~~~~~~~~~~
>=20
> Wrap adis16480_update_scan_mode(..) and .update_scan_mode with
> CONFIG_IIO_ADIS_LIB_BUFFER condition preventing calling NULL macro
> when buffer support is disabled.
>=20
> Fixes: 85b2aeaa2f4c ("iio: adis16480: add support for adis16545/7 familie=
s")
> Signed-off-by: Vaibhav Chahar <vaibhav.chahar26@gmail.com>

Does this affect other ADIS IMUs?   Seems possibly given only a few select
these unconditionally.

I'd prefer adding the dependencies.  We used to very carefully try to
allow people to not build buffered support. Long ago we gave up caring and
if it simplifies things to always have it that is the way to go.
Definitely don't want to see IFDEF mess in c files.


> ---
> The error was found using allnoconfig with seed file:
>=20
> CONFIG_I2C=3Dy
> CONFIG_SPI=3Dy
> CONFIG_SPI_MASTER=3Dy
> CONFIG_ACPI=3Dy
> CONFIG_GPIOLIB=3Dy
> CONFIG_IIO=3Dy
> CONFIG_ADIS16480=3Dy
>=20
> I added it here because i was not sure if we add it in commit message or
> not, if not here, please let me know.
> ---
>  drivers/iio/imu/adis16480.c | 4 ++++
>  1 file changed, 4 insertions(+)
>=20
> diff --git a/drivers/iio/imu/adis16480.c b/drivers/iio/imu/adis16480.c
> index d51786874e..4512478320 100644
> --- a/drivers/iio/imu/adis16480.c
> +++ b/drivers/iio/imu/adis16480.c
> @@ -1497,6 +1497,7 @@ static const unsigned long adis16545_channel_masks[=
] =3D {
>  	0,
>  };
> =20
> +#ifdef CONFIG_IIO_ADIS_LIB_BUFFER
>  static int adis16480_update_scan_mode(struct iio_dev *indio_dev,
>  				      const unsigned long *scan_mask)
>  {
> @@ -1521,11 +1522,14 @@ static int adis16480_update_scan_mode(struct iio_=
dev *indio_dev,
> =20
>  	return adis_update_scan_mode(indio_dev, scan_mask);
>  }
> +#endif
> =20
>  static const struct iio_info adis16480_info =3D {
>  	.read_raw =3D &adis16480_read_raw,
>  	.write_raw =3D &adis16480_write_raw,
> +#ifdef CONFIG_IIO_ADIS_LIB_BUFFER
>  	.update_scan_mode =3D &adis16480_update_scan_mode,
> +#endif
>  	.debugfs_reg_access =3D adis_debugfs_reg_access,
>  };
> =20
>=20
> ---
> base-commit: a999f037d999464714494a93d3c784a0b8014c43
> change-id: 20270102-kconfig-3cf08dedc6e6
>=20
> Best regards,
> -- =20
> Vaibhav Chahar <vaibhav.chahar26@gmail.com>
>=20

