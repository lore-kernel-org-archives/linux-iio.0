Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798722410;
	b=bK1q1vxXqLpl0EpdNG80AXQGaYyNJy8eblIN4xhn8QjYrTozgq5+erTx17BQ+dzmdOiH
	 wyghei8CfFAvYO9bOn13S2LCLVYk1jVEAJk/gSSHf9Hz0xiZ77O2RzFoTdbPr8PGGpP89
	 qMN0ng+Wk8H3Vh8SfgPqbDLfODTglAVqI2vqaJJJzYriXJOsphm5xL09xhKTTYJu86jC+
	 Fs3eD7quiYxMnFnW1yAdGSJiPKgcOhLhoAdV8eEYyzEkmYbhyO8TyDgmHDB0dNUle8DnY
	 Sn71/3xkw7E7Vd6yYsEZvcnKDXD3UAXtbvr8gwBL6B9oXaAhSoob5XHuAKA4/hhlvUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798722410;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8d3B5JZ+ghyXPugRq//i9CqJjZkVTP/HQBz1t+qHHlo=;
	b=4F9J0WKgx9mYl4mLTQ8JteT8PK5q5z7EcgKPMUySRAEghU1M8oWA41nq8Zewf72uRWJY
	 Io0b1Fow9lVGuDueIuae55iwm1JGlqNl4R5idxuld0VJgxu5aWb3KTrSe6nnvS+BAAypS
	 DBgb//L/4dkALD9fdlFo5KUA++jV2SlCqVSqREgsahtLmNxRiJ6OAniJ/4TYD/c7DnE5N
	 lixUgBwKfrqz+kCdFai1BghdWhoFwsvCYnkKUAAZpTUdH+mrYXzYh2bHIgKxTaW9h4aIc
	 GzXdE2ZvYq2/mg/Ens60HES5QXcQRdPBwrVPmHQLpmE6spdJcttz6DLCSXReQwhAw/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UYNZTKmH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F21C606A31F
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 13:06:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UYNZTKmH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB7651F000DA;
	Thu, 31 Dec 2026 13:06:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798722409;
	bh=8d3B5JZ+ghyXPugRq//i9CqJjZkVTP/HQBz1t+qHHlo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=UYNZTKmHpOwe54vtaXMTAr7q6YU+wmOPFLerk0J76Nbj1XaKv+xzDmUwgMj/T3q7y
	 m4gKLiVNvqQqNMwpXdipStdHbGlDKvpgS1Ck2jMptEZZ3Ew5zS1ZU/KemWO6uVr7Ul
	 SbFWyqcQmD2/NzMvuVp9GJuIYvH9flADgGeRyaM1a4g/8B4dAENPKd4wP4olUWJszH
	 3Zz+pS+VuQ/syZaXm3FJVxKxHuHpL9gz1HmyWhgQ/NwKk8pfaFRZ0odHpvWvyv2Jfi
	 IYRDU2sh44fHATAHTr/Sy3a/SIDntRA5a0QdCqbCO51OdLP8eU/4ZK8VwIh2sTbP5J
	 dLrtTnY2t/WHw==
Date: Thu, 31 Dec 2026 13:06:41 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Bayram =?UTF-8?B?R8O2aw==?= <bayramgokdev@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rui Miguel Silva
 <rmfrfs@gmail.com>, linux-iio@vger.kernel.org, Carlos Song
 <carlos.song@nxp.com>
Subject: Re: [PATCH 3/6] iio: imu: fxos8700: Report the accelerometer scale
 in m/s^2
Message-ID: <20261231130641.74ef76cd@jic23-hlaptop>
In-Reply-To: <20261230201012.1070-4-bayramgokdev@gmail.com>
References: <20261230201012.1070-1-bayramgokdev@gmail.com>
	<20261230201012.1070-4-bayramgokdev@gmail.com>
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

On Wed, 30 Dec 2026 23:10:08 +0300
Bayram G=C3=B6k <bayramgokdev@gmail.com> wrote:

> The IIO ABI defines the unit of in_accel_*_raw after applying the scale
> as m/s^2. The driver reports g instead, so a device at rest reads about
> 1 rather than 9.8.
>=20
> Convert the scales, which are 0.244, 0.488 and 0.976 mg/LSB in the data
> sheet, to m/s^2.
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
> Fixes: 84e5ddd5c46e ("iio: imu: Add support for the FXOS8700 IMU")
> Signed-off-by: Bayram G=C3=B6k <bayramgokdev@gmail.com>
+CC Carlos who fixed a bunch of other issues in this driver a couple of yea=
rs back.

Looks correct, so just the same thing about moving the how you found it
and what testing you did below the ---

If you fancy a bigger project, all these available attributes should move
over to the read_avail() callback.  That would allow getting rid of the data
duplication that is going on here.  It would want to be on top of this mini=
mal
fix though!

Thanks,

Jonathan


> ---
>  drivers/iio/imu/fxos8700_core.c | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/iio/imu/fxos8700_core.c b/drivers/iio/imu/fxos8700_c=
ore.c
> index 9d2eb6fba..6cf8a9c28 100644
> --- a/drivers/iio/imu/fxos8700_core.c
> +++ b/drivers/iio/imu/fxos8700_core.c
> @@ -282,10 +282,11 @@ struct fxos8700_odr {
>  	int uodr;
>  };
> =20
> +/* 0.244, 0.488 and 0.976 mg/LSB, converted to m/s^2 */
>  static const struct fxos8700_scale fxos8700_accel_scale[] =3D {
> -	{ MODE_2G, 244},
> -	{ MODE_4G, 488},
> -	{ MODE_8G, 976},
> +	{ MODE_2G, 2394},
> +	{ MODE_4G, 4788},
> +	{ MODE_8G, 9577},
>  };
> =20
>  /*
> @@ -586,7 +587,7 @@ static IIO_CONST_ATTR(in_accel_sampling_frequency_ava=
ilable,
>  		      "1.5625 6.25 12.5 50 100 200 400 800");
>  static IIO_CONST_ATTR(in_magn_sampling_frequency_available,
>  		      "1.5625 6.25 12.5 50 100 200 400 800");
> -static IIO_CONST_ATTR(in_accel_scale_available, "0.000244 0.000488 0.000=
976");
> +static IIO_CONST_ATTR(in_accel_scale_available, "0.002394 0.004788 0.009=
577");
>  static IIO_CONST_ATTR(in_magn_scale_available, "0.001000");
> =20
>  static struct attribute *fxos8700_attrs[] =3D {

