Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671518;
	b=Z68vOzm7HZH9G5NC16IuYErlh+AyhHxv3ujCRGsDrJd/dZrhBf2yuwYu8TFkALpmKQvO
	 Ha8JZK3xyxkkCRilex2QPI9H7KXuN8vteoLCJKH+Ibf19u/jXQVPIXbE6596bRzSTYO5D
	 20XQtBkJpuNYxAfISEvLmC95HIM8fmohFdx3K7flRsAZjRNPsB+Ihm6zoe5VYjmQchDWM
	 SuhqO2lMjTYLOVnr5c7UcUFpzYaxWOWMqXSblgvJcZt89AovSgFKJ8u6FYTIgwREmw35E
	 9WvHaNWjt5Rmrd0dDgdrMXOeAaNJaSrGhjWMaOI7fmT7CS6fHAxM+Tq8Nk37Lxag3Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671518;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OQ7XtdoZQv5GVouW88fy2/tpr8p3bbAUHvnqZtaPXho=;
	b=LD5q7ReqTg2BXHFe76eNVL/zcpqn5p4F8ja7hAZKK1RQUnFzyoTTp1nqZoktSkblG+6g
	 sxvPodLivgpo9SHAp4bsd5Mj7MFk2YQA/txHPY1UtOaS/syXWPI8c846dbGC1zXn20SN0
	 2lVdbgFQOlVPajf12Bw+oT3O5Qk+UgePasdA/moRRhI91G8254cnLpRDRb26SKiRpSYiP
	 vFtStC2m5RxNgIVoKjU6YJEkV+iJ+36/xqRsOo8KbcyVoCfaiA3XVJ6v8HdhBewd96DSZ
	 f/cvNnkZXlngh+kMO5JNCoKgwaf17PFZaiJyYbmAC7f6BMxCKqU+cAMgc96fJhWqaQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LJo8yc6P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16318606A32F;
	Mon,  7 Dec 2026 19:25:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LJo8yc6P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 861951F0093B;
	Mon,  7 Dec 2026 19:25:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671517;
	bh=OQ7XtdoZQv5GVouW88fy2/tpr8p3bbAUHvnqZtaPXho=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LJo8yc6P2lbL3wOCXCFx21wfUFPjmYAnyZ+R6AKw9KJ1STb9MrLNFR/2GjWBoQ6Ab
	 trh8fZ+5ESOO3nj60GS3Zm9BhSojq0hOEqftt08A/KBwcVfnFv1kyfwMC0jpFujQdl
	 i/QNrgW2KzWO4HGuCe3scjz2a7lxAbS73Fkj+CmNV/0wte0gEYxgYV9LMX53jt646D
	 KoioOtdwqW8pD9hxK2PWaG+7nqI89LkUPJ1/1uI/Age5dE74Sz6cjqf6V1O5pQXrN/
	 4Ft+iPFPd7c+0h8z4St0L40hvBVjLJ54JQQqGnl1PRIQFj7FWZGuTGfYQ5vnay4mrW
	 eQwLjajJnWEKw==
Date: Mon, 7 Dec 2026 19:25:13 +0000
From: Conor Dooley <conor@kernel.org>
To: aurelie.fontaine@tdk.com
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/6] dt-bindings: iio: magnetometer: add TDK-Invensense
 ICT-1531x
Message-ID: <20261207-wistful-richly-31ec85587ae5@spud>
References: <20261207-iio-mag-ict1531x-v1-0-e64942d73e49@tdk.com>
 <20261207-iio-mag-ict1531x-v1-1-e64942d73e49@tdk.com>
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
	protocol="application/pgp-signature"; boundary="0B/RhXCPYasnU5vV"
Content-Disposition: inline
In-Reply-To: <20261207-iio-mag-ict1531x-v1-1-e64942d73e49@tdk.com>

