Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129724;
	b=Rat2n0hOjktH32qUMmC6LnoqhA3sQlpB6VRyi6rBL91Oc8s102xAWEkA4HFFPjPupSy3
	 LZatQwWOU5ni0j8eFBLuMFwgB9Z200Zy/qOt3Xhbt9AwA54kmg2gWKqOlDH9BWMivIWI6
	 rDPEZRkkJCguR/65QH8xEka77NiGgCskWi/gvQkt3YXxBxSri48ewP2xfRKaDTHWhxrDg
	 x2AJINLNky5OzfIPhYTL45/XsvIkfARZsNInZ3RbGpTJIIh7z8/fd0kCXJhLn+O9RLZRy
	 OirqMOKZVqafx6o90zUiL0dmjaLooYU1akDFzqmMuXQf0Amfzi3WSuT8ffB7FUZdJqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129724;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OYhSPxvk+Ji8ELYHAAtjCLHCLRyTodE3Uk9sYa2pxYo=;
	b=on63HSUZ/4KFpY6+8y++ir6mBULoSvxlCsAzjxJapRcvW68SDmCajXr3jw+TVkUSbumN
	 oJy/ab+72DiWUsWtW/mA3CwUpLxCRB3kpI9LvLd63EVEzboPUuHjC8M8Wr26wm4eObaPZ
	 jwWOAzk+1kzGwvXURiLEkriW5+v46OnvtvW6A/PhoaIF++97NqW2L3CXGlsnTaVx1/Tk4
	 UgArL+TD6sLjkcBeoROuMWtsmezv8DvBJfxjQnzSRjmihDvYpVy++ZlosrTKL1QD42QGX
	 q98ySwuHxt3y8Y2WdoOXq7VbeseMjKcH+IM7vEqMU8gaFcFIi9wiWJRSQtNlBxyatvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nbvnEKn+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0136606A31D;
	Sun, 13 Dec 2026 02:42:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nbvnEKn+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 956C71F00936;
	Sun, 13 Dec 2026 02:42:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797129724;
	bh=OYhSPxvk+Ji8ELYHAAtjCLHCLRyTodE3Uk9sYa2pxYo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=nbvnEKn+jdvjHz00Rd1ZLmhNxvP1bUMKxPaEHFhMw0u7y7eAkFs+EhFokOd0OsEju
	 EFm09e1iJFpmRP79Zc5nyIaJd1Y43UKGwJsB9l2u1T0+2PTeqjLgnmUH9riUkRz8xu
	 sJkZwSD0HmtbFatrspnIh9iYzSTRMQSDnzrwnG2AsY4bnI5rcXyKUxnC2gt0HPr8Zu
	 o1miVdSDRuqpAXa4h7viEN4WjXT8x0yu8Pf+AG/8O4sylJQonLIHmRkQko9VyYDQJR
	 1nrfS5Q0srixd3yADCzhtdp9GYjuqVwcxI3MzA34/RF7HHRUneomkENeWrZDqfyJ5J
	 NgJ7G05kWczUw==
Date: Sun, 13 Dec 2026 02:41:58 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
Cc: <dlechner@baylibre.com>, <nuno.sa@analog.com>, <andy@kernel.org>,
 <Michael.Hennerich@analog.com>, <robh@kernel.org>, <krzk+dt@kernel.org>,
 <conor+dt@kernel.org>, <songqiang1304521@gmail.com>,
 <linux-iio@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux@analog.com>
Subject: Re: [PATCH 1/2] dt-bindings: iio: adc: add AD5940/AD5941
Message-ID: <20261213024158.049a13aa@jic23-hlaptop>
In-Reply-To: <20261211142812.852-2-johnerasmusmari.geronimo@analog.com>
References: <20261211142812.852-1-johnerasmusmari.geronimo@analog.com>
	<20261211142812.852-2-johnerasmusmari.geronimo@analog.com>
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 11 Dec 2026 22:28:11 +0800
John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com> wrote:

