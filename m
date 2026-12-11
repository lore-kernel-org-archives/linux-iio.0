Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952875;
	b=MsIJ1OhMJP4saahszDpGIQgjYq+Owc6aktk9/Y5NFcjDAoUk+PJzQG1b+DFzaqKh/qZF
	 V1GHG+i6vmuz3b6fkSzk/KCSRGq5xa/ZtwrKovNldX8X2QzJmYemZFxVcBDYRjPdCv4RF
	 xH07AHFRhD5mNbthEx7Rey6Hd88gtzCDvsVJpiurSrIq6eEbuWy0f9TOL9ul9ljm5QeSL
	 g/zyqt0y91dL9ktVsc+bzdC/fPzIirRPHSyqCxqxVmaEnf6omaU1MXj4/JWbY+g6CK73g
	 DApifZhXaI9y1xigA75FQ/xxUOfFTLph1rkw0QGGQ0cT+k5LyZWP7W8UV6EuWh9Vp5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952875;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=R/nupsEliKhhp52k6sLKDTKA8p/ZWKMpmOBYZWhpBfM=;
	b=U8SJXMN7pq9I4WTxnY24X4fd0B4xOL5gIQ0U56KdGb5rP+v+f5MlIWGThAW++7FWZLkm
	 8fNsGVEFXeTYofKTbzIbjvVLZYXYJ0RheSreZKmAnChgk2Tcm6ffsbcVHfzTMWLguwCvx
	 ImpIJ9mBH5yZwTOgJ7AmNpWM5iQOctgFRhFpT4ezilJZM/85ocS8g8UG/DyQxoQPnEZQr
	 1EDM1zUg01bXqW3thUKH9jy147goVDxbryXhEDvf5NFbs0YAqXR3WpVCHGi9y5t6w9gOR
	 G1TLpXj/Bc4zcoQPQUYb3u5yXynJ3e3oGW9TTziLKvAYS8evlh3kgky2QIo9gTm7zVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BKjdp0c/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20F23606A31A;
	Fri, 11 Dec 2026 01:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BKjdp0c/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74D361F0092B;
	Fri, 11 Dec 2026 01:34:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796952874;
	bh=R/nupsEliKhhp52k6sLKDTKA8p/ZWKMpmOBYZWhpBfM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BKjdp0c/dKKxkIrg5LqO2CqI/TZ9ZB1JtQ9dBgUO8ga4fdV/AYB2PGWA6k6WmJHbU
	 3xODA3936qiqvVeUw2MEnEG4JY5BPZwf8R9ikZKjcb+FbWcm1r1D946skrFvSnzGqc
	 DNaH7Da8kcMKfLJr62FNaiZCqow2XME/M+pZYwDhhdwC8AhOF2zuL6k9SPN4vM/TKf
	 RogmqKYIMq6MkWN/dVbDoxAoC+HDA7zXjzhUflvWnJlnz7ERd4cbhcjd1QaF45eDCo
	 HN67XXXd23EGSEbvettpTZg2Q427kREB4YeD/6foj92gD3cfzTNR+GGh7OhYr7lghq
	 ws/HTzj54eDEg==
Date: Thu, 10 Dec 2026 19:34:32 -0600
From: Rob Herring <robh@kernel.org>
To: Damon Ding <damon.ding@rock-chips.com>
Cc: Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	William Breathitt Gray <wbg@kernel.org>, Lee Jones <lee@kernel.org>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Amin Gattout <amin.gattout@gmail.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Michael Riesch <michael.riesch@collabora.com>,
	Alexey Charkov <alchark@flipper.net>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	linux-rockchip@lists.infradead.org, linux-pwm@vger.kernel.org,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: Re: [PATCH v7 1/5] dt-bindings: pwm: Add Rockchip RK3576 PWMv4
 controller
Message-ID: <20261211013432.GA1904045-robh@kernel.org>
References: <20261210100131.2726134-1-damon.ding@rock-chips.com>
 <20261210100131.2726134-2-damon.ding@rock-chips.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210100131.2726134-2-damon.ding@rock-chips.com>

