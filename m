Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798067350;
	b=xF5G4fXIRj4aN545Dswrxx+W4DIdqsjyvVJLpUN9edwbyWP1GBKuLRgkWXQgaJRHQItb
	 EFudfAeZTIVQB+SIFbZGagg2wJwXo6n8yfQqHoPoODL9f5KBFYo0O/WV0EjDspDmG4nKk
	 kUR0HzZui68hbBeQjfztAEZylFQ8P3LTiMPVIld7CUeqXIILcyH602D/LXmXCRNiaYzBo
	 ANouRGGasQPUMEn04+DbmDcok79JtoJapxR2qXQO/AffFOsIStVi5+oeJxYbs19dAYTgA
	 ZyTayGNsagmfTM49a7sCsfy8C28BY1Zznr1PjgZqd3TLoed8+xWBOtb7s6lThQbywUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067350;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=L0lQvLhbW1irxr4UhKGtwChiCqAHPsArxPALaj1+iYg=;
	b=oskvqdWopeLvLkKdYZEQtccAUs4jnpQHFhR7AdRYtC2bvQNr1VLjWuSE+/lFXCo5i91c
	 XSTzPiu7kzLvZIrsgX51SUOvHuqiOOH5vpYlW9ZTq2IGbFg4QbyrS8o9assRiAExYjUWl
	 4n3ypZ6KzDXY7GlYktC+f+eIrr1s+pomLqCjdyD6EeGMYsfNfYArR2YN68XG1I+/lSRJn
	 i6DMGhxbXraGJF4wBZD5cFCYHwmh1+HGzaQsXN0QBBt1LYwz4fUHLeT41/kbRbg5h7TBk
	 o9mlHQuwZsbSznWyFtKNTlkUMbLi0XKwt0IsytXon5z0qOYyEkXnCAj3UMTO/utq3mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0nyARWW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B1EE606A31A;
	Wed, 23 Dec 2026 23:09:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0nyARWW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D0701F000D9;
	Wed, 23 Dec 2026 23:09:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798067350;
	bh=L0lQvLhbW1irxr4UhKGtwChiCqAHPsArxPALaj1+iYg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=n0nyARWWoxri4oJ/a+Lml00MbMSv39xUcCvsQWsb2j0O/y+Tleqf8NyKoKqpxGNCn
	 dSJicfG0RebaOwLgQwFX7ykoRo/B4d/AWQyxNlq6c6vuSZQhgqpeBN+zL/bzEr6zFq
	 DLNfyCpxnxEi3TVA6YmC2yNFl9bNSpQE8q1htKmPxTXYGBnwEcuTWTufvVjZCnAPro
	 bKKw0xKAJ20DhK51AOdt74P3bajBv3mfu8hGkYqZsbxI1RqljGkvjZ0h2gGAg1VILM
	 cgj+3Z1C9khfew/mVdj5u0byDuWE1r/zvxAHwwhlE4cTZEIMR6DLz4idjC4r9R/TxX
	 UPLZGP1Cb1tOQ==
Date: Wed, 23 Dec 2026 23:09:04 +0000
From: Conor Dooley <conor@kernel.org>
To: msingh2127@gmail.com
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org,
	Nick Xie <nick@khadas.com>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Subject: Re: [PATCH v2] dt-bindings: iio: adc: amlogic,meson-saradc: Add
 Amlogic SC2
Message-ID: <20261223-magnetize-snack-2926ade141be@spud>
References: <20261221-sc2-saradc-v1-1-f442aebbc00a@gmail.com>
 <20261222-sc2-saradc-v2-1-4ed21f1f5039@gmail.com>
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
	protocol="application/pgp-signature"; boundary="bnxcVptLYdcyVkFG"
Content-Disposition: inline
In-Reply-To: <20261222-sc2-saradc-v2-1-4ed21f1f5039@gmail.com>

--bnxcVptLYdcyVkFG
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--bnxcVptLYdcyVkFG
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayxUkAAKCRB4tDGHoIJi
0nL/APkBZhcDPM+NvUJYemp4kiHTXN4pr5ZEhEhFmwCyZ+v95AEAqNKsCY0kVZvW
2wAIGP2G/RVOxMgCcJXw/s7QL6cN3wQ=
=7ZiI
-----END PGP SIGNATURE-----

--bnxcVptLYdcyVkFG--
