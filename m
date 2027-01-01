Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798820942;
	b=T1fSkBBLjErBBjylo7f2BPcL9SONyIhR/zbMhxruksdyZXPVegxUrBOAsvbQbT8YyGSf
	 wbQJ96TJwdGb18/cFChF2bYx9ZGPQ1FTPAng3Y+60YSmSiq4qt8fmQCaqdsW7l+JEQ3y3
	 keqHfSaOQSQQ+TiEN2SiSoAnLpw8jhyCPjZCd4+mg3QXrsmfhOLTQC7blIMOqlcAEz+/v
	 Ib79jnloj+exI8uEyBe0H4yYbeCZDRm4pb4zoA6tMhOW9om9bFdUzsdDt5O1DDMs1+sMJ
	 EVBrPxjB4pc6wLxFMET7SZ+Oagpb20pa52OevS9sZUQzMU5CWqZ36CXEgu9qpxhAAQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798820942;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7M+dxJCjIazYanL/jYl0IMLpTix6LOHdbjqxRKyUUdg=;
	b=Qt//vikGRMUPQ5h3OvIfBbj6BV5TwOZeD6SPUbENqnTprna0UyUJ9GK3FAoRAOr7gRWz
	 mfXTDksDYg5r1iaeTOXhhkyQKQwFIYlFh8qR7706UsLtqvC/5xaQfc4NAV03hsG1oRqiC
	 3Wn1I6y7jQAjmiKfAnSjJvt4gu/BxYjDX++BqZYjE6Dw7+3SE2/krUdPiHE0FQeQoVyEK
	 QLjMvt4+b/3ieEgpuNPwWrKWDTFF1vAJLzDaJ60dCHVcwBPGBKTXw570djD2CMprt/h65
	 TIWMY0LRnjLTyRbaDA4vrhYKMY+ixlCCKF5gXR5m6ExpAmpU1T6SIiEbf7Py7RQgc4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5D1M0M5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBDEF606A684;
	Fri,  1 Jan 2027 16:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5D1M0M5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC01D1F000C4;
	Fri,  1 Jan 2027 16:28:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798820942;
	bh=7M+dxJCjIazYanL/jYl0IMLpTix6LOHdbjqxRKyUUdg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=j5D1M0M56vgLvwoif4Z1vWwe3fZ1oQGcWRttOxa3RjYOvCs/k3C0O8hTiTqhBVGei
	 X/oU1TDSNIBet2azIrZzt219zNS4leuqf4au8pPW+YDQhNtvQlfZIaRXIzpEisHUf3
	 31FpnSsJDeG0h4iS7drzjdHKOLn5jHf8kDZzu66svprJc82USR7c7yZCTpzp9ac/Gb
	 RL5wegkHGdBwA+YigqUZttM4lH6yqe1tcvmqrFUyBKxlKIuZQCTPg0Rpdyy99Vg12j
	 jbVF033x8qV/NhhF+QyH6FQHaCcEwK3nnCLAAoMLNad7oEcVM/3dpvVJ3tUoFE0/OG
	 4ZGprNKnAu+WA==
Date: Fri, 1 Jan 2027 16:28:52 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Adil =?UTF-8?B?SMO8c3Jldg==?= Tepe <tadilhusrev@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 phone-devel@vger.kernel.org, Joshua Crofts <crofts@kernel.org>, Krzysztof
 Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v6 1/2] dt-bindings: iio: proximity: add Imagis ISG5320A
Message-ID: <20270101162852.008966cb@jic23-hlaptop>
In-Reply-To: <20270101-isg5320a-v6-1-1b6733222110@gmail.com>
References: <20270101-isg5320a-v6-0-1b6733222110@gmail.com>
	<20270101-isg5320a-v6-1-1b6733222110@gmail.com>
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

On Fri, 01 Jan 2027 06:08:23 +0300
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

It's not. However I'm not sure he'll care about that given the minor
nature of the change.
(note Sashiko had the Eagle eyes here not me ;)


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

Sashiko also notes that you say active-low here but use an edge interrupt
below.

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
> +            vdd-supply =3D <&grip_vdd>;
> +        };
> +    };
> +...
>=20

