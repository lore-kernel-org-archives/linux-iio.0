Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798722848;
	b=djerlcSxB7DfIyhSuPiaAxlKObITTV+Rx1yEw1VkKyDYrjKgfLBix0FvUO1dRj95HH99
	 LTYqnr8Tg/aGPXBTRru/O2DPNKVjsoq3BXWVWObXPh6GTuuGvETCfwJZP2enDOWQFAhSc
	 L1/shtOmFDxbga+t6GJ++y3nuJODB5p4bYf79ELqo0lOhzzDM3GWLLs8zJndVHRy5Yd3+
	 CRVQHtyyhsbq02WqO1Axl1FKpRc6cekAw+BKmq3vJdg9WZoiDbsK3REwKQeUtbLZaj9yX
	 7cQiLl0MUuwh446tfv2is7bCQt3DboJhOS0ZmA0tx0LRKfepy63wMbA/YCai6tFZavw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798722848;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=g+E7eBKzf499PrTHtb7NHXYa0JfcLQ7i62C0K2SkFjM=;
	b=GHpo5ETzm2gR6Bss5FK1t3XiEMTDqju82PIyt0iNphO4X00gtI9OiN4h1Fw8jPBk+iyM
	 BikucR0zs9TFab47ySXXi4SyHGfqMOw74Y6494vgowXGjjmbFSF8kvHzlKTYosPdnxiyA
	 Dr2FTBO85UqLn+k/6B1rX2ycg3ueH941YWU94JQOWcnpRkgAGQ6o9pmNyQiJcAJxa4/hB
	 D931RTxIlD/7D/90uQqpaMdiktziu4hQ9LtfJhr+eNo9ogoAYy9qQfdHQLF/kSkYEaQcD
	 ucI4k6g8XN2qkAxqY2NUma5h1fSKZ/5rRxXoZ+crSZdsaaPKLuKRZBVKv2xF79KwajA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=njg0HAHJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F50606A31F
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 13:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=njg0HAHJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1AE81F000DA;
	Thu, 31 Dec 2026 13:14:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798722848;
	bh=g+E7eBKzf499PrTHtb7NHXYa0JfcLQ7i62C0K2SkFjM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=njg0HAHJqVz7BcnGe07my5dUJwqy7zNLbCvvrW2eeQhcXt2p9Nz7TbVX0F/QZ9/cT
	 GZpvA5YDJln+kXS6vcoP8mDtOi2nn7nQKz75hRPjuTaLB9uqUBwZulNQvL9q0YS95O
	 StLAjTla+IfbqJjaLIdruFpcZajMgBF/HkLHn5nmaydfRdHYKKpBWtVQ/a781WVpsp
	 KEvDtsR0dijWjqrzK+O0qRio939uWN/OqTuobfieEAv5uzRta3VSqYlubHmZxRSpn5
	 hmsyjEzJfrawXZCybOFFD+zcH6uiYnbzVk7Y4V6cEdfRUfexod6+ShgwgcGQQTYp6W
	 PUXFbKeNPDZhw==
Date: Thu, 31 Dec 2026 13:14:00 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Bayram =?UTF-8?B?R8O2aw==?= <bayramgokdev@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rui Miguel Silva
 <rmfrfs@gmail.com>, linux-iio@vger.kernel.org, Shen Jianping
 <Jianping.Shen@de.bosch.com>
Subject: Re: [PATCH 4/6] iio: accel: sca3300: Report the acceleration scale
 in m/s^2
Message-ID: <20261231131400.74bbae63@jic23-hlaptop>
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

+CC Shen who is the author of this driver  - it is fairly new unlike most
of the others!

As before, drop the LLM bit below the -- and add a reference to the datashe=
et
you used to check these values.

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

