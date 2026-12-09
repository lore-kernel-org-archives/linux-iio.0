Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840518;
	b=NYcwet8gpbH1kmss1/J71AYlMJVwD/UfJYA8I68Bri3Y6ZTbRd7EYa5EP3qEVn1yRIbR
	 LDByuBQpVxp9QxZOu06t9d3DIYoqYh+y0+XpHtMPBKnW8s3kzQJs81oCOU4kBNUusT0uC
	 QvahHGiNDCY8x35qZrc4Huij6Vjxtkn2UJ4cUKjmBsHFqvsLVIaN8Tm1k6tg27Bs+922H
	 i6rl7bbgbnkWTJN0QO1lwp7CrWHjaaMpIQ7gG8zPaiEJflMJwJQwI4cehcndnT6kPLImr
	 QOkQAG5Mhm85uEaQc+TQT0ugC6cJwLWRZp98XTDCh3ugDYcS4jyRjxEpssEIbyiXe3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840518;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Wx+JcaA6CdWWyTXbnWpeQn0unA9kKQHV4W59RCZ5lXw=;
	b=rEAj6qIZ7CTwrfUa3jZGLF4vul/87gfl9DDZ0q5EB/ZLIJYPZGpPUILzPK5B8y3rJofE
	 JDRFzoUah2MZ+2mgEwKMp7iyf4GyBD541QT96UO6uYSioWBHd4RKQXrDnSrbL2psQwRFe
	 vhc/WnZATdi3tXSBYjNpk4rxMW01qSK+CBcXP0ALIad5iFw/u9gGuI4Ohtm7gbXy7wQM9
	 24r8UZZtMcge1ag/LVaPkMEljUw4yRe6JrZPSVxWGYKxZbt+K3v+gn6Sd3wcVqn92ib8e
	 EjJ1nPg/ca6ixlWiIJ9x5s7P6TGV1fo8qSEfpS1p+/PopzeHMprQbJP48QAYKo++x0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="V/92+SvD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20C7A606A31A;
	Wed,  9 Dec 2026 18:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V/92+SvD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 469361F0092B;
	Wed,  9 Dec 2026 18:21:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796840517;
	bh=Wx+JcaA6CdWWyTXbnWpeQn0unA9kKQHV4W59RCZ5lXw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V/92+SvDXozttcmdI8fL0X4q9rN1KsEWxr6xNkv5ozuzTXSRXJT5ItBvk+aiFYkY0
	 JDvlp2P0TyGlkDrMAfwc36d2ty+ETIhQqBcb75pd+KzuiLXjEPlbelgL24eSOT3lqm
	 FtHJaZ62LntEgfqCYaOylhACmdjMLww23q6e4NYN/trKlOUGy8jdogGQy2VOZTHcMc
	 fzKPbcXFnUlBwpPWKVIXklSPSanmv+CANZY2vGYCVEny5EkfMiFedJEiolgPTwG+Vb
	 1WRjtUcmEdZn83Z8aHsx0dcpZ9gVyr6GR8LUKlRPX18xZtimq96S8aE3y6LTceNT60
	 RGxlKXaz5Mk8g==
Date: Wed, 9 Dec 2026 18:21:52 +0000
From: Conor Dooley <conor@kernel.org>
To: Matti Vaittinen <mazziesaccount@gmail.com>
Cc: Matti Vaittinen <matti.vaittinen@fi.rohmeurope.com>,
	Matti Vaittinen <matti.vaittinen@linux.dev>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rodrigo Alencar <rodrigo.alencar@analog.com>,
	Joshua Crofts <joshua.crofts1@gmail.com>,
	Kim Seer Paller <kimseer.paller@analog.com>,
	Ariana Lazar <ariana.lazar@microchip.com>,
	Janani Sunil <janani.sunil@analog.com>,
	Angelo Dureghello <adureghello@baylibre.com>,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/5] dt-bindings: iio: rohm-bd79703: Validate
 vfs-supply
Message-ID: <20261209-untaxed-stamp-e5f4068965fe@spud>
References: <cover.1796797097.git.mazziesaccount@gmail.com>
 <463f8c85d52bd6e39f725a35325886672490be58.1796797097.git.mazziesaccount@gmail.com>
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
	protocol="application/pgp-signature"; boundary="4Rrx7xcEi3SaOHvo"
Content-Disposition: inline
In-Reply-To: <463f8c85d52bd6e39f725a35325886672490be58.1796797097.git.mazziesaccount@gmail.com>

--4Rrx7xcEi3SaOHvo
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--4Rrx7xcEi3SaOHvo
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxmcQAAKCRB4tDGHoIJi
0juYAQCMRU3xoTbruMqQWYtRm3CkqDXtw/xfajTRr80WBI9DFQD+IZInTQmCAy+Z
eZ7p1X3LB6JcJOUIYPWAYbdGakBN2QI=
=A5xD
-----END PGP SIGNATURE-----

--4Rrx7xcEi3SaOHvo--
