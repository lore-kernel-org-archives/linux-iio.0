Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690407;
	b=AQhIU4DqId4FOLUwvSneIUCVkqIJskmhvv2G9Zyb2P90xLYQDtDTgR+eEQoPP3emw7Zv
	 VOHL0eW0ET8ZklhUAvAMF0r6VabZBD9QTbzkpLXT4dbZdIPxiya4RDJpxZSZQw4pyr7s/
	 fAMtGZdUWmVeuzaqg97ErnlLf3iqz2ArBtdyEA6leRobI1JU0o/i0zq+r7R/qmTvR6HhW
	 fPuxNyiR4dIep/MEoulTUFi1/PUFfydJKUo2pfRTf5NsDsB9iKhlPjcI8Y8B5GUfC7h+g
	 84s3wubRwROVXEjamy0JGQvtezD31GHYU7XcwweHzHMi2Q0op2OyUiB+OZJ3htaqAYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690407;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AZwzVtbZ5snF9oiJJcTLUuaiBTmlOxu8yuGunJ5GlEY=;
	b=JuSOOzh4sgqOHbQBevRm2YXnbqTt+EZ6vU638j8U93A1mS+DEktKS7smRjjZMYROe02V
	 ljCIS0k6ojpEFWidD0RihbUIdmXm0J8rTlblV+9DYxKUxyTFthiUFGRFUn8nKRI5qz73Y
	 xf4C3F2TqNnV3nrG9suxtE1sjfJBKa7FOnXrtPNePPXLpLU7fyDHjsrj4MZ7CkP9yrGNq
	 1nVVJhoioOI8gVtzz8mpNUMJHio1B2zqr5lc7bws03lgzbev3bB+4SphNAk8J9HISohs1
	 OaKU0Cd6M0cSatvXZvSr0ocZxf97y6djYHhdGoTziXDzs6oxKohX/oWyWOu3XK0V/rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GF2g4waV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AD1A606A32F;
	Tue,  8 Dec 2026 00:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GF2g4waV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 063E01F0092B;
	Tue,  8 Dec 2026 00:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796690406;
	bh=AZwzVtbZ5snF9oiJJcTLUuaiBTmlOxu8yuGunJ5GlEY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=GF2g4waV0VIRQ52DaqrKqmN6gsNkTqGE3R4BOdFfekPkmmpLMfNZHX7MU6tg14gHL
	 ZLAHltmMbFi/E1UJ727ay1SxRZYwA0F+HVokdqbq5nDf2fTFi6Zim58K4GNEgKfkOA
	 RUDiAlbHTggqM67lCBx8GZJwe9iAa3x9OXRFlrClho3veo8GSVyriSXGjyzfbJsQVb
	 nNSWfZJmVuB5qM9FTIQELMzLbZH+RwCOIK6AusO1R9lJ26kbU0dDm2qSiyrtcoa/CI
	 m1HkqC6+v+Q+5thUB8KM/2ugtAtMtS44fQe5Cr3JJGQ09dbmz9OPSW0WUSc69jFJfK
	 Fw9+eP3PbwzcA==
Date: Tue, 8 Dec 2026 00:40:03 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Eric Westphal <bonanzaeric@gmail.com>
Cc: Joshua Crofts <crofts@kernel.org>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v2] iio: pressure: bmp280: fix bmp580 buffer channel
 order
Message-ID: <20261208004003.56f1af6b@jic23-hlaptop>
In-Reply-To: <CAJP9nBd0MYQC3KO9v9_rn7aq0sxcu1sm_ziXw5dG+4u0TTxU1g@mail.gmail.com>
References: <20261206-bmp580-buffer-order-v2-1-3c1bd8b59845@gmail.com>
	<2c067107-75fc-494d-9fac-7cb65befb5cf@kernel.org>
	<CAJP9nBd0MYQC3KO9v9_rn7aq0sxcu1sm_ziXw5dG+4u0TTxU1g@mail.gmail.com>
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

On Mon, 7 Dec 2026 06:27:01 -0600
Eric Westphal <bonanzaeric@gmail.com> wrote:

> Thanks, Joshua. The suggestion to use b4 was very helpful.
>=20
> On Mon, Dec 7, 2026 at 2:42=E2=80=AFAM Joshua Crofts <crofts@kernel.org> =
wrote:
>=20
> > On 07-Dec-26 1:05, Eric Westphal wrote: =20
> > > bmp580_channels[] declares pressure at scan_index 0 and temperature at
> > > scan_index 1, which is also the order of enum bmp280_scan. Before
> > > commit 872c8014e05e ("iio: pressure: bmp280: drop sensor_data array"),
> > > bmp580_trigger_handler() filled the scan buffer in that order: pressu=
re
> > > first, then temperature.
> > >
> > > That commit replaced the array with an on-stack scan struct, but
> > > declared its fields as comp_temp followed by comp_press. The memcpy()
> > > calls still target the right fields, so the buffer pushed to userspace
> > > now has temperature in the pressure slot and pressure in the
> > > temperature slot.
> > >
> > > This is visible with triggered-buffer capture on a BMP581 (chip ID
> > > 0x50, IIO name bmp580). On a Raspberry Pi 5, running kernel 6.18.65,
> > > the buffered samples decoded as about 26800 Pa and 98 degC, while the
> > > sysfs in_pressure_input and in_temp_input attributes at the same time
> > > reported 100601 Pa and 26.2 degC.
> > >
> > > Put comp_press before comp_temp so that the scan layout matches
> > > scan_index.
> > >
> > > This only affects the BMP58x triggered-buffer path. The scan struct is
> > > local to bmp580_trigger_handler(), which is used only by
> > > bmp580_chip_info (chip IDs 0x50 and 0x51, BMP580 and BMP581). The
> > > BMP085/BMP180, BMP280, BME280 and BMP380/BMP390 families each have
> > > their own trigger handler and are unchanged. The sysfs read_raw path
> > > is also unaffected.
> > >
> > > Fixes: 872c8014e05e ("iio: pressure: bmp280: drop sensor_data array")
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: Eric Westphal <bonanzaeric@gmail.com>
> > > --- =20
> >
> > Much better!
> >
> > Reviewed-by: Joshua Crofts <crofts@kernel.org>
Applied to the testing branch of iio.git. That means it is lined up for
the rapidly approaching merge window.

Thanks,

Jonathan

> >
> > --
> > Kind regards,
> > Joshua Crofts
> > =20

