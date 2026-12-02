Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796236007;
	b=KkOfy6p3l/jxoh15hQnZYTViEEnq6hQXYkl399n+ckMrXfmfdv9c2ucHcZ+0ju/BESvq
	 YLK36Kl6I60WcqW04LrskAK+LOLgtmBLSNA+QO3Ue59xOKh2SM9bTDOohU2ENI++ToW/r
	 caXymvM8e20Oshj5+2SjJUW6DNyYtsSzdRPCtHW2abbn87L3YqW3ao4+/ZzehZf1hd+0N
	 nCaRZSr7Tcki3BK8QQNJ8Z37laY2CWJkGkhnEvpaO3PXieyanS6udM6yfzvF1EKN+2LwR
	 FfK19sWYiZ5Jjix5vg3vacW10irdTSMCip8vrsWXLKuidh7pkucxIZWzt7yWo7UHEGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236007;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Y2eMZafeIBMm2gp3YvXq7VzVEzrezQG9bKUVewKmog4=;
	b=LOL3V3qUBsL+5URFPmSk+E8AqPpQlOb2KrA6MOMbgyxQiKHFAKjQBH5rymqruU/TTs15
	 w22eXXhZwwv3PrGJcmk8P2ykhZt95Ey75XjMP3sbSajTqIcC9ltlAw5h+pF0Izp17kdzF
	 X+ERW3PkT9SPwrWhYnL6TGSA6OHuwIAN+J5rLwlS2KtzVGI7Y4DHdiJTbh+AugjfBC/Lw
	 Xz9WD4Uwuk62wxp6noR44ZpOmOgJu7gt1OTr4/zvLV8Zovm+dzLn4u9JlP390yR1No6Ab
	 Pg9zEXu5QO0GpDk7205aWOLtqTZEPfFyN9Ty8aD51O7bcQxuPXadj48maFmxrn1ytSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=byMV3bdY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C937F606A322;
	Wed,  2 Dec 2026 18:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=byMV3bdY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5DB61F00899;
	Wed,  2 Dec 2026 18:26:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796236007;
	bh=Y2eMZafeIBMm2gp3YvXq7VzVEzrezQG9bKUVewKmog4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=byMV3bdYBGtVq6dPRwerIxnl4+SxpXKVc5RHN/rbFrY3Y/D+3nLjIzNzfX2HhnEgb
	 hv7hg77DHtxgLl8YGduvIbCC/aK4vFP4gQWiVrQ80cu/s1o5FFSI/yFz7y9eiSna0k
	 LBYPH5ZvgO+CFoLeGgcex2NMSgY7xCD3lacCQcTQCmrusDsBYRa20gb+Zktis6uYxn
	 VW3fNrT8mj2P62oQwUsKuq35VnQeAEJ4sgrSCUDSNadKONWg6LRIyrKyrBxop2VJIO
	 qrVaKxJxTJCFcIFEJOP7GF94MnBHK5bnu1urLBPY0xElmAOshVhzVvd9hnu+UCwuxy
	 UJuKvUFEhWPLw==
Date: Wed, 2 Dec 2026 18:26:41 +0000
From: Conor Dooley <conor@kernel.org>
To: Varshini Rajendran <varshini.rajendran@microchip.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Eugen Hristev <ehristev@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 02/18] dt-bindings: iio: adc: at91-sama5d2: document
 nvmem-cells
Message-ID: <20261202-flight-showman-7458b6dfb342@spud>
References: <20261202070458.87970-1-varshini.rajendran@microchip.com>
 <20261202070458.87970-3-varshini.rajendran@microchip.com>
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
	protocol="application/pgp-signature"; boundary="6USztwgKYPQ8pPIB"
Content-Disposition: inline
In-Reply-To: <20261202070458.87970-3-varshini.rajendran@microchip.com>

--6USztwgKYPQ8pPIB
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--6USztwgKYPQ8pPIB
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxBi4QAKCRB4tDGHoIJi
0kT4AP9o4G5pxbsEu5PWg9xprDsJCRRH6nZWUY/WU3KjDF1sRAD/TGzOXxxq/XDD
lMo8wEyIqwyRFYnnhOBc+24dAsc6mAk=
=0a/2
-----END PGP SIGNATURE-----

--6USztwgKYPQ8pPIB--
