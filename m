Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796516755;
	b=mujUQYCJ7HeCnEND+q/pNWVXEUdxaZj7LHB/SangvmDxALIB0GT3JbyDUdbW4vGlCKkS
	 EVOIx6mt61wHV5kjJ9L2NDJ7Lf+8waA9NtKrHZbCnSNC/5iVsY8nobVWWn9m4ai6Es58D
	 AViTRSvcfLABlorurSlS/Y7ztxrrGpgcOuu8CLFHPJ4w+eZoIwLvojsa//vCdPwhdx0qE
	 L5cYlIQDZn00UjpNQQvoSzmcwrmOwEYyxgbolXII/5jFNkcB6wozyOYrLmG4OlTbP+ich
	 k+gTy4dKhkwApry/A9Ycv5s8Q+Zj39zD1ws9zbn5/uifP5HYB+tqXVUVIbBWWN17mxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796516755;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sJsgcnhJSisONf/Ew+ykKN8O/5+8T/8B6CUWxUl9+no=;
	b=Dhi0N2Cobcvi5yg6CiD4wUmpIOWGEvBYBy8T4WolYN3zjvMt2mrE/Jx4Rnyrqa/YSAMA
	 18qrnaEN5E+DWzYoZU00G4ruc+koaSfEjvmu1qlc21ujGZwzs+De9HcUF9Do2sR+NwNFa
	 9hZcVyfFinFD4miuioVYddkxED1CcB/LxjaUdUMOtO+3KeAJTIn4D2dOkmaXgWLV0VC9s
	 dNSmynrWko2NUck4d97rq8KmhrvyLFJhNx6/vP6l9+lUBNjyegqcy9Gzz4+/Fu/mJxNB6
	 RT+kbUsF3zmxQ1zBhFOOSsJ7FwPoguJdO0y5mly9DEEQwGbdBg7CRbJYSwMq5Wg9Dcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fh5huXMp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15884606A31F;
	Sun,  6 Dec 2026 00:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fh5huXMp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F219B1F0092B;
	Sun,  6 Dec 2026 00:25:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796516754;
	bh=sJsgcnhJSisONf/Ew+ykKN8O/5+8T/8B6CUWxUl9+no=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Fh5huXMpYpQyTUKgkTd2OgnwRdAcLFjeM49DzawxzITHAS3XTtKzNRD0U03ga1sx8
	 fsRZWUoYFwBaDXeJumDxP/rcD9DdOH/Be+gYffKy+SU4tQdjIYCkPhUfnMakYfvvOq
	 f7U0LZEb2JXrO14gj5RELvybzDOwVwNkPNeAVOTZwnAed1IBTaLVj7XWVzYatBOAYO
	 lRashXVDLlTsZqvtXLxm/xb42Tmccy0OeIISsSbB/3zoai294mBCuayyGk6ShcYcx3
	 G/rLbVVaYIWQ8tnlE8lZGo8CapM2VtDM0vE9Zd7aQqHIo8v95CK4eGB/2OZkPwcXeK
	 2ECVw3hIp+rTw==
Date: Sun, 6 Dec 2026 00:25:47 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, linux@analog.com,
 Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner
 <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Subject: Re: [PATCH v2 03/11] iio: adc: ad7266: drop platform data support
Message-ID: <20261206002547.209d8bfa@jic23-hlaptop>
In-Reply-To: <axFZHrhFnrAdBB4D@ashevche-desk.local>
References: <20261202-iio-adi-legacy-platdata-v2-0-0fd64abe73f4@analog.com>
	<20261202-iio-adi-legacy-platdata-v2-3-0fd64abe73f4@analog.com>
	<axFZHrhFnrAdBB4D@ashevche-desk.local>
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

On Thu, 3 Dec 2026 13:57:18 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Wed, Dec 02, 2026 at 05:05:35PM +0000, Nuno S=C3=A1 wrote:
> > There are no in-tree users of struct ad7266_platform_data. Without it,
> > the driver already falls back to a fixed address, differential mode
> > and the 0V - VREF input range.
> >=20
> > Drop the platform data header and move the range and mode enums into
> > the driver. The code for the address GPIOs, the pseudo differential and
> > single-ended modes and the 0V - 2VREF range is kept so it can be
> > enabled again should someone need it and add firmware properties for
> > it. =20
>=20
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
>=20
> ...
>=20
> > +	 * The address GPIOs, the other sample modes and the 0V - 2VREF range=
 =20
>=20
> Oxford comma?
Definitely not getting into that debate!

Applied as is.

>=20
> > +	 * are not configurable yet. Keep the support around in case someone
> > +	 * needs it and adds firmware properties for it. =20
>=20

