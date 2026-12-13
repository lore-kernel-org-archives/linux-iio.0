Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204830;
	b=cVxGEpcd7A9B3nOrrv1vh0QILhzk+orjgAsfskZlJ/718F/gadFDAvAi0ElXM/ISmNcK
	 nSvkcfsq5keeARoI5qOp1k4ioSh2P8JTG/PrjwTmClB+egQAD/25q/tgagz2+HlQQYQ2S
	 PLXV6oOAScmDua6blp1mZbkscq2hA7hZxMo2zxFkX2IpF6kvJgi6kFgIXRKfYB0Vz727Q
	 pMSRM5wP7yCAmD+vw2J7+6TW3hxusQwF438khXn++4tSiAE/M4tlvPvg2otkfSJzDdBVz
	 gKUzrrXrGiEywRw2VRf00cM1rjblI3X0S1xhsRiUYK4TJqouTtUsAj3281sMAUVEyCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204830;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RM4mCCLVzwpj+WbWcyUOuZKlmXY6ZO+zOPMHHow50cw=;
	b=f8mKNu5T/oatJQJ1tE/gBj7gaIXUOVn2L4K9H2DJMxzgvOz6h0gYSrM6hkvVeaI8Fq1T
	 BGmxuXYWAdd7VXCmkuaAUy60paTMNq+r8u14wdsG8JI5b4ypIqDCEefEwxEgJ0RXSttK2
	 r/6gZTWDcnCZPy4mcDOkWs5XORT9E9m3tRIaF01JhlCCVy10RB9qGWjykSand4D1PmP5w
	 xm/oDMnXoRS4pHzrVTimaoAUbRMu4E853UzHLgXR0JuorZKlDcqnfQLxH4fErhUSk1XW/
	 /LEfwJUZFYJbGbVGIKm6c2CwwFO7OZXzXTyNWkrjshIolK3bHBr3JyzSu1/4/lJjJ6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iYAtY+SL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84725606A31D;
	Sun, 13 Dec 2026 23:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iYAtY+SL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B0161F00936;
	Sun, 13 Dec 2026 23:33:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797204830;
	bh=RM4mCCLVzwpj+WbWcyUOuZKlmXY6ZO+zOPMHHow50cw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=iYAtY+SLnmLEYhoHTWsOZrutxqTbcfzTE7iOubQiCUl5VTgZhwKXUDgMEZrjo46QN
	 YLy9EN5LYMkiewxk8tI+OWVdTKedXtkfeBJomyjqaWIlou2aKztWx3gSkizSx+7aWO
	 lBX+neh2xA0N6LUtebBkiJzJl4G7sqkduP223076R3YTPVbzERwMJRSd3lOSRrj+gC
	 FfjT06gTVyBuvRaPaqcl/ovmiX9w7QO/Xt3yPDYY5fG1zKO4QpEvsvQoQt06VP/ix1
	 IjJLGl4h1A740g4AcIE/X7Hx2XoAQfkLhbDFtycV4E/vvDmTfnr45BHNtCpASbAvdT
	 qF4kH6H5Ts9wA==
Date: Sun, 13 Dec 2026 23:33:42 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Adil =?UTF-8?B?SMO8c3Jldg==?= Tepe <tadilhusrev@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 phone-devel@vger.kernel.org, Joshua Crofts <crofts@kernel.org>, Krzysztof
 Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v5 1/2] dt-bindings: iio: proximity: add Imagis ISG5320A
Message-ID: <20261213233342.098bbd88@jic23-hlaptop>
In-Reply-To: <20261214-isg5320a-v5-1-de5c0b012d65@gmail.com>
References: <20261214-isg5320a-v5-0-de5c0b012d65@gmail.com>
	<20261214-isg5320a-v5-1-de5c0b012d65@gmail.com>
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

On Mon, 14 Dec 2026 00:40:50 +0300
Adil H=C3=BCsrev Tepe <tadilhusrev@gmail.com> wrote:

> Add a binding for the Imagis ISG5320A capacitive SAR/grip proximity
> sensor (I2C), as fitted on the Samsung Galaxy XCover5.
>=20
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Adil H=C3=BCsrev Tepe <tadilhusrev@gmail.com>
> ---
> v4:
> - vdd-supply is now required; the chip does not work unpowered. On the
>   XCover5 it is a PMIC LDO.
> - Krzysztof's Reviewed-by on v3 is dropped because of this change.
> - The example uses IRQ_TYPE_EDGE_FALLING: the chip pulls INT low on an
>   event and releases it when IRQSRC is read, and the vendor kernel
>   requests the interrupt as a falling edge.
> - The example no longer sets wakeup-source. The property stays allowed
>   as hardware description (the vendor kernel uses the INT line as a
>   wake-up interrupt); the driver has no wakeup support yet.
> - Drop the sentence about the phone from the description (Sashiko AI
>   on v1).
> ---
>  .../bindings/iio/proximity/imagis,isg5320a.yaml    | 54 ++++++++++++++++=
++++++
>  1 file changed, 54 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/iio/proximity/imagis,isg53=
20a.yaml b/Documentation/devicetree/bindings/iio/proximity/imagis,isg5320a.=
yaml
> new file mode 100644
> index 00000000000..4671557ba58
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/iio/proximity/imagis,isg5320a.yaml
> @@ -0,0 +1,54 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/iio/proximity/imagis,isg5320a.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Imagis ISG5320A SAR proximity (grip) sensor
> +
> +maintainers:
> +  - Adil H=C3=BCsrev Tepe <tadilhusrev@gmail.com>
> +
> +description:
> +  Imagis ISG5320A capacitive SAR/grip proximity sensor, connected over I=
2C.
> +
> +properties:
> +  compatible:
> +    const: imagis,isg5320a
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +    description: active-low data-ready / proximity interrupt
Active low would normally imply a level interrupt yet...
> +
> +  vdd-supply: true
> +
> +  wakeup-source: true
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - vdd-supply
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
> +        proximity@28 {
> +            compatible =3D "imagis,isg5320a";
> +            reg =3D <0x28>;
> +            interrupt-parent =3D <&gpa2>;
> +            interrupts =3D <0 IRQ_TYPE_EDGE_FALLING>;
The example has it as an edge one.

> +            vdd-supply =3D <&grip_vdd>;
> +        };
> +    };
> +...
>=20

