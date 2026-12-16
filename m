Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448078;
	b=mC7c97avfHN9z8Ubu+DFOAgBdqXSVoQs6uMrHCbHhJUAp6z0k//MXyAjavwmjmNbPrx6
	 18UGs3FDguOFLlpOfKockI3QUk8I8pAO5rtuhYXG07ifO9VKkidQ1O6YQYIzmVbAZEhas
	 HQvcR+dJB9//smHfMzxinlZ+NruBP9nlYbh0NXI3s/J4FnDOnvxutX7NkCX5ST8YWDsph
	 nYob3wH0WauOBfwnxY9l6CCp/xTNLRxSqWcemQKnOGxJkLjWTK6wYXp98FCH/WRTXMY19
	 d4jrsKQrXVUgVhQZ/PI/inywK5+bY4qhAHSdLKrrE4CjQMd599+zil3HHQgAGjOWjFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448078;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6jrWoar3mY/yxDU5NexpIQFcmIIbW5t7BvJKvCq4r6g=;
	b=lF2GOTZlYot2hUeDFp4vNFiR0AceeA/uenTcSAKjVedMZLQLr9i5uvKEEUtsi4BV1mxH
	 6mRSzRiGRZDmMsBJzbZ7ox4Bqa0J2mNJNr2reNIEQr4KE1qMrvBXJF5EqPb4mQzu8A+uM
	 emCoeY7pzHUnl5EIZ2VkzAoHHMA4FgF+qzI+/pLZp3HaqAXst7Y7uotXnBJXBqg6GkjyB
	 FgZJe9xsv3fKpWvO5o3Y+eXSdCmUaFTV7f7Chb5Lu6Ak/QU14SVBjVaPl5M6+uWvE/OE/
	 3/e/zPBO2vQ6rOjykjDvuwIXlqp5tFYHwLr2O7Wo8Xakdvt9d/8ZYXBTmnYx0OxJcAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nS2DMOYV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6CBC606A31D;
	Wed, 16 Dec 2026 19:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nS2DMOYV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E96CE1F01562;
	Wed, 16 Dec 2026 19:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797448078;
	bh=6jrWoar3mY/yxDU5NexpIQFcmIIbW5t7BvJKvCq4r6g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nS2DMOYVcFvzvy5N5AH1rpSath57LH1ikfcKMaFW/Knke4aO1lrscQmU4flBzlWAp
	 YybWuXpX37p1t4s8w0UPf9wbOiocqVXlrNaRG6qhSiGUwHmcnD7+DkkbOkB4JtkU6m
	 sUG+RefYBusLWm70MIgMdBiEuJLB8oCCgskZ4v/sYAlX9fsJsK/VgbwpJAzPL7yNb0
	 YNckC75q5O/5YmIEUbOCKPp6V/JQh4trQyh6GL4LJU01juZF3v9HAxLykF1l96a4qI
	 BpLegUQPnyg1z4LV8VkkpS4u8lmyFxjmjqg4G5zGOFSOFgNVWrLEVV3ea5srE2z4T4
	 yDsqb9almynsg==
Date: Wed, 16 Dec 2026 19:07:53 +0000
From: Conor Dooley <conor@kernel.org>
To: Jonathan Santos <jonathan.santos@analog.com>
Cc: linux-iio@vger.kernel.org, linux@analog.com, devicetree@vger.kernel.org,
	marcelo.schmitt@analog.com, nuno.sa@analog.com,
	Michael.Hennerich@analog.com, jic23@kernel.org,
	dlechner@baylibre.com, andy@kernel.org, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: iio: adc: ad4000: Add ADAQ7980/88
Message-ID: <20261216-capillary-detonator-5cb6f90c6a56@spud>
References: <cover.1797213543.git.Jonathan.Santos@analog.com>
 <d486d08820b32588058fd006c5460c1a1a6f639b.1797213543.git.Jonathan.Santos@analog.com>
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
	protocol="application/pgp-signature"; boundary="WHxeJPGxTxoBa5d9"
Content-Disposition: inline
In-Reply-To: <d486d08820b32588058fd006c5460c1a1a6f639b.1797213543.git.Jonathan.Santos@analog.com>

--WHxeJPGxTxoBa5d9
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--WHxeJPGxTxoBa5d9
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayLhiQAKCRB4tDGHoIJi
0l6AAQDfR+5N6CgNpGgNAS/lOC0HTR2B5o8ouWzGcbFx9ZSeWAD+J2lFkzEqP9e4
LRgb02O4QUM/Q4G713cVI7mBZOr3lgk=
=2vaj
-----END PGP SIGNATURE-----

--WHxeJPGxTxoBa5d9--
