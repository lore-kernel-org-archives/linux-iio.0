Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039834;
	b=rK0qTKf39VVV0howZgClOUxZYS6QHdJbkcIDJ3Y9JubeVbstiGchMuHK7EF/pZAg2Yg6
	 EzxvtL0WzBkJJ1w5sG7I5H5RnlVNV0YA685Q9LZB+BUSs1GBtE/RbRBlpY2TCH8QN8RrV
	 F3v5Iw+ROiLoLxk6SYSJUtMNIxEx/CdSbDJV2Zunp9vv7/qbulJlnDRqcnGjsb6So2nT6
	 VoaZuUKrhuARVLn8V4UWh+tG3nZWRXyQ73CABYtw1VP1415mPzPHtAldVytknH/d/8PzZ
	 lYwFcpPLowsd8MOIJyD+A6qLAQyzcybnI6Skjjp/h2RYBDyDFaSY7UuPYh5gH/tTp4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039834;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cxw2a/sFx5CyN0fZ/TXg0q0sKL62I9fPu22Ur2UloGk=;
	b=Bi3SdGWGHqC8Z19diHVmavBHzj1UytSHxGimBidZqrxWi1P2XwRZgZM2e8R4umw46C97
	 MvQXNj/SFWXP7pYGwL4HlbSk0m/xDa+DpSbBMmgbKCi32C4Sx6r9CX+iT0KTAvknoyQTR
	 6kloHFXqZrQJ1e8nSbabzyCxtI/hiACBiDW4raSPLKvFdSZ95fJ+/d4qJ64BWQ5pSk1Bs
	 MDfDgdrRRIAKoBUrjQr3HMF5j5l+ChKClKHbfQWtUamcPkGzz6Eh6jM+UleFjwyASh4KW
	 8HZ6omioe8QofhcE/iRJDdqvdS7Yyr7lVfWmblvXuAci55BMBhFLs109t7A5IBg+gfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFK2g0mc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84DC1606A31A;
	Sat, 12 Dec 2026 01:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFK2g0mc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 182751F00936;
	Sat, 12 Dec 2026 01:43:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039834;
	bh=cxw2a/sFx5CyN0fZ/TXg0q0sKL62I9fPu22Ur2UloGk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=dFK2g0mcRlxeqfT6ssTa9C2sg08ZasjsMLIr1O1h9WaxVzTTwP+e4gEMp2oEltsWS
	 luJH4/OP63faZqBcR9RVPJQM3tBfOxEUdF73+K24tsukBkEdv44RlKDKyAY0yNY9C5
	 GJe48cTSITNlzyweTz55TBTKA89i9SB6A8OsQY3yjWmyIh3ToKIoURuCl0oUbP1qSV
	 /jottJFK6lA37HIT4Ed0Ch40broMnRw4Kw44Vx65Od2hkQPbvIOk4Aa+NBmOQTBzoE
	 DucncdQ3xK+dUT4f8gPoZUMaszR45neV2w8+oEgF1Ds34OAp662LfWh8/JEhNsC4eM
	 yhKKLEoJeFodg==
Date: Sat, 12 Dec 2026 01:43:49 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>
Cc: Lee Jones <lee@kernel.org>, Anshul Dalal <anshulusr@gmail.com>, David
 Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, Nikhil
 Gautam <nikhilgtr@gmail.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 07/12] iio: dac: mcp4821: Use spi_write_then_read() for
 DMA-safe SPI writes
Message-ID: <20261212014349.586da699@jic23-hlaptop>
In-Reply-To: <20261211165733.5eb4b974d0c8327c@analog.com>
References: <20261211153035.4095032-1-lee@kernel.org>
	<20261211153035.4095032-8-lee@kernel.org>
	<20261211165733.5eb4b974d0c8327c@analog.com>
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

On Fri, 11 Dec 2026 16:57:33 +0000
Nuno S=C3=A1 <nuno.sa@analog.com> wrote:

> On Fri, 11 Dec 2026 15:29:21 +0000, Lee Jones wrote:
> > mcp4821_write_raw() passes a stack-allocated __be16 buffer directly to
> > spi_write(), which requires a DMA-safe buffer.
> >
> > Use spi_write_then_read() with a zero-length read instead so the SPI
> > core copies the 2-byte transfer through its DMA-safe bounce buffer.
> >
> > Fixes: cdf3ecb0d8d0 ("iio: dac: driver for MCP4821")
> > Closes: https://sashiko.dev/#/bug/linux-a9e53594-83cd-4fd0-9d21-f7f058c=
bec66
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> > --- =20
>=20
> Reviewed-by: Nuno S=C3=A1 <nuno.sa@analog.com>
Applied to the fixes-togreg branch. Though that's now 7.5-rc1 onwards
material.
>=20
> >  drivers/iio/dac/mcp4821.c | 3 ++-
> >  1 file changed, 2 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/iio/dac/mcp4821.c b/drivers/iio/dac/mcp4821.c
> > index 59defb1b5e62..300f574e18c0 100644
> > --- a/drivers/iio/dac/mcp4821.c
> > +++ b/drivers/iio/dac/mcp4821.c
> > @@ -192,7 +192,8 @@ static int mcp4821_write_raw(struct iio_dev *indio_=
dev,
> >  			write_val |=3D MCP4821_GAIN_ENABLE;
> > =20
> >  		write_buffer =3D cpu_to_be16(write_val);
> > -		ret =3D spi_write(state->spi, &write_buffer, sizeof(write_buffer));
> > +		ret =3D spi_write_then_read(state->spi, &write_buffer,
> > +					  sizeof(write_buffer), NULL, 0);
> >  		if (ret) {
> >  			dev_err(&state->spi->dev, "Failed to write to device: %d", ret);
> >  			return ret;
> > --=20
> > 2.56.1.987.g2ec0ab4260-goog =20
>=20

