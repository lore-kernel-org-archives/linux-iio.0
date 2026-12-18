Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618569;
	b=qm1Bc7b3nFfvb67swlMvAwCAvfiQX/K3PDhY0AY5/FdNblNhbz/Q0k8WTZZgIaEAjghq
	 AFwdXD51kqNAePJawRj78nuwXAajNRHAyaIgshMR7sHTwADoW+KpBfZPX//+4uoYhW+N8
	 5e9FRQrYo8OTTclWKw75Yxp3D0+C9fvPZTG8FfJ2fqvIoQvjLt2MQEfezaIisbxQvpPwM
	 JgSyy3YzNlsjG2YqLwgJ6qPHAOU6XK9YTGLYrnyMoSmAYoL2a5qZ1tEH6T1K/fTOgOr5D
	 SWhcwUTKdSDbHo36R9erktU6uLA5xu7eH9B9jG10Y7I5oYUs4aG2YKilxFBBG0HjZyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618569;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=f6kd0flaHSMniaRnl5Rnfcp+iYDPnr7zn6LA3P5f+D8=;
	b=FqGtIRgaKsxW9eztro3LRQ/ZBZMotpUtVlNiAS9wNnqY5TGd+D1zJHpGHM1GYoJKbbTf
	 26W1mEXaCbWPO8uJoWOhZhl5kpixPVMQ4ve2NFxjtDLC8qMcvW6Je+uDcL1cZ5SKcQCdw
	 uZWTGnBkcKM1UuuDOUSAoiUkaGUspqtmbhWPPuo8k/Jf+oeQ9io0ST21bMc0E6BhWF4hM
	 QRxsy3cdhTJvgR7IEeZkU1d2Ep1kouiqbPYWryMrRoUAjkh12aAkR7dtd4afpVgcBqnLj
	 ftntWyySIBg7OOvEZOiQ+blkhmp6XKubJJml4BklyI1haAJXLmCRUUmgP0Y+QrlXOxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RiNT+YiU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05B7C606A32D;
	Fri, 18 Dec 2026 18:29:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RiNT+YiU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0F551F000DB;
	Fri, 18 Dec 2026 18:29:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797618568;
	bh=f6kd0flaHSMniaRnl5Rnfcp+iYDPnr7zn6LA3P5f+D8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RiNT+YiUWpxiTNSmfuCPWcp+6mVPf/CVpfoRZyMGxP13bCIp9kL8/03a7cvDHsrHS
	 dPDEOCAU8DK8140O1REuqw/tzvCCvbVz5xuqBpXNdmsrg0Z7YkbTU+DqpHq7aeB5Dx
	 b3+Xn9vvhjBwSJpdnR1OGF5t9aay4iE5fPCaMEMMpStwKy1JkygAf1YYX7/4alI15v
	 QAkJrh5FK67YAgzIsurddLKVdb5/GB7oLXXPhL+3GERlP8d7nS9QRWVO9Aa13u2fiv
	 jzlKZeJLAVwYH7Eu2UDxH5jY8B8r/91XuFP0/eg1XFCMq5xWqXLB4BPnaFHhS02+dW
	 p8IlcfO5KEUFQ==
Date: Fri, 18 Dec 2026 18:29:23 +0000
From: Conor Dooley <conor@kernel.org>
To: nanami@yosoro.hk
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Siratul Islam <siratul.islam@linux.dev>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: iio: imu: Add QST QMI8658C
Message-ID: <20261218-balcony-preachy-ce9fa28677f5@spud>
References: <20261218-qmi8658-v2-v3-0-9fa5c570c5ac@yosoro.hk>
 <20261218-qmi8658-v2-v3-1-9fa5c570c5ac@yosoro.hk>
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
	protocol="application/pgp-signature"; boundary="yk2TKGn2oXj1wni3"
Content-Disposition: inline
In-Reply-To: <20261218-qmi8658-v2-v3-1-9fa5c570c5ac@yosoro.hk>

