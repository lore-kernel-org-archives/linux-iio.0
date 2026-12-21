Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882679;
	b=oaArBaGyFXlToJXJZ/8lJ/+H9Sb/JCvNioY6/eBK+R1kOKyYlD8ycKTzP6tz6PG2X0ir
	 nfQmz7QdjSR2t9i/wD6JYqXnUJZB71i7hDoKOAS/bXGE4qYICJkFXgGJNuAmhtIR1/pHM
	 5cX8fBVO4xmviAsTsU7ASxBJjWBbW0NQaMTUNMHr8p1wh29ZnjD4hg6cmyS5dn61sR/iA
	 j6nay7X0ziJewZ4LfsOzyTJ9jXKG8sLBZ69+z5IVKnKyDM6AJHc1Ke+gEegzakleLkEd8
	 d+M3pwzvAku3X32jEp6TpIQmjWgNAFiQFXHbcYx1gbiDkGUhSvf1CT6x0Vhu37/beyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882679;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SW+vn5ootvYNzwZm/Nq9BMXJkajVEQwuwQrE/fbIVm4=;
	b=h098iJxqthGtY6C+hiWcrpLV3abfmznbJ1vWZhVMhxyOz05XkiowxuH5ywVJVAIGigCf
	 nuCL7BqYSlCuu8SO4ws7womGMl9NuOzhOgYfvJxj/iuQ28ZE7u21LdiMfZxEby/H2Sy4i
	 GviQdwWuWNtr9rrulZ2ykceX85FvgB5a23Ih8jVdkw6rTOk9VUZhAySRozH7zmA0jKUPN
	 mPKrlZ4fehKNkeSyy996oDdGGK0MwZUTw78zy+PKyvvsZEzHkvsFjpOocQ90LbIJW7Jx+
	 ym3uxEsYD6pyv9hsFWA5F2Ap3y2NpVmzvXiRQ9KnQpL6k7kl4Ys8ia507TapCKWVsUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1SsORIi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF4D606A31A;
	Mon, 21 Dec 2026 19:51:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1SsORIi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 843FE1F000D9;
	Mon, 21 Dec 2026 19:51:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797882678;
	bh=SW+vn5ootvYNzwZm/Nq9BMXJkajVEQwuwQrE/fbIVm4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=U1SsORIicUJLUUoJv8u3rjDpDqW4NtiNwzyYOe3Rltk4xXwvZFHsvL7RvOkkUJL7q
	 nGkbUxOssRGQ0ATHZZuU3t8VvDHm6HfAd5heraSqCekW9fd0sOeQBGL+jLiYe/Qfp9
	 l1HTb0M/gCuOBxgVnFqHm7RwH1XNugLg5BM4Vr/43caMZGMEV5sYKCRyi1WiVhzxge
	 /drvM/K1q/XkAOxOgCXJjcUT03pQk/zP13d0zsQ7IYNVMlE9ihuWJi4UcaJwXoi5Vl
	 Umg0QaEjnLcgGt8+1QtnoM4NWbRRwEWyrIX+8yilDL43K/e3BilTVDGsMLwIaWsWGJ
	 Gd6MRyVQVWqgA==
Date: Mon, 21 Dec 2026 19:51:13 +0000
From: Conor Dooley <conor@kernel.org>
To: rodrigo.alencar@analog.com
Cc: George Mois <george.mois@analog.com>, linux-iio@vger.kernel.org,
	linux@analog.com, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH v2 01/11] dt-bindings: iio: frequency: add adi,admv1355
Message-ID: <20261221-camper-starter-ea99c2928c2c@spud>
References: <20261221-admv1355-driver-v2-0-c8e081967204@analog.com>
 <20261221-admv1355-driver-v2-1-c8e081967204@analog.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="sRwNStaXuv0dlI3/"
Content-Disposition: inline
In-Reply-To: <20261221-admv1355-driver-v2-1-c8e081967204@analog.com>

