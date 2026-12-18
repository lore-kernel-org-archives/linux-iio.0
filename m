Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618935;
	b=bPLzz3pFCeGnDalGwLd4/ECRLsMoMOG2IDWK3Qz/87h+4LfihJZFTicgZNc2Yp+7N7AO
	 khC7Fk9eJz+ViIxcFFEcZmzgCzDoO6M2p+I5p6zkNoniSQKVaFfoCaqqyzg/8aoqljA6C
	 IFZl7KUXhH+nOWlfHBhr28WZa1to3L9G6o1ae2ii+Pc3vbvg7vTsM7WH1B680O+pLhtNq
	 IkHNG+5gYvyHbjQhCBERHauI9H9iJZKeAlKmc5fTzEdGkEpwGj73zPFlptApsrrOr1Ikv
	 KoRi9LyofNGOcYCRHEh8J3zR6O8x7rJZd8ZMJwFklP0w7k7EfiWXAYEUFuNgV5mN/uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618935;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/CwaPhlutVabBYjaAz1kn9jpV5OzLF+yhAhtBvtvvXo=;
	b=PVvu43WlgvuMuEgEZ8+015JKIWh7PbEmleMDhpifP8ztwAY3mKAeY+u58VVf8T5HQ4ZZ
	 3wfCWEc+vv2Q1qvcrzr1C/ylmTyitlLDv8uJPDM0woZfBXaucMysqrQIJB1ybvpzcjlWo
	 iyJfMrJ2n0FYDpmdSdlqnMZ03t5usc6SPCQ1cC5VIiSRHtEpxxO10CkriMKwm7kIDUD+w
	 Hg+IMJ5Bg2puM/s9d3c3m1wjDqD3IJj7jgN58l0m0ch7/KmCo8qvRgfrndsXfpPeVYank
	 COWei4ox/J6BNou+wwuJWTlCvPkS7c8Xj9driaci2WNFsIoaiY+/g5ovn+l+kwqBTGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZxtlt9X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD269606A32D;
	Fri, 18 Dec 2026 18:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZxtlt9X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E0C31F000D9;
	Fri, 18 Dec 2026 18:35:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797618935;
	bh=/CwaPhlutVabBYjaAz1kn9jpV5OzLF+yhAhtBvtvvXo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HZxtlt9XMvtZ2gqG4uA8+n3vA0ZFDZAERF40+PpbGab/wXJ/BgzTwhy61n+hi5+8t
	 ZCljyYs+y7vdU3QCuI9XDQMaiYyqa66fw0KTxrrDt7Ojuo5+/Ay9giQksh3NpIIz1+
	 HiH6VJEof4pdXqFISHCrpYuc/Kq/mlu63OF4s48IAWMNqrbrNjc0B8q8up6q0Aw4/N
	 DqlK8w3gdApxysM2HzF7X5eqKuXTdogmt8zMg2ZUxHJbCnPWUU7QIiYxa82hNVwTOh
	 9nGANatHoY9lU3E+DrrhT9hCWTfFYnnC1Lw4Hx1nTxhOEGx1LgDOa30mIkC5tcO2cE
	 2/hKnzgRakWuQ==
Date: Fri, 18 Dec 2026 18:35:30 +0000
From: Conor Dooley <conor@kernel.org>
To: Janani Sunil <janani.sunil@analog.com>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ana-Maria Cusco <ana-maria.cusco@analog.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux@analog.com, devicetree@vger.kernel.org,
	Janani Sunil <jananisunil.dev@gmail.com>
Subject: Re: [PATCH v3 17/21] dt-bindings: iio: adc: ad4170-4: Add AD4171-8,
 AD4190-8 and AD4195-8
Message-ID: <20261218-same-demise-386ace6d20bd@spud>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
 <20261218-ad419x-release-v3-17-8c0cc98464b5@analog.com>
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
	protocol="application/pgp-signature"; boundary="NESUE9++JiC+14ES"
Content-Disposition: inline
In-Reply-To: <20261218-ad419x-release-v3-17-8c0cc98464b5@analog.com>

--NESUE9++JiC+14ES
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--NESUE9++JiC+14ES
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayV88gAKCRB4tDGHoIJi
0mJsAP9GtMC2HZySXGaTveKxaMnGTHGz2XLcXEwLly3P25lhQAD/eavfdDA77q7Q
uj+0p/ve3cnjDk4Wrc7HrFwP1AGSUQk=
=VLZD
-----END PGP SIGNATURE-----

--NESUE9++JiC+14ES--
