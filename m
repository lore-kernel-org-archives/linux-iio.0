Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796516660;
	b=ALXD/KKPdN6cfHASlxLidLNy7cS0kOIrO/8XU7xZcscT4+bHgHnayTcXt3OjAeHdVFIB
	 MAGHAhjoNHMB76PB304IxQQH/CC8OMJ4KXjEPcka8ii2ocvDLAimm4Jnx1y4ktlwYoPJJ
	 6LvIyeWwXhz90P/+kOJuNcZN2eMxpypi4RMUF8TFeqkQV4DJwizW5p+m+TcUJta3pwfCX
	 2uxBB/z6npJqtJ8jlXS3bnnUwIpEtMVB9jPBf9GYdZPd+ilRV+u/NqOhHiFhMDFpaRA4s
	 GPErjh1M0Gq2ojR8oxZUGf817U+o1T29Ok3IOcGJaOG5MeEX/xUTDJR5tuGQO7SK5rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796516660;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/Wm/Qa0hF6j6qTWpK81l++0tWK8528toZ/mqZ3scvAk=;
	b=D5vQenxxENdNCWj8Ik4qTkKIIbZG/KWh7Fq/gtVjvZtnYBoT81HyPgoAPTX6PV8INmey
	 SwJAaUJSu39TUekvId276/Pk4h8tjkRTRxtz4DacAYcENHt73idLgTIxP3I6AXkbsWrPM
	 x+4jRZcrO4GqPPB/Zg1KGUsvKxBH0KWofIQmHS2G5A5a+WRy0iS7B7XAsy6hzCMQZeQT7
	 z0+XYf6cl30AEg3P93QlsyJn16yVCc7UV3PxGUcag7POIFB9LB2C/2r2k+diqbLXXHe1/
	 4XQ30O3X627+qoQdFkJ72xGalmI4q4XZkQHlERZuVyXlR+8DiNPUpd3M6JWolH6gFKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vm6Wz290;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07042606A31F;
	Sun,  6 Dec 2026 00:24:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vm6Wz290
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF1031F0093B;
	Sun,  6 Dec 2026 00:24:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796516659;
	bh=/Wm/Qa0hF6j6qTWpK81l++0tWK8528toZ/mqZ3scvAk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Vm6Wz2908WgDoXqyAY4NIsChCn9gk5ZmhkKfKfVqfuqhzzLJw65s4adwW+m9qBBlZ
	 f3NNDoOUkJAfaWuv5+zBzwY+ZQDZtRlDmpihVVdDWqLC9DwDuIjjTPF0fR4lPnGK2U
	 qKPZ85nUiqPslwyKS/xhYyjzTQcDXO794i5G7EGcshzrQ1NCKiqD/1X3oyvztv+8Xf
	 X5lJdKJMfp0u8xHNIUrIJGoH3KvI2XyIfz15ImeyOgu8UDhwBRN8gGrAmaQ7XjlSK1
	 L1Zo45BVDC3FRyLZq8bF/is8x4H3fX/trGsFaU3rs3i/9TX6jQk2gqVaa0iiVlM7Uw
	 j+wkglV7lFUfA==
Date: Sun, 6 Dec 2026 00:24:13 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, linux@analog.com,
 Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner
 <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Subject: Re: [PATCH v2 02/11] iio: adc: ad7887: drop platform data support
Message-ID: <20261206002413.440bc1b8@jic23-hlaptop>
In-Reply-To: <axFY0QJLgWCZ4M5f@ashevche-desk.local>
References: <20261202-iio-adi-legacy-platdata-v2-0-0fd64abe73f4@analog.com>
	<20261202-iio-adi-legacy-platdata-v2-2-0fd64abe73f4@analog.com>
	<axFY0QJLgWCZ4M5f@ashevche-desk.local>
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

On Thu, 3 Dec 2026 13:56:01 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Wed, Dec 02, 2026 at 05:05:34PM +0000, Nuno S=C3=A1 wrote:
> > There are no in-tree users of struct ad7887_platform_data, and the
> > driver works fine without it. Its only knob, en_dual, selects dual
> > channel mode, where the AIN1/VREF pin is used as a second input.
> >=20
> > Drop the platform data header and default to single channel mode, which
> > is what the driver does when no platform data is given. The dual
> > channel code is kept so it can be enabled again should someone need it
> > and add a firmware property for it. =20
>=20
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
>=20

1 and 2 applied.  (I'll do these in clumps as there are various drivers
involved).

Thanks,

Jonathan
