Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361982;
	b=XJoyiifYy8CLWFq045dMJA66HXwHAgYHilhSkTJLwdK7E5/hvCBhDZLfp7GpU1/zWWe5
	 b5vHLIGeKxXT/NRCsLPvYY44MpsC7YKV1ZTFzrELLRjryVVWxKNSabZazv+pSDt0D42dQ
	 rAiF0h1ODKUi1pN4N2OY/fi6OLulcegUJMuBwfYGwjfLjIpDZcBZ4uyeEm4sN1O4nF6gp
	 EcsulwHKZBufNbK5XtHTp/aCLuU4RjrbKdT8MPQtf++zhYJmcy0jA1zXRSDkQATFmeaXK
	 PvXUcPMu133YkTynEECrHS60DTZbjvvmuxB+XDmowoRdXo+6t0R5DiaWBlANwmxyKUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361982;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zQHhk0jS8g67kZiLjbX656cUwAmIsctWM1A5Qg7lBz8=;
	b=d8YHIISlMO1uKtTPp7xhkK6j06sXT+tzAEKR95ogxzRBhorlkBxFY5CMklsMTWt33fC8
	 1+b5makOT/8BSxOuV5fGL1qWqTpd6jdzxQUmO2YJXm1//JcrQopqsyASYM1L9KLIaheNX
	 P1gsp650I3lRVg9mG1IsCeJBMJbDQs/GhvEf6Zkqqi470FqiaukNKO3mg8p3nZ4A+vWR7
	 SmUh3Q2Xasm0MCtJJP4dtBjzuRjopDzRcq3BprwQTvv8W1spVNwiqay0TTFbC/qSOddrG
	 GXg25kcHzZohdOaBlXVLG1dJFioQvc2WX0cSEId6EE5wVYFa9aKZti3q0GFW2PZY7iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PK9inmB8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BD0F606A31D;
	Tue, 15 Dec 2026 19:13:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PK9inmB8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C2671F00936;
	Tue, 15 Dec 2026 19:12:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361982;
	bh=zQHhk0jS8g67kZiLjbX656cUwAmIsctWM1A5Qg7lBz8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PK9inmB8fH8bWY0n4SnTcouFlNgiVb1NaisT4cnSSLSoLDSiVroVa0lW9ybgi9vVW
	 X5Ys/vkN709zqZgvWuNkGm52Gx/6V9bE90eGGGoGcmsulxOHgOFNj2Fo+HVyEF4SLO
	 XWRm0cPp9kDW3EzWIFDkhufMc1GG8+d+rTko8L5M+avWt8iUNo8ixubugTiQN8xgpd
	 zKqXPTIjhFFT5wFrrYv1e3yLufzy/EaCWLWolXsqXFgDY58Mg/6e60Pq2xuq4eQ+v3
	 Rix+lZyQ/ODoHjgZdSykkcnXtX6zhT5Sroj+S9ZuGgMcQGDSgoyEHMJCZG7pefEsSY
	 D2fHPK9uIDG7g==
Date: Tue, 15 Dec 2026 19:12:56 +0000
From: Conor Dooley <conor@kernel.org>
To: =?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
Cc: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Juan Yescas <jyescas@google.com>, kernel-team@android.com,
	linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Vincent Guittot <vincent.guittot@linaro.org>
Subject: Re: [PATCH 04/11] dt-bindings: mfd: samsung,s2mpg11-pmic: Add meter
Message-ID: <20261215-luckily-abroad-fca7305636e4@spud>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
 <20261215-s2mpg1x-odpm-v1-4-4e28d6b77caf@linaro.org>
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
	protocol="application/pgp-signature"; boundary="poc8NzjJu2KKVWlB"
Content-Disposition: inline
In-Reply-To: <20261215-s2mpg1x-odpm-v1-4-4e28d6b77caf@linaro.org>

--poc8NzjJu2KKVWlB
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--poc8NzjJu2KKVWlB
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayGROAAKCRB4tDGHoIJi
0oqjAP97XGEtR9C92HOh8KEBgWuk6bAjD5WxpkgBNvjhqKEfBQD/RYVyGuQ5hW34
4esNKyUoLo59G/D1G0aFJINCCVy2vQM=
=rgkk
-----END PGP SIGNATURE-----

--poc8NzjJu2KKVWlB--
