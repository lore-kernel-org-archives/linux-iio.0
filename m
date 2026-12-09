Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841396;
	b=GbX/VrCfLTfR9iNcKEg109QyNLSApQlQRAPMkUtXRBIDUoPdYpdTlWUPxZ74K9LWhLs3
	 flJih9/WO5DZHnSLQnYTlTQQgduXtoJU2mfJoNiYieSuUAxYo4eUU5etCf9SwUYSDg3hv
	 Dj+06UqyvuYz4S+4mGS6QHKHnbTOdwRkTEYUq+SGNJrNspy/dOSryO6WdVlebq64qdDk+
	 X44KPKCNgxLdAcNIbBTX85BZCYUkBtsLEd81WefFAdWfXQPPH/r7Wk2rQCaRBxZKjB9uq
	 HaRDJs8p39WULrjT3SFdtxY5yWxnyiGcZMdB65BKRSYpfaYyA6QC9W3KKjjvDzgDVuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841396;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xwPRF1SrbxX7zcxZkqScl2m18jSHFs3ZPYIQ3oG+NaM=;
	b=vZkFYiEKT+Imjk1SZj4ckWGbZwfB0Kdo/ekHW1CN7BKnAIcGzcIPhx1TxHCNKMKISkLx
	 JTA2fTKM672ZZ3D3lOpM7PXezEaAXERgLRVt2lF7eEmgxtVpPI5AyxwLRmZg+1bDQLSnB
	 w4SAQb8ZDRPt97Pzv/AmMUwEHhU/eRTGeybQ64BqGOVhkighuYgDYsTZPO3+F2M5QJgbp
	 7+ptxDVp/59DAW6ka+Dj5HUPpzLry4pGz5mOk05ihE4lO6kVB3Skl2EIXB2fuq8GhosaS
	 IVmq3NDb6iZBXUMO3gg6LtR2T0SQVSH3XUafCI0FqC+ELTXOnZ1R8CvgnHJIdYRuLSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5icHI6v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2200D606A31A;
	Wed,  9 Dec 2026 18:36:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5icHI6v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F8821F00936;
	Wed,  9 Dec 2026 18:36:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841395;
	bh=xwPRF1SrbxX7zcxZkqScl2m18jSHFs3ZPYIQ3oG+NaM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=P5icHI6vBa7aB76xFAn5eyFg4T3UCV8tPU8Z8HAzVMCDj3wRgPPM0VpOZ+lgMSVMu
	 DSlrRtNgz/wYLMgzOSaDi++xq8t2LFPmy85Uej9aU0KNVsATMDcpcTtH89D6G/GQ2r
	 CNesdU9x2xl3C2d0tfo7mJYg63gDBDWc42KwC3ry4jW0i5+SNgCHFCsdAwY2gGF+u/
	 lxj0Y4uCM0+i900xJdDqq7jdrhHuW9PG6crHcIl2/IbnSSpyfY93BG8L5kXjjbAZ95
	 W60VnzUzqVNIm/9Vc/t8MzrtSz1QapLNjm7h7Wy7QPpJvC1SPkZNp5BAhar+WW5Z7V
	 1ipEX5xNw6DIg==
Date: Wed, 9 Dec 2026 18:36:29 +0000
From: Conor Dooley <conor@kernel.org>
To: Damon Ding <damon.ding@rock-chips.com>
Cc: Heiko =?iso-8859-1?Q?St=FCbner?= <heiko@sntech.de>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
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
Message-ID: <20261209-reunite-customary-0ee7bb9796ae@spud>
References: <20261207123026.2491912-1-damon.ding@rock-chips.com>
 <Ts7gRT1FR8WjMu8wwO-syA@sntech.de>
 <20261208-sharpener-shorter-987c41b2b587@spud>
 <EaL-0bImRs6JRp2icNWyxg@sntech.de>
 <5eaf4fd3-8b00-4457-99f8-516e9c5f1fb0@rock-chips.com>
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
	protocol="application/pgp-signature"; boundary="i9C4jmq9RCVBsZ/M"
Content-Disposition: inline
In-Reply-To: <5eaf4fd3-8b00-4457-99f8-516e9c5f1fb0@rock-chips.com>

--i9C4jmq9RCVBsZ/M
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 10:35:20AM +0800, Damon Ding wrote:
> > >=20
> > > I assume the case where linux is the one turning on the regulator on =
and
> > > then wants it to stay on during suspend, so needs to pick !pwm or
> > > similar?
> >=20
> > right ... didn't think enough about suspend - that parts of the clock-t=
ree
> > might get turned off - and only the individual clk inputs might be
> > available then.
> >=20
> > So I guess the property in the binding is fine then?

Yeah, it (or effectively it) sounds necessary.

> >=20
>=20
> Exactly as Conor assumed: the PWM itself cannot know whether it has to
> keep working in shallow (OSC/RC source alive) or deep (RC source alive)
> suspend. This really has to be decided at board hardware design time.
>=20
> Best regards,
> Damon
>=20
>=20

--i9C4jmq9RCVBsZ/M
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxmfrQAKCRB4tDGHoIJi
0iHFAP9MCPz5YF/YuJAuCRBi9LUxfKFdIBYClr1rHdsXUeUQZwEAhCZDKDEiCEFB
SzWLf+IkKx2XKdhXEszBAQVh6P58+gA=
=MWt+
-----END PGP SIGNATURE-----

--i9C4jmq9RCVBsZ/M--
