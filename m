Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760132;
	b=F/GMUKyAFkXSOAvO+k/QS6rVSFruElovVRSzWPgDx8cr3U6PAOoON6bOXnlMNBrC7tH5
	 314KxvLT0Dt1FSkJpY5AdAo35Mh+4t09lx+jrFFSV9lquKR1LQ3rtiMqVUrUknfXhoUvT
	 WSvvC+uW954s1y/mKFnxSkZfJ3BTbmGBx5UqY0//SZ3GPixtsXDljRfQttgLqbFM9uvSI
	 Rgl/tGdRm/lWPQFLf0F591/Dwjbb3qyviVDx0AhM3MIXbLNmpxJ4DQXD6sMArh3HiMGz+
	 qIaTaCNzsB203Ai3UV2+1OEY9azTaaK4nfNUX2CJgT8BVrY1AmPJJvpJ+DA/hukgR2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760132;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2x57gibhrA0G6tiaZc2MQV/4pAedf3wR+O/L8Cbr8kM=;
	b=nBYlLidJDo2v2HJ5NZiUizkiZHy7KSEDqD0QJnUbHPjROXG+AvH+52YE5Jth3U9SfTLz
	 N/Gd5s4Y35uZMk/gn4s9byj1XVEO0HMr8TGOhJxGF/592u9XZSKHME/MRVMgvo3Fu/fvw
	 eIc+4e3gT4mDhQZWhRPbr2kNz/RYlLau3It3JJTW2N4KY8LGK0sNRzI548GhbonCN/E5W
	 TMungD3YgLSlawF+yGtit1FDsfwqqPVSQzDrotXqi9QyLA5Gxrc0aErqM3bUNnjUVBd6b
	 S/1vDTeDUu93woGOv6ywv4n6AYnBLHsPx2HlaBBib7T1wTopZrwevsNts06D3ABF6eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6ckV2ho;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F16606A32D;
	Tue,  8 Dec 2026 20:02:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6ckV2ho
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E31241F0092B;
	Tue,  8 Dec 2026 20:02:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760132;
	bh=2x57gibhrA0G6tiaZc2MQV/4pAedf3wR+O/L8Cbr8kM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=D6ckV2ho/P9V/d+vPr560c/tnlAN3rrtSbSAOoIaaJR7RX1N5eG9VSgIyhIK9Nhwl
	 zuUF5fvr5xIv+7PILc33g1Z2UAxD/kLs1DCOjnH60U9IbMppM1m3IQ5srK7vMR9GJQ
	 utnfszK3xQHCSFzFBZ2Ac8eteFXUfrGRl6AIVzqg8ifVxyM4IMUWRROyG8h6P3FMCw
	 mClyuCLywHNRN0cBPZHz/CKmmyVA9Rco8FDAt3gP3BeIntz1GOd8dF2u8syn43fkeC
	 1vR63F3Oo9baP7Tm04bU6Q63xrY1NV+YoJ4q4VxVSOPv3I9lyxKMGYWHU/zW2jepb4
	 RUBA7o6H+rXmw==
Date: Tue, 8 Dec 2026 20:02:06 +0000
From: Conor Dooley <conor@kernel.org>
To: rodrigo.alencar@analog.com
Cc: George Mois <george.mois@analog.com>, linux-iio@vger.kernel.org,
	linux@analog.com, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 01/11] dt-bindings: iio: frequency: add adi,admv1355
Message-ID: <20261208-sitcom-bamboo-f30605b8b111@spud>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-1-4d025b50725c@analog.com>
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
	protocol="application/pgp-signature"; boundary="0InlZVo2A7j4Axkt"
Content-Disposition: inline
In-Reply-To: <20261207-admv1355-driver-v1-1-4d025b50725c@analog.com>

--0InlZVo2A7j4Axkt
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 08:07:13PM -0600, Rodrigo Alencar via B4 Relay wrot=
e:
> From: Rodrigo Alencar <rodrigo.alencar@analog.com>
>=20
> Add the devicetree binding for the Analog Devices ADMV1355, a 17.7 GHz
> to 55 GHz wideband microwave upconverter. It integrates an LO chain with
> a x2 multiplier (8.85 GHz to 27.5 GHz LO input), an I/Q mixer fed by
> baseband, complex IF or IF hybrid inputs, and two switchable RF output
> chains. It is configured over a 3-wire or 4-wire SPI.
>=20
> The LO input can be described as a clock, whose rate must be the
> frequency at the LO pin. The clock is optional, as the LO source is not
> always a clock provider: it can be a synthesizer modeled by another
> subsystem, or an external instrument. The device needs six supplies, and
> has optional reset and chip enable GPIOs. Up to four devices can share a
> chip select, selected by the CHIP_ADD0 and CHIP_ADD1 balls, which is
> described by the standard spi-device-addr property.
>=20
> The mixer input in use depends on how the board is wired, so it is
> selected by the required adi,input-mode property. The baseband
> common-mode voltage property only applies to the baseband input.
>=20
> Co-developed-by: George Mois <george.mois@analog.com>
> Signed-off-by: George Mois <george.mois@analog.com>
> Signed-off-by: Rodrigo Alencar <rodrigo.alencar@analog.com>

Other than the sashiko comment, this looks pretty decent from the get
go.
pw-bot: changes-requested

Thanks,
Conor.

--0InlZVo2A7j4Axkt
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxhiPgAKCRB4tDGHoIJi
0kEMAQCh6w0HLvclGwE540IybQswCi4nVjZDZxiSjEhJj7QvcgEAtO5qx4oYL1Zw
FBqG4PvZwBrP3CdVkqiV1oqZ+o5jpwI=
=FppU
-----END PGP SIGNATURE-----

--0InlZVo2A7j4Axkt--
