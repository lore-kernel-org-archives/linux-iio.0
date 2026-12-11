Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032933;
	b=XsmhClRdWjj/Y9Br5CRGDspsY30W7HjhYkqjygRKJwVRhxpR/cAu3BnXZaY1ODMLhsEM
	 q2M30qgCl85iRnRzoZiX36MJT/x7jsaYrgAeEiWR1ki9v6FoD3hWyCwXh/+ewZ21HGUIO
	 mqvAxsjdArKs9tg2oKypemODKGU+en9e5UyF5qk1HHR6jpHdmXylq1Up3jvsmQWX723Ft
	 ual1NwZZyF+BMY32NgmrKrhMmBvrK7utvCL+dVvoqS2W/UGO1Lgr7TQ1D0jKp9cRywPaQ
	 4Foe2dxQUsgP7aBYLqBS7fSicByCNUnl3VauDFLXLgFV4YzB6S2YuWlJSIypV8e+7cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032933;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1XV2Z0A3TQtdFcRira2uMh87fdZIrlTXEA8HjHpq1+U=;
	b=yerHSZbhwZuKibGhp34wE8TGTQLDtYHbp7pA+aF/zbRqgWyy9IDUsqblSlq4CE6QCJ4d
	 uFFbL0NPFWckhxcK4OQG/faRWFi1uoctX8mYFnlk/MqIDZDr8mShgjBvyaGpjtbRZx8fL
	 fqSBuPSHQ/nV6u1MWx2sD8taSOSsMlNHYy7NVZZmERI+5i1UXtTeai8stEtDtlfg8UKF6
	 uIMpYxbkvROss6wiiZ47NLWYWp6PKp4sTVQH5ABgabWgeUe6hJ+1xQ6I0UiWzklcYMfaO
	 C4ho8XTfCfbjI5AOABhQEcAOFtdE5st4LpGyda5P435J0SYU2ck83+qrzGUeGIYWSbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mBvInWuw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75628606A31A;
	Fri, 11 Dec 2026 23:48:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mBvInWuw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C39DF1F01563;
	Fri, 11 Dec 2026 23:48:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797032933;
	bh=1XV2Z0A3TQtdFcRira2uMh87fdZIrlTXEA8HjHpq1+U=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=mBvInWuwn44+nRiDmhXeg5V3wp4mhT0L2zLSdCzINIXN9qk01rMDpoWKi37xqwSVF
	 Pb/58caMA1Pgw5enz7+J/jDOHbpp8wzbZl5FRL6Vpj2SWvX8r7eM9jzJPXVzV0LtUu
	 Yg/jOI+EXZ8++1a/NpeoM8ASBHvJcnXqTDgi+P08YxDyAsWCKDbE/p1pZBfrX0SoIP
	 Lh0GDZ+qzqiJMwK34XxtcXs5ae09FUVU54VyLdY9fcm9FtUUb5LyyhoAliGApVXCBx
	 2T0/wlaRMFJhHokJ2rO5Raw6Col9tizt4dEzZwYiKCjdBonerjMfreHQ3HTI98TX2T
	 E3djvSyyKiQLw==
Date: Fri, 11 Dec 2026 23:48:45 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Petr =?UTF-8?B?xaB0ZXRpYXI=?= <ynezz@true.cz>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, Petr
 =?UTF-8?B?xaB0ZXRpYXI=?= <petr.stetiar@prplfoundation.org>
Subject: Re: [PATCH v3 1/2] dt-bindings: iio: pressure: add InvenSense
 ICP-20100
Message-ID: <20261211234845.60f8b276@jic23-hlaptop>
In-Reply-To: <20261211-submit-iio-testing-icp20100-v3-1-c4491aab3628@true.cz>
References: <20261211-submit-iio-testing-icp20100-v3-0-c4491aab3628@true.cz>
	<20261211-submit-iio-testing-icp20100-v3-1-c4491aab3628@true.cz>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Fri, 11 Dec 2026 21:51:36 +0100
Petr =C5=A0tetiar <ynezz@true.cz> wrote:

> From: Petr =C5=A0tetiar <petr.stetiar@prplfoundation.org>
>=20
> The ICP-20100 measures barometric pressure and temperature. Describe
> its I2C and SPI connections, SPI peripheral properties, and optional
> interrupt. Require both supplies because VDD powers the sensor core
> and VDDIO powers its digital interface.
>=20
> Signed-off-by: Petr =C5=A0tetiar <petr.stetiar@prplfoundation.org>
A couple of minor comments inline.

Thanks,

Jonathan

> ---
>  .../bindings/iio/pressure/invensense,icp20100.yaml | 84 ++++++++++++++++=
++++++
>  MAINTAINERS                                        |  6 ++
>  2 files changed, 90 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/iio/pressure/invensense,ic=
p20100.yaml b/Documentation/devicetree/bindings/iio/pressure/invensense,icp=
20100.yaml
> new file mode 100644
> index 000000000000..2f42b6028a38
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/iio/pressure/invensense,icp20100.=
yaml
> @@ -0,0 +1,84 @@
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
> +  spi-max-frequency:
> +    maximum: 12000000
> +
> +  spi-3wire: true
> +
> +  spi-cpol: true
> +
> +  spi-cpha: true
> +
> +required:
> +  - compatible
> +  - reg
> +  - vdd-supply
> +  - vddio-supply
> +
> +dependencies:
> +  spi-cpol: [ spi-cpha ]
> +  spi-cpha: [ spi-cpol ]
> +
> +allOf:
> +  - $ref: /schemas/spi/spi-peripheral-props.yaml#
> +
> +unevaluatedProperties: false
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
You have a few examples, so I'd exercise a bit more of the binding.
Throw an interrupt in one of them for instance.

> +        };
> +    };
> +  - |
> +    spi {
> +        #address-cells =3D <1>;
> +        #size-cells =3D <0>;
> +
> +        pressure@0 {
> +            compatible =3D "invensense,icp20100";
> +            reg =3D <0>;
> +            vdd-supply =3D <&vdd>;

Perhaps put a few of the other spi bits in this example.

> +            vddio-supply =3D <&vddio>;
> +            spi-max-frequency =3D <12000000>;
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

Drop the list from here. The generic matching to the top level IIO=20
entry will provide that. There is a patch on list to remove all of
these from individual drivers.=20

> +S:	Maintained
> +F:	Documentation/devicetree/bindings/iio/pressure/invensense,icp20100.ya=
ml
> +
>  INVENSENSE MPU-3050 GYROSCOPE DRIVER
>  M:	Linus Walleij <linusw@kernel.org>
>  L:	linux-iio@vger.kernel.org
>=20