> From: Song Qiang <songqiang1304521@gmail.com>
> 
> The AD5940 and AD5941 are high precision, impedance and electrochemical
> analog front ends with an SPI interface. They only differ in package:
> the AD5941 has 3 AFE GPIOs instead of 8 and no AIN6 input.
> 
> Add a binding for them. The ADC mux inputs of each channel are given as
> numbers in diff-channels, and interrupt-names selects the AFE GPIO that
> outputs the interrupt.
> 
> Link: https://www.analog.com/media/en/technical-documentation/data-sheets/ad5940-5941.pdf
> Signed-off-by: Song Qiang <songqiang1304521@gmail.com>
> [Jem: ported from the 4.14 GSoC branch, made the schema valid and
>  aligned it with the Rev. G datasheet: 12.5 MHz maximum SPI clock,
>  AVDD/DVDD/IOVDD supplies, reset-gpios, AD5941 support, standard label
>  property for channels, documented the ADC mux inputs, interrupt
>  names for the interrupt pin]

Too much info for here.  Just go with something vague like 'Adding missing
elements of schema'. It's not a change log but rather an explanation of
what scale of changes were made to support the DCO requirements.

As Andy suggested for the driver patch, looks like a missing Co-developed-by tag
which would also serve much the same purpose.

Various comments inline.

> Signed-off-by: John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
> ---
>  .../bindings/iio/adc/adi,ad5940.yaml          | 173 ++++++++++++++++++
>  MAINTAINERS                                   |   8 +
>  2 files changed, 181 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/iio/adc/adi,ad5940.yaml
> 
> diff --git a/Documentation/devicetree/bindings/iio/adc/adi,ad5940.yaml b/Documentation/devicetree/bindings/iio/adc/adi,ad5940.yaml
> new file mode 100644
> index 0000000000000..a6d37d42dca1b
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/iio/adc/adi,ad5940.yaml
> @@ -0,0 +1,173 @@
> +# SPDX-License-Identifier: GPL-2.0
> +# Copyright (C) 2019 Song Qiang <songqiang1304521@gmail.com>
> +# Copyright 2026 Analog Devices Inc.
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/iio/adc/adi,ad5940.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Analog Devices AD5940/AD5941 High Precision, Impedance and Electrochemical Front End
> +
> +maintainers:
> +  - John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
> +
> +description: |
> +  Analog Devices AD5940 and AD5941 high precision, impedance and
> +  electrochemical analog front ends with an SPI interface. The two parts only
> +  differ in package: the AD5941 has 3 AFE GPIOs and no AIN6 input.
> +
> +  Datasheet:
> +    https://www.analog.com/media/en/technical-documentation/data-sheets/ad5940-5941.pdf
> +
> +allOf:

This is not normally in this location. Look at other bindings
for the ordering that is expected.

> +  - $ref: /schemas/spi/spi-peripheral-props.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: adi,ad5941
> +    then:
> +      properties:
> +        interrupt-names:
> +          items:
> +            - const: gpio0
> +      patternProperties:
> +        "^channel@[0-9a-f]+$":
> +          properties:
> +            diff-channels:
> +              items:
> +                - not:
> +                    const: 22
> +                - not:
> +                    const: 14
> +
> +properties:
> +  compatible:
> +    enum:
> +      - adi,ad5940
> +      - adi,ad5941
> +
> +  reg:
> +    maxItems: 1
> +
> +  spi-max-frequency:
> +    maximum: 12500000
> +
> +  avdd-supply:
> +    description: Analog supply (AVDD), 2.8 V to 3.6 V.
> +
> +  dvdd-supply:
> +    description:
> +      Digital supply (DVDD), 2.8 V to 3.6 V. It must be driven before IOVDD.
> +
> +  iovdd-supply:
> +    description: Digital input/output supply (IOVDD), 1.8 V or 2.8 V to 3.6 V.
> +
> +  interrupts:
> +    maxItems: 1
> +    description: Interrupt controller 0 output of the AFE.

If there are 3 names, why can't they all be wired?  Sure the OS may
decide to use only one for the interrupt, but the DT binding is
about the wiring not that choice.

> +
> +  interrupt-names:
> +    items:
> +      - enum: [gpio0, gpio3, gpio6]
> +    description:
> +      Name of the AFE GPIO that outputs the interrupt controller 0 signal.
> +      Only gpio0 is available on the AD5941.

Restrict that in the binding, not the comment.

> +

> +
> +patternProperties:
> +  "^channel@[0-9a-f]+$":
> +    type: object
> +    $ref: adc.yaml
> +    unevaluatedProperties: false
> +
> +    properties:
> +      reg:
> +        description: Index of this channel, starting from 0.
> +
> +      diff-channels:
> +        description: |
> +          Positive and negative input of the ADC mux for this channel. The
> +          inputs of the temperature sensor, the high speed TIA and the
> +          excitation buffer are not supported yet. The low power TIA, the