On Thu, Dec 10, 2026 at 06:01:27PM +0800, Damon Ding wrote:
> The Rockchip RK3576 SoC has a newer PWM controller IP revision than
> previous Rockchip SoCs. This IP, called "PWMv4" by Rockchip, introduces
> several new features, and consequently differs in its bindings.
> 
> The PWMv4 hardware is a multi-function block: PWM generation, capture
> and other functions share the same register range, clocks and
> interrupt. Model the shared resources in the controller node; only one
> function may be active per channel at a time, selected by the
> "rockchip,pwm-mode" property.
> 
> The controller can use the "pwm", "osc" or "rc" clock as its working
> clock. And the interrupt is used to signal events of the individual
> functions, such as the end of a capture.
> 
> Also add a MAINTAINERS entry for the Rockchip PWM subsystem, which
> takes over maintainership of the existing pwm-rockchip driver and its
> binding.
> 
> Co-developed-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
> Signed-off-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
> Signed-off-by: Damon Ding <damon.ding@rock-chips.com>
> 
> ---
> 
> Changes in v6:
> - Model the PWMv4 block as a multi-function controller node with
>   function child nodes instead of a single PWM controller node.
> - Add child bindings for the PWM generation and capture functions.
> - Rename the MAINTAINERS section from "ROCKCHIP MFPWM" to
>   "ROCKCHIP PWM".
> - Describe the clocks as controller working clocks, and select the
>   source statically via "rockchip,clk-src".
> - Drop the Reviewed-by tags, as the binding was substantially reworked.
> 
> Changes in v7:
> - Drop the function child nodes and add "rockchip,pwm-mode" to select
>   the channel function out of the six hardware functions (default PWM
>   generation). "#pwm-cells" is tied to the PWM mode in the schema.
> - Drop the now unnecessary #address-cells and #size-cells properties.
>   (Sashiko)
> - Describe the hardware only and reference pinctrl-consumer.yaml, as
>   the channel node carries the pinctrl of the active function.
>   (Sashiko)
> - Move rockchip,clk-src after the standard properties. (Sashiko)
> - Add the pwm-rockchip.yaml to the MAINTAINERS entry, and add the
>   remaining files to it together with the patches introducing them.
>   (Sashiko)
> - Drop Nicolas from the maintainers of the new binding and the
>   MAINTAINERS entry; he is welcome to be added back if he wants to
>   continue maintaining Rockchip PWM.
> ---
>  .../bindings/pwm/rockchip,rk3576-pwm.yaml     | 147 ++++++++++++++++++
>  MAINTAINERS                                   |  10 ++
>  2 files changed, 157 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
> 
> diff --git a/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml b/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
> new file mode 100644
> index 000000000000..f972927eabfd
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
> @@ -0,0 +1,147 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/pwm/rockchip,rk3576-pwm.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Rockchip PWMv4 controller
> +
> +maintainers:
> +  - Damon Ding <damon.ding@rock-chips.com>
> +
> +description: |
> +  The Rockchip PWMv4 controller is a multi-function hardware block found on
> +  several Rockchip SoCs, such as the RK3576. It supports generating PWM
> +  signals, capturing PWM signals and several other functions that share the
> +  same register range, clocks and interrupt.
> +
> +  The node describes the shared resources of a single channel. Only one
> +  function may be enabled per channel at a time. The function is selected
> +  with the "rockchip,pwm-mode" property, which defaults to PWM generation.
> +
> +  The controller can use the "pwm", "osc" or "rc" clock as its working clock.
> +  The interrupt is used to signal events of the individual functions, such
> +  as the end of a capture.
> +
> +properties:
> +  compatible:
> +    const: rockchip,rk3576-pwm
> +
> +  reg:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: Working clock of the controller, from a configurable PLL.
> +      - description: APB bus clock used for register accesses.
> +      - description: 24 MHz crystal oscillator clock, fixed alternative source.
> +      - description: 400 kHz RC oscillator clock, fixed alternative source.
> +
> +  clock-names:
> +    items:
> +      - const: pwm
> +      - const: pclk
> +      - const: osc
> +      - const: rc
> +
> +  interrupts:
> +    maxItems: 1
> +    description: Used by the individual functions to signal events.
> +
> +  "#pwm-cells":
> +    const: 3
> +    description:
> +      Makes the channel a PWM provider for consumers to reference. It is
> +      required when the channel generates PWM output and must not be
> +      present for any other function.
> +
> +  rockchip,clk-src:
> +    description: |
> +      Select the clock source of the PWM controller. The "pwm" clock comes
> +      from the CRU, "osc" is the 24 MHz oscillator, and "rc" is the internal
> +      RC oscillator.
> +    $ref: /schemas/types.yaml#/definitions/string
> +    enum: [pwm, osc, rc]
> +    default: pwm
> +
> +  rockchip,pwm-mode:
> +    description: |
> +      Select the function of the channel:
> +      - "pwm": PWM signal generation (default)
> +      - "capture": measure the durations of high/low levels of an input signal
> +      - "freq-meter": measure the frequency of an input signal
> +      - "ab-counter": count edges of A/B phase signals
> +      - "ir-tx": infrared transmit
> +      - "ir-rx": infrared receive
> +    $ref: /schemas/types.yaml#/definitions/string
> +    enum: [pwm, capture, freq-meter, ab-counter, ir-tx, ir-rx]
> +    default: pwm
> +
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - clock-names
> +  - interrupts
> +
> +allOf:
> +  - $ref: /schemas/pinctrl/pinctrl-consumer.yaml#
> +  - if:
> +      allOf:
> +        - required: [rockchip,pwm-mode]
> +        - properties:
> +            rockchip,pwm-mode:
> +              enum: [capture, freq-meter, ab-counter, ir-tx, ir-rx]
> +    then:
> +      not:
> +        required: ["#pwm-cells"]

