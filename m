Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406135;
	b=bXDK/a8dU1ERofFm2EwwL3P/FkOHsGIliiPcUm6chZSQUlA1VUf+wdwBl6bN8uIANUhJ
	 I274J7L54wZjw6mbHrA/33yd15Xjl2ybiPtgJO5hqSFRKTfkc6dSuRtFBP0GeGj0zAZia
	 ODUmFfsC3cgyuebM72DRNzaFBKN0ii7RknIHszvpDbfKiTMqjctOC55KgZR48lkVi6rBV
	 k8ibB4EIFmieYPp6PeYr/haSVvNKm2J+3VELnNr9hB1fY17TjZ1aTaCq8Mqk00pn1Ucpr
	 cl7W0lwiJvYe/i/6e9mSSzxtlQiKlCxOuLaA7ae8z/a9MJrCSAFUlJeLBpr5r/r57Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406135;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ISb69bn+daci8lSj8ujaNChx6tR/3g42DK1Cg3ESQo8=;
	b=yMJ2egX2PFycrgIzWavM846wB4wYK1Enxs375y0N3XhdANA7LxosJXfRhC1h9TK25ile
	 XWQsKmG9aLhAOXKvd0AsN5PUr2f/R+cNuO7+D8kynH8+mbFs4JG8S8y2su9nrLG4b9Rpt
	 Al2ZBOWlBSHjVU/L5a29Az2E+JcIrbwzx0iXOi50zWjR/MEeaW75VuwB3NcyXMxVtWX7E
	 qr0hHJSnmipYvEEYQORxRG6LA0yE3+AZ3cSVs+813ypgr4omIXO99Z0cZBRCKHvMyjmsz
	 8Y9uch0tN1k3famfH4Mt9u/4FsbIlnxkFoRlgu/dRehxb+SP/35FLZnEeaI10yHrjNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XakpFpH/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A6E9606A337;
	Fri,  4 Dec 2026 17:42:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XakpFpH/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDC661F00936;
	Fri,  4 Dec 2026 17:42:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796406135;
	bh=ISb69bn+daci8lSj8ujaNChx6tR/3g42DK1Cg3ESQo8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XakpFpH/uwO5BrJfdbgbj8kyjiffazbHMxY+3yukHr8G7DrD9++Jg2Suutqd4GlRZ
	 kV5vSz7KHX405yE8vcsm+kBtKinnt3qiGCQvOtbA8yBu3ii33Um6MGMREi4F4Nnkqp
	 GuvUGrIqZIQViPVnRH38+8SRm1vDbWaN/EL3GCSADJQAH5pKn7ztN0istwoh6Un8SN
	 Sl5RwwLpK4AP2RfT1gyRxUyvzvoShheKamivuLPM+GeXf91GVVthSfpyxLwXJq/FF3
	 Vb1FPh1V7pf4YamEYtGFQrCjo8St4D4cgN0JFSKZqZYPTAnhAUgtGSmYK59C4R9+ds
	 UYK0dGsWQ8jRg==
Date: Fri, 4 Dec 2026 17:42:09 +0000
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
Subject: Re: [PATCH 03/18] dt-bindings: iio: adc: ad4170-4: Allow running
 from the internal oscillator only
Message-ID: <20261204-tumbling-vigorous-5a4174ef3ae9@spud>
References: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
 <20261203-ad419x-release-v1-3-18578ab50524@analog.com>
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
	protocol="application/pgp-signature"; boundary="hU9mvw71N1MNsZk3"
Content-Disposition: inline
In-Reply-To: <20261203-ad419x-release-v1-3-18578ab50524@analog.com>

--hU9mvw71N1MNsZk3
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--hU9mvw71N1MNsZk3
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxL7cQAKCRB4tDGHoIJi
0qv3AP4g/AyaaMKgVfpZeoy8p2+ggasi8V1FCV9e1ldaH84YXwD/RvbijTdeaXpv
aOlOlstkhCkeEb7wiR02gM07gn5ejAI=
=p46R
-----END PGP SIGNATURE-----

--hU9mvw71N1MNsZk3--
