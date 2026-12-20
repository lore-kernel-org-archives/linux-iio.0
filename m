Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797776068;
	b=vm/deTBeBDb/kbApUXb6CsgxFlP2LOy9t1QoD7SsI4VN4bAFMBweaaA4BcoR1y0cITa7
	 N9Wtk1snE26JqUoYWCvXrYXpJz5yh7UQfyyFXgA5P83RC6h7U/c+/1VkRQeDn0H38f6ht
	 VDx4TwYVE6IeIBjBm79+jgZ2ML45RuT//0RnAjXO6G0v0keamOACA0vQQYJ7cIG7H5yDe
	 78+5tanlc8we8PeJMoW3i3joNURzCzespSX+ZsX0IkVK2ncShyEexjzC43u2IIjKBDUIF
	 zUWx7iWQcGpHa57Cgz/tKOqf37wfJG4GU+IvyoppEXsg0KQnc4WifiiAXmVFtJFareQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776068;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8mHRv83xfEwpgcnfTVFh8IfLAJbOMc1rDSnSpRn/rOk=;
	b=K9ErOLyIdcnvCslrl7Z2PlFgKXkaHTY1SfqhVGV6gyVXDBL1AIsZeq3gEm1VMgT+j9fC
	 j2T35DONxc0VlbYEueR7+FIOhnPtfPPn5YM62iAV5Pb8GiwZ0+DSewTqtW4ZuB3bJMZDC
	 8OP8bbs6ogvamGpDqP2hyZpbsRZaUleGjMPt9Ju4zk2acTWgCBSjgofwjYyWlRhcxNWe2
	 cDRULnaIo3MEpKlBQxNqG9lRaR8YcFgWrbJNvdAY8le2gaweyM+rh7PsJHEFrgjHLD/5f
	 teg3R7HeQhrsuo9J85WBdZQ/ojVtQsvJ7x7U22z44P4qad5i83ays3m8VmwSOsW7aGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZx2E6sY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D37606A31A;
	Sun, 20 Dec 2026 14:14:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZx2E6sY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BB001F000D9;
	Sun, 20 Dec 2026 14:14:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797776067;
	bh=8mHRv83xfEwpgcnfTVFh8IfLAJbOMc1rDSnSpRn/rOk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=oZx2E6sYWA4gNX92xqJMA+ehJsKJ34n1dguCQ0B0IkFAdZ8pxMdgXISqWuzOaolQt
	 IY6ceRAeXIYLKoGOlHgOjic49vPGQNkZ9s3yKTQs/H+Q3JyDwFjutGAnLx2g9NU7WL
	 gQkUT8Fidfvv3C5UvvEluY78mFuvKxsOvVaEsyTRjguE75pRloYzvQnHFzMneMLSwT
	 NMMkIH+s1PTgC4GAb11AUD4Jb4sMXHflRqT/DfldHkcWfbMowKSVQHOslTVXyz1f/m
	 xtOMhoRW9fcUBEWFH8nzDVJqTIShQmz4elCzbD1z53ORB8ArV3rNExqNwzwQK4ULPt
	 yigG+zlMZpDcg==
Date: Sun, 20 Dec 2026 14:14:17 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Bruce Tsao via B4 Relay <devnull+bruce.tsao.analog.com@kernel.org>
Cc: bruce.tsao@analog.com, Michael Hennerich <Michael.Hennerich@analog.com>,
 Philipp Zabel <p.zabel@pengutronix.de>, linux-iio@vger.kernel.org, David
 Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux@analog.com
Subject: Re: [PATCH v2 1/4] dt-bindings: iio: dac: adi,ad5758: add AD5413
Message-ID: <20261220141417.1f5cf5ad@jic23-hlaptop>
In-Reply-To: <20261220-ad5413-upstream-v2-1-d4ec64d1431c@analog.com>
References: <20261220-ad5413-upstream-v2-0-d4ec64d1431c@analog.com>
	<20261220-ad5413-upstream-v2-1-d4ec64d1431c@analog.com>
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

On Sun, 20 Dec 2026 01:20:05 +0800
Bruce Tsao via B4 Relay <devnull+bruce.tsao.analog.com@kernel.org> wrote:

