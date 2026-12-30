Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636092;
	b=4S476crRb5W4ImJuRexbpVmRnHzgMtTnjzu3KXiBSFBWo6lxNkbPQW72ZJROb5kgR2Hb
	 RhXhJi0IDKHej5oAM7jf+EOJk4UmicxhicHz5emoz4dFb0x4+zc/LvzgVbRBkKfM7oJxo
	 mTlfAt1o1xlQInK3zKCWCI1VENmxUzfKaqYWDSlDI9noGBtXDP31myENLE35wbHRQdYhj
	 jlU3hliJQ+m2E1lJ6eM7i1Q3Wjk+xDcG8y5+Bbo8QezD8RI2466DeEwOMC55vFkch+0OU
	 Ijy815NGphkE9a9j2sO89IIcVs0vqGV1zhs35aHk9mo3kRvj/0kM7zCrLCdAWG/KGIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636092;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+M5BUpNLgYbeHg94kxfc8yRDFWj9rlrU4A8sxGfiXKU=;
	b=tZTlPdegPmXEGWV0faYcltu+2N2P23U0elOvNfDzdY2JaCXyWSjZpcgiShaguvXXNZGH
	 F4D6tP0xxLMYcsWXUdReMrUnee+0+C2xPoyyp/WaUtQOML6JVSeiMr1i75EzALsV1t7J5
	 ex9XawZYc7999UDZKjxcRzik+epcqJu9ZdZINviuAPWXCzIELDUYKrAPMMsdxTr/pSS/M
	 jjU5kgKup4LfimQ0c/XfzJK24BgFWpMN4avEOd4ydKczm1qspl+RmyV2pu3haWts457q6
	 nhEm/5y+33Vxfg8YojzT87jyk+EQC/qwBOJlktiCu3VN4tXZ4uziUL8xVOhoi4pD+Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PziWspnM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F4A9606A31F;
	Wed, 30 Dec 2026 13:08:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PziWspnM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAE6D1F000DC;
	Wed, 30 Dec 2026 13:08:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798636092;
	bh=+M5BUpNLgYbeHg94kxfc8yRDFWj9rlrU4A8sxGfiXKU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=PziWspnMaHhMZysr5H+FHwQGxq3Kc0DYIhKTzSDvgmlLeMJvxrdpLL9EUoJT1Zg9e
	 QnZfOLBbYI84ZwxiYe4ziIXcKQQYjNwESkczuw3YgsuHjplP1SH95i6oNjo8wWqBIE
	 fVVSIZCLQSBJrGcdHZp0/0nkqO//a3bCcNtXduBECxUwWGFx2I6IkDZLlpmV4QRsbo
	 eT/vJu5WMfwztfVbC9rUHPcydJlenA6XSlcDn02SlTyJDoK2UsVqPS0MUqImrdjAWQ
	 jPfTISsifVqSzfeiex8VJg6bxjqsaissTEAhStBKtoKfxbtIHziscwj3W8mE6Nkzqy
	 gtdvssidMsyJQ==
Date: Wed, 30 Dec 2026 13:08:03 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org>
Cc: jimmie.lin@gmail.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: iio: accel: add the Bosch BMA530
 and BMA580
Message-ID: <20261230130803.64c0f44e@jic23-hlaptop>
In-Reply-To: <20261214-b4-bma530-v2-1-b309a8948973@gmail.com>
References: <20261214-b4-bma530-v2-0-b309a8948973@gmail.com>
	<20261214-b4-bma530-v2-1-b309a8948973@gmail.com>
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 14 Dec 2026 19:15:50 -0500
Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org> wrote:

> From: Haipeng Lin <jimmie.lin@gmail.com>
> 
> The BMA5 family with BMA530/BMA580 are 16-bit triaxial accelerometers
> with I2C, I3C and SPI interfaces.

Why are fallback compatibles not appropriate?  i.e. what are the differences
that means the driver needs to know if it has a BMA530 vs a BMA580.

Currently the driver doesn't seem to do anything much different for one than
vs the other.

Given device supports SPI I'd expect the normal stuff to drag in the
SPI configuration properties and potentially also some constraints on those.
May even be worth an SPI example even though you are only supporting i2c for now.

Jonathan

> 
> Add MAINTAINERS entry for dt-binding.
> 
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
> ---
>  .../bindings/iio/accel/bosch,bma530.yaml           | 66 ++++++++++++++++++++++
>  MAINTAINERS                                        |  6 ++
>  2 files changed, 72 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/iio/accel/bosch,bma530.yaml b/Documentation/devicetree/bindings/iio/accel/bosch,bma530.yaml
> new file mode 100644
> index 000000000000..df92d6a8be4b
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/iio/accel/bosch,bma530.yaml
> @@ -0,0 +1,66 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/iio/accel/bosch,bma530.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Bosch BMA530 and BMA580 Triaxial Acceleration Sensors
> +
> +maintainers:
> +  - Haipeng Lin <jimmie.lin@gmail.com>
> +
> +description: |
> +  BMA5 family of 16-bit triaxial accelerometers with I2C, I3C, and SPI
> +  interfaces.
> +
> +  Specifications about the sensor can be found at:
> +    https://www.bosch-sensortec.com/media/boschsensortec/downloads/datasheets/bst-bma530-ds000.pdf
> +    https://www.bosch-sensortec.com/media/boschsensortec/downloads/datasheets/bst-bma580-ds000.pdf
> +
> +properties:
> +  compatible:
> +    enum:
> +      - bosch,bma530
> +      - bosch,bma580
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    minItems: 1
> +    maxItems: 2
> +
> +  interrupt-names:
> +    minItems: 1
> +    items:
> +      - enum: [INT1, INT2]
> +      - const: INT2
> +
> +  vdd-supply: true
> +
> +  mount-matrix:
> +    description: an optional 3x3 mounting rotation matrix.
> +
> +required:
> +  - compatible
> +  - reg
> +  - vdd-supply
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    i2c {
> +        #address-cells = <1>;
> +        #size-cells = <0>;
> +
> +        accelerometer@18 {
> +            compatible = "bosch,bma530";
> +            reg = <0x18>;
> +            vdd-supply = <&vdd>;
> +            mount-matrix = "-1", "0", "0",
> +                           "0", "1", "0",
> +                           "0", "0", "1";
> +        };
> +    };
> +...
> diff --git a/MAINTAINERS b/MAINTAINERS
> index d748974b429f..cf03b19a0a71 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -4987,6 +4987,12 @@ S:	Maintained
>  F:	Documentation/devicetree/bindings/iio/accel/bosch,bma400.yaml
>  F:	drivers/iio/accel/bma400*
>  
> +BOSCH SENSORTEC BMA530/BMA580 ACCELEROMETER IIO DRIVER
> +M:	Haipeng Lin <jimmie.lin@gmail.com>
> +L:	linux-iio@vger.kernel.org
> +S:	Maintained
> +F:	Documentation/devicetree/bindings/iio/accel/bosch,bma530.yaml
> +
>  BOSCH SENSORTEC BMI270 IMU IIO DRIVER
>  M:	Alex Lanzano <lanzano.alex@gmail.com>
>  L:	linux-iio@vger.kernel.org
> 

