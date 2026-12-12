Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039589;
	b=4AP404/b63yv3RbnZvqxaDgcYEhlbTRUVpXgTtRMVBm28I0klxWQ6DDwnEj+4+/1E1C3
	 Ks7c/iLLL/PLtJUUebwNS2NLi72h3ZjLawgSddR2ZAi16oaha9QeFd4jMhQYB0mEnSM54
	 oy5rKTVNdmdpaNhZhQgpDSoqkVJfq6j9nLRglmqdUvVC6WB/E7w36I+hVP0xISkPsDRti
	 Vu7qBjtp6KDpTRKiLfckH6kDB+Rf0h5ujfBEzEJI/usuqJY96WHBJPCr79xB8ytp3q14B
	 iHa8iSy/U1LOIZFxDPNGLuYDwCfrQPvKmOCO4/RvRuoGXCeOn5BSeQ9qBgmHStKZNBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039589;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OXz+9Tx2XnMntxGNCMVcWOBIsPRs9c71WDRTruRmG/8=;
	b=x/TcO9Y/qswlYd6nVNWA1kGSoWSr3XrBZU5kcC3bxQKTxcRTeTEzdNyHlfd+ngWvwTO4
	 x7xNaeVN1byiTuZxSXcaIIFMlMrXtgoz2kVoN5BZOx4pHWI7kSswjZlqUsZTdY1tmZVmd
	 HhZmq7izHU2geoudCMbMgjGIZWAeR9Iew4HY33N+XJI1nEJRhKksXU3ThnPxCsb30VcON
	 wasVBPaz50Nrl9JMVREgxknfFAoC3i42OJhInbiMuMTNV+uco7dXH4QgvEGadhU/zoZIL
	 /CHAjrkYpRNTU6DAR7ZeDWOXb7JBKFan5vh9yF9ovd0t/4uacp/qMc87EgDK/41x0IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LpoB+Uxd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD527606A325;
	Sat, 12 Dec 2026 01:39:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LpoB+Uxd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD68C1F00936;
	Sat, 12 Dec 2026 01:39:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039589;
	bh=OXz+9Tx2XnMntxGNCMVcWOBIsPRs9c71WDRTruRmG/8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=LpoB+UxdYUGfxPtUDswU9B+1yKDsZk3mQ9rODZDfZoZ2UdbU37YINEFhmuOgoZaQf
	 qGBAIJjH+KhpSYKm+gt2EgQlIyTXeMREVlhNZGb3y1WROS7JjrZSYn4eDw0CbjR3Q7
	 175Nh/2HARv81hmWxy/6jjx5M4ta9JKAict+i3m1e9z4cqDHm1STkfVuvK8FJ7Q7Vq
	 F2JnSVnlvChO5DyCVCxUuqFGr+bZiNZT1ARNncWF0DmIKJw4xto3khR5l8WTkcFVd0
	 srF0iklVvemfkxuaN1PD64n5jVcTm/nbLntb1moqxs1+u5xje92HWNUQr6cZczv1kA
	 e+xoubOH3ON5A==
Date: Sat, 12 Dec 2026 01:39:40 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>
Cc: Lee Jones <lee@kernel.org>, Marcelo Schmitt
 <marcelo.schmitt@analog.com>, Antoniu Miclaus <antoniu.miclaus@analog.com>,
 Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner
 <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, Cosmin Tanislav
 <cosmin.tanislav@analog.com>, Linus Walleij <linusw@kernel.org>,
 linux-iio@vger.kernel.org, linux@analog.com, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH 04/12] iio: addac: ad74413r: Reject sub-ohm shunt
 resistor values that truncate to zero
Message-ID: <20261212013940.3d215269@jic23-hlaptop>
In-Reply-To: <20261211165647.06f3a988b183f15d@analog.com>
References: <20261211153035.4095032-1-lee@kernel.org>
	<20261211153035.4095032-5-lee@kernel.org>
	<20261211165647.06f3a988b183f15d@analog.com>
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

On Fri, 11 Dec 2026 16:56:47 +0000
Nuno S=C3=A1 <nuno.sa@analog.com> wrote:

> On Fri, 11 Dec 2026 15:29:18 +0000, Lee Jones wrote:
> > ad74413r_probe() divides the shunt-resistor-micro-ohms property by
> > 1000000 to obtain st->sense_resistor_ohms.  Values below 1000000
> > truncate to 0, causing a divide-by-zero when reading current scale via
> > iio_format_value().
> >
> > Fail probe with -EINVAL when st->sense_resistor_ohms is zero.
> >
> > Fixes: fea251b6a5db ("iio: addac: add AD74413R driver")
> > Closes: https://sashiko.dev/#/bug/linux-f9ce07ef-3f9a-4831-bdf5-20edafb=
1539b
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> > --- =20
>=20
> Reviewed-by: Nuno S=C3=A1 <nuno.sa@analog.com>
Applied to the fixes-togreg branch of iio.git.
Will rebase on rc1 though before sending another pull request.
>=20
> >  drivers/iio/addac/ad74413r.c | 3 +++
> >  1 file changed, 3 insertions(+)
> >
> > diff --git a/drivers/iio/addac/ad74413r.c b/drivers/iio/addac/ad74413r.c
> > index c171733f6c03..90b0f1449653 100644
> > --- a/drivers/iio/addac/ad74413r.c
> > +++ b/drivers/iio/addac/ad74413r.c
> > @@ -1381,6 +1381,9 @@ static int ad74413r_probe(struct spi_device *spi)
> >  	device_property_read_u32(st->dev, "shunt-resistor-micro-ohms",
> >  				 &st->sense_resistor_ohms);
> >  	st->sense_resistor_ohms /=3D 1000000;
> > +	if (!st->sense_resistor_ohms)
> > +		return dev_err_probe(st->dev, -EINVAL,
> > +				     "Invalid shunt resistor value\n");
> > =20
> >  	st->trig =3D devm_iio_trigger_alloc(st->dev, "%s-dev%d",
> >  					  st->chip_info->name, iio_device_id(indio_dev));
> > --=20
> > 2.56.1.987.g2ec0ab4260-goog =20
>=20