> From: Bruce Tsao <bruce.tsao@analog.com>
> 
> The AD5413 is a single-channel, 14-bit current and voltage output DAC.
> It shares the register map and the SPI protocol of the AD5758, but has
> no dc-to-dc converter, offers a single range per output function
> (+/-10.5 V or 0 mA to 24 mA) and has the SPI CRC enabled after reset.
> Document it in the AD5758 binding instead of in a binding of its own.
> 
> As adi,dc-dc-mode and the range properties do not apply to the AD5413,
> its output function is selected with adi,ch-func. The property is used
> at the top level, as adi,ad74115 does for its single channel, with the
> CH_FUNC_VOLTAGE_OUTPUT and CH_FUNC_CURRENT_OUTPUT values that
> adi,ad5710r and adi,max22007 use per channel. This follows the
> discussion of v1 [1]; comments from the devicetree maintainers on this
> choice are welcome.
> 
> Also describe the pins the binding did not cover so far and that both
> devices have: the FAULT output as an interrupt, the LDAC input as a
> GPIO and an external reference on REFIN as a supply. The supplies are
> named after the AVDD1, AVDD2, AVSS and VLOGIC pins; they are required
> for the AD5413 and optional for the AD5758.
> 
> Link: https://lore.kernel.org/r/20261128235457.525425a5@jic23-hlaptop [1]
> Signed-off-by: Bruce Tsao <bruce.tsao@analog.com>
> ---
>  .../devicetree/bindings/iio/dac/adi,ad5758.yaml    | 104 ++++++++++++++++++++-
>  1 file changed, 100 insertions(+), 4 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml b/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml
> index a0f2649129e0..c4c7e5da4f97 100644
> --- a/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml
> +++ b/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml
> @@ -4,20 +4,61 @@
>  $id: http://devicetree.org/schemas/iio/dac/adi,ad5758.yaml#
>  $schema: http://devicetree.org/meta-schemas/core.yaml#
>  
> -title: Analog Devices AD5758 DAC
> +title: Analog Devices AD5758 and AD5413 DACs
>  
>  maintainers:
>    - Michael Hennerich <Michael.Hennerich@analog.com>
>  
> +description:
> +  Single-channel current and voltage output DACs with an SPI interface. The
> +  AD5758 is a 16-bit device with an integrated dc-to-dc converter. The AD5413
> +  is a 14-bit device without the dc-to-dc converter; its output function is
> +  selected with adi,ch-func.
> +
>  properties:
>    compatible:
> -    const: adi,ad5758
> +    enum:
> +      - adi,ad5413
> +      - adi,ad5758
>  
>    reg:
>      maxItems: 1
>  
>    spi-cpha: true
>  
> +  interrupts:
> +    description: FAULT pin, active low.
> +    maxItems: 1
> +
> +  ldac-gpios:
> +    description: GPIO connected to the LDAC pin, active low.
> +    maxItems: 1
> +
> +  avdd1-supply:
> +    description: Positive analog supply on the AVDD1 pin.

The addition of all these supplies made me wonder.  How as the ad5758 powered?
Answer seems to be that it is an old binding from the text file days and we
weren't too careful around supplies.

If these are actually required for the older part, let us fix that up first
in a precursor patch.  Given I doubt we have any users in tree I'm fine with
annoying those out of tree with warnings.  So make them required if they
are in practice required for that device to work (some might be optional,
I haven't checked beyond looking at the block diagram in figure 1 of
https://www.analog.com/media/en/technical-documentation/data-sheets/ad5758.pdf

That should reduce the rules that you have to apply a bit.



> +
> +  avdd2-supply:
> +    description: Positive low voltage analog supply on the AVDD2 pin.
> +
> +  avss-supply:
> +    description: Negative analog supply on the AVSS pin.
> +
> +  vlogic-supply:
> +    description: Digital supply on the VLOGIC pin.
> +
> +  refin-supply:
> +    description:
> +      External 2.5 V reference connected to the REFIN pin. If not present, the
> +      internal reference is used, with REFOUT connected to REFIN.
> +
> +  adi,ch-func:
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    enum: [1, 2]
> +    description:
> +      Channel output function. The values are defined in
> +      <dt-bindings/iio/addac/adi,ad74413r.h>. Use CH_FUNC_VOLTAGE_OUTPUT (1)
> +      for voltage output or CH_FUNC_CURRENT_OUTPUT (2) for current output.
> +
>    adi,dc-dc-mode:
>      $ref: /schemas/types.yaml#/definitions/uint32
>      enum: [1, 2, 3]
> @@ -96,20 +137,49 @@ required:
>    - compatible
>    - reg
>    - spi-cpha
> -  - adi,dc-dc-mode
>  
>  allOf:
>    - $ref: /schemas/spi/spi-peripheral-props.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: adi,ad5413
> +    then:
> +      properties:
> +        adi,dc-dc-mode: false
> +        adi,dc-dc-ilim-microamp: false
> +        adi,range-microvolt: false
> +        adi,range-microamp: false
> +      required:
> +        - avdd1-supply
> +        - avdd2-supply
> +        - avss-supply
> +        - vlogic-supply
> +        - adi,ch-func
> +    else:
> +      properties:
> +        adi,ch-func: false
> +      required:
> +        - adi,dc-dc-mode
>    - if:
>        properties:
>          adi,dc-dc-mode:
>            enum: [1, 3]
> +      required:
> +        - adi,dc-dc-mode
>      then:
>        properties:
>          adi,range-microvolt: false
>        required:
>          - adi,range-microamp
> -    else:
> +  - if:
> +      properties:
> +        adi,dc-dc-mode:
> +          const: 2
> +      required:
> +        - adi,dc-dc-mode
> +    then:
>        properties:
>          adi,range-microamp: false
>        required:
> @@ -137,4 +207,30 @@ examples:
>              adi,slew-time-us = <125000>;
>          };
>      };
> +  - |
> +    #include <dt-bindings/gpio/gpio.h>
> +    #include <dt-bindings/iio/addac/adi,ad74413r.h>
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    spi {
> +        #address-cells = <1>;
> +        #size-cells = <0>;
> +
> +        dac@0 {
> +            compatible = "adi,ad5413";
> +            reg = <0>;
> +            avdd1-supply = <&avdd1>;
> +            avdd2-supply = <&avdd2>;
> +            avss-supply = <&avss>;
> +            vlogic-supply = <&vlogic>;
> +            interrupt-parent = <&gpio>;
> +            interrupts = <23 IRQ_TYPE_LEVEL_LOW>;
> +            ldac-gpios = <&gpio 24 GPIO_ACTIVE_LOW>;
> +            reset-gpios = <&gpio 22 GPIO_ACTIVE_LOW>;
> +            spi-cpha;
> +            spi-max-frequency = <1000000>;
> +            adi,ch-func = <CH_FUNC_VOLTAGE_OUTPUT>;
> +            adi,slew-time-us = <125000>;
> +        };
> +    };
>  ...
> 