That's the default, so completely unnecessary. You just need:

if:
  properties:
    rockchip,pwm-mode:
      const: pwm
then:
  required: ["#pwm-cell"]

The if is true also when the property is not present which you want 
here.


> +    else:
> +      required:
> +        - "#pwm-cells"
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/rockchip,rk3576-cru.h>
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    soc {
> +        #address-cells = <2>;
> +        #size-cells = <2>;
> +
> +        pwm@2add0000 {
> +            compatible = "rockchip,rk3576-pwm";
> +            reg = <0x0 0x2add0000 0x0 0x1000>;
> +            clocks = <&cru CLK_PWM1>, <&cru PCLK_PWM1>, <&cru CLK_OSC_PWM1>,
> +                     <&cru CLK_RC_PWM1>;
> +            clock-names = "pwm", "pclk", "osc", "rc";
> +            interrupts = <GIC_SPI 102 IRQ_TYPE_LEVEL_HIGH>;
> +            #pwm-cells = <3>;
> +            pinctrl-names = "default";
> +            pinctrl-0 = <&pwm1m0_ch0>;
> +        };
> +    };
> +
> +  - |
> +    #include <dt-bindings/clock/rockchip,rk3576-cru.h>
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    soc {
> +        #address-cells = <2>;
> +        #size-cells = <2>;
> +
> +        pwm@2add0000 {
> +            compatible = "rockchip,rk3576-pwm";
> +            reg = <0x0 0x2add0000 0x0 0x1000>;
> +            clocks = <&cru CLK_PWM1>, <&cru PCLK_PWM1>, <&cru CLK_OSC_PWM1>,
> +                     <&cru CLK_RC_PWM1>;
> +            clock-names = "pwm", "pclk", "osc", "rc";
> +            interrupts = <GIC_SPI 102 IRQ_TYPE_LEVEL_HIGH>;
> +            rockchip,pwm-mode = "capture";
> +            pinctrl-names = "default";
> +            pinctrl-0 = <&pwm1m0_ch0>;
> +        };
> +    };

Just one example please.

Rob
