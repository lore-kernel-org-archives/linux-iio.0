Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839739;
	b=K+EFTqJfvWiJ7+xTXmnYnMeUOnVRkFH5nvqSXq9ea/I0RNcC/jqFyrqIQX8IvpC/3//V
	 mYTBXQTXSOpNlu5+RXmfjPVbOJUe1t9mvSD6nXGT5tjptixUnNFkBrzQl4dyA6nkPugqz
	 kUsu4mNZqUVsH06Wn0IPpVkBEUpCytcZ51Z7JiE573MVQXb17JuklIrJT+Ly8+EE4cCaD
	 i/zta/7C6q6Ss1dSG0YyDKsDMWH1VtbobFw0/czLzY/5FML6bZHd/PKGGx3187ONbE+Wt
	 eTKwBVlEfvtfkvABWFaekANZmdy/O9FQ2PXMIAMIofJTC0dSC2vN8LmiInnT3SJZH6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839739;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xYhWsRDx2G0gRDeaHuPUlojm3UyZh944RAUTYEFlReI=;
	b=BA0sxz0oYIo0G2SEBt6kJU+yipM0ngGzIh6SJjZugFQKn6S6KrcX711OkT1Rt+kyA/qk
	 G2OK5h2DRrkNsMfC3yrKthsRDM7dSJ/in1qYCr/X6IxWgYQ+ZtQCbc98VKXb5UVcWcGBt
	 xCywuD023zQT+VV0cVZbve1ce7dyjj1QJ0zTzDfLo2p44VvHK9MHN+lJUwrHm/P390lHn
	 D02vFkBmX0LV4ugHW7H08r7UYLuruCiy96Znrpss5qa987vz8BebR2G+NZl/NlZpSwq4K
	 AFjk4SYXylw3C3ZLfGZ4Mm6LRvf7dLnMw3bNI1sVWGwRDBr19ciQGZRqj5Sqi6c/KyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FT7L+kOs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD5AB606A31A;
	Wed,  9 Dec 2026 18:08:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FT7L+kOs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8852A1F0092B;
	Wed,  9 Dec 2026 18:08:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796839739;
	bh=xYhWsRDx2G0gRDeaHuPUlojm3UyZh944RAUTYEFlReI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FT7L+kOsgP2tHTEJJznslw5uc5SdQtGOQhl1/a1aHxWDQZCWcWU4OVrjYu+S8cGZg
	 FZe9IbcwXrgwLj8JUdzaZ89+6ysQxqQh+lB/Reu2fbITVl7OsDzwW3XvjGlZs5EbjE
	 Ysnvt5lJahKv4JdcECWKF29qFqYUIxjx5tuWJxqYoeW/ucKmxmndx8KaOz76JrbwCj
	 0oN9gy9tPra/ckPWhf+a5KkXdYcC7N6UMG85Oauomt3A4YI9osoq/kbBTKEUT3VlQe
	 PjSQrZnLrK1Nbp6cQo+SR3xaTT9mxduJDj89lIYYob9T5NrlCtzYtFMz6ISlc/g0Rc
	 DQcfe9WkglEQw==
Date: Wed, 9 Dec 2026 18:08:54 +0000
From: Conor Dooley <conor@kernel.org>
To: Janani Sunil <jananisunil.dev@gmail.com>
Cc: Janani Sunil <janani.sunil@analog.com>,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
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
	linux@analog.com, devicetree@vger.kernel.org
Subject: Re: [PATCH 02/18] dt-bindings: iio: adc: ad4170-4: Restrict channel
 inputs to valid codes
Message-ID: <20261209-unlighted-stalemate-07cf6697fb6e@spud>
References: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
 <20261203-ad419x-release-v1-2-18578ab50524@analog.com>
 <20261204-unlucky-semicolon-28968a3f3301@spud>
 <fd9494e7-40d4-4782-967e-dba59a000f0e@gmail.com>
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
	protocol="application/pgp-signature"; boundary="oD2XsDUO7FwwXl0r"
Content-Disposition: inline
In-Reply-To: <fd9494e7-40d4-4782-967e-dba59a000f0e@gmail.com>

--oD2XsDUO7FwwXl0r
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 03:16:06PM +0100, Janani Sunil wrote:
>=20
> On 12/4/26 18:44, Conor Dooley wrote:
> > On Thu, Dec 03, 2026 at 04:19:42PM +0100, Janani Sunil wrote:
> > > single-channel and common-mode-channel select the CHANNEL_MAPn AINP_N
> > > and AINM_N inputs just like diff-channels does, but they are not
> > > constrained at all, so any number passes validation. Likewise, the
> > > adi,excitation-pin properties accept codes 9 to 16, which
> > > CURRENT_SOURCEn I_OUT_PIN marks reserved.
> > >=20
> > > Apply the diff-channels constraints to single-channel and
> > > common-mode-channel: AIN0 to AIN8 and the special inputs 17 to 29, wi=
th
> > > no DAC output on devices without an integrated DAC. Restrict the
> > > excitation pins to AIN0 to AIN8 and GPIO0 to GPIO3.
> > >=20
> > > Fixes: 1b3cee41235b ("dt-bindings: iio: adc: Add AD4170-4")
> > > Signed-off-by: Janani Sunil <janani.sunil@analog.com>
> > Doesn't this just get mostly undone later in the series?
>=20
> Patch 17 does move most of those constraints. It keeps the same limits fo=
r the 4 input parts and allows AIN9 through AIN15 and AINCOM on the new gen=
erics.
> Patch 2 has been kept separate so that it can be backported on its own. F=
or example- the existing binding accepts adi,excitation-pin-0 =3D <9> on th=
e ad4170-4, even though the part does not allow this code.
>=20
>=20

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--oD2XsDUO7FwwXl0r
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxmZNgAKCRB4tDGHoIJi
0uVYAPsFCV+x8DZzuJY7YSBzEPXK1/5MIjtR5Z9s81WFtRlhuAD+IebjndIVYxCU
vZLAiNzmKcml//i7N5u+5NEkYrNHjwo=
=lNxy
-----END PGP SIGNATURE-----

--oD2XsDUO7FwwXl0r--