Why are those not described in the binding?  We don't care whether the
driver supports them yet.  If there is something sufficiently complex and
hard to describe, we might hold off on adding that to the binding but
it is very unusual to do that.

> +          excitation amplifier, VBIAS0 and VZERO0 inputs only give
> +          meaningful readings when the block they belong to is enabled,
> +          which is not supported yet either.

Smells like a driver problem. Not a binding one.

> +
> +          Positive input: 0 floating, 4 to 7 AIN0 to AIN3, 8 AVDD/2, 9 DVDD/2,
> +          10 AVDD_REG/2, 12 VBIAS_CAP, 13 DE0, 14 SE0, 16 2.5 V reference
> +          divided by 2, 20 AIN4, 22 AIN6, 23 VZERO0, 24 VBIAS0, 25 VCE0, 26
> +          VRE0, 31 VCE0 divided by 2, 33 low power TIA output, 35 AGND_REF.

Use a formatted entry and put those in a bulleted list or similar.
We may want to do something cleaner than a numbered list with holes
in it.

> +
> +          Negative input: 0 floating, 2 low power TIA, 4 to 7 AIN0 to AIN3, 8
> +          VBIAS_CAP, 12 AIN4, 14 AIN6, 16 VZERO0, 17 VBIAS0, 20 excitation
> +          amplifier.
> +
> +          AIN6 is not available on the AD5941.
> +        items:
> +          - enum: [0, 4, 5, 6, 7, 8, 9, 10, 12, 13, 14, 16, 20, 22, 23, 24,
> +                   25, 26, 31, 33, 35]
> +          - enum: [0, 2, 4, 5, 6, 7, 8, 12, 14, 16, 17, 20]
> +
> +    required:
> +      - reg
> +      - diff-channels
> +
> +required:
> +  - compatible
> +  - reg
> +  - spi-max-frequency
> +  - avdd-supply
> +  - dvdd-supply
> +  - iovdd-supply
> +  - interrupts
> +  - interrupt-names

It is very rare that a device fundamentally requires interrupts as timing tends
to be well enough known that polling can be used. Whether the driver requires
them is a separate question. It is absolutely fine to have a driver that
is dependent on an optional bit of the dt-binding. If that binding element isn't
present, driver fails to probe. 

> +  - '#address-cells'
> +  - '#size-cells'
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    spi {
> +        #address-cells = <1>;
> +        #size-cells = <0>;
> +
> +        adc@0 {
> +            compatible = "adi,ad5940";
> +            reg = <0>;
> +            spi-max-frequency = <12500000>;
> +            avdd-supply = <&vdd_3v3>;
> +            dvdd-supply = <&vdd_3v3>;
> +            iovdd-supply = <&vdd_3v3>;
> +            interrupt-parent = <&gpio>;
> +            interrupts = <24 IRQ_TYPE_EDGE_FALLING>;
> +            interrupt-names = "gpio0";
> +            #address-cells = <1>;
> +            #size-cells = <0>;
> +
> +            channel@0 {
> +                reg = <0>;
> +                diff-channels = <25 17>;
> +                label = "Vce-Vbias";
> +            };
> +
> +            channel@1 {
> +                reg = <1>;
> +                diff-channels = <4 17>;
> +                label = "ain0-Vbias";

If generally use of label is to say what the channel inputs
are, you could generate default labels in the driver and only
override them here if some board designer prefers something more
unusual.

> +            };
> +        };
> +    };
> +...
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 857422d8fd658..fd97aa0e27499 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -470,6 +470,14 @@ F:	drivers/iio/dac/ad5446-spi.c
>  F:	drivers/iio/dac/ad5446.c
>  F:	drivers/iio/dac/ad5446.h
>  
> +AD5940 ANALOG FRONT END DRIVER
> +M:	John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
> +L:	linux-iio@vger.kernel.org

Nope.  See patch on list removing all L lines from individual drivers for
an explanation of why.

> +S:	Supported
> +W:	https://wiki.analog.com/resources/eval/user-guides/ad5940
> +W:	https://ez.analog.com/linux-software-drivers
> +F:	Documentation/devicetree/bindings/iio/adc/adi,ad5940.yaml
> +
>  AD714X CAPACITANCE TOUCH SENSOR DRIVER (AD7142/3/7/8/7A)
>  M:	Michael Hennerich <michael.hennerich@analog.com>
>  S:	Supported

