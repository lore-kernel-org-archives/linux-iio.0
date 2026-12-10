Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929614;
	b=tqQDSH212OZOlwdBSNb6SiQTBlpg2Pg/L8bAbGr4NytDbKOVbCLAu8m9o89obgS8w+BB
	 JAfPkNmvRLCOtlAMBEvZRggyfZk5q1mgSbiAgqzFnJy5EGXeDgw+QvqCDYYJ2EyQJnqjq
	 IwMBTmK8wh6JJRAgMXOEh3Q4aXYxyk8BXYQI8oMna6kB/NErSBWRKbaL6OE4ysJrFjP7+
	 5xao5oVwRIp4LF/3MMcJaYD3I5Fo5KcO/FEG2GbT3+FmgPjTjkAthoJK+ycJEG/14crtI
	 FbPckgifmb4NG+UcQkWTZSmyN72z06nqbIWOwseaCuAv+tSzpi7WDUQ1YNjiDrxOwlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929614;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ofsfo6/LsD+sw+DJppLjMlYsODahBGJUb6Ekpt03djw=;
	b=I2aVNM3UrgS77Fmhyw9sAvSk1NBgJy9SWMAA/IhlvEIH90pl07P6H8nFInQ7cXbXmUCF
	 9r4QWXUrtCqcmkF7ULQ8G/HVZuWyyi3BqeLt3wwgcsA9I9lOTt3LVBcSQOvQEToKx+PYw
	 tCAimDMHq9Pff7qJOFGEHtd+F2SqGNBYBaKILWoE7Plu0Fvyyjv94kmI8jP91aZiU7aVp
	 LxKIQbs9gtEthCK8LF1ADH5k4BEBCrC0coK1pjdCTB6t9kD2KXE4CtLvPqjFtJwNqk6bw
	 RUNrcUM/Km8D44sn+2YB9F2BJhUnc1tvfI7hyDVQzu8Cn5Z7SMUPsSrL4JxPMYfH4Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fSBPDK8N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E363D606A31A;
	Thu, 10 Dec 2026 19:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fSBPDK8N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AD871F0092B;
	Thu, 10 Dec 2026 19:06:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929613;
	bh=ofsfo6/LsD+sw+DJppLjMlYsODahBGJUb6Ekpt03djw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fSBPDK8NUCAOv9O3Kgtjscz59WEk0TSpPecQcw1zMKseuLnA7EYA9JwDLqh1Chit1
	 beki7aCm73GZ1W1GO223i4ME85WdvqM8vD830wM9x3seYKwAHkLcdCSJlnLdsc5+Em
	 R4+cuyctFvwB73mefASHwow16wHKPbGtrk6ZjTSgDPt9G95JeMkQw7+Uk1C6jKaJXj
	 8fmMrUd84krTH5A5h2mymdZFemn/CTHoQ+OvWQZH6PcCm65s0Atrw9KqvZMyzNhvS0
	 ej+JzGExaBA275wS4lWXgBScskU0heOGeLp1HiuggEQi7NGu+zRoPFu223aMtWe1pz
	 Ak6NQmAL+8ing==
Date: Thu, 10 Dec 2026 19:06:49 +0000
From: Conor Dooley <conor@kernel.org>
To: Petr =?utf-8?Q?=C5=A0tetiar?= <ynezz@true.cz>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	Petr =?utf-8?Q?=C5=A0tetiar?= <petr.stetiar@prplfoundation.org>
Subject: Re: [PATCH v2 1/2] dt-bindings: iio: pressure: add InvenSense
 ICP-20100
Message-ID: <20261210-pediatric-curler-0bea1c9bfa84@spud>
References: <20261209165318.3819642-1-ynezz@true.cz>
 <20261210082543.654036-1-ynezz@true.cz>
 <20261210082543.654036-2-ynezz@true.cz>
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
	protocol="application/pgp-signature"; boundary="KNkUcx5s7PQOhYVd"
Content-Disposition: inline
In-Reply-To: <20261210082543.654036-2-ynezz@true.cz>