--yk2TKGn2oXj1wni3
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 01:14:22PM +0800, NanamiKite via B4 Relay wrote:
> From: NanamiKite <nanami@yosoro.hk>
>=20
> Add DT binding documentation for the QST QMI8658C 6-axis IMU over I2C.
>=20
> Signed-off-by: NanamiKite <nanami@yosoro.hk>

Is this your name?
The patch seems fine otherwise..

Cheers,
Conor.

> ---
>  .../bindings/iio/imu/qstcorp,qmi8658c.yaml         | 71 ++++++++++++++++=
++++++
>  MAINTAINERS                                        |  5 ++
>  2 files changed, 76 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/iio/imu/qstcorp,qmi8658c.y=
aml b/Documentation/devicetree/bindings/iio/imu/qstcorp,qmi8658c.yaml
> new file mode 100644
> index 000000000..69d4c5e0c
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/iio/imu/qstcorp,qmi8658c.yaml
> @@ -0,0 +1,71 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/iio/imu/qstcorp,qmi8658c.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: QST QMI8658C 6-Axis Inertial Measurement Unit
> +
> +maintainers:
> +  - NanamiKite <nanami@yosoro.hk>
> +
> +description:
> +  QST QMI8658C is a 6-axis inertial measurement unit integrating a 3-axis
> +  accelerometer, a 3-axis gyroscope, and an internal temperature sensor,
> +  connected via an I2C bus.
> +  https://www.qstcorp.com/upload/pdf/202210/13-52-27%20QMI8658C%20Datash=
eet%20Rev%20A%20%281%29.pdf
> +
> +properties:
> +  compatible:
> +    const: qstcorp,qmi8658c
> +
> +  reg:
> +    maxItems: 1
> +
> +  vdd-supply: true
> +  vddio-supply: true
> +
> +  interrupts:
> +    minItems: 1
> +    maxItems: 2
> +
> +  interrupt-names:
> +    minItems: 1
> +    maxItems: 2
> +    items:
> +      enum:
> +        - int1
> +        - int2
> +
> +  mount-matrix: true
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
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    i2c {
> +        #address-cells =3D <1>;
> +        #size-cells =3D <0>;
> +
> +        imu@6a {
> +            compatible =3D "qstcorp,qmi8658c";
> +            reg =3D <0x6a>;
> +            vdd-supply =3D <&vdd_3v3>;
> +            vddio-supply =3D <&vddio_1v8>;
> +            interrupt-parent =3D <&gpio0>;
> +            interrupts =3D <4 IRQ_TYPE_EDGE_RISING>;
> +            interrupt-names =3D "int1";
> +            mount-matrix =3D "1", "0", "0",
> +                           "0", "1", "0",
> +                           "0", "0", "1";
> +        };
> +    };
> +...
> diff --git a/MAINTAINERS b/MAINTAINERS
> index ee1adff49..99edbd648 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -23143,6 +23143,11 @@ S:	Maintained
>  F:	Documentation/devicetree/bindings/iio/magnetometer/qstcorp,qmc6308.ya=
ml
>  F:	drivers/iio/magnetometer/qmc6308.c
> =20
> +QST QMI8658C 6-AXIS IMU DRIVER
> +M:	NanamiKite <nanami@yosoro.hk>
> +S:	Maintained
> +F:	Documentation/devicetree/bindings/iio/imu/qstcorp,qmi8658c.yaml
> +
>  QT1010 MEDIA DRIVER
>  L:	linux-media@vger.kernel.org
>  S:	Orphan
>=20
> --=20
> 2.56.1
>=20
>=20

--yk2TKGn2oXj1wni3
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayV7gwAKCRB4tDGHoIJi
0mmiAQDXxjrmIHQvEgevCkQaspqakpp/H4G3aVKyxFW7PzGkeAD+MzywsMCyyVOQ
/NaVcY9A8elF6WEqz5O2lKMIhfjinwU=
=x7/m
-----END PGP SIGNATURE-----

--yk2TKGn2oXj1wni3--
