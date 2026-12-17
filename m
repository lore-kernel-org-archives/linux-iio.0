Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538518;
	b=LWE8n++bqB+lqA5Hw+zFytkHPhaRc9C0dZBe72z5oh9VL5l6HMMMHo7xIN+BzCbNs71j
	 ldSu6yALyO1BdiNAUDO7m7CLuG6dkQxsKpWomUBXUFZ04IPR8FBMhFe2EtFp/v28S7ljJ
	 tTxoA5NhwAP7Sk/ijYEvesOliv0pquEjrDAxaKucIM8QBl3ASAPR+fibIxG8xeaXso6Es
	 DKFkxQY6eZK5juJjMqt5gSeuGVxBAozOofxjOkaGoohGgKD41EQFdWJ73R2+y+bWggMio
	 To/GKyoQK34LVGzXr7An+uK4L0OWJUjQel/xFs7MgorFwL7oH/jfdGr45M++y43x+MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538518;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=M7h9rkQhN38JFQFHhyP1V9SEl40/Rj/gDv8C3yOA8TE=;
	b=qxd8JLPm5vNAi+R+6ZRh+gmWbGP3dXDIndbmPdzGys50O+wZF+ANR4JRWxTHgDPGrvGl
	 cX6vwPktZsszkkOD2eCAoqqvHPzKYUCptmJ+ahm19yZp5iU3gvUa5C4iSBqucjLLPu7nT
	 ksGL7E2KsoaxRUQ6JKaxJ68P06w28If/esSXJSL//AiZyxABaDmxzPAUhBJCGzfz3Tmz8
	 qHF0xCXJg9NisFAuSAcTj51kGfNaxF0N8wR0SMl2TXvGPqO31Z8F+HZqlS6eXefhHguSl
	 KEhP91nQK5kwUQp0NU92aylecxgbAPQE7EYq2+wGbhAJJvrj/JIfeYwemxD/hKYgbtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oADkaarN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F670606A329;
	Thu, 17 Dec 2026 20:15:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oADkaarN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFAC81F000D9;
	Thu, 17 Dec 2026 20:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538517;
	bh=M7h9rkQhN38JFQFHhyP1V9SEl40/Rj/gDv8C3yOA8TE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oADkaarNhS0cTZ026sl9XP9vawwpcL1YRFca/x0NVNvefp5bTJyagnbC5ENifB1VJ
	 mtQAmLnJaam3TAB5oicXmuDWbrW4N9iDj+rU6P4KmKdpMcQvyugzsJ2knNkLEWi5Ea
	 pnJ3qW3dHCTN3X3Ortnu6Gz2DTALNbzq3J+Tlb+/gqfyp6ljL4qx9Ec92KO3oBvJSk
	 BS9wcdrcBSLFu2ZqZImrElCXDsUn7VKJk8ibDWvb4RRvnNndUqqyXNsCFKazYvwLo2
	 +16DZlHNd4fGTuYOgLEEsVmlAC319nJh+TRRsVrBe6bW9KaNuxF3fABg9WGE1qbPer
	 xJn06JyYaCT3w==
Date: Thu, 17 Dec 2026 20:15:13 +0000
From: Conor Dooley <conor@kernel.org>
To: rva333@protonmail.com
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: iio: accel: kionix,kx022a: allow SPI
 properties
Message-ID: <20261217-splendor-prowess-52cb1ab8ffac@spud>
References: <20261217-6768-kx022-v1-0-490d0ccd4c57@protonmail.com>
 <20261217-6768-kx022-v1-1-490d0ccd4c57@protonmail.com>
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
	protocol="application/pgp-signature"; boundary="DfRTZXuTSDYDl1n4"
Content-Disposition: inline
In-Reply-To: <20261217-6768-kx022-v1-1-490d0ccd4c57@protonmail.com>

--DfRTZXuTSDYDl1n4
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--DfRTZXuTSDYDl1n4
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayRC0QAKCRB4tDGHoIJi
0m7EAP9SfjvvxGtRbAk+Q9FLpZAJ1q30mfH8yo5saul6P0T8WgEAtuLlrAXJZs13
lTlyIGLTf4oOahJ7tJXnySALvpq9Kgw=
=SZhi
-----END PGP SIGNATURE-----

--DfRTZXuTSDYDl1n4--
