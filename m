Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039876;
	b=P31p/RQn0VvMlqpOBzXUOIP8ISBSCIbmQOX3o61cLGNHM8BYThaexGRekRkSndtsX8Dd
	 tV0wBAuABFw3ji0GkrXsBS6QM2BGHrZ/cuSRKdjKj+QdNQhEhzJca7RZYbl7fItdtEJdv
	 h5z2kZXOExmaiWCz34735TA+5K2mA+lOZvhEN8ryiH6Tg8A3oSf9YUYiKYiM1hloCRuAV
	 zlXj751apEd5RXZnBVC/tpUd2dvlxFjra4U9B49JKqH5pTrcYqrBJGzb+kOIGvyw0wWnE
	 vXugVWFlnzjqZQtxY1J7MZtxoVYO7BUXS8ivNq4Y/o2To8rWdV+fCpszlLNG7D8J4RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039876;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=v2PIS5YsgnGhZejBbTF3fWlqoP9lv3BmYfeEMq8rpIw=;
	b=G1d9ZBJihTk/cdfTMGTDQ0lB1Aw5j0GUuW5XKsj3KwfM/eKNuvnUr1c2i0cMVwXCx1QT
	 rTyBtp1G/NDuCrx+9s6zBwKBMrxIDv/J3f2+Pm/9OZ8g+mdSuQeh4/EhXGJhYV7OJwFXh
	 KyP3OHbZEEyuTqbTS6/NV706p7uMnIb105sWZuvgZZNYmRDGkWanhb2G1uk7pOkN/d+Am
	 yB71Nt5D8Ul7Xcg2TxjPzEisSHHlLzIwtD37jIkRRG4Pcxk++Sdx0aVPn6IOx5HCujF/3
	 TljE3xfhqjoFQ3T2JFWwV441IoWKqpltvqNn3Rh/13EyOcyME28aOauqaMFwNlsmnww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omOkncwC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA34C606A32F;
	Sat, 12 Dec 2026 01:44:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omOkncwC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 568C51F01568;
	Sat, 12 Dec 2026 01:44:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039876;
	bh=v2PIS5YsgnGhZejBbTF3fWlqoP9lv3BmYfeEMq8rpIw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=omOkncwCgypQuOGdKcbS253OcTisGP7LgSlQymKFAY7YhdlEsakCVq0QFxihLGC9o
	 7d4Adv6uBdHiMq7UBcjdG81H/IATrcZOW8cjCBRmS3laeANpqTbqa01CEDMoT8kHD8
	 UcD+A50XRCSojge9zfWSAXYyRSGyeL/tEwkivTMI14k3bp+hhO+IisJwpt1vjvhA0k
	 h50OKeRezZfzmj5fCeUh3Jxkd/e5HAWq4Uc0uxYADnJxIAXYTTlVfNyJpmHapnbpbd
	 iGaq3KvMdWatx2r9kXbRdfWi+klG1jFVm2EFON1R1t76sP9dlQzvKTv3350QBZAu3Q
	 /5MWo1AWANiSw==
Date: Sat, 12 Dec 2026 01:44:32 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>
Cc: Lee Jones <lee@kernel.org>, Marcus Folkesson
 <marcus.folkesson@gmail.com>, Kent Gustavsson <kent@minoris.se>, David
 Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, "Uwe
 =?UTF-8?B?S2xlaW5lLUvDtm5pZw==?= (The Capable Hub)"
 <u.kleine-koenig@baylibre.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 08/12] iio: adc: mcp3911: Use spi_write_then_read() for
 DMA-safe SPI writes
Message-ID: <20261212014432.500b243a@jic23-hlaptop>
In-Reply-To: <20261211165748.f480625ac0629581@analog.com>
References: <20261211153035.4095032-1-lee@kernel.org>
	<20261211153035.4095032-9-lee@kernel.org>
	<20261211165748.f480625ac0629581@analog.com>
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

On Fri, 11 Dec 2026 16:57:48 +0000
Nuno S=C3=A1 <nuno.sa@analog.com> wrote:

> On Fri, 11 Dec 2026 15:29:22 +0000, Lee Jones wrote:
> > mcp3911_write() passes the stack parameter &val directly to spi_write(),
> > violating SPI DMA buffer requirements.
> >
> > Use spi_write_then_read() with a zero-length read instead, matching
> > mcp3911_read().
> >
> > Fixes: 3a89b289df5d ("iio: adc: add support for mcp3911")
> > Closes: https://sashiko.dev/#/bug/linux-16f4c2df-3e6d-4a9e-8366-019c565=
9fb1c
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> > --- =20
>=20
> Reviewed-by: Nuno S=C3=A1 <nuno.sa@analog.com>
Applied. same stuff I said on all the others about when this will go upstre=
am...

>=20
> >  drivers/iio/adc/mcp3911.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/drivers/iio/adc/mcp3911.c b/drivers/iio/adc/mcp3911.c
> > index 90167930f913..8c8cc47d0a69 100644
> > --- a/drivers/iio/adc/mcp3911.c
> > +++ b/drivers/iio/adc/mcp3911.c
> > @@ -157,7 +157,7 @@ static int mcp3911_write(struct mcp3911 *adc, u8 re=
g, u32 val, u8 len)
> >  	cpu_to_be32s(&val);
> >  	val |=3D MCP3911_REG_WRITE(reg, adc->dev_addr);
> > =20
> > -	return spi_write(adc->spi, &val, len + 1);
> > +	return spi_write_then_read(adc->spi, &val, len + 1, NULL, 0);
> >  }
> > =20
> >  static int mcp3911_update(struct mcp3911 *adc, u8 reg, u32 mask, u32 v=
al, u8 len)
> > --=20
> > 2.56.1.987.g2ec0ab4260-goog =20
>=20

