Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798722762;
	b=Ehc9EFTKk50FWFARbA9DOpV9y2Q42aOv5opr6wb6iW2cGWpPbYrsN7sFfLk+hEU/dmj0
	 agMrz04qfn+g7fy0BtyVc5brYscO8Cp83R9LmsAFemey99JloLvtq4tR2t/2A5xRngOTG
	 JY4UVpNaQDQZxWF90J6mG04zrO1WVMNq+9TCJ9eAYvQJcgnU8QQDRst/BNqSOu/6Uf1RO
	 S1bfMUS94ZPrwAdHQ7jAWNvXQa18h5GR32tlSP8qeC1lxHEslMtoxJKTaSpE0OXcWvmbP
	 nmqk4fDzq927yFsH/8QS/tz2Dm2HTEr3/dUj05uraYHWT9yBgpZGgHikT0/VWFCuZnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798722762;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6F7CUIotXOAVd5UDSiwoiEsqonF1pZHv55pk5RQ68vw=;
	b=MIZ4rMVNklymPqmRCz/q+2Cq0bS5MOEmTb1cQAoSlAJjlVoJspEOQgsc8TgI3Xy2MJR7
	 LDl0jR79Jol9C5Gfb+osbKAjxx6gx7J+Bv6oKvfmulJdUg/W/0qUNIstn0VVHgqOjHQFS
	 ZV2vjD9Ua5MGdc4HEa70Xyd/W5+SbARZGsHBTfpaC4cnwj4QCalwTBiwztEGbwD8x1NE6
	 HjYCVi03/7OofPgKJvCNzBomCGhrebCa6I5x1xJ0OQLD+ps8IkjCRsJRI2fZ2jZX8EaQ1
	 MYb41JR/Ui0oEc4FkCakzWWkwx/kCpopBhGV5wCl4x+KD2CFpFI8+Fik9OW4bu59b0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QrxmqzrA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB4BE606A31F
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 13:12:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QrxmqzrA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE3FB1F000DB;
	Thu, 31 Dec 2026 13:12:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798722762;
	bh=6F7CUIotXOAVd5UDSiwoiEsqonF1pZHv55pk5RQ68vw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=QrxmqzrALBRtT8wHWMdOkXMRYrxMO1L1Gg4pPj1kym9m55wcnkg1iIlK4kvdMCkjq
	 c8eiIbmSxpRFXNAY1vJKv9LCuhJGdMBvy2EhRBh3gsVDYMcvWSWHL4xlbMgKjfp8Ac
	 GVyY0K0pxE3+5aE27OUSPm5eM886vu+qXRks+iAx6eASCs8bN6Gv2xnGKmWIZcYMan
	 II8bwhE1+D5hnlc/pdDPvGxpNe5qj4e/dhDavYaMvIdDOC2UyehdyWpG+M8NV/oAO+
	 HhuXma9qabpnLFmsU65HrB9EOuHUV4+b+cL9HfRDsBh/Jg/fZ3fhg7ylUitkv+6hEW
	 PUHduLMLqPq7A==
Date: Thu, 31 Dec 2026 13:12:34 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Bayram =?UTF-8?B?R8O2aw==?= <bayramgokdev@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rui Miguel Silva
 <rmfrfs@gmail.com>, linux-iio@vger.kernel.org
Subject: Re: [PATCH 4/6] iio: accel: sca3300: Report the acceleration scale
 in m/s^2
Message-ID: <20261231131234.01f7d476@jic23-hlaptop>
In-Reply-To: <20261230201012.1070-5-bayramgokdev@gmail.com>
References: <20261230201012.1070-1-bayramgokdev@gmail.com>
	<20261230201012.1070-5-bayramgokdev@gmail.com>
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

On Wed, 30 Dec 2026 23:10:09 +0300
Bayram G=C3=B6k <bayramgokdev@gmail.com> wrote:

> The IIO ABI defines the unit of in_accel_*_raw after applying the scale
> as m/s^2. The driver reports g instead, for both the SCA3300 and the
> SCL3300, so a device at rest reads about 1 rather than 9.8.
>=20
> Convert the scales, which follow from 2700, 1350 and 5400 LSB/g for the
> SCA3300 and 6000, 3000 and 12000 LSB/g for the SCL3300, to m/s^2.
>=20
> This changes the values user space reads from and writes to
> in_accel_scale.
>=20
> The problem was found, the fix written and the checks done with the
> assistance of the AI coding assistant Claude Opus 5.6 (Anthropic, model
> claude-opus-5-6), operating as Claude Code under developer supervision
> and review. The values were checked against the data sheet. Build tested
> only, no hardware was available.
>=20
> Fixes: 9cc9806e2217 ("iio: accel: Add driver for Murata SCA3300 accelerom=
eter")
> Fixes: 24fb2d3c4620 ("iio: accel: sca3300: Add support for SCL3300")
> Signed-off-by: Bayram G=C3=B6k <bayramgokdev@gmail.com>
For each of these please include a reference to the datasheet you verified
the numbers against. Makes it easy to sanity check.  Here it is table 12
of https://www.murata.com/-/media/webrenewal/products/sensor/pdf/datasheet/=
datasheet_sca3300-d01.ashx?la=3Den
with 1 / value as those numbers are lsb/g

Seems correct and long shot that anyone active on the list has one of these
to test. So probably just a case of fixing the commit message as for the
other ones.


> ---
>  drivers/iio/accel/sca3300.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/iio/accel/sca3300.c b/drivers/iio/accel/sca3300.c
> index 67582cc34..a8dc911e5 100644
> --- a/drivers/iio/accel/sca3300.c
> +++ b/drivers/iio/accel/sca3300.c
> @@ -121,10 +121,11 @@ static const int sca3300_lp_freq_map[] =3D {0, 0, 0=
, 1};
>  static const int scl3300_lp_freq[] =3D {40, 70, 10};
>  static const int scl3300_lp_freq_map[] =3D {0, 1, 2};
> =20
> -static const int sca3300_accel_scale[][2] =3D {{0, 370}, {0, 741}, {0, 1=
85}};
> +/* 1 / sensitivity in LSB/g, converted to m/s^2 */
> +static const int sca3300_accel_scale[][2] =3D {{0, 3632}, {0, 7264}, {0,=
 1816}};
>  static const int sca3300_accel_scale_map[] =3D {0, 1, 2, 2};
> =20
> -static const int scl3300_accel_scale[][2] =3D {{0, 167}, {0, 333}, {0, 8=
3}};
> +static const int scl3300_accel_scale[][2] =3D {{0, 1634}, {0, 3269}, {0,=
 817}};
>  static const int scl3300_accel_scale_map[] =3D {0, 1, 2};
> =20
>  static const int scl3300_incli_scale[][2] =3D {{0, 5495}};

