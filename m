Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234742;
	b=Czp687/u9hep8cR2KFeasXQXcq2heAknLfWiIPu8SStGW/D8HQAozvHEA/lnCnbaY5LY
	 4L5FXIsVT6GJjCrJjAItF58Tym8fjOhPPduURWumt0ZV4qquZnM3yUo7opss/wSmyXvQS
	 GsIbEmV2BTqSGY0zL3GcrkK3EmTl1aHSeMAkvS/SXszVPhQSsGLxHjpoQndEM28mv21ZL
	 Rx2nw6nx6pyGFPFmylMtkALJ5aOb2UJ8fcJs9mzC9t6E0PsHJLAQc9S1x2qEge6+DUTpv
	 +m741gU6pemhQC1d+CJg/H4M6Lcsg1i4s+Vpbgg05vizLVLWk0nZfXOSYi9RtjD0H2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234742;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qa63A4DtuOqtfNjGeOhsC/3SDUvejNqLpbXyL0HD3jM=;
	b=ScobOiqCuakayHPNJV0zkKByEdBBF4goJTaaUWaSSmFbUYrYtQmYnPNFhrxKaAdELzRZ
	 JRZ+q2gBwC36rXI7SpOsuRYadas4fORe7XLYyud5xFt3cq6f8TBpKMr7pSUE9L5CWkiaw
	 ER0UPkfwXEJRPEH234iyODrI7ERFGl3J6LGxWTlK3mrAZNOxqTa7cldYkblO1Cy7Nzfid
	 tJ4dKgc14b0WUTKqxE9f2VRjpjYp2gZowZIYeX8F00zI6OAOvERArcuJ1ntRv7/jMk3J0
	 1GX0Ky/2Lnyt9jwKAZeJM5C2Jl2yRjsM/XnW5Hhi9msTmiXGy5ErrLci8977cses3EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V7plfEOG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A19C606A680;
	Wed,  2 Dec 2026 18:05:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V7plfEOG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3ED441F00897;
	Wed,  2 Dec 2026 18:05:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796234741;
	bh=qa63A4DtuOqtfNjGeOhsC/3SDUvejNqLpbXyL0HD3jM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V7plfEOG5CrjgL9EVN5JS3BtLglgcjX3sJjLT3hiLv2rPmXowNVxXicYan9T5Cr3o
	 0Bk3+pIt83uW+fiddHGyr6WsWfeMZuq2H0sQqHJzYo4eocvREN1nlGRdH0k13glxQr
	 +ZtSVZFRZabkIgNCwOu+Xv8HY3OB83xb7xnuU8ndMkdvCyrn/CQAPTQJbjDHGBY3OJ
	 fGUEKB4Agv5T1nXbdoD1zXjrTTdQNRJiF34+t3NT26ryEvY0IeEKuD7X0Tc662S+q0
	 54qwR34fnTEXrx1KA+uB4E5owJ06wgrcD9yN6+JdN/n0GYZOfNJjnH47A3ndcx+ZKI
	 iMHwghouyiyXA==
Date: Wed, 2 Dec 2026 18:05:37 +0000
From: Conor Dooley <conor@kernel.org>
To: Matti Vaittinen <mazziesaccount@gmail.com>
Cc: Matti Vaittinen <matti.vaittinen@fi.rohmeurope.com>,
	Matti Vaittinen <matti.vaittinen@linux.dev>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/4] dt-bindings: iio: dac: Add ROHM BD7971x
Message-ID: <20261202-stingy-hungry-8fe162c0d9d4@spud>
References: <cover.1796049052.git.mazziesaccount@gmail.com>
 <003d2b6ccbf816cee396698808555a62cb3068bc.1796049052.git.mazziesaccount@gmail.com>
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
	protocol="application/pgp-signature"; boundary="eMaZwHlLrnXfijlj"
Content-Disposition: inline
In-Reply-To: <003d2b6ccbf816cee396698808555a62cb3068bc.1796049052.git.mazziesaccount@gmail.com>

--eMaZwHlLrnXfijlj
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 02, 2026 at 03:38:53PM +0200, Matti Vaittinen wrote:
> From: Matti Vaittinen <mazziesaccount@gmail.com>
>=20
> The ROHM BD7971[0-3] are very similar to the ROHM BD7970[0-3]. Main
> difference is the amount of bits in the DAC word, BD7970x having 8-bit
> DAC and BD7971x having 10-bit DAC.

=46rom the driver there's more differences than this, and that's what
justifies the devices not being comatible with one another. Please note
that here.
With an explanation,
Acked-by: Conor Dooley <conor.dooley@microchip.com>

pw-bot: changes-requested

