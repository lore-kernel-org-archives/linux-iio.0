Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798816518;
	b=LxiFFuOh4WOTkG5e1fmGx6XUmztz7f8GdpkSmYxgSVzwZ52QXS6UBdW/h22xLuyR6DBy
	 vaTY0VNCPaCivu5gI3t5Lzis8+8uweJZoiSj7Kv1+OZtX5wfv0P0fxXJpjJfAaquPTL3S
	 sQXrULIBQZCyV5yPLuOc1CAXy5EjiBVtL7if8rStZxNbcWdDRY+g9BNmTt55zNloGM9tL
	 wIKd0J3OBUJKj4nptZCeDrtUEh2jp71h/Z3TEYTqqMj95TLVIl6oj1pCRrUQTNJnAZEmF
	 Vo/7aH8Jit+pg6KW56XzN0Ke8GN1putM5YiZhZ1AebgMS1pKmKSDkGy8VozZOptWejg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798816518;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=51EgWeqscVPmnnVdnyaAmYBgrtOD/5/xbV0EOW4cgoY=;
	b=1A4cQFZe/PvcJVlN7dQ1PA9utl27nAb/8XoSLnaUz4U6mo+d8hkqgLyxdm7gA7x8OW29
	 HlEegnIHxhG5eNkaFRXysEVgbIF3et/vpodRJ4WaVQ3CGFjJX/MhQP0mENqOggOZjNx07
	 xYvsPRCnIx+9cji024wFHRtQ8+eWk5/9Y+TMXrVR84o2sovYJMSSncwdz3Gg352So1NxS
	 Z3lkTU/4TuLNGxhc3zHjAmRY+MI1tnIo1Miep5peMHuWc3LAfkvcknAWSOvaqcTc4o3Nc
	 BZs0rbJ8HWmLciU2+JaZv8IhBNCJ/q8/PfF/90d17YGisqncXGomTlXhSib6wbgn98g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fKdtqs8/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D15D606A684;
	Fri,  1 Jan 2027 15:15:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fKdtqs8/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 693C11F000CA;
	Fri,  1 Jan 2027 15:15:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798816517;
	bh=51EgWeqscVPmnnVdnyaAmYBgrtOD/5/xbV0EOW4cgoY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=fKdtqs8/GE0+9WuPeyWxS2N5tHwyylpW8gme5/fL1K6qiT/NwdoKuSyK6mXRFY+FY
	 DouDoEGahrKqggNO34FH81kOmp7f/DWGaS3wfKBDdYiw/TWh/EfoZmI2SztQU4btvI
	 N3B2JeS5hi5UJKSU/M8XuOrdtix/hI1+dqNw7uBbxnHVrlhBrIk8c95+d19NskJ7/O
	 CnT5tmZT9TNVFVyqUbgaXwdWlVB7gv6b6DGbjsFsvtnjsjVwAesEnXVfjMPleOFHgl
	 C4yXcekpmYhJzOoW78a0Wj15xgrUpyQu34nLqR+deZ0NAHuuC0jcjMZsl9p7KF33TZ
	 z9LZ8BDW6Y+2A==
Date: Fri, 1 Jan 2027 15:15:07 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Bruce Tsao via B4 Relay <devnull+bruce.tsao.analog.com@kernel.org>
Cc: bruce.tsao@analog.com, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>,
 Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner
 <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 linux@analog.com, linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/9] dt-bindings: iio: dac: adi,ad5758: add the
 supplies
Message-ID: <20270101151507.7a931710@jic23-hlaptop>
In-Reply-To: <20261231-ad5413-upstream-v3-1-cdb880ce3280@analog.com>
References: <20261231-ad5413-upstream-v3-0-cdb880ce3280@analog.com>
	<20261231-ad5413-upstream-v3-1-cdb880ce3280@analog.com>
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

On Thu, 31 Dec 2026 22:45:37 +0800
Bruce Tsao via B4 Relay <devnull+bruce.tsao.analog.com@kernel.org> wrote:

> From: Bruce Tsao <bruce.tsao@analog.com>
> 
> The AD5758 has four supply pins, AVDD1, AVDD2, AVSS and VLOGIC, but
> the binding describes none of them. Add them.
> 
> AVDD1, AVDD2 and VLOGIC are needed for the device to work. AVDD2 may
> share the supply of AVDD1, and VLOGIC may be driven by the VLDO
> output. AVSS can be tied to AGND only for a unipolar current output;
> the data sheet gives a negative maximum for a unipolar voltage output
> and the bipolar ranges need a negative AVSS. Require avss-supply for
> the voltage output and for the current ranges whose lower limit is not
> 0 or 4000 uA.

If vlogic is driven by vldo how do you describe it?  I think for similar
cases where it is a standard circuit design to loop an output regulator
back in as an input regulator we have previously just described it as
optional and added detail in the description about that wiring.

> 
> Devicetrees that do not describe the supplies now get a warning from
> dtbs_check. I found no users in the tree.

Probably just: No users in tree.

Actual dt bit looks good to me.

Jonathan


> 
> Signed-off-by: Bruce Tsao <bruce.tsao@analog.com>
> ---
>  .../devicetree/bindings/iio/dac/adi,ad5758.yaml    | 39 ++++++++++++++++++++++
>  1 file changed, 39 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml b/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml
> index a0f2649129e0..a9b040ac3dee 100644
> --- a/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml
> +++ b/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml
> @@ -18,6 +18,20 @@ properties:
>  
>    spi-cpha: true
>  
> +  avdd1-supply:
> +    description: Positive analog supply on the AVDD1 pin.
> +
> +  avdd2-supply:
> +    description: Positive low voltage analog supply on the AVDD2 pin.
> +
> +  avss-supply:
> +    description:
> +      Negative analog supply on the AVSS pin. Optional only for unipolar
> +      current output, where AVSS may be tied to AGND.
> +
> +  vlogic-supply:
> +    description: Digital supply on the VLOGIC pin.
> +
>    adi,dc-dc-mode:
>      $ref: /schemas/types.yaml#/definitions/uint32
>      enum: [1, 2, 3]
> @@ -97,6 +111,9 @@ required:
>    - reg
>    - spi-cpha
>    - adi,dc-dc-mode
> +  - avdd1-supply
> +  - avdd2-supply
> +  - vlogic-supply
>  
>  allOf:
>    - $ref: /schemas/spi/spi-peripheral-props.yaml#
> @@ -114,6 +131,24 @@ allOf:
>          adi,range-microamp: false
>        required:
>          - adi,range-microvolt
> +  - if:
> +      anyOf:
> +        - properties:
> +            adi,dc-dc-mode:
> +              const: 2
> +          required:
> +            - adi,dc-dc-mode
> +        - properties:
> +            adi,range-microamp:
> +              items:
> +                - not:
> +                    enum: [0, 4000]
> +                - {}
> +          required:
> +            - adi,range-microamp
> +    then:
> +      required:
> +        - avss-supply
>  
>  unevaluatedProperties: false
>  
> @@ -128,6 +163,10 @@ examples:
>              reg = <0>;
>              spi-max-frequency = <1000000>;
>              spi-cpha;
> +            avdd1-supply = <&avdd1>;
> +            avdd2-supply = <&avdd2>;
> +            avss-supply = <&avss>;
> +            vlogic-supply = <&vlogic>;
>  
>              reset-gpios = <&gpio 22 0>;
>  
> 

