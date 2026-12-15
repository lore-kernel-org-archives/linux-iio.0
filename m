Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364534;
	b=k+dFiMWoujrN6q6FiNzof6yk55N/OjfFavf/wrezIDwtXavM2aqbIwyxZ7SE8alrEQdn
	 PXPn85LeNy/MDlZll27BjqHjyNoyfonDQT4my2LAxlS+lAtJk1uOjxZipsfhKRLashGOT
	 TxIg5wlh5bpLhXhDEzV2Ymww/0L3n/r3l5JfKoTqefJSj+qVGxlDGFaussVoWf6oGW7nW
	 ptvcqdP/dYjG7CsmnXiawgsG+V7A0F/16/F7G+9yZbfLuuzQLRerTuwnYPgVXgupj3/EC
	 xz7r8Lzfo3YkSmprEN6+I9UTirlQ6i/t7nhTDTzpdrxkkRS64RalNaZp8dDdwZH5h5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364534;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=85Nm+n2Lxf1e/qLo8D2rj29pjUXLwx2jRCBVuQ0ZhrM=;
	b=ugzSSF7qQTIuK1c73ww5wo5VSuMKcsv637AwG4VYYqzLDIb8vAGLFr7vJAspch6myVtv
	 vvQXM/ddtULGOLCZ4Jc+jC72hL0QZXiWes7WGb8thYRftU6NO64EekAycPXvmhZhUGBFh
	 nCzmcmMkLYGAV2IwWNN/5mBRq0cmM7B/6rsV7q8wNmVPtKabmGMZjY5skPF6gIn4fPtKe
	 LGQlcedac/3uD40YbxLNMz5tcWTGNJDEad60lHHLUWc5yr5O9hilUjzKPIp0picovgkCO
	 C++E+DBi5VEWlNnXFS8vuO/b0kT+Y2oRrzoh8Mam1K1RzBNGmKt2TK0Xgsr1Snrnr8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmev6pw+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79033606A31D
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 19:55:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmev6pw+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E3031F00936;
	Tue, 15 Dec 2026 19:55:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797364534;
	bh=85Nm+n2Lxf1e/qLo8D2rj29pjUXLwx2jRCBVuQ0ZhrM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=nmev6pw+LxjBCpuaNVbZwOC00PmnAtqYdjWuoK3plrNFCfn1KbVbakn9YYfbCAvQa
	 iCAxW8FaLk8Yapk1xrjm2ytAtgjuuBdglc9MQuEEcdPoyILt5clrQ7emERCtY1Mo20
	 zN1o5khLaR1dNoWhnEchRCRX00X2lGGFpQmf9Qht2i4UR4iUjvMv1Y/Qz08GZkokc6
	 MbD5frsmCunM4c/LL6pCwHev+u1UR2ZLyVHeztvuSAq7OO7duF/RjsHRfKpCc19udG
	 0yok7uzYghhUHgpr1aIu/FrHy/xyQm9yc9f/8xSt34rWFLpSQjoBDd1n/v+FZj2omm
	 9TLD3jS4NbTZQ==
Date: Tue, 15 Dec 2026 19:55:27 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: David Lechner <dlechner@baylibre.com>
Cc: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Jakkapong Saksrisuwan
 <me@jakkapong.dev>, linux-iio@vger.kernel.org,
 Michael.Hennerich@analog.com, eblanc@baylibre.com, andy@kernel.org,
 Marcelo.Schmitt@analog.com, linux@analog.com
Subject: Re: [PATCH] iio: adc: ad4030: Add support for AD4032-24
Message-ID: <20261215195527.7fbb82cb@jic23-hlaptop>
In-Reply-To: <be69bf7b-19fa-47b2-b0b5-1445c5911512@baylibre.com>
References: <20261209025523.80747-1-me@jakkapong.dev>
	<20261214032323.7d8a37e9@jic23-hlaptop>
	<20261214125902.abd86a778e2a37ab@analog.com>
	<be69bf7b-19fa-47b2-b0b5-1445c5911512@baylibre.com>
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