Thanks,
Conor.
>=20
> Support BD7971x by adding compatibles:
>  - rohm,bd79710
>  - rohm,bd79711
>  - rohm,bd79712
>  - rohm,bd79713
>=20
> Signed-off-by: Matti Vaittinen <mazziesaccount@gmail.com>
> ---
>  .../bindings/iio/dac/rohm,bd79703.yaml        | 34 +++++++++++++------
>  1 file changed, 23 insertions(+), 11 deletions(-)
>=20
> diff --git a/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml =
b/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml
> index 1ec44e62f50b..4a37c7c39789 100644
> --- a/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml
> +++ b/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml
> @@ -5,18 +5,24 @@
>  $id: http://devicetree.org/schemas/iio/dac/rohm,bd79703.yaml#
>  $schema: http://devicetree.org/meta-schemas/core.yaml#
> =20
> -title: ROHM BD79700, BD79701, BD79702 and BD79703 DACs
> +title: ROHM BD7970x, and BD7971x DACs
> =20
>  maintainers:
>    - Matti Vaittinen <mazziesaccount@gmail.com>
> =20
>  description: |
> -  The ROHM BD7970[0,1,2,3] are 8-bit DACs. The BD79700 has 2 channels,
> -  BD79701 3 channels, BD79702 4 channels and BD79703 has 6 channels.
> -  Datasheets for BD79702 and BD79703 can be found from
> -  https://fscdn.rohm.com/en/products/databook/datasheet/ic/data_converte=
r/dac/bd79702fv-lb_bd79703fv-lb-e.pdf
> -  and for the BD79700 and the BD79701 from
> -  https://fscdn.rohm.com/en/products/databook/datasheet/ic/data_converte=
r/dac/bd79700fvm-lb_bd79701fvm-lb-e.pdf
> +  The ROHM BD7970[0-3] are 8-bit DACs and BD7971[0-3] are 10-bit DACs. T=
he
> +  BD797x0 has 2 channels, BD797x1 3 channels, BD797x2 4 channels and BD7=
97x3
> +  has 6 channels.
> +  Datasheets:
> +   - BD79702 and BD79703
> +     https://fscdn.rohm.com/en/products/databook/datasheet/ic/data_conve=
rter/dac/bd79702fv-lb_bd79703fv-lb-e.pdf
> +   - BD79700 and BD79701
> +     https://fscdn.rohm.com/en/products/databook/datasheet/ic/data_conve=
rter/dac/bd79700fvm-lb_bd79701fvm-lb-e.pdf
> +   - BD79710 and BD79711
> +     https://fscdn.rohm.com/en/products/databook/datasheet/ic/data_conve=
rter/dac/bd7971xfvm-lb-e.pdf
> +   - BD79712 and BD79713
> +     https://fscdn.rohm.com/en/products/databook/datasheet/ic/data_conve=
rter/dac/bd7971xfv-lb-e.pdf
> =20
>  properties:
>    compatible:
> @@ -25,6 +31,10 @@ properties:
>        - rohm,bd79701
>        - rohm,bd79702
>        - rohm,bd79703
> +      - rohm,bd79710
> +      - rohm,bd79711
> +      - rohm,bd79712
> +      - rohm,bd79713
> =20
>    reg:
>      maxItems: 1
> @@ -35,14 +45,14 @@ properties:
>    vfs-supply:
>      description:
>        The regulator to use as a full scale voltage for outputs AO1 and A=
O2
> -      on BD79702, and for AO1, AO2, and AO3 on the BD79703. The voltage
> -      should be between 2.7V .. VCC. Not present on BD79700 and BD79701.
> +      on BD797x2, and for AO1, AO2, and AO3 on the BD797x3. The voltage
> +      should be between 2.7V .. VCC. Not present on BD797x0 and BD797x1.
> =20
>    vcc-supply:
>      description:
>        The regulator supplying the operating voltage. Should be between
> -      2.7V ... 5.5V. Is used also as a Vfs for all outputs on BD79700 and
> -      BD79701, for AO3 and AO4 on BD79702, and AO4, AO5, and AO6 on BD79=
703.
> +      2.7V ... 5.5V. Is used also as a Vfs for all outputs on BD797x0 and
> +      BD797x1, for AO3 and AO4 on BD797x2, and AO4, AO5, and AO6 on BD79=
7x3.
> =20
>  required:
>    - compatible
> @@ -57,6 +67,8 @@ if:
>          enum:
>            - rohm,bd79702
>            - rohm,bd79703
> +          - rohm,bd79712
> +          - rohm,bd79713
>  then:
>    required:
>      - vfs-supply
> --=20
> 2.56.1
>=20



--eMaZwHlLrnXfijlj
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxBd7QAKCRB4tDGHoIJi
0qFZAP9+FkkOXqB8ByY/rCDCbS/zXPruPAGR8YkgZ9xsiy58zAD+L6xA2eNdKqyA
4H1Fh+b4lIHGSUTcjcGm1sTDts/TwA8=
=cqq7
-----END PGP SIGNATURE-----

--eMaZwHlLrnXfijlj--
