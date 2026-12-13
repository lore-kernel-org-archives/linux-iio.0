Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797186643;
	b=n76xANYLN39BUJHFNrbE0TnXPwc1V5/usm6nfw3Ml/nD7QiQRNtSejNy/Mslz7f7/WEf
	 hLwd2m3N8nIJRchaS+/InkfDvKUaP4IFndqb1xTmQQn1m+Tea1U5flaoC9eU7CHi9QJKk
	 a3Rts5sTYZTPECB2zBtG3LpZ+Phcq86o0VzABNFDawDmkoNaOzrMdJ0K6IyGeJZuZCAMk
	 DXOTkK35GC7E1D1F1pLdUIZMbCzV6Wkq0t+T/kbXWCL92DFF8+A+yN9BPEKKXUBoTVrKQ
	 tZtOCa+ImxFVXj+NcxngnJezzVoWg6pA74uZJa92x0COV9zUXuFNGJQZgS2+e4qbZXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797186643;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kfLilnHc6tZziJKmSlvXmt2RSq0V8S1N2yIa1mup3dw=;
	b=zbVk+mhyLt38LViy2LjV3k6khqm8k3rS49+99uYymeAdnMCN/ZgoaQ292HKwH2IdhprL
	 CxVvD1GnP9RM3ynU9v9OtfDTuzKVkCROvUOtqC1cb6nInDNKIPejCdjMsdMC0PoOB846B
	 3pmTjGyAop/i6H5fFg5bePGItdW9W+BhGHw5WdqxeDdpWG6h8NUiqIr51Ip8Cel7jSfK7
	 YO0/SCVkyldRTlY6b8VqyfWQ0+y/giBkFHejqIkjTVMHV0bP0FimvG0Hdeyk6CXg38F4/
	 qLFlxZVaydmdxFHq1FPonkM+Um8Ve33JF6l3/zwpKDMKIPJvYNasETY28NJHzOAVnXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8NVOhI3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34213606A31D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 18:30:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8NVOhI3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4B3B1F00936;
	Sun, 13 Dec 2026 18:30:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797186642;
	bh=kfLilnHc6tZziJKmSlvXmt2RSq0V8S1N2yIa1mup3dw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Q8NVOhI38z8v5+FAi/gWE/ctLY7/KnWcaUYgclGYCIRqa13u33ikWFoixr7GJYAZW
	 L6OvPAjKSrpKrE99A7eB/jQ0ha9IlEWezH+sCLY/+mQVwwJZYoZg/EI4MrQB2iNrZ4
	 FoMfaXvxR88Ruua00S+KDUWql/MkDn7BfWhyUi5OoHmXkbzHw+zy99pAsPVMhGd3nR
	 9hYWXf/Q71FKFpkdFktLynGzH40kPA9Y0ktlpcNI51CbL7+i9H52ijmyKR8y4G42/Z
	 2JLKeZs0itjkxi2MMxKapw+c5LKqtGtOawqBEZUXxLYkiy2KKgoSkGAWp1GCahNrgF
	 p5hNWGcgEA06g==
Date: Sun, 13 Dec 2026 18:30:38 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Oscar Alejandro =?UTF-8?B?U8OhbmNoZXo=?= Lucero <aleszlucero@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org
Subject: Re: [PATCH v3 6/6] iio: potentiometer: max5481: Use
 spi_get_device_match_data()
Message-ID: <20261213183038.7ebc0093@jic23-hlaptop>
In-Reply-To: <20261210-b4-max5481-cleanups-v1-6-3a00f695be41@gmail.com>
References: <20261210-b4-max5481-cleanups-v1-0-3a00f695be41@gmail.com>
	<20261210-b4-max5481-cleanups-v1-6-3a00f695be41@gmail.com>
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

On Thu, 10 Dec 2026 21:28:23 +0000
Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com> wrote:

> Replace device_get_match_data() and the spi_device_id fallback lookup
> with spi_get_device_match_data(), returning -ENODATA if no match data is
> found. This prevents a NULL pointer dereference when the device is
> instantiated purely via firmware nodes without a matching spi_device_id.
>=20
> Drop th unused <linux/property.h> include.

the or drop th as
Drop unused <linux/property.h> include.
is fine.

>=20
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>
> ---
>  drivers/iio/potentiometer/max5481.c | 6 ++----
>  1 file changed, 2 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/iio/potentiometer/max5481.c b/drivers/iio/potentiome=
ter/max5481.c
> index b9f62f71a..c8cdd8783 100644
> --- a/drivers/iio/potentiometer/max5481.c
> +++ b/drivers/iio/potentiometer/max5481.c
> @@ -15,7 +15,6 @@
>  #include <linux/mod_devicetable.h>
>  #include <linux/module.h>
>  #include <linux/mutex.h>
> -#include <linux/property.h>
>  #include <linux/spi/spi.h>
>  #include <linux/types.h>
> =20
> @@ -151,7 +150,6 @@ static int max5481_probe(struct spi_device *spi)
>  {
>  	struct iio_dev *indio_dev;
>  	struct max5481_data *data;
> -	const struct spi_device_id *id =3D spi_get_device_id(spi);
>  	int ret;
> =20
>  	indio_dev =3D devm_iio_device_alloc(&spi->dev, sizeof(*data));
> @@ -166,9 +164,9 @@ static int max5481_probe(struct spi_device *spi)
>  	if (ret)
>  		return ret;
> =20
> -	data->cfg =3D device_get_match_data(&spi->dev);
> +	data->cfg =3D spi_get_device_match_data(spi);
>  	if (!data->cfg)
> -		data->cfg =3D (const struct max5481_cfg *)id->driver_data;
> +		return -ENODATA;
> =20
>  	indio_dev->name =3D data->cfg->name;
>  	indio_dev->modes =3D INDIO_DIRECT_MODE;
>=20

