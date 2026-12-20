Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784733;
	b=fQHmogCHTEVC8pZ9sHGwrQqoxfHJdAQlsxLxFoeP2EanQGIgwgCupg0XqjOOhdyCXPCl
	 W+RUb0UOV/cAS/il2n3tBFb+EXyCmqdBcFwDk7LpmnFpC7Mxzrivo/N+JFiY3KBv1QB1g
	 rnNWHQVcLtMr+ttjrDfUmQg8KFphaOJL9Y+QBwKsd6yqHZDbHIZoXgQgPGPoIBWUaWiyn
	 zyiak35hrvk5CGcG3Ld/HKSc8/HdftSgsRiA22nEBewApzINYKN8S1sskAyRxWXCPzp6K
	 jsasvULa3X5lH03oiUfh+r3S6RADOeUFOlBeU3pSvDKPMxkenFg0pz0BCLpKMZUktIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784733;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CvIzMzE6KUoSrwXgZsvgtZ/ag3nnSBNEzYm2W479MKg=;
	b=PH+KgYtSBtzVD8i1dGqauZShI0X5Lkpd6bhHLWuBBQlWY66S0fgP/tk9uBZpuGS7+1w5
	 IcXS/XW3V2WOz86Yppho4ZBtjSgyWAA1TsBVp+Ohdx3dCYuQZmkfB5apcNY4jMnfEMv32
	 kLmCiW43TZXgjVaxCSw7uy2rVQCpmzx1TQVhsoKJsiMG8Dlh/RHkKO5BpYRWVtQvM5BQT
	 eTZSBMIA4Jspxz4VMDrR9hv/Kupz6M2ItwBZUB6VzJlN9Z0U6galWjFyqfuYClkKvC0Ay
	 ZW40Z88apPnqKS6ggBoxKcIyXifY+JAXoz7hamMC6/Si3nw6Z33CYSVsfbPwx9zU4AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JymTv0t9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E0D606A31A
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 16:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JymTv0t9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29C131F000D9;
	Sun, 20 Dec 2026 16:38:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797784733;
	bh=CvIzMzE6KUoSrwXgZsvgtZ/ag3nnSBNEzYm2W479MKg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=JymTv0t9NgDtveXc9IlBjMdsRh7CkOfQCCPNjLuVACitghtyljacjLgC17tGxOefX
	 l6dQ3hq5Lhqz3PU6z/C3nZEnKkD5crm4wO8Xoe/MxlusdJrMFB0+jdffaGcp+5YwWl
	 SnLr1G+g2HrFT1YJLFmwyLXCABvotns/KXaORvWehiV4/5xjXnPOqVJVFiseoknUGg
	 DRdF5DJGtVv/E+IaUaQ+CR/SziuL1ng9Al1xXvOFhcWh/XAHnUH2zisVGjIXno5koa
	 LYees+kl/W95gFJ1QMDQklCB0Al40WgH/YLi2dN+YHK/yWXTNYPm+ZLv4CZKB0ughH
	 3qKuiVpm2QVTg==
Date: Sun, 20 Dec 2026 16:38:46 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Oscar Alejandro =?UTF-8?B?U8OhbmNoZXo=?= Lucero <aleszlucero@gmail.com>,
 David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, Siratul Islam <siratul.islam@linux.dev>
Subject: Re: [PATCH v4 1/6] iio: potentiometer: max5481: Protect DMA buffer
 with a mutex
Message-ID: <20261220163846.4cc145de@jic23-hlaptop>
In-Reply-To: <ayXDTsAZEwXW7meo@ashevche-desk.local>
References: <20261218-b4-max5481-cleanups-v4-0-ec082fa009c0@gmail.com>
	<20261218-b4-max5481-cleanups-v4-1-ec082fa009c0@gmail.com>
	<ayXDTsAZEwXW7meo@ashevche-desk.local>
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

On Sat, 19 Dec 2026 01:35:42 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Fri, Dec 18, 2026 at 08:57:51AM +0000, Oscar Alejandro S=C3=A1nchez Lu=
cero wrote:
> > Serialize SPI frame updates in max5481_write_cmd() with a mutex so
> > concurrent sysfs writes do not corrupt the shared DMA buffer. =20
>=20
> ...
>=20
> >  struct max5481_data {
> >  	struct spi_device *spi;
> > +    /* Protects SPI transfer buffer msg */
> > +	struct mutex lock; =20
>=20
> Your change is mangled.
>=20
> >  	const struct max5481_cfg *cfg;
> >  	u8 msg[3] __aligned(IIO_DMA_MINALIGN);
> >  }; =20
>=20
> ...
>=20
> >  static int max5481_write_cmd(struct max5481_data *data, u8 cmd, u16 va=
l)
> >  {
> >  	struct spi_device *spi =3D data->spi;
> > +	guard(mutex)(&data->lock); =20
>=20
> Add blank line before guard()() as well, it's not a definition, it's an
> "operator".
Tweaked both

>=20
> >  	data->msg[0] =3D cmd; =20
>=20

