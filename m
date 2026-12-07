Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668174;
	b=cyQz896sD+YdvW+wIA9QGELuYBw3Gmntdf6gH7pG1u98rg2ZcaoKCW7oP8H0kk843Q05
	 9AmjIAfYjV8QXUrI1K/UC92cg/aGgJclrS8Z2sJnG9sgIz1FCGRcP39SwojgTd5mB3RTz
	 wvzm2xBxr+V6680Ta55VfV+PULogJPK9Ea4FIWOeVj3dWYarcGhk6z46mz6eeJ/DXuSuu
	 ekiKm0XamylPq8yXr3kAGVdAoFsvmOn5O9AnLsNEHDhfsk0P2WvrAHjbn48+3dFZACZUp
	 CEQ8BnpAbGc7UamsAYqKje5TSb0wEwqIFdcG9KeyvjFUsKW1hybTNlOULDzUBYb7eDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668174;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4x28bgrsT2nzsEWTlRrnJqgbhJXF6msLdFfdq6ijczc=;
	b=zTaDgHTwc/5JdsnQ8iKQLytha6cxUefR8C+4mqNRujgkh3rVtaxeKkQSYaX3jvNCadvB
	 3WnHAdkS5ayxfSxZT3/q5WDUR9jHk8QwZGMiSBukantoHZ7biPhJFpWY2HCsgOwUpBVhb
	 KZVXN0Ea6unS+NoFG5pN+J/gSSicKOd9dubJQwzRmkuPSzNNU08wf+9zX6ee6de4hkS0c
	 7ZYoz0vTfbVs0reqoxf1wc2KbCeHl9tQKAbEE2DTwLdmpxxVBQd2N+gX+2yKMgVQ+N9p+
	 W0sLZCSyyTjcmEJXywdsVvjOyNAzQezjlO227/BOTnlYszoNgAm1RJxIQKtyyKBcscA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1dmRvsq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A5B0606A32F;
	Mon,  7 Dec 2026 18:29:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1dmRvsq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA4191F0093B;
	Mon,  7 Dec 2026 18:29:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796668174;
	bh=4x28bgrsT2nzsEWTlRrnJqgbhJXF6msLdFfdq6ijczc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T1dmRvsqVCmobbwDNZD2mSeIkdlt0dvfM5QlvSjBMEZJF/10TjvTFQT3WIkLKmQ2p
	 a3QLRYbMlVd7FMdtqwm8egJItkcCsIM6LqMW6gbwHCkCLzegcyGxL3KREKMVA2yJkG
	 LtlcWDBAV7poqfyo9SImVnzcMBHSGZW6Lxaq7cjpYD7UNz56SX3tmDFlKUNeQQlu4R
	 WBLeFrPw3gEVzvWa0q0QJxpxBaUy5KlEid9Ldnc6UKhaojf+ARGjzlwzJFe+W9UvtQ
	 7fKONJiyOPb241u+rc4Tt5DzR9atc9JJnZd2CMWmatOs7rsNdlUZZQahonpVJPMAr8
	 rHzC5+AABBiqA==
Date: Mon, 7 Dec 2026 18:29:29 +0000
From: Conor Dooley <conor@kernel.org>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Donggeun Yoo <donggeunyoo.kernel@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: iio: proximity: Add ST STHS34PF80
 infrared sensor
Message-ID: <20261207-matrix-ascent-9553acd6f460@spud>
References: <20261203005055.26666-1-donggeunyoo.kernel@gmail.com>
 <20261203005055.26666-2-donggeunyoo.kernel@gmail.com>
 <20261206003823.6fbfa424@jic23-hlaptop>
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
	protocol="application/pgp-signature"; boundary="n3eMIj+eyOPnBk/V"
Content-Disposition: inline
In-Reply-To: <20261206003823.6fbfa424@jic23-hlaptop>

--n3eMIj+eyOPnBk/V
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 06, 2026 at 12:38:23AM +0000, Jonathan Cameron wrote:
> On Thu,  3 Dec 2026 09:50:54 +0900
> Donggeun Yoo <donggeunyoo.kernel@gmail.com> wrote:
>=20
> > The STHS34PF80 is an infrared sensor for presence and motion detection.
> > It has an I2C and a 3-wire SPI interface, an optional interrupt output
> > and a single supply, vdd.
> >=20
> > Datasheet: https://www.st.com/resource/en/datasheet/sths34pf80.pdf
> > Assisted-by: LLM
>=20
> Convention on this changed again recently.  Now just add a note on how
> you used the LLM, either below the --- or in the cover letter.
> We no longer want a record in the git log.
>=20
> > Signed-off-by: Donggeun Yoo <donggeunyoo.kernel@gmail.com>
> Other than that, this looks good to me.

Commenting here cos I deleted the OP from my mailbox and I am mid
mass-deletion...

> +properties:
> +  compatible:
> +    const: st,sths34pf80
> +
> +  reg:
> +    maxItems: 1
> +
> +  drive-open-drain:
> +    type: boolean
> +    description:
> +      The interrupt line will be configured as open drain, which is usef=
ul if
> +      several sensors share the same interrupt line.
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  spi-3wire: true
> +
> +  spi-max-frequency:
> +    maximum: 10000000
> +
> +  vdd-supply: true
> +
> +required:
> +  - compatible
> +  - reg
> +  - vdd-supply
> +
> +allOf:
> +  - $ref: /schemas/spi/spi-peripheral-props.yaml#
> +
> +unevaluatedProperties: false

This looks like it should be additionalProperties: false, because the
relevant spi-peripheral-props are listed here w/ a true after them. But
that's a nit really so
Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

Cheers,
Conor.

--n3eMIj+eyOPnBk/V
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxb7CQAKCRB4tDGHoIJi
0qT1AQD9/ctsSuJaiGuWmM2Thh9rBE/m5XZgDhofvI4GxeSr4QEA/PiXKMBtaYoG
ikuxpA6v5fgU/sM6dduU3C/VzUqJ+A4=
=fIRV
-----END PGP SIGNATURE-----

--n3eMIj+eyOPnBk/V--
