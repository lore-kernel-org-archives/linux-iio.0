Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292841;
	b=T5ROqVjcg2uzUqs1yHDgPZbpGMC24l++uMcsXIHllA/CJ1cAoUOkeVMKzFoZIm0inJ3l
	 TRXtSj1uvzpCPmcV3FiNn9mMkyWsRDTjiNyKDx7ZaQ0UxEWsPoWD+Ppk9hpajGmk1xNOs
	 LsIL7fWeUrFUKtMqqH7F3DGxc+xPnqp1wLyOvXET2L/MszsEw2ZxVlwwoIkWn1wO5ypCL
	 rU1caib5R9dTIOvTtiTFEDZVXZQsC4hzSHfXziNNWAx2BoMY2dXSuW+Tvx9Yc/kr++n3j
	 kHyHoSHk2soBwvwqZxSzdZkTeBNwhQwxb4m2O5yVeIikOmYSUZyfZ6x3oOWpnCbbZNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292841;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=K2S5WaR4AbCFEAxgZ4rIzgnnzWW1lC/b+48fuN+KcKs=;
	b=YfsjNNdGgH9hiGY+Q9t1E44Yr+KdJyh3YNj2kTIXqc316reksZ/6Zf90tWyGPmNC+Xhf
	 0amgiVWRfnkYvWdHLSPa7Z/KuZysBQV2S731NBhiECmMaDCSpwt68h3FbP3WF/Q0jvk9x
	 S9QjXl7TKwE1rxvZKpDKgsyu3amK7s5653tfZ5uItcO+6JsNsKLnUk/cPTTZTu+zJ5EGQ
	 Xkf5Cc9pcIfvWzAJczWkovxehhzCMrM3M5U3mcA55tuzYrakxc2T+vjl1PEgR6tAp83ar
	 7Bb5Zbaq67U8EV2AzpM1fxLu8Erqe9t1vbxupw5dWYmljdNyB5xeak4WdKs1Q4jdOZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMLup+1s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE48606A31D;
	Tue, 15 Dec 2026 00:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMLup+1s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C69861F00936;
	Tue, 15 Dec 2026 00:00:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797292841;
	bh=K2S5WaR4AbCFEAxgZ4rIzgnnzWW1lC/b+48fuN+KcKs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cMLup+1syKBfCehCqB1Oq64k2AoD3LWAnbQVnyI/vV0JeTT/Y4Zkj/iIFkgZhWtl/
	 rM44xhoBbr8ludEGHgBxotsrb8cfmxIVX87JIKy+sAHeOVL0t+uSB3Y7CTRfankSz0
	 bif7SRn4E2Ef68QgisgTbeXWAD2oVVW/f42/Guwv9A/f1MN9HL2Jj1wQjn9vgDyEty
	 RIB6eQ9am/zkb4pLAgekVHMQU45VwtDsLOYWGpLyMqFxM+jwW/xSWKrFeh93F/n/uq
	 OZ/AFp16BwZIWc0FJcJuoZWcZbqLy9JALytg2j95/kRlw2e+eGXYTruh6Xyo9iES0g
	 u7/aty/DS34tw==
Date: Tue, 15 Dec 2026 00:00:35 +0000
From: Conor Dooley <conor@kernel.org>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org>,
	rodrigo.alencar@analog.com, George Mois <george.mois@analog.com>,
	linux-iio@vger.kernel.org, linux@analog.com,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 01/11] dt-bindings: iio: frequency: add adi,admv1355
Message-ID: <20261214-punch-trimmer-b244d2727a03@spud>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-1-4d025b50725c@analog.com>
 <20261214041146.48b5f226@jic23-hlaptop>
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
	protocol="application/pgp-signature"; boundary="OgJhTnpxkiJ/OAip"
Content-Disposition: inline
In-Reply-To: <20261214041146.48b5f226@jic23-hlaptop>

--OgJhTnpxkiJ/OAip
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 14, 2026 at 04:11:46AM +0000, Jonathan Cameron wrote:
> > +  clocks:
> > +    description:
> > +      LO input clock. The clock rate must represent the actual frequency at
> > +      the LO input pin. If the clock source is divided before reaching the
> > +      device, the divider should be modeled with a fixed-factor-clock node.

Also, this stuff about fixed factor etc is not needed, this is how all
clocks properties must be used - it's not something special here.

> > +      When absent, the LO input is driven by a source that is not described
> > +      as a clock, and its frequency is provided by other means.

> Other means?  How?

Now that you point it out, this is rather odd to say..

--OgJhTnpxkiJ/OAip
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayCDIwAKCRB4tDGHoIJi
0jCTAQCzWvG1swCfM//NOlLwJ1dU1Gu9Yui5X0IgToi377aunAEAvR5QSrnDjWYy
+zmyvXQydf/prRWZNB+Pfu6HFlTAFA8=
=Fl2E
-----END PGP SIGNATURE-----

--OgJhTnpxkiJ/OAip--