--0B/RhXCPYasnU5vV
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 03:17:09PM +0100, Aurelie Fontaine via B4 Relay wro=
te:
> From: Aurelie Fontaine <aurelie.fontaine@tdk.com>
>=20
> Add the device tree bindings for TDK Invensense ICT-15318 and ICT-15312
> 3-axis magnetometer sensors.
>=20
> Signed-off-by: Aurelie Fontaine <aurelie.fontaine@tdk.com>
> ---
>  .../iio/magnetometer/invensense,ict15318.yaml      | 58 ++++++++++++++++=
++++++
>  MAINTAINERS                                        |  9 ++++
>  2 files changed, 67 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/iio/magnetometer/invensens=
e,ict15318.yaml b/Documentation/devicetree/bindings/iio/magnetometer/invens=
ense,ict15318.yaml
> new file mode 100644
> index 000000000000..52bd75bd9921
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/iio/magnetometer/invensense,ict15=
318.yaml
> @@ -0,0 +1,58 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/iio/imu/invensense,ict15318.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: InvenSense ICT-1531x Magnetometer Unit
> +
> +maintainers:
> +  - Aurelie Fontaine <aurelie.fontaine@tdk.com>
> +
> +description: |
> +  High Precision 3-axis TMR magnetometer sensor.
> +
> +  It has a configurable host interface that supports I3C and I2C serial
> +  communication.
> +
> +  Hardware-based reset coil mechanism reduces and stabilizes offset shift
> +  in challenging external magnetic environments, while maintaining the l=
owest
> +  power consumption.
> +
> +properties:
> +  compatible:
> +    enum:
> +      - invensense,ict15312
> +      - invensense,ict15318

Please note what differs about these devices that prevents using a
fallback compatible.

> +
> +  reg:
> +    maxItems: 1
> +
> +  vdd-supply:
> +    description: Regulator that provides power to the sensor
> +
> +  mount-matrix:
> +    description: 3x3 mounting rotation matrix.

Does this not require a ref to iio.yaml?

And probably also a default of some kind (or is that always assumed to
be identity for mount matrices?), or else made required.

> +
> +required:
> +  - compatible
> +  - reg

Surely the supply is required?


> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    i2c {
> +        #address-cells =3D <1>;
> +        #size-cells =3D <0>;
> +
> +        ict15318@1e {

magnetometer@1e

pw-bot: changes-requested

Cheers,
Conor.
> +            compatible =3D "invensense,ict15318";
> +            reg =3D <0x1e>;
> +            vdd-supply =3D <&vdd>;
> +            mount-matrix =3D "1", "0", "0",
> +                           "0", "1", "0",
> +                           "0", "0", "1";
> +
> +        };
> +    };
> \ No newline at end of file
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 02015eaec312..cb392c312ec6 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -13995,6 +13995,15 @@ W:	https://invensense.tdk.com/
>  F:	Documentation/devicetree/bindings/iio/imu/invensense,icm45600.yaml
>  F:	drivers/iio/imu/inv_icm45600/
> =20
> +INVENSENSE ICT-1531x MAGNETOMETER DRIVER
> +M:	Aurelie Fontaine <aurelie.fontaine@tdk.com>
> +L:	linux-iio@vger.kernel.org
> +S:	Maintained
> +W:	https://invensense.tdk.com/
> +F:	Documentation/ABI/testing/sysfs-bus-iio-ict1531x
> +F:	Documentation/devicetree/bindings/iio/magnetometer/invensense,ict1531=
x.yaml
> +F:	drivers/iio/magnetometer/ict1531x/
> +
>  INVENSENSE MPU-3050 GYROSCOPE DRIVER
>  M:	Linus Walleij <linusw@kernel.org>
>  L:	linux-iio@vger.kernel.org
>=20
> --=20
> 2.34.1
>=20
>=20

--0B/RhXCPYasnU5vV
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcIGQAKCRB4tDGHoIJi
0pl9AQCenO7O3SYOzZREePpdxPELJAwFpBYcvg+N/2apEgDylgEA9RWf+U68yEcX
Kqk8Rxqf2HluHlJDE+N/VW7KqayFXwI=
=VKUw
-----END PGP SIGNATURE-----

--0B/RhXCPYasnU5vV--
