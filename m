Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797293972;
	b=ze/+iBY9zFQjPCdYLQh/UxCqsfik9K/M/gNAz11iYlC9nq2gBrBezwJotozb1GN6fMgD
	 LOe9WnfaqrBd3qWwxqAjTrdE6z0nX6QYPFOFz3sSRVk9mZDHE7h7vFJD95a+NRhm6O7W1
	 fG9WiNuRZj6USRVUpxu8odWz8E6epvOBm8zIDkFlFBesv255vep8xHHDqmQwtw/41ssRZ
	 X9wqp7DIdY+eX0qCzEAD3gJcnywgl3tcbUT16VdQgt4wN3oKtOzHT311Q1x0dfwUkcJDx
	 mofzvgNf3QDZWqh4AiBJh2SsE1njduPeYl+q8m/74JOB8s2mVeIGKA7LOi/bX0ZRrqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293972;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+TdjWu4zb1IvaqZwoPWuT2F1QTzXqblw33822Kqqv+I=;
	b=3PYs4oLdIiDPSlgyyRfaUNODjy7YRz+gMHbR9pqWQkCXn+jeRPLepHm75ulb0GGMV+1P
	 70xpLpZvmYboWFEc/CcdzI1vcZFjcFTYnH0MkFKU8niB8HYOlXC8qJwvPQ5L2lmoC6j5p
	 P3g9DajZpCVrNvIzCVBR+MEiHuKpUgNaaeHbPu7py/Eg0DkBPZZTRg5d65F+kOojn/n6B
	 BRHRNTOvm/JVu8J4FVZCoh2f9PMLUROwUO9WP3qSSekMfGDaeMWGGTXGf7BUYthj2vKHz
	 5aVYkpTPRlj3beKS7advLbXdxJewpcPkvszJaQ3b9WEGMHhZXSzFV5vZ/lXAECqkTww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eD2ewQvP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B13D3606A31D;
	Tue, 15 Dec 2026 00:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eD2ewQvP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C79B31F00936;
	Tue, 15 Dec 2026 00:19:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797293972;
	bh=+TdjWu4zb1IvaqZwoPWuT2F1QTzXqblw33822Kqqv+I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eD2ewQvPrAb7efCi58Ze5TSKaGsHb6YtlfXAeJkylF4zqXqczj+2IoXnPhUH+U64s
	 5bmdk+Z83rp/av0YwhCKu/XVZkj7VZdoscwB3+2S2wFtGoJgPa0unC1mYboJH1jacJ
	 2fWXEEB6dUrfgc0fR6nP+3ngiYxGfbZ1J30flLKJ6serPpQboDDv6Y9U2XFkiJQZCA
	 MFksW7pzFrGtd1Kds63HVvEmD5n4EWMx2DPeYyAsatRLm1OZ/ic8adN372VzHATBpZ
	 3ubNtP0jmBAoJiIAnL7MHqmDKCTjBOisuvVgf1aPlgTJbH9s5889WuxlSoDR61zQHP
	 pgMD4e2JzmPUQ==
Date: Tue, 15 Dec 2026 00:19:27 +0000
From: Conor Dooley <conor@kernel.org>
To: John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
	andy@kernel.org, Michael.Hennerich@analog.com, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, songqiang1304521@gmail.com,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux@analog.com
Subject: Re: [PATCH 1/2] dt-bindings: iio: adc: add AD5940/AD5941
Message-ID: <20261215-diabolic-canister-2e62cee9e748@spud>
References: <20261211142812.852-1-johnerasmusmari.geronimo@analog.com>
 <20261211142812.852-2-johnerasmusmari.geronimo@analog.com>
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
	protocol="application/pgp-signature"; boundary="B72x7DrWCEov2wfo"
Content-Disposition: inline
In-Reply-To: <20261211142812.852-2-johnerasmusmari.geronimo@analog.com>

--B72x7DrWCEov2wfo
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 10:28:11PM +0800, John Erasmus Mari Geronimo wrote:
> From: Song Qiang <songqiang1304521@gmail.com>
>=20
> The AD5940 and AD5941 are high precision, impedance and electrochemical
> analog front ends with an SPI interface. They only differ in package:
> the AD5941 has 3 AFE GPIOs instead of 8 and no AIN6 input.
>=20
> Add a binding for them. The ADC mux inputs of each channel are given as
> numbers in diff-channels, and interrupt-names selects the AFE GPIO that
> outputs the interrupt.
>=20
> Link: https://www.analog.com/media/en/technical-documentation/data-sheets=
/ad5940-5941.pdf
> Signed-off-by: Song Qiang <songqiang1304521@gmail.com>
> [Jem: ported from the 4.14 GSoC branch, made the schema valid and
>  aligned it with the Rev. G datasheet: 12.5 MHz maximum SPI clock,
>  AVDD/DVDD/IOVDD supplies, reset-gpios, AD5941 support, standard label
>  property for channels, documented the ADC mux inputs, interrupt
>  names for the interrupt pin]
> Signed-off-by: John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analo=
g.com>

Lots of commentary here so,
pw-bot: changes-requested

Thanks,
Conor.

--B72x7DrWCEov2wfo
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayCHjwAKCRB4tDGHoIJi
0vIrAPwNHkFGV5DRBot8CXv0fewAOSc7+vgvKc8ts58OFm2wDgD/fnP/uYnlTeqd
2wOtOdRhM+l7WyPNIfFJEb7lkU6MVwE=
=XPPD
-----END PGP SIGNATURE-----

--B72x7DrWCEov2wfo--
