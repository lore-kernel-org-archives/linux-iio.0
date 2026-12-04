Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406254;
	b=DySp1fF1SEoUYmyHKokjRah2RJACaJ29aU9TT0aKimevggKdnVx4/VWc1t51paUUhRX6
	 Q/NgYgdQEg+KmAMYlG5vPpq97KiHXh/JXMgyCvAsQFitwgTaprF5vqlTZADFLMbgP4YTh
	 HCfDAxXOgmo9zA+udRbhUJOhUgcRBqFZW0QJllIL22C//oJ8OuAHhRVie/qErnqIqhk4N
	 EQ/fV/zY55VGMnLR/0jkNmjnN77bq5u86935/oUlIMoZzoI8CSQdYZvaTh55bcuSg7fix
	 q1n9vKzWjyeIED3/XjoQkoP5p4pr6uhxycKqRduEgKFjiwOg7memdQ/C9iuwXTXNT8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406254;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=592ssr8kXn4WGL/pq6QPjZ/nB6tCktHhtCVbF9JVJzM=;
	b=v5QZU5VScd3p2qJ5CwnOEH2tfV8Acev9OgOh8d3h0ZQKl/zfYYDMQWj8IL81+vNwdtlG
	 PfVJyxj4pGo/qqz1SKkPtGKtuoirLXAjYLJbrJi75cCB6e0Rp/gDueGoY9E0Mg0o5m6qb
	 IWYP4KGTIuoY+PfFB9QrrJcO3MVN3GLDyVJ69llJ/m386sQg4eMlXgGMwFniAAtsl1cQJ
	 i6f68LYXAfoZnoYKTz7aQWY+IrGJeO02bA90m7YFaaawUhgznMQhXuR7rAhoEs+2dEWCg
	 u87AJXF1uPfqjwvn0PMP8yivLlZKYnkfi0XnnPdosSWmgti6CufhalkJsW4NUXffpfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="n/ist5nC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC328606A32C;
	Fri,  4 Dec 2026 17:44:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n/ist5nC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F4001F00936;
	Fri,  4 Dec 2026 17:44:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796406254;
	bh=592ssr8kXn4WGL/pq6QPjZ/nB6tCktHhtCVbF9JVJzM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=n/ist5nCLCMIemMYJHcxKixQw+kFBiFqg7zTu1lbtyCjEPMIRYVvvI9dL75vGbDKs
	 0fCrc0CQ5eRL8ulSi2u7+utNl6QLdrmK7EipUrGt6G7J3+k8BCqiO8BGgnzxi3FOLP
	 aZTuH0MtqjaVpfAoT9OwjiBUCBsDqrlAXWLahXt3BS47eaOoenweKgL0cmxav39lOI
	 bnKz9Lzk4S7xe3QJO3P1OEwff+PdtTXBjIVd95XOuJ4A7/HIPFP5CYJ3e9dZdjQJ2R
	 p/zPjc7DwnA/ITUM+W+bTwU17e9fL6IvzDkxDYUrJkwR4MnVgd+eozKL2nhCsFO0X9
	 IF+ATWFaBN42w==
Date: Fri, 4 Dec 2026 17:44:09 +0000
From: Conor Dooley <conor@kernel.org>
To: Janani Sunil <janani.sunil@analog.com>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ana-Maria Cusco <ana-maria.cusco@analog.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux@analog.com, devicetree@vger.kernel.org,
	Janani Sunil <jananisunil.dev@gmail.com>
Subject: Re: [PATCH 02/18] dt-bindings: iio: adc: ad4170-4: Restrict channel
 inputs to valid codes
Message-ID: <20261204-unlucky-semicolon-28968a3f3301@spud>
References: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
 <20261203-ad419x-release-v1-2-18578ab50524@analog.com>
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
	protocol="application/pgp-signature"; boundary="SssUGQzOHGeU5/s5"
Content-Disposition: inline
In-Reply-To: <20261203-ad419x-release-v1-2-18578ab50524@analog.com>

--SssUGQzOHGeU5/s5
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 03, 2026 at 04:19:42PM +0100, Janani Sunil wrote:
> single-channel and common-mode-channel select the CHANNEL_MAPn AINP_N
> and AINM_N inputs just like diff-channels does, but they are not
> constrained at all, so any number passes validation. Likewise, the
> adi,excitation-pin properties accept codes 9 to 16, which
> CURRENT_SOURCEn I_OUT_PIN marks reserved.
>=20
> Apply the diff-channels constraints to single-channel and
> common-mode-channel: AIN0 to AIN8 and the special inputs 17 to 29, with
> no DAC output on devices without an integrated DAC. Restrict the
> excitation pins to AIN0 to AIN8 and GPIO0 to GPIO3.
>=20
> Fixes: 1b3cee41235b ("dt-bindings: iio: adc: Add AD4170-4")
> Signed-off-by: Janani Sunil <janani.sunil@analog.com>