--KNkUcx5s7PQOhYVd
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 09:25:42AM +0100, Petr =C5=A0tetiar wrote:
> From: Petr =C5=A0tetiar <petr.stetiar@prplfoundation.org>
>=20
> The ICP-20100 measures barometric pressure and temperature. Describe
> its I2C connection and optional interrupt. Require both supplies
> because VDD powers the sensor core and VDDIO powers its digital
> interface.
>=20
> Signed-off-by: Petr =C5=A0tetiar <petr.stetiar@prplfoundation.org>
> ---
> Changes in v2:
> - Resend with the intended revision (v1 was sent by mistake from an older
>   snapshot).
> - Document supported bus interfaces (I2C, I3C, SPI) in description and
>   open-drain, active-low INT pin behavior under interrupts.
> - Drop Conor's v1 Acked-by due to the binding description changes.
>=20
>  .../iio/pressure/invensense,icp20100.yaml     | 55 +++++++++++++++++++
>  MAINTAINERS                                   |  6 ++
>  2 files changed, 61 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/iio/pressure/invens=
ense,icp20100.yaml
>=20
> diff --git a/Documentation/devicetree/bindings/iio/pressure/invensense,ic=
p20100.yaml b/Documentation/devicetree/bindings/iio/pressure/invensense,icp=
20100.yaml
> new file mode 100644
> index 000000000000..433756884012
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/iio/pressure/invensense,icp20100.=
yaml
> @@ -0,0 +1,55 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/iio/pressure/invensense,icp20100.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: InvenSense ICP-20100 Barometric Pressure Sensor
> +
> +maintainers:
> +  - Petr =C5=A0tetiar <ynezz@true.cz>
> +
> +description: |
> +  The InvenSense ICP-20100 barometric pressure and temperature sensor
> +  supports I2C, I3C and SPI.

Does nothing from spi-peripheral-properties.yaml apply here?
spi-max-frequency is often a bit of a freebie since it can depend on
things other than the capability of the device..

Cheers,
Conor.

> +  Datasheet:
> +    https://product.tdk.com/system/files/dam/doc/product/sensor/pressure=
/capacitive-pressure/data_sheet/ds-000416-icp-20100.pdf
> +
> +properties:
> +  compatible:
> +    const: invensense,icp20100
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    description: The INT pin is open-drain, active-low.
> +    maxItems: 1
> +
> +  vdd-supply:
> +    description: Sensor core power supply.
> +
> +  vddio-supply:
> +    description: Digital interface power supply.
> +
> +required:
> +  - compatible
> +  - reg
> +  - vdd-supply
> +  - vddio-supply
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    i2c {
> +        #address-cells =3D <1>;
> +        #size-cells =3D <0>;
> +
> +        pressure@63 {
> +            compatible =3D "invensense,icp20100";
> +            reg =3D <0x63>;
> +            vdd-supply =3D <&vdd>;
> +            vddio-supply =3D <&vddio>;
> +        };
> +    };
> diff --git a/MAINTAINERS b/MAINTAINERS
> index d748974b429f..84441e8f7807 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -14020,6 +14020,12 @@ W:	https://invensense.tdk.com/
>  F:	Documentation/devicetree/bindings/iio/imu/invensense,icm45600.yaml
>  F:	drivers/iio/imu/inv_icm45600/
> =20
> +INVENSENSE ICP-20100 PRESSURE SENSOR DRIVER
> +M:	Petr =C5=A0tetiar <ynezz@true.cz>
> +L:	linux-iio@vger.kernel.org
> +S:	Maintained
> +F:	Documentation/devicetree/bindings/iio/pressure/invensense,icp20100.ya=
ml
> +
>  INVENSENSE MPU-3050 GYROSCOPE DRIVER
>  M:	Linus Walleij <linusw@kernel.org>
>  L:	linux-iio@vger.kernel.org

--KNkUcx5s7PQOhYVd
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxr4SAAKCRB4tDGHoIJi
0lo2AQCALtzLFjoCEhX7iFUhRx1eW/TtwrkUrcZ8CzJbOhH+ywEAvKwq5SyRQ+sJ
vDQLc07ExCxhFPyaqSvxnYbBWNkjYAA=
=RkUh
-----END PGP SIGNATURE-----

--KNkUcx5s7PQOhYVd--
