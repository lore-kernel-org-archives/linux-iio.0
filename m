Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656506;
	b=w0/Hq5+BfSjFbo+pjhBZw9BOsN6Lt3dfb/CbYT9sCts1n3PbodzfQjBTYdZxKSEo1znJ
	 FDkNPzeNRPGrGd8GWxvXFM863c55qK8AZ/5Akfgq+B0O1vKiP3iXhfAeFtxYQ3JvKV6U0
	 IZq4hfylcj6S51ricUOldT0Oq7S35Tiho0sY8GF4jeIRSvQp5y8qCtyXEh5oJGFNEt74G
	 G0fW7veUqD6z3WYLFSgcQ8COWmk/7f/m9rEHuFvy6URifk8jZncKISMVwr97LVKd4gl6I
	 dI4U5yfkVjQa+rRP6pWffGu2gWjxEVn1cANWF0bzluETMwg5f8ADya3/JTFFud8YXSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656506;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/hg52OwByj5V+h9tnJrZHtazBOCoHxRTSYYOn24di74=;
	b=if3gOC5GU8M0+FLIAHaZLdVgVRdyosbKckOm1ZwlISfNlFxe5kG/OnAxUbfcI35ziVn/
	 sdt9n+g5Y+Mi3Pzm7u/67bKHLKTl4qWYbGSGx19OTjwD4oAq6FBFIt/L/iJ4uIH9NmbER
	 hmPyAUxY2uu5ZUR2eMko6j8tm0SADMQTphTLGA0VcAKpMJxjmLHY4AQRAk8rfzgimifE/
	 YT7y/uXsntxYs5vkgSRbL655FI1fV3uQGN4P5nU1KsYzqqg/oIKqQ0reitBqTfCNCrqIA
	 jecSFPk9gh83fFEXnzbYiapZUxxRsvM7zNhcAoZnSfkA68FlKrlFqZDqxRlnqjZyJ7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SXaCeKlZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA2FC606A31F;
	Wed, 30 Dec 2026 18:48:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SXaCeKlZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7ECF1F000DB;
	Wed, 30 Dec 2026 18:48:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656505;
	bh=/hg52OwByj5V+h9tnJrZHtazBOCoHxRTSYYOn24di74=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=SXaCeKlZXye4EYS78Jh/ilS+t4ZJIIc/ctiENPOSrqPw9BTeoBiOtr3+4dfaVjy0P
	 Ziu8MVE208Ke+D58OImAQsF/0Qp6Mfm2t9VksoCnChIDw6s8/C2vJALPl2epAHfcp0
	 DkAHOmfAU9mfmzLXye3tt9eVPYZEmOQnhu+4E/+3CMUva3yStUPJ9aZQA4bSyO+ny5
	 /qyQ+KahPWIkiBWXbqX9ZlJZ2xjf87iUfsc5cgdGFKW8Ye7dQRMATXY9JcgmOCqHrh
	 TaXyw5PddcbLDP3OueLzHeL3u+gHhuaHy9fRvYuvM+vPLOxoQHxHvdZDMuZ7BvF3J1
	 f/7Qozz7nsf6w==
Date: Wed, 30 Dec 2026 18:48:16 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux@analog.com, Michael Hennerich
 <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Arnd
 Bergmann <arnd@arndb.de>
Subject: Re: [PATCH v3 9/9] iio: adc: ad7793: add firmware support
Message-ID: <20261230184816.09802916@jic23-hlaptop>
In-Reply-To: <20261216-iio-adi-legacy-platdata-v3-9-4c998810324f@analog.com>
References: <20261216-iio-adi-legacy-platdata-v3-0-4c998810324f@analog.com>
	<20261216-iio-adi-legacy-platdata-v3-9-4c998810324f@analog.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wed, 16 Dec 2026 12:01:52 +0000
Nuno S=C3=A1 <nuno.sa@analog.com> wrote:

> The driver refuses to probe without platform data, which no one can
> provide anymore. That means the driver can not be used at all on a
> modern system.
>=20
> Get the configuration from firmware properties instead, following the
> binding:
>=20
> - The reference is REFIN (REFIN1) if refin-supply is present, REFIN2 if
>   refin2-supply is present, and the internal 1.17 V reference otherwise.
>   Parts without an internal reference need refin-supply.
> - An external clock on the CLK pin is used if given. A 128 kHz clock
>   is divided by 2 internally.
> - The input buffer stays enabled (as it is at power-up) unless
>   adi,low-source-impedance is set, and unipolar coding is used unless
>   bipolar is set.
> - The bias voltage generator and the excitation current sources get
>   their own properties.
>=20
> Also add an OF match table.
>=20
> Acked-by: Arnd Bergmann <arnd@arndb.de>
> Signed-off-by: Nuno S=C3=A1 <nuno.sa@analog.com>
Looks good to me, so just that spi question on the binding to resolve.

Thanks,

Jonathan
