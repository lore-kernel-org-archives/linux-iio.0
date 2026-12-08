Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758947;
	b=YWZPazaX2daaDjlpKMXnAcHYt18sjfo3wiROl13T3N3b8BusHkup+Vf6yZ9uvX1QjJWq
	 Plj3MrTnx7ziZwsBLYOWNZYriNb7P9j5mHbIvNcNoxB4E5jA5Y7oxVOF/l+OILe8qI1Ly
	 NNU0ZEiVbCP1ojGM+Kdk/A3n+XH7LYCgYoIpjXrIQms62HFHu5phW/6AnVSu9vgfJgP0C
	 FT248IRzgPgVyUr1KOyjA/xNK0xMdWYOICvRPhDkCIU+bKjdTMFHrqRrmASLd/v5xgiAB
	 z4A3eC1l6rOAFiZMiswZN6JGPoHabkIjVnpmnERnqZRQARke2DSh7f059+B2qsqsNXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758947;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ceYSInIqMmV6Vn4W1j7g9bWKBmNHyveAeY7QWKr8t3c=;
	b=3hDEaoYqz5kBX3Rs/t1GZdvYVHt6dohWZgAB4N6H1vg+ug95qoH/x6ZxdA4sFThec4Ch
	 i/iaXZMhSlKS17EgC6evrRicZ16nAuIHv2SNu7yAR+yKomQyszwMzt6DawEZc68qbbKa+
	 qXn/J/NNC0//vNHekk6Xkntvp4NEGxy7rOBbG8swOD1p5kNa1www/PN2CsYuo3lG2IhZ4
	 buLATZ/VgB7fpNqD7NlESm0EldUeTWBTe4XMxRtcqj7KEd8RATGlpfhen+jJERDYj9+/X
	 m70zIb3T/QC0xfp3WZHJg7WbumMHRnm9UDsZzjZH/0zZHo13xjXn3g1tW8tw7kLV1FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fFxBJ+Yf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC8C606A32F;
	Tue,  8 Dec 2026 19:42:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fFxBJ+Yf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48BDA1F0092B;
	Tue,  8 Dec 2026 19:42:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796758947;
	bh=ceYSInIqMmV6Vn4W1j7g9bWKBmNHyveAeY7QWKr8t3c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fFxBJ+YfhLSbDEtI6I8aAOU52wqp6c0BumxYTD4tCZgcwGv/KVUyt0hQn+wZoPlxf
	 CFs4dxrdpstfShnpBujiCAuBP4CZEZDrbDN9iYgwWk8+9SgHpeEbfSwSOjaxaiyx1f
	 Pdgp5AKXycFdSnmSpSltbgx98pb11O17k32npPEI+CNkGIGGhk1R6LsXQM+jWha/AS
	 4yISrv/wbHams9y6er7E05HvMJlVbTi5QG/RWfR2CWgZviwG6W/wDROMCdlY87Lmuy
	 Gvn9KFlqYJtmgXncJUQfkWmSMhpWx19mUdtVWR6X13H8GrKUUM9X9NR/e9WRjjeFeL
	 LT+Ym0aQK/clw==
Date: Tue, 8 Dec 2026 19:42:21 +0000
From: Conor Dooley <conor@kernel.org>
To: Damon Ding <damon.ding@rock-chips.com>
Cc: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	William Breathitt Gray <wbg@kernel.org>, Lee Jones <lee@kernel.org>,
	Amin Gattout <amin.gattout@gmail.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Michael Riesch <michael.riesch@collabora.com>,
	Alexey Charkov <alchark@flipper.net>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	linux-rockchip@lists.infradead.org, linux-pwm@vger.kernel.org,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: Re: [PATCH v6 1/5] dt-bindings: pwm: Add a new binding for
 rockchip,rk3576-pwm
Message-ID: <20261208-friction-crabbing-cd2dc56b2358@spud>
References: <20261207123026.2491912-1-damon.ding@rock-chips.com>
 <20261207123026.2491912-2-damon.ding@rock-chips.com>
 <20261207-reenter-headwear-dfdcc44f6ab3@spud>
 <575c8c31-c2ef-495e-bf1f-eee11fbc3b19@rock-chips.com>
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
	protocol="application/pgp-signature"; boundary="4y0kIrOKq3c3FEp4"
Content-Disposition: inline
In-Reply-To: <575c8c31-c2ef-495e-bf1f-eee11fbc3b19@rock-chips.com>

--4y0kIrOKq3c3FEp4
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 02:54:37PM +0800, Damon Ding wrote:

> > > +
> > > +  interrupts:
> > > +    maxItems: 1
> > > +    description: Used by the individual functions to signal events.
> > > +
> > > +  "#address-cells":
> > > +    const: 0
> > > +
> > > +  "#size-cells":
> > > +    const: 0
> > > +
> > > +  pwm:
> > > +    type: object
> > > +    allOf:
> > > +      - $ref: /schemas/pwm/pwm.yaml#
> > > +    additionalProperties: false
> > > +    description: PWM generation function.
> > > +
> > > +    properties:
> > > +      compatible:
> > > +        const: rockchip,rk3576-pwm-output
> > > +
> > > +      "#pwm-cells":
> > > +        const: 3
> > > +
> > > +    required:
> > > +      - compatible
> > > +      - "#pwm-cells"
> >=20
> > Why is this not just part of the parent node?
> > There's no conflict of resources, it looks like a convince to probe a
> > driver rather than some actual property of the hardware.
> >=20
> > > +  capture:
> > > +    type: object
> > > +    additionalProperties: false
> > > +    description: PWM capture function, exposed through the counter f=
ramework.
> > > +
> > > +    properties:
> > > +      compatible:
> > > +        const: rockchip,rk3576-pwm-capture
> > > +
> > > +    required:
> > > +      - compatible
> >=20
> > Same here, no properties at all so this looks like it exists just to
> > probe a driver conveniently.
> >=20
> > Why can't you drop the child nodes entirely and do your pwm v
> > tach/counter decision based on whether or not there is a #pwm-cells
> > property in the node?
>=20
> Agreed. Will follow your suggestion in v7.
>=20
> I think the boards can use /delete-property/ to make that choice, since
> there are only two functions now.
>=20
> For the future: when we add more functions (say an A/B phase counter or
> IR transmit), would a "rockchip,pwm-mode" property selecting the
> function be acceptable, similar to "atmel,usart-mode" in
> drivers/mfd/at91-usart.c and "atmel,flexcom-mode" in
> drivers/mfd/atmel-flexcom.c, where the MFD core probes the matching
> function driver based on the mode?

It's going to be hard to add this after the fact though, because what is
the default that no property represents? The current binding brings in
two modes - counter and PWM.

This kind of thing is why we like having bindings complete from their
addition, even if the drivers don't make use of the features.

A/B phase counter sounds more like a counter mode than a PWM mode. IR
transmit on the other hand does seem like a PWM-ish thing, but how does
it actually work? Seems like something that would require more
properties than just a mode in order to use properly, like a carrier
frequency or similar?

--4y0kIrOKq3c3FEp4
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxhdnQAKCRB4tDGHoIJi
0vBmAP9fJkjTmbJcCum4TZoS3IWNRz6D2Pr+psSEeWLd0iFVUQD+Me0yQ3gDYIi8
qp+kSIH9X2rEbhkiJgHycwLHRPg7zQU=
=PyLf
-----END PGP SIGNATURE-----

--4y0kIrOKq3c3FEp4--
