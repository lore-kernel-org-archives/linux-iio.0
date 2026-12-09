Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839511;
	b=RntGREIGhOgKuzECqfv1r6L2bmpZbINpPO9S3ug9SyIintYMMRzp4VdF5UH3/mXW355F
	 5PnlZJ94kVL6WNXDJp0/g6BcHWz6qv+nHroOGTw5hVmiyRrErJ6GECVCHCXRXt82rxgHL
	 BbZL8sUOP85+zAdpBR4OLTL8UGDFUXDxWiAdzWhPdzm5LvXrDRngiSHAKL83hoXDPxHBa
	 fmIjR5NAn6pV5BDnVy0QpV/jpi+n2w5MsYKw8ny9i01EE1Ht26BmU0t3b4ymYYIMRn+JM
	 J66NTIJK2SHuapJq85s8c9fKsR1CHXVEpoJx2kzJL6r3dR7QHwjPC94XBOMn5qOkquQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839511;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rtvAHuGMtgSo6ofwRgoz5/epJlOn5oVOyF1izQ/T/OA=;
	b=cZoK9laQzfmiRNTIp6LTvo+OqHckLAAum2VGiFnspKWB/Ip74kx1ZUHIWUMlH+b2ch2F
	 BBcPPx7OwQi5OQlKMF+SRUKkg+BzXBlxstGZhuDhSeWTsTbvdWqngKo5LNPOziTseBknL
	 7QGHc9SZ7q+rTZvqjI8jvGHm0gq9dPILlfNBES/cEyfHzw8yhLGl5sFDEGdsNyK4lz9Dv
	 xYVlbMo5NVjjEyowngqiCtwHWFSUUU+2IbgyYjDRWfEdpFaUgWpvcBMffZQ5aAJerx0/y
	 Rj8vE0OKD61W7rSnhrtxxPBTn198z3h0o6lsfiEfIzEa44HQ0SxehJjY7AqxPwPz6kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FL9mjvnH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B3E606A31D;
	Wed,  9 Dec 2026 18:05:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FL9mjvnH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99D8E1F00936;
	Wed,  9 Dec 2026 18:05:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796839510;
	bh=rtvAHuGMtgSo6ofwRgoz5/epJlOn5oVOyF1izQ/T/OA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FL9mjvnHmDoTkhfKbsMcHT5yBOTNFHmCWIfhDf/hC0zUFVWjoJPsDVEnbZd/vy8yt
	 c5IX8jtj5U6TMe00yIVBO6mZtDUk0QL67ViLoK2d+aqLxRA9u79St157z8ug77Q5W8
	 RVaokwoDaHeaNNYdu8qeB0Dzx7o3MpOfXPVU2GrkgDWusJTJX1a3PsyKmWeBsK5Nhc
	 oisLa5Ju3Ma2Gdq6NU0xSFZipz1nobGN7O8iMJcRwspdOLQf6ehgW+2d7vyAmKK90p
	 bWYz4G8B5gbBI4KT2eJzCPAFnWbCgx3zEGkGEkx2eQFUgSAZMA+oJIjabspG4Ms45b
	 MfubaB4VXKDmg==
Date: Wed, 9 Dec 2026 18:05:05 +0000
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
Subject: Re: [PATCH 01/18] dt-bindings: iio: adc: ad4170-4: Restrict AD4170-4
 only properties
Message-ID: <20261209-cleaver-camper-3ff0ed6b7857@spud>
References: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
 <20261203-ad419x-release-v1-1-18578ab50524@analog.com>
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
	protocol="application/pgp-signature"; boundary="YjaqSsmDFluTwfIi"
Content-Disposition: inline
In-Reply-To: <20261203-ad419x-release-v1-1-18578ab50524@analog.com>

--YjaqSsmDFluTwfIi
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--YjaqSsmDFluTwfIi
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxmYUQAKCRB4tDGHoIJi
0vSmAP9nLa7CswMd6FMO50Wi7+DyeOqzGXdAoPT7NmKduiNHtQD+OE+bGhgSvvpW
rrLsTsJtmPn2XmawyZ2+dq+hLw+qwQ8=
=cFzQ
-----END PGP SIGNATURE-----

--YjaqSsmDFluTwfIi--