--sRwNStaXuv0dlI3/
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 10:15:56AM +0000, Rodrigo Alencar via B4 Relay wrot=
e:
> From: Rodrigo Alencar <rodrigo.alencar@analog.com>
>=20
> Add the devicetree binding for the Analog Devices ADMV1355, a 17.7 GHz
> to 55 GHz wideband microwave upconverter. It integrates an LO chain with
> a x2 multiplier (8.85 GHz to 27.5 GHz LO input), an I/Q mixer fed by
> baseband, complex IF or IF hybrid inputs, and two switchable RF output
> chains. It is configured over a 3-wire or 4-wire SPI.
>=20
> The LO input can be described as a clock. The clock is optional, as the
> LO source is not always a clock provider: it can be a synthesizer
> modeled by another subsystem, an external instrument, or external
> hardware that hops the LO frequency and selects the matching filter
> settings through the ADD_F balls. The device needs six supplies, and has
> optional reset and chip enable GPIOs. Up to four devices can share a
> chip select, selected by the CHIP_ADD0 and CHIP_ADD1 balls, which is
> described by the standard spi-device-addr property.
>=20
> The mixer input in use depends on how the board is wired, so it is
> selected by the required adi,input-mode property. The baseband
> common-mode voltage property only applies to the baseband input.
>=20
> Co-developed-by: George Mois <george.mois@analog.com>
> Signed-off-by: George Mois <george.mois@analog.com>
> Signed-off-by: Rodrigo Alencar <rodrigo.alencar@analog.com>
> ---
>  .../bindings/iio/frequency/adi,admv1355.yaml       | 162 +++++++++++++++=
++++++
>  MAINTAINERS                                        |   6 +
>  2 files changed, 168 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/iio/frequency/adi,admv1355=
=2Eyaml b/Documentation/devicetree/bindings/iio/frequency/adi,admv1355.yaml
> new file mode 100644
> index 000000000000..f30f1ee6974a
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/iio/frequency/adi,admv1355.yaml
> @@ -0,0 +1,162 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +# Copyright 2026 Analog Devices Inc.
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/iio/frequency/adi,admv1355.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Analog Devices ADMV1355 Microwave Upconverter
> +
> +maintainers:
> +  - George Mois <george.mois@analog.com>
> +  - Rodrigo Alencar <rodrigo.alencar@analog.com>
> +
> +description: |
> +  The ADMV1355 is a highly integrated microwave upconverter optimized for
> +  wideband radio designs operating in the 17.7 GHz to 55 GHz RF range.
> +
> +  The integrated local oscillator (LO) signal chain accepts LO input
> +  signals in the 8.85 GHz to 27.5 GHz range with an internal 2x frequency
> +  multiplier, programmable harmonic-reject filter, and I/Q phase-adjust
> +  circuitry.
> +
> +  Three frequency translation mixer modes are supported: baseband I/Q
> +  differential input (DC to 12 GHz), complex IF input (1 GHz to 12 GHz),
> +  and IF hybrid input (8 GHz to 12 GHz).
> +
> +  Datasheet:
> +    https://www.analog.com/en/products/admv1355.html
> +
> +properties:
> +  compatible:
> +    const: adi,admv1355
> +
> +  reg:
> +    maxItems: 1
> +
> +  spi-max-frequency:
> +    maximum: 50000000
> +
> +  spi-3wire: true
> +
> +  spi-device-addr:
> +    maxItems: 1
> +    items:
> +      enum: [0, 1, 2, 3]
> +    default: 0
> +    description:
> +      Chip address selected by the CHIP_ADD0 and CHIP_ADD1 balls, allowi=
ng up
> +      to four devices to share a single SPI chip select. A ball left flo=
ating
> +      reads as 1 due to its internal pull-up.
> +
> +  clocks:
> +    description:
> +      LO input clock. When absent, the LO input is driven by a source th=
at is
> +      not described as a clock, such as a synthesizer controlled by anot=
her
> +      driver, or a test instrument.

Why would the source being controlled by another driver affect the
hardware description? Sounds like you're tying the linux driver model
into your hardware description.

Sounds like there needs to be, if there isn't one already, a way to link
a device to the dds etc that is providing the clock signal.

> In frequency hopping systems, external
> +      hardware, such as an FPGA, switches the LO frequency and selects t=
he
> +      matching filter settings through the ADD_F balls.

--sRwNStaXuv0dlI3/
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaymDMQAKCRB4tDGHoIJi
0r1uAQCL40JaJiTVpAXbRHq0S0lyvcLjg13x3h8CbLSkLEYtPQEAhgPfgTwUH8xb
qJt95eMPHiDUgxEuXPp2fTgsDUTP8wc=
=7tf1
-----END PGP SIGNATURE-----

--sRwNStaXuv0dlI3/--
