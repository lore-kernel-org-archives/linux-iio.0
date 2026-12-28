Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479206;
	b=I7pgcyJwgNqVdzY8876jB7NuNc6dcIlx61NyvmGOVrGf2iSblGQa55Kd09HJvqb+xqF2
	 jFwY3+Y1F5m0tjQqGWyq8DgLGepxXFIZZ7MofqRKwQt0Whf/5PcXIegGN2FhKra4OF78I
	 3eOjUtTlxEdQQ+FDzVscvHCjFbyNU2bFbqbZ3CL/sMTjgupCczEhJPIb/JspKCOGVyjP3
	 EDrbge6dkusTfyAv5zn4gWo1OdEBWUMpY5jqSCJnHXUzWA/uM0LzDydhKTckioyt8sFH3
	 nHGLqQ55Hf/d4ooCa4fXd3vvHv1l+i/GIYtu/4GlSm27PxpZaIgCTWoxoBAupR0nJEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479206;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kBRW4ODAOT+GtyDqv7NG4RI9l4+1g1SnQ/spmRVHv4s=;
	b=waYOm6iLi3JeA3LycCvehpl0KifBgTjH16YW5Tf7P5YxXyd/DxmKXeXv3cc+2zRc9GZu
	 i2scOcZVQH/l1LLim/2Scd8c/idU9eI1CPQFPfymNutbqY9aRI/YqgPK3LX4a8Q+Xqpew
	 6McTLWDJ78fZwtt3TBKZQ9z3gewyIWbNEEW7c1uwXxWWpWPDA6MfPNMX3YnyCBU7rw6pW
	 WxvVbpSbZE5mga2+DKpGj2tILak4wM1UKYHjh3Q1QWDIII0GubDzAsmVBZiHxc01I7qx1
	 5Puv1aH7YpEkfchBlDYmVuiHb+o1EU9Wk0gSlPq+K5CW3Oo9EXs3VI8hkAYH3Ap5eXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UfndtKBs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96CD5606A335;
	Mon, 28 Dec 2026 17:33:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UfndtKBs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71BB21F000D9;
	Mon, 28 Dec 2026 17:33:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798479206;
	bh=kBRW4ODAOT+GtyDqv7NG4RI9l4+1g1SnQ/spmRVHv4s=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=UfndtKBslM4IKBpHp7pnq2hwPFlFGchYQrGxeUSrHGg+hl7mpqY5j46iyFpW0g9e3
	 ofoThL2ZglJLaWJ1YOlThWdMNIHff+m1OVdLzce4dg1bSevMflztAmP4SmuuyM7l7U
	 eJdBi5uAxHxBlwugRpVq6e6iuTvXkc/MH3bolrw11IKancs6OxUw3sHi17411KxEE3
	 PxnPSur1uYzfNGTTkaAhdhWZvVw1enst6Uw9v1D2ZLTnqunVrJQ9tGqQwuE1RgiEL9
	 1k/VZwfqCLsaflkwddVAvHKpxhX8a56d0nogg8mTByhRtQ5lNPC8K1ilJAd4AAkc2J
	 JVOpNyL5m0uyQ==
Date: Mon, 28 Dec 2026 17:33:20 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 crofts@kernel.org, ktsai@capellamicro.com, linux-iio@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v2] iio: light: cm32181: reject invalid calibscale
 values
Message-ID: <20261228173320.3e42cf46@jic23-hlaptop>
In-Reply-To: <20261225085342.39576-1-vineet789thakran@gmail.com>
References: <20261225085342.39576-1-vineet789thakran@gmail.com>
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

On Fri, 25 Dec 2026 08:53:42 +0000
Vineet Thakran <vineet789thakran@gmail.com> wrote:

> cm32181_write_raw() stores any value written to
> in_illuminance_calibscale and ignores the fractional part. A value of
> zero makes every lux reading zero. A negative value is converted to a
> large u64 when cm32181_get_lux() multiplies by it, so every non-zero
> reading is clamped to 0xffff. A fractional value such as 1.5 is
> silently truncated.
>=20
> Return -EINVAL for a value with a fractional part, which the driver
> does not support, and -ERANGE for a value that is zero or negative. No
> upper bound is needed: with the default lux_per_bit, the largest product
> in cm32181_get_lux(), with the shortest integration time, a full-scale
> ALS count and INT_MAX as calibscale, still fits in a u64.
>=20
> Fixes: 971672c0b3cc ("iio: add Capella CM32181 ambient light sensor drive=
r.")
> Cc: stable@vger.kernel.org

=46rom the description this is just stopping some odd things happening for ou=
t of
range values. To me that makes it a quality of life improvement (get an err=
or when
doing something odd) rather than a fix.

FWIW on another review today I gave feedback that rejecting all fractional
values in a driver that is already upstream may not make sense as maybe
we have some userspace code that relies on it due to float representation i=
ssues or
similar.  However, in that case the driver was doing rounding even with int=
egers. Given
the actual integer is used unrounded here, in this case I just fall on the =
side of
it being fine to reject them after the event.

Anyhow, dropped the fixes tag and the CC stable and applied to the testing =
branch
of iio.git.

There are so many fixes for issues that result in crashes coming through th=
at I'm
not keep to take things on the edge as fixes at the moment!

Jonathan


> Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
> ---
>=20
> Notes:
>     Changes in v2:
>      - Use "val <=3D 0" instead of "val < 0 || val =3D=3D 0" (Joshua).
>    =20
>     v1: https://lore.kernel.org/r/20261213105224.237106-1-vineet789thakra=
n@gmail.com
>    =20
>     This is the same check as the one applied for cm3232:
>     https://lore.kernel.org/linux-iio/20261212100252.119056-4-vineet789th=
akran@gmail.com/
>    =20
>     Compile-tested only (W=3D1, sparse, checkpatch --strict); I don't have
>     CM32181 hardware.
>=20
>  drivers/iio/light/cm32181.c | 4 ++++
>  1 file changed, 4 insertions(+)
>=20
> diff --git a/drivers/iio/light/cm32181.c b/drivers/iio/light/cm32181.c
> index a151f7d209ad7..962913b29d2a1 100644
> --- a/drivers/iio/light/cm32181.c
> +++ b/drivers/iio/light/cm32181.c
> @@ -374,6 +374,10 @@ static int cm32181_write_raw(struct iio_dev *indio_d=
ev,
> =20
>  	switch (mask) {
>  	case IIO_CHAN_INFO_CALIBSCALE:
> +		if (val2 !=3D 0)
> +			return -EINVAL;
> +		if (val <=3D 0)
> +			return -ERANGE;
>  		cm32181->calibscale =3D val;
>  		return 0;
>  	case IIO_CHAN_INFO_INT_TIME:
>=20
> base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1