On Mon, 14 Dec 2026 09:53:56 -0600
David Lechner <dlechner@baylibre.com> wrote:

> On 12/14/26 6:59 AM, Nuno S=C3=A1 wrote:
> > On Mon, 14 Dec 2026 03:23:23 +0000, Jonathan Cameron wrote: =20
> >> On Wed,  9 Dec 2026 09:55:23 +0700
> >> Jakkapong Saksrisuwan <me@jakkapong.dev> wrote:
> >> =20
> >>> The AD4032-24 is the 500 kSPS version of the 2 MSPS AD4030-24. The
> >>> binding and Documentation/iio/ad4030.rst already list it.
> >>>
> >>> Add it to the driver, with its chip grade, a 2000 ns conversion cycle
> >>> time and a maximum sampling frequency of 500 kHz.
> >>>
> >>> Datasheet: https://www.analog.com/media/en/technical-documentation/da=
ta-sheets/ad4030-24-4032-24.pdf
> >>> Signed-off-by: Jakkapong Saksrisuwan <me@jakkapong.dev>
> >>> ---
> >>>
> >>> Notes:
> >>>     The chip grade, cycle time and maximum rate were checked against
> >>>     datasheet Rev. B. Build-tested (W=3D1, C=3D1) only; I do not have=
 the