Doesn't this just get mostly undone later in the series?

> ---
>  .../devicetree/bindings/iio/adc/adi,ad4170-4.yaml  | 34 ++++++++++++++++=
+-----
>  1 file changed, 26 insertions(+), 8 deletions(-)
>=20
> diff --git a/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml =
b/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
> index ef5ca2ed8210..90ca4e39c216 100644
> --- a/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
> +++ b/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
> @@ -153,6 +153,14 @@ allOf:
>                  anyOf:
>                    - maximum: 19
>                    - minimum: 21
> +            single-channel:
> +              anyOf:
> +                - maximum: 19
> +                - minimum: 21
> +            common-mode-channel:
> +              anyOf:
> +                - maximum: 19
> +                - minimum: 21
> =20
>    # Only AD4170-4 can be clocked by an external crystal. The other devic=
es
>    # have no XTAL1 and XTAL2 pins.
> @@ -283,6 +291,20 @@ patternProperties:
>            enum: [0, 1, 2, 3, 4, 5, 6, 7, 8, 17, 18, 19, 20, 21, 22, 23, =
24, 25,
>                   26, 27, 28, 29]
> =20
> +      single-channel:
> +        description:
> +          Positive input of a pseudo-differential channel. Uses the same=
 input
> +          numbers as diff-channels.
> +        enum: [0, 1, 2, 3, 4, 5, 6, 7, 8, 17, 18, 19, 20, 21, 22, 23, 24=
, 25,
> +               26, 27, 28, 29]
> +
> +      common-mode-channel:
> +        description:
> +          Negative input of a pseudo-differential channel. Uses the same=
 input
> +          numbers as diff-channels.
> +        enum: [0, 1, 2, 3, 4, 5, 6, 7, 8, 17, 18, 19, 20, 21, 22, 23, 24=
, 25,
> +               26, 27, 28, 29]
> +
>        adi,reference-select:
>          description: |
>            Select the reference source to use when converting on the
> @@ -323,8 +345,7 @@ patternProperties:
>            Analog input to apply excitation current to while the channel
>            is active.
>          $ref: /schemas/types.yaml#/definitions/uint32
> -        minimum: 0
> -        maximum: 20
> +        enum: [0, 1, 2, 3, 4, 5, 6, 7, 8, 17, 18, 19, 20]
>          default: 0
> =20
>        adi,excitation-pin-1:
> @@ -332,8 +353,7 @@ patternProperties:
>            Analog input to apply excitation current to while the channel
>            is active.
>          $ref: /schemas/types.yaml#/definitions/uint32
> -        minimum: 0
> -        maximum: 20
> +        enum: [0, 1, 2, 3, 4, 5, 6, 7, 8, 17, 18, 19, 20]
>          default: 0
> =20
>        adi,excitation-pin-2:
> @@ -341,8 +361,7 @@ patternProperties:
>            Analog input to apply excitation current to while the channel
>            is active.
>          $ref: /schemas/types.yaml#/definitions/uint32
> -        minimum: 0
> -        maximum: 20
> +        enum: [0, 1, 2, 3, 4, 5, 6, 7, 8, 17, 18, 19, 20]
>          default: 0
> =20
>        adi,excitation-pin-3:
> @@ -350,8 +369,7 @@ patternProperties:
>            Analog input to apply excitation current to while the channel
>            is active.
>          $ref: /schemas/types.yaml#/definitions/uint32
> -        minimum: 0
> -        maximum: 20
> +        enum: [0, 1, 2, 3, 4, 5, 6, 7, 8, 17, 18, 19, 20]
>          default: 0
> =20
>        adi,excitation-current-0-microamp:
>=20
> --=20
> 2.43.0
>=20

--SssUGQzOHGeU5/s5
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxL76QAKCRB4tDGHoIJi
0qtfAQCggCZYTUNN6b/6RVqo72oCpW7kfkYPJqRTxFXNHv1cPwEAqhueIESNelOu
3MoB/rZacYyZ4bc0kQ4VTfvMnGM0YQY=
=LUrQ
-----END PGP SIGNATURE-----

--SssUGQzOHGeU5/s5--
