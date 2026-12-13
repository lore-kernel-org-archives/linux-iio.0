Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797186169;
	b=nSl2V4HOw8fwSWRd2VIr8rHAg2VsGFb4KSE/25ch+DsQomrV7OqPIiAow3j0ERjumLjV
	 o3Xbz0VdX2YJKkhEB6e2gJ2GXSso2dc4ZHz9K0eZSSFJieerDfcoJg2dmIVb/ztgEET4x
	 SWmTY9wv018hp2yBUQ4L3D6pOXDMAIrRxLpMy7lV4sJwDdLSf87hXjy2gts4vxUV1DoR4
	 3g9Y3PdjBd1SzHkkS1N54YiT0RkySMjYNbifAEv6ET3d1LQ5Sa2e/34qkewluK59KqYrH
	 K3+ULzQHP/r3pSOEdtrvWka7ogWPTT4IvxWy6okT5nWYazLEaoN1SNAWL8PA95gzJTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797186169;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TKsmEu0JgRr1RfKkvim4geNwyPakSC2TTj6pfJ9p1iU=;
	b=2QD8G01Nx/Zee4lONN4ZumGTzI+7ZNZSBvZOsZRWc/A/WIb2Hy+FoooblVa2EAZUJM4n
	 RMtCWC3DypI9ICC8Rp+bB85KbtrTeI9z063RS1Zx+m1d1lVS3RsJdOrZQzNHedCycXxYb
	 AGYxWsX22qXB0JX++BkaiAMnIj2i36ufOiJ2YBb+ZJdz4h18EUJh/TPOfy8jE5IIDGOuE
	 hyFBrrjNQhdwKLJjdbrwHxOzCx8DsZlLPglvg4/Yh0nuFspmb1lPCWgIgZ/dXx+C22Q4m
	 Trq97+nEs97RZG8lOh2BrMdBso/XmGOz2wchXI+o8rMi3m9CYmOPRWW0XAmCOzyvIiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EE12RIiD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A5D606A31D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 18:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EE12RIiD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5E241F00936;
	Sun, 13 Dec 2026 18:22:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797186168;
	bh=TKsmEu0JgRr1RfKkvim4geNwyPakSC2TTj6pfJ9p1iU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=EE12RIiDa20ef3v0+bNviCyP0ugD8yTvgCtNCtGXUfdhtEYqK3vL4refCjQLc1KSE
	 bhdINUcY1lRxyToENrpTexxKU0tjNTlLpQ1cxqcdjmZ9+nxcB5Y5g2hfrwWyrmBCq+
	 i8qyu4GLtlPdC3i1Po5RJW5ilQIjTfnzeFgSqpY5ddNjFX60tqMFtPKUfPnkngh1DB
	 BEc5wyVZhIUYcq0UOUOTgrRlX8XKXztNIoO5bj8yG7J2Q2soyrKE7ML6B2lEicgOE+
	 pDH43D1c2iFLHbfNv2X7qfkT2R7qfYr37N9i6mr8bW2yyZ7oUJyiEjUtVb/v4vMS/1
	 zLhZpcvnqRLGw==
Date: Sun, 13 Dec 2026 18:22:45 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Oscar Alejandro =?UTF-8?B?U8OhbmNoZXo=?= Lucero <aleszlucero@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, Siratul Islam <siratul.islam@linux.dev>
Subject: Re: [PATCH v3 1/6] iio: potentiometer: max5481: Protect DMA buffer
 with a mutex
Message-ID: <20261213182245.61d7f3fa@jic23-hlaptop>
In-Reply-To: <20261210-b4-max5481-cleanups-v1-1-3a00f695be41@gmail.com>
References: <20261210-b4-max5481-cleanups-v1-0-3a00f695be41@gmail.com>
	<20261210-b4-max5481-cleanups-v1-1-3a00f695be41@gmail.com>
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

On Thu, 10 Dec 2026 21:28:18 +0000
Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com> wrote:

> Serialize SPI frame updates in max5481_write_cmd() with a mutex so
> concurrent sysfs writes do not corrupt the shared DMA buffer.
>=20
> Fixes: df1fd2de118e ("iio: max5481: Add support for Maxim digital potenti=
ometers")
> Reviewed-by: Siratul Islam <siratul.islam@linux.dev>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>

It's a very small buffer and not much used.  Maybe simpler
to just flip the calls to spi_write_then_read() with 0 sized
read or the helper Dan Carpenter suggested in another thread.

I'm not that fussed which way we go on this but thought I'd mention
that option.

> ---
>  drivers/iio/potentiometer/max5481.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
>=20
> diff --git a/drivers/iio/potentiometer/max5481.c b/drivers/iio/potentiome=
ter/max5481.c
> index ec1b7bdc7..6216347ba 100644
> --- a/drivers/iio/potentiometer/max5481.c
> +++ b/drivers/iio/potentiometer/max5481.c
> @@ -9,7 +9,9 @@
> =20
>  #include <linux/iio/iio.h>
>  #include <linux/iio/sysfs.h>
> +#include <linux/cleanup.h>
>  #include <linux/module.h>
> +#include <linux/mutex.h>
>  #include <linux/property.h>
>  #include <linux/spi/spi.h>
> =20
> @@ -42,6 +44,8 @@ static const struct max5481_cfg max5481_cfg[] =3D {
> =20
>  struct max5481_data {
>  	struct spi_device *spi;
> +    /* Protects SPI transfer buffer msg */
> +	struct mutex lock;
>  	const struct max5481_cfg *cfg;
>  	u8 msg[3] __aligned(IIO_DMA_MINALIGN);
>  };
> @@ -62,6 +66,7 @@ static const struct iio_chan_spec max5481_channels[] =
=3D {
>  static int max5481_write_cmd(struct max5481_data *data, u8 cmd, u16 val)
>  {
>  	struct spi_device *spi =3D data->spi;
> +	guard(mutex)(&data->lock);
> =20
>  	data->msg[0] =3D cmd;
> =20
> @@ -144,6 +149,10 @@ static int max5481_probe(struct spi_device *spi)
> =20
>  	data->spi =3D spi;
> =20
> +	ret =3D devm_mutex_init(&spi->dev, &data->lock);
> +	if (ret)
> +		return ret;
> +
>  	data->cfg =3D device_get_match_data(&spi->dev);
>  	if (!data->cfg)
>  		data->cfg =3D &max5481_cfg[id->driver_data];
>=20

