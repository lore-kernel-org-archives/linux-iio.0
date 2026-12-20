Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781106;
	b=uweSKYuaqUg9DKNy2e51RFG2X9Hbxv/YWLH60bmChotBYYRr10S9XHRFY3QdWCJbHscq
	 7y74B2YpRU2pNVUdy60b/IUkgewVsAlm7+c5zMts3uI4WHE3K16TshNYe5qRsS8mzAyKr
	 NXavyoCfK0tgMqPj3WphUbK5XvMFMGYb9G6+Z292vLTP0OKunnFW5FOr3Nm/UA0Gpce7E
	 SNqds+XLtbfVqbdthziGx3L8ruEGqe9yyiqZOFkiFVGt5K0m0r4M7I07MZVBKv+CYj4iS
	 dZ9EPxeEwl6lavZD+OCm/Y8/CYO/h/7a7bIpLp0Aff9ogZH6j9TgoNfAxPVkLlN9sWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781106;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5xpQBVlkyoBGnPu+JB6WKLV3V9tEtvg1LG4TK0uoGss=;
	b=GLLcngcD3up5kdP4dK5H6udeXmEoZTDS4eT5n8sK2dCM0zZO+GTDm6VI4LKcShiDvWpp
	 KPo/xL0Px3kvssLy5yR2/v2/GFaR9MSjYKT1HP4ZHAuNJi7a4O0zmMSUF/kKNiOFUmDoI
	 BRCK3RLOgGJGbq2VXlF/NiOIwKcwg77tMxrAekShmZGsvAlNgi7gxvwQta/tzcnV/Bpu7
	 5IfHZo41i+eqc8Nmoz1ccYPW/fQj6YGSl3EFPN2fSNeiP5T6hmAl3xiiVQVTHpHLHpVlH
	 VAbFMCoMakdw5XltpsNJ7d/DncYUpJ2N6GyQ4DXdvaKcUVaRPGXx7ShwrFfmFtSyLcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CrDbeP/v";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE94606A31A;
	Sun, 20 Dec 2026 15:38:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CrDbeP/v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B633A1F000DA;
	Sun, 20 Dec 2026 15:38:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797781105;
	bh=5xpQBVlkyoBGnPu+JB6WKLV3V9tEtvg1LG4TK0uoGss=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=CrDbeP/v8mNJ2rurH73/uQvi1xGMuGaYQ4m4u/d1NzP/72nZXLDycj9+MaIKI/b6x
	 DkjtNgf4KXzHgkivQlU1+Ypwt1+BN4UGrfzkzDW8CxEzx4mkDzEsVqWwMJS/zxy3cH
	 QGLjfT0Rmupe+hJ8OU5U7EwDaZzjZ0/LbiN7kcGRdnok3AwjA5Un7fAZTlNJv1gAnA
	 tlBUsoSga8I7xprf2FtPTzKLtLO8iQXSGmSgzYsktytKbgQXfuWWfBh3dVvZXncyoD
	 doyDR7vqQQQw5VJHE3VpFhSNNdibix9AGHmHj8YpnV5UYusSSkWNMD/OSTTcPrU5HP
	 0aa+2h64NBy6g==
Date: Sun, 20 Dec 2026 15:38:14 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Janani Sunil <janani.sunil@analog.com>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, "Ana-Maria Cusco"
 <ana-maria.cusco@analog.com>, Conor Dooley <conor.dooley@microchip.com>,
 <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux@analog.com>, <devicetree@vger.kernel.org>, Janani Sunil
 <jananisunil.dev@gmail.com>
Subject: Re: [PATCH v3 01/21] dt-bindings: iio: adc: ad4170-4: Restrict
 AD4170-4 only properties
Message-ID: <20261220153814.53c80eda@jic23-hlaptop>
In-Reply-To: <20261218-ad419x-release-v3-1-8c0cc98464b5@analog.com>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
	<20261218-ad419x-release-v3-1-8c0cc98464b5@analog.com>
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

On Fri, 18 Dec 2026 16:10:21 +0100
Janani Sunil <janani.sunil@analog.com> wrote:

> The binding also covers AD4190-4 and AD4195-4, which lack the integrated
> DAC, the XTAL1/XTAL2 pins and the third and fourth excitation current
> sources of AD4170-4. Gate all three on the compatible so only AD4170-4
> can select them.
> 
> AD4190-4 and AD4195-4 also cannot AC excite a bridge through their GPIO
> outputs, their CHOP_ADC AC excitation codes being reserved. Require both
> excitation pins and both nonzero excitation currents for AC excited
> bridges on those devices, so that chopping of the IOUT0 and IOUT1
> excitation currents remains the only AC excitation mode.
> 
> Fixes: 1b3cee41235b ("dt-bindings: iio: adc: Add AD4170-4")
> Acked-by: Conor Dooley <conor.dooley@microchip.com>
> Signed-off-by: Janani Sunil <janani.sunil@analog.com>

I'm going to apply as much of this set as is ready to go now.
Note that means that any future versions will need to have appropriate
tags in the cover letter for patches that it is dependent on.
Personally I'd just ask b4 to generate that for you, but it can be
done by hand.  The reason you need that to be in a particular form
is for sashiko to pull the patches from earlier versions such that it
applies on trees it will use.

Applied to the testing branch of iio.git.

Thanks,

Jonathan


> ---
>  .../devicetree/bindings/iio/adc/adi,ad4170-4.yaml  | 81 ++++++++++++++++++++--
>  1 file changed, 75 insertions(+), 6 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml b/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
> index da93213d12d4..ef5ca2ed8210 100644
> --- a/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
> +++ b/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
> @@ -134,17 +134,86 @@ properties:
>        maximum: 8
>  
>  allOf:
> -  # Some devices don't have integrated DAC
> +  # Only AD4170-4 has an integrated DAC. On the other devices, the DAC output is
> +  # not routed to the multiplexer either, making mux input number 20 reserved.
>    - if:
>        properties:
>          compatible:
> -          contains:
> -            enum:
> -              - adi,ad4190-4
> -              - adi,ad4195-4
> +          not:
> +            contains:
> +              const: adi,ad4170-4
>      then:
>        properties:
>          ldac-gpios: false
> +      patternProperties:
> +        "^channel@[0-9a-f]$":
> +          properties:
> +            diff-channels:
> +              items:
> +                anyOf:
> +                  - maximum: 19
> +                  - minimum: 21
> +
> +  # Only AD4170-4 can be clocked by an external crystal. The other devices
> +  # have no XTAL1 and XTAL2 pins.
> +  - if:
> +      properties:
> +        compatible:
> +          not:
> +            contains:
> +              const: adi,ad4170-4
> +    then:
> +      properties:
> +        clock-names:
> +          const: ext-clk
> +
> +  # AD4170-4 has four excitation current sources. The other devices have two.
> +  - if:
> +      properties:
> +        compatible:
> +          not:
> +            contains:
> +              const: adi,ad4170-4
> +    then:
> +      patternProperties:
> +        "^channel@[0-9a-f]$":
> +          properties:
> +            adi,excitation-pin-2: false
> +            adi,excitation-pin-3: false
> +            adi,excitation-current-2-microamp: false
> +            adi,excitation-current-3-microamp: false
> +
> +  # Only AD4170-4 can AC excite a bridge with its GPIO outputs. On the other
> +  # devices, an AC excited bridge needs chopped excitation currents on IOUT0
> +  # and IOUT1, which must be nonzero. The driver also requires them to be equal.
> +  - if:
> +      properties:
> +        compatible:
> +          not:
> +            contains:
> +              const: adi,ad4170-4
> +    then:
> +      patternProperties:
> +        "^channel@[0-9a-f]$":
> +          if:
> +            properties:
> +              adi,sensor-type:
> +                contains:
> +                  const: weighscale
> +            required:
> +              - adi,sensor-type
> +              - adi,excitation-ac
> +          then:
> +            required:
> +              - adi,excitation-pin-0
> +              - adi,excitation-pin-1
> +              - adi,excitation-current-0-microamp
> +              - adi,excitation-current-1-microamp
> +            properties:
> +              adi,excitation-current-0-microamp:
> +                minimum: 1
> +              adi,excitation-current-1-microamp:
> +                minimum: 1
>  
>    # Require to specify the interrupt pin when using interrupts
>    - if:
> @@ -198,7 +267,7 @@ patternProperties:
>            17: Internal temperature sensor
>            18: (AVDD-AVSS)/5
>            19: (IOVDD-DGND)/5
> -          20: DAC output
> +          20: DAC output (AD4170-4 only)
>            21: ALDO
>            22: DLDO
>            23: AVSS
> 

