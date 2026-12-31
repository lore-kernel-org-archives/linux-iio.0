Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798718923;
	b=K8qyJr3AqG9Dlyi0YAy7HhnZ1CHzSutFUXE2hfDUPCbXhuPmn7wlvS51lRgy6xJYVVXs
	 9NOdV7j9Y1KqYPDKEZkiqBXzlWToqheL2ooYhFTgSzLdbPToj274RQqHZ+rGvJ+DOQn1l
	 Np2VyTpvdYNbYvbLPwCgUFwMNJoiR2WcAyCOiP9UWGTPEdNMxNgNcyJ2K/S40U6Cw9NVw
	 UtPMvtZsA0w7F2p18pHH3TssJOucKaR9tagcFbOukhsWCH574fhMmOk+VeMte85wUFyZF
	 vdlBHBFZZz85mVOclgDGj/1i8iMflqrVl+1D2EoipV5DXarcZv2tx3NhXXVhlt41frw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798718923;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HLMg76cKDSmelSTiPFAqc5j7yBF/n4tNofxj0FkBVZo=;
	b=c8qrmGvH8ZwOEVj1oELVibI/2s1dDg5dTYzZPj6uX9zG4JfLmnZUP4Oe+qZ4qeYYU7bC
	 2siUgScdQ0BKz5sUT+aizH/PBrTugeseTCJm8/tqLDdNPYuHiqZM0+xW1Izp/NzpU03F1
	 XR2JP2SJGxkfYZiEDkatHv5YjINxsqo8Yyx9Na1geEdiPhaVfms4e5fa1QSVWBZdxNH6d
	 hVQdWvliaSBMHsb7HzwPj/ETf4L8wzuaA+E457PCcB3jAmJt+xM0wPlQzhYbFNXnlh2xL
	 ApdiKZysn/vZo7VtC41TUiB215N9M6z9+z0YKYDkwhIaZIQeGI4ZoMYl2elufOuqa6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJheK3mI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 169EA606A31F
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 12:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJheK3mI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 340CD1F000DA;
	Thu, 31 Dec 2026 12:08:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798718922;
	bh=HLMg76cKDSmelSTiPFAqc5j7yBF/n4tNofxj0FkBVZo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=EJheK3mI/4B8V/vtHvv6QPEejaO+xqHBAmQBPiWIi0z/q2DHWQOK06SzZxdhBd2Oe
	 yks+ptvtAT/y8JnffiRQ5paCXn1iDjfr2ns01coJBREnA93Nz4/VubeoIKNVtfG3WG
	 VjGS/ydVqYcFEwBKsi5C7xFRyyLpE11CW6sj38uI39jradd/DKu7XXbKERyzgHtCLM
	 zwhMpcGzLX2RCbQqEsQYEGR++9rhzbt9K+8SiseAfGLSKsIG0/qk1IlCbM3PzsGDca
	 /Q3ICYEzlGA2pqt/T0WChfgjSYOyMfjbCU3fM7BNovAz/+XFEeIfcW5ltFpC8OP9UC
	 +S9oh5KQ+cmWg==
Date: Thu, 31 Dec 2026 12:08:34 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Congqiang Gao <2653430692@qq.com>
Cc: Andreas Klinger <ak@it-klinger.de>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH v3 2/2] iio: chemical: sgp40: fix whitespace in
 sgp40_calc_voc()
Message-ID: <20261231120834.5c62be14@jic23-hlaptop>
In-Reply-To: <tencent_9E2989C37194B8A62AB754723D1D2490F60A@qq.com>
References: <tencent_A25B89482A4CCB0757D6812669B5D228DC06@qq.com>
	<tencent_9E2989C37194B8A62AB754723D1D2490F60A@qq.com>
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

On Thu, 31 Dec 2026 14:52:32 +0800
Congqiang Gao <2653430692@qq.com> wrote:

> Remove a superfluous space before the closing parenthesis as
> reported by checkpatch.pl.
>=20
> No functional change.
>=20
> Signed-off-by: Congqiang Gao <2653430692@qq.com>
As noted in patch 1 review, squash the two together. Same driver, same sort=
 of change.

> ---
>  drivers/iio/chemical/sgp40.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/iio/chemical/sgp40.c b/drivers/iio/chemical/sgp40.c
> index 356ab207304e..c4bb4980243c 100644
> --- a/drivers/iio/chemical/sgp40.c
> +++ b/drivers/iio/chemical/sgp40.c
> @@ -179,7 +179,7 @@ static int sgp40_measure_resistance_raw(struct sgp40_=
data *data, u16 *resistance
>  	tg.rht_ticks =3D cpu_to_be16(ticks16);
>  	tg.rht_crc =3D crc8(sgp40_crc8_table, (u8 *)&tg.rht_ticks, 2, SGP40_CRC=
8_INIT);
> =20
> -	ticks =3D ((data->temp + 45000) / 10 ) * 65535 / 17500;
> +	ticks =3D ((data->temp + 45000) / 10) * 65535 / 17500;
>  	ticks16 =3D (u16)clamp(ticks, 0u, 65535u); /* clamp between -45 .. +130=
 =C2=B0C */
>  	tg.temp_ticks =3D cpu_to_be16(ticks16);
>  	tg.temp_crc =3D crc8(sgp40_crc8_table, (u8 *)&tg.temp_ticks, 2, SGP40_C=
RC8_INIT);