> >>>     hardware. =20
> >> I'm nervous about taking patches like this.  Sure it is common to
> >> support a superset of what people have to hand for testing but that
> >> is normally the original author who is hopefully very familiar with
> >> the datasheets for the family. =20
> >=20
> > Yeah, the patch looks clean but without testing on real HW, I'm also a
> > bit on the defensive side. Even more being this a non trivial driver.
> >=20
> > OTOH, I can see this part is supported in our out of tree driver (we're
> > still missing some stuff on this one so we can drop the original one we
> > had) and Marcelo added support for this one [1]. So:
> >=20
> > +Cc Marcelo. He is on vacations AFAIK so it might take a while for him
> > to give feedback on this one
> >=20
> > [1]: https://github.com/analogdevicesinc/linux/pull/2478
> >=20
> > - Nuno S=C3=A1
> >  =20
> >>
> >> As such I'm going to leave this one until Esteban or one of the Analog
> >> Devices folk has time to take a look.
> >>
> >> Jonathan
> >> =20
> >>>    =20
> >>>     AI assistance: Claude analysed the problem, checked the datasheet
> >>>     with my confirmation, wrote the commit message, and a local Qwen
> >>>     model applied the edit.
> >>>
> >>>  drivers/iio/adc/ad4030.c | 21 +++++++++++++++++++++
> >>>  1 file changed, 21 insertions(+)
> >>>
> >>> diff --git a/drivers/iio/adc/ad4030.c b/drivers/iio/adc/ad4030.c
> >>> index d619501290831..beebddacfb336 100644
> >>> --- a/drivers/iio/adc/ad4030.c
> >>> +++ b/drivers/iio/adc/ad4030.c
> >>> @@ -44,6 +44,7 @@
> >>>  #define AD4030_REG_PRODUCT_ID_H				0x05
> >>>  #define AD4030_REG_CHIP_GRADE				0x06
> >>>  #define     AD4030_REG_CHIP_GRADE_AD4030_24_GRADE	0x10
> >>> +#define     AD4030_REG_CHIP_GRADE_AD4032_24_GRADE	0x12
> >>>  #define     AD4030_REG_CHIP_GRADE_AD4630_16_GRADE	0x03
> >>>  #define     AD4030_REG_CHIP_GRADE_AD4630_24_GRADE	0x00
> >>>  #define     AD4030_REG_CHIP_GRADE_AD4632_16_GRADE	0x05
> >>> @@ -1646,6 +1647,24 @@ static const struct ad4030_chip_info ad4030_24=
_chip_info =3D {
> >>>  	.max_sample_rate_hz =3D 2 * HZ_PER_MHZ,
> >>>  };
> >>> =20
> >>> +static const struct ad4030_chip_info ad4032_24_chip_info =3D {
> >>> +	.name =3D "ad4032-24",
> >>> +	.available_masks =3D ad4030_channel_masks,
> >>> +	.channels =3D {
> >>> +		AD4030_CHAN_DIFF(0, ad4030_24_scan_types),
> >>> +		AD4030_CHAN_CMO(1, 0),
> >>> +		IIO_CHAN_SOFT_TIMESTAMP(2),
> >>> +	},
> >>> +	.offload_channels =3D {
> >>> +		AD4030_OFFLOAD_CHAN_DIFF(0, ad4030_24_offload_scan_types),
> >>> +	},
> >>> +	.grade =3D AD4030_REG_CHIP_GRADE_AD4032_24_GRADE,
> >>> +	.precision_bits =3D 24,
> >>> +	.num_voltage_inputs =3D 1,
> >>> +	.tcyc_ns =3D AD4632_TCYC_ADJUSTED_NS,
> >>> +	.max_sample_rate_hz =3D 500 * HZ_PER_KHZ,
> >>> +};
> >>> +
> >>>  static const struct ad4030_chip_info ad4630_16_chip_info =3D {
> >>>  	.name =3D "ad4630-16",
> >>>  	.available_masks =3D ad4630_channel_masks,
> >>> @@ -1770,6 +1789,7 @@ static const struct ad4030_chip_info adaq4224_c=
hip_info =3D {
> >>> =20
> >>>  static const struct spi_device_id ad4030_id_table[] =3D {
> >>>  	{ .name =3D "ad4030-24", .driver_data =3D (kernel_ulong_t)&ad4030_2=
4_chip_info },
> >>> +	{ .name =3D "ad4032-24", .driver_data =3D (kernel_ulong_t)&ad4032_2=
4_chip_info },
> >>>  	{ .name =3D "ad4630-16", .driver_data =3D (kernel_ulong_t)&ad4630_1=
6_chip_info },
> >>>  	{ .name =3D "ad4630-24", .driver_data =3D (kernel_ulong_t)&ad4630_2=
4_chip_info },
> >>>  	{ .name =3D "ad4632-16", .driver_data =3D (kernel_ulong_t)&ad4632_1=
6_chip_info },
> >>> @@ -1782,6 +1802,7 @@ MODULE_DEVICE_TABLE(spi, ad4030_id_table);
> >>> =20
> >>>  static const struct of_device_id ad4030_of_match[] =3D {
> >>>  	{ .compatible =3D "adi,ad4030-24", .data =3D &ad4030_24_chip_info },
> >>> +	{ .compatible =3D "adi,ad4032-24", .data =3D &ad4032_24_chip_info },
> >>>  	{ .compatible =3D "adi,ad4630-16", .data =3D &ad4630_16_chip_info },
> >>>  	{ .compatible =3D "adi,ad4630-24", .data =3D &ad4630_24_chip_info },
> >>>  	{ .compatible =3D "adi,ad4632-16", .data =3D &ad4632_16_chip_info },
> >>>
> >>> base-commit: b9e48c71faf371d5866a7ac3eeb7bcc2779ad95b =20
> >  =20
>=20
> We didn't have hardware to test the other speed grades on some of the oth=
er
> ones we added already either. So not sure why we added this one to DT but
> left it out of the driver. So I don't see any issues with adding it. Only
> difference is max speed. (Apparently there are 20-bit versions of these
> chips too, but I would not add those without testing.)
>=20
> Reviewed-by: David Lechner <dlecher@baylibre.com>
>=20
Applied. Plenty of time for any other feedback to come in given this
is queued for 7.6 merge window in about 3 months time.

Thanks,

Jonathan

