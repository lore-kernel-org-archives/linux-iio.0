Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797186760;
	b=FTmf2+bsvVi3mkZtyyXhaXL9atHTHgMFe5Fki0ksARuouhCgXtKUdDLatrOhCR8nQYfG
	 6qPjEoGNmLC9z5hOecE1N0OfTvjHigY5X2RlVDEAw4qUXaSar3HRSxyr23q0R54rikciQ
	 w88uapBkNlON2JoFscsTTh++mq7xRN1+Ya9vspKAt5tmyf5OOVDTsbW+/gGncOJNDvbuH
	 e4FJw38viEbMkOckrSMbeqJGeYeRsRUvv5/lBblqR8gH9ARXmVAchUa2qNuNk8onJySyy
	 jho3djQaINngLj9BP8buJOfCE24WrCUqkHr5CQpYmUD+Mo5UKHtD6m/kbIeY/XG9MAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797186760;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6JbcGwv27dJg6TFhQTL6tF5wES+RMYYtN/XPa7YMe1E=;
	b=5l3N9S+OzRMH53SV5hIxbwtulkomri02zUgCHIGmDbsnw3j2Vy24xWatyuUdKDFLJamO
	 ZhD4kTxi4AvEpBcACBHFPaMYvKRbN/si0PtPcnWtQKLtRvQF8dVCwlfzsIYaKHzW7wYDk
	 gdULx6kqdyzTzBg3Eu4DXFFWK8b8m3kO8q5XDQxblKiD4cqBmQCAuwMczqoFNC0d5mP+j
	 RwNk6RGaZowpfoB+cg9xxHtreERkFVOU3Bxhayvij7j1aYb8P3hf+Zcd5INravynpRjB4
	 hgU5VmhhP82PAum157sGvVmnt4RoKcgXRxh2OfNLeti7snV8MPBOWujAgf5X4qVpFMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+cw5yp0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99DFF606A31D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 18:32:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+cw5yp0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 637F11F00936;
	Sun, 13 Dec 2026 18:32:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797186760;
	bh=6JbcGwv27dJg6TFhQTL6tF5wES+RMYYtN/XPa7YMe1E=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=M+cw5yp0zhg3J1CAGppVKt3+9anIaEuqoVWi+yz0mMKUZdXsA393umh9mys2L18yU
	 Lc5uZH9EsfcXGGWLS3kzZKWlxxJToa+07GuLrqEhguoVpMwCuLlvw8stz5kMZdl6yb
	 lsumQFz3fvze9Igez90iXv8/jnoPZkqwv4PxtmTjJWWnpqy+Fhjl0cv1nDm39gmQ1c
	 SW3iq+V8FOSt5YXNqoS/3Zi/E0SBXwVvqknapG3X0UwYbw8POmPXu7/R71ax/QrrNg
	 xfhGh/pFogHKp0nNrFoPzPsM1T6MJI/+Bo4kw9nv+DsRxhzd1TykF1ppwP/L2nGv7q
	 M9zx6l3lXlVfg==
Date: Sun, 13 Dec 2026 18:32:34 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Oscar Alejandro =?UTF-8?B?U8OhbmNoZXo=?= Lucero <aleszlucero@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, Siratul Islam <siratul.islam@linux.dev>
Subject: Re: [PATCH v3 0/6] iio: potentiometer: max5481: Fix concurrency and
 firmware match handling
Message-ID: <20261213183234.1c1d7df9@jic23-hlaptop>
In-Reply-To: <20261210-b4-max5481-cleanups-v1-0-3a00f695be41@gmail.com>
References: <20261210-b4-max5481-cleanups-v1-0-3a00f695be41@gmail.com>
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

On Thu, 10 Dec 2026 21:28:17 +0000
Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com> wrote:

> Serialize SPI transfers with a mutex, clean up headers, and avoid NULL
> spi_device_id dereferences when instantiated via firmware nodes.
>=20
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>
https://sashiko.dev/#/patchset/20261210-b4-max5481-cleanups-v1-0-3a00f695be=
41%40gmail.com

Has a few suggestions wrt to patch description wording etc
+ repeats some of what humans have pointed out.

In general I'd suggest slowing down a little. Even for a small set like
this it is good to give it a couple of days to a week so that you can
gather maximum reviews before doing a new version.

Thanks,

Jonathan

> ---
> Changes in v3:
> - Restore Reviewed-by tag on patch 1.
> - Fix patch 2 commit message to match the header grouping change.
> - Apply full IWYU header cleanup in patch 3.
> - Split match data changes into three patches (drop enum, add chip name
>   to config struct, and use spi_get_device_match_data()).
> - Link to v2: https://lore.kernel.org/all/20261210-b4-max5481-cleanups-v2=
-0-a36d00cadf7a@gmail.com/
>=20
> To: Jonathan Cameron <jic23@kernel.org>
> To: David Lechner <dlechner@baylibre.com>
> To: Nuno S=C3=A1 <nuno.sa@analog.com>
> To: Andy Shevchenko <andy@kernel.org>
> Cc: linux-iio@vger.kernel.org
>=20
> ---
> Oscar Alejandro S=C3=A1nchez Lucero (6):
>       iio: potentiometer: max5481: Protect DMA buffer with a mutex
>       iio: potentiometer: max5481: Group IIO headers separately
>       iio: potentiometer: max5481: Follow IWYU principle for header inclu=
des
>       iio: potentiometer: max5481: Drop variant enum and use individual c=
onfig structs
>       iio: potentiometer: max5481: Store chip name in configuration struct
>       iio: potentiometer: max5481: Use spi_get_device_match_data()
>=20
>  drivers/iio/potentiometer/max5481.c | 74 +++++++++++++++++++++++--------=
------
>  1 file changed, 47 insertions(+), 27 deletions(-)
> ---
> base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
> change-id: 20261210-b4-max5481-cleanups-8a4ae610c3f5
>=20
> Best regards,
> -- =20
> Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>
>=20

