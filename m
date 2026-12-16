Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382839;
	b=mXKDVf2ARpZEXsjJOwrLrmA8YeWZ066c7P+dAoTsY+5I8uhF69/SbY1XIZZ+2J2MGHKg
	 Q1UUBPUafuej6RcXFed3z3QZXNGmUf0Oy650VYqCD1kKDm44bgctFLLVgusUaKbkFVBfB
	 BhdoYWSTw0DEMe13AlsSuHfFyL9/CR3ZhSVT+/UB1ah6hwmsWXC7dXteLLwmz0EKW+mHw
	 Mu1pf1duDaEOtSAyft0dK2sfshUTFvg/T8eI+BcBNkDAuvwcMpGTnaDLaDKCgD3+ADbKc
	 oyu/pwG3cYDVSN785krXc6b+RR/hAzMXO90r9FtA54rn9pTSvIOO9zoY3O2hXhb+++g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382839;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4KxqkUN6G1UECmazvep4SRuUb9G3xWkFV+qwqP6fJdg=;
	b=Y+sz/GX963RtKcWlB7wy7eBb1iQG9E2nWyiQAIaGUOzGv9z8wrBKSWTRq40Sn+wpK9dL
	 yVRfzQc08WnCR8jQfXdQNV9qOYim+JQgYPtTnHapV6OQ31N7jCIp6yHfI+2wVX5HcVoAf
	 PMO5i1uJlCqTfiI8yFXFpHycryj9J3YB3AV2jZzbdh8vNYBANo2JNPvEOH922flkl4YGD
	 4Y0Y1ND4s4JENw66AYBcF1OihIMuUBek+lYZVpNc4ILmCbdg/bEetTkS3WyBBikTktqrO
	 ELEoVpOS9EE5UQdODJb6uKUyxGcxyd757IzPkt44flKqEe1zLSjS3RvR6/g1GzHQ08A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZnuzmLh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2892606A31D;
	Wed, 16 Dec 2026 01:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZnuzmLh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55A041F00936;
	Wed, 16 Dec 2026 01:00:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797382839;
	bh=4KxqkUN6G1UECmazvep4SRuUb9G3xWkFV+qwqP6fJdg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=hZnuzmLhqHwmLYvkUDrnx1WH0AUL5jpMEYJd837u7jHuD2H225Vubu62TkGX3aU+A
	 sX5Y4SCk39db4sCv5gP1K5mkPdG4w0xjXRqDnEFEKwQ052th8ue+F1SDcHOl3DxNpd
	 BWxevlDI6cxTM6DyWTQBt72qMZQabLOT5faklTWk/u8Crxjblbgw3BG5WYRg5gf/Pt
	 WPUi3W/9EHUZe8/Mrv4r6WEbTm1KAEgwmGXlz6tpXA2Q9eyV4Ic/qeGUYT1ZJmTCEG
	 lLjh0DVZVXIo7AeV4J6XwkCoc1IdpZDSyEOvaf9q3CPoJK6Oipm5wPm2Q11sWswdGX
	 v2uvDXRPLJAMQ==
Date: Wed, 16 Dec 2026 01:00:34 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: <Ariana.Lazar@microchip.com>
Cc: <dlechner@baylibre.com>, <linux@roeck-us.net>,
 <linux-hwmon@vger.kernel.org>, <nuno.sa@analog.com>,
 <linux-iio@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <robh@kernel.org>, <linux-kernel@vger.kernel.org>, <andy@kernel.org>,
 <krzk+dt@kernel.org>, <conor+dt@kernel.org>, <neil.armstrong@linaro.org>,
 <Marius.Cristea@microchip.com>
Subject: Re: [PATCH v6 4/4] iio: adc: add support for PAC1711
Message-ID: <20261216010034.0e1ccf0c@jic23-hlaptop>
In-Reply-To: <c52355740e7a0450f94ed54d25f9afeaa4bcd49d.camel@microchip.com>
References: <20261210-pac1711-v6-0-2be708c1376d@microchip.com>
	<20261210-pac1711-v6-4-2be708c1376d@microchip.com>
	<20261213194632.50c06b92@jic23-hlaptop>
	<c52355740e7a0450f94ed54d25f9afeaa4bcd49d.camel@microchip.com>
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

On Mon, 14 Dec 2026 14:09:38 +0000
<Ariana.Lazar@microchip.com> wrote:

> Hi Jonathan,
>=20
> Thank you for the review.
>=20
> > > +static ssize_t pac1711_write_shunt_resistor(struct iio_dev
> > > *indio_dev, uintptr_t private,
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 const struct
> > > iio_chan_spec *ch, const char *buf,
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 size_t len) =20
> >=20
> > I can't really remember why we concluded it made sense on any of
> > the previous drivers to allow shunt resistor to be written.
> > Why does it make sense here given it 'should' be a fixed property
> > of the board and coming from firmware? =20
>=20
> The shunt value comes from the devicetree, but the precise shunt
> resistor value can
> differ from board to board, especially with shunts that are not high
> precision ones. The attribute lets the user overwrite it after a
> calibration of the system: connect a calibrated load, compare the
> expected and the read values, and write the corrected shunt value. The
> user stores it to reuse it after a reboot, then plugs the normal load,
> for example a battery whose charge and discharge current is monitored
> The value is only used for the scales.
> The attribute is the existing in_shunt_resistor ABI (Ohms).
>=20
> References to this discussion regarding similar drivers from IIO:
> - pac1934:
> https://lore.kernel.org/all/0e6ed004f296cd0a756711d5576d8a6d8129cbc0.came=
l@microchip.com/
> - pac1921:
> https://lore.kernel.org/all/db5f4afee71043ff6a0b2e75c6e905aa37e658fb.came=
l@microchip.com/
>=20
> Best regards,
> Ariana Lazar

Thanks.  That makes sense.  Perhaps it makes sense to add something
to the ABI doc for shunt_resistor about being needed at runtime for
calibration to account for commonly used low precision resistors.

Jonathan


