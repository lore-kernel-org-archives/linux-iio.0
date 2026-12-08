Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.209.128.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712888;
	b=bPfYRzNXLLD90cHvqtK+NFtjjjIfq4TBb1fGRZDZqaopiuZ4QeFjv8oY2jK5VKdqWle4
	 xwkCM0X0AMLPksyaiNM/ZKbzvoAhNXOe4PKEOibacAA6WowhvvE6tJ5hXdocHbYB57n91
	 iPWFInfWz7AWLOyjD1+8Bg4srdNfF4k7d4UCI2Kw0wRP8Snwj97nHByEtgRFM0XGbDLtI
	 68K9zHzyKDpjKab6eDQfW2ZqPU65QWBzYfJMASjpT08uf4r009YRTuaPabNHL8YFuCRQ0
	 zI8foDX4u0jtbTU4RoRe95TzOCdcfDd1OKPgimJOOkvlGGo/rNY9kFjZUgUXcD+9lDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712888;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:From:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=zi9ijM33aBJ6n4m0fZrjGIpw1k3krRJgs9wuFPIdYD0=;
	b=h3WDJvtajG//NV7Lr7223S/t5GGBOFIL+rCXs53Z2v5ue8Bsw3Ey3X9KbszkTlsza0pX
	 DSdazXMh8/pWJ0QZ0fcKJF6hHJNlBHOePe9JvLKX5fNOyV3GpFxTYNlZjMvTtU9x7jnY4
	 sJiQ34Vmg/eSrUBIldspZF6Zmr7zmmrF4NBMTxWsxgLcGjQ3BmjOUk3NspnoVCjgLjw08
	 7hGBpJZBnA4fnCMhFSaIBuZ+eHQ+/tfAYfunAcE9I66blg8J/XRbl/p8bFROVs9wokXi+
	 0FcIIPhZQwjPTSbwdUNPVZiuNe8Lckcl/Pe0op5Hnvh+Cs+FiYqHytVTQ5VQGZccjDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=gJ3LA8YU;
	arc=none smtp.remote-ip=103.209.128.145
Received: from mail-m128145.netease.com (mail-m128145.netease.com [103.209.128.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F015606A31D;
	Tue,  8 Dec 2026 06:54:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F015606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=gJ3LA8YU
Received: from [172.16.12.74] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 701e07b93;
	Tue, 8 Dec 2026 14:54:36 +0800 (GMT+08:00)
Message-ID: <575c8c31-c2ef-495e-bf1f-eee11fbc3b19@rock-chips.com>
Date: Tue, 8 Dec 2026 14:54:37 +0800
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Damon Ding <damon.ding@rock-chips.com>
Subject: Re: [PATCH v6 1/5] dt-bindings: pwm: Add a new binding for
 rockchip,rk3576-pwm
To: Conor Dooley <conor@kernel.org>
Cc: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
 William Breathitt Gray <wbg@kernel.org>, Lee Jones <lee@kernel.org>,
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
References: <20261207123026.2491912-1-damon.ding@rock-chips.com>
 <20261207123026.2491912-2-damon.ding@rock-chips.com>
 <20261207-reenter-headwear-dfdcc44f6ab3@spud>
Content-Language: en-US
In-Reply-To: <20261207-reenter-headwear-dfdcc44f6ab3@spud>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa2546ec9f203a8kunm2aacf3342ca708
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHktDVk8ZQx9NGU0YHx5KTFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUJCSU
	5KVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=gJ3LA8YU4uZh4rDG3GU29Hc4EhBhTVL0MyQ/YNAxFGqz9i5Kwi/XkvVY9TQLra4kuvBWDfOGqbakJZX4u0LgXvssO7JWS5rsAoTEBI3CukKJXeSMY3MVPViSIqmaa03GJfP2CbsQYN1aD4Eeeux/rvBudFpvsTL4p1JxNEaDu9o=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=zi9ijM33aBJ6n4m0fZrjGIpw1k3krRJgs9wuFPIdYD0=;
	h=date:mime-version:subject:message-id:from;

Hi Conor,

On 12/8/2026 3:48 AM, Conor Dooley wrote:
> On Mon, Dec 07, 2026 at 08:30:22PM +0800, Damon Ding wrote:
>> From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
>>
>> The Rockchip RK3576 SoC has a newer PWM controller IP revision than
>> previous Rockchip SoCs. This IP, called "PWMv4" by Rockchip, introduces
>> several new features, and consequently differs in its bindings.
>>
>> Instead of expanding the ever-growing rockchip-pwm binding that already
>> has an if-condition, add an entirely new binding to handle this.
>>
>> The PWMv4 hardware is a multi-function block: PWM generation, capture
>> and other functions share the same register range, clocks and
>> interrupt. Model the shared resources in the controller node and
>> describe the individual functions as child nodes, whose drivers live in
>> their respective subsystems. Only one function may be enabled per
>> channel at a time, so the function is selected statically by enabling
>> the matching child node.
>>
>> The controller can use the "pwm", "osc" or "rc" clock as its working
>> clock. And the interrupt is used to signal events of the individual
>> functions, such as the end of a capture.
>>
>> Signed-off-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
>> Signed-off-by: Damon Ding <damon.ding@rock-chips.com>
>>
>> ---
>>
>> Changes in v6:
>> - Model the PWMv4 block as a multi-function controller node with
>>    function child nodes instead of a single PWM controller node.
>> - Add child bindings for the PWM generation and capture functions.
>> - Rename the MAINTAINERS section from "ROCKCHIP MFPWM" to
>>    "ROCKCHIP PWM".
>> - Describe the clocks as controller working clocks, and select the
>>    source statically via "rockchip,clk-src".
>> - Drop the Reviewed-by tags, as the binding was substantially reworked.
>> ---
>>   .../bindings/pwm/rockchip,rk3576-pwm.yaml     | 140 ++++++++++++++++++
>>   MAINTAINERS                                   |  13 ++
>>   2 files changed, 153 insertions(+)
>>   create mode 100644 Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
>>
>> diff --git a/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml b/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
>> new file mode 100644
>> index 000000000000..b9ab894c9485
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
>> @@ -0,0 +1,140 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/pwm/rockchip,rk3576-pwm.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Rockchip PWMv4 controller
>> +
>> +maintainers:
>> +  - Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
>> +  - Damon Ding <damon.ding@rock-chips.com>
>> +
>> +description: |
>> +  The Rockchip PWMv4 controller is a multi-function hardware block found on
>> +  several Rockchip SoCs, such as the RK3576. It supports generating PWM
>> +  signals, capturing PWM signals and several other functions that share the
>> +  same register range, clocks and interrupt.
> 
>> +  The node describes the shared resources of a single channel. The individual
>> +  functions are described by child nodes, whose drivers live in their
>> +  respective subsystems. Only one function may be enabled per channel at a
> 
> Driver subsystems have nothing to do with a binding.
> 

Got it. The binding should describe the hardware instead.

Will drop the driver-related comments in v7.

>> +  time, as they share the mode bits in the control register; the function is
>> +  selected statically by enabling the matching child node.
>> +
>> +  The controller can use the "pwm", "osc" or "rc" clock as its working clock.
>> +  And the interrupt is used to signal events of the individual functions, such
>> +  as the end of a capture.
>> +
>> +properties:
>> +  compatible:
>> +    const: rockchip,rk3576-pwm
>> +
>> +  reg:
>> +    maxItems: 1
>> +
>> +  clocks:
>> +    items:
>> +      - description: Working clock of the controller, from a configurable PLL.
>> +      - description: APB bus clock used for register accesses.
>> +      - description: 24 MHz crystal oscillator clock, fixed alternative source.
>> +      - description: 400 kHz RC oscillator clock, fixed alternative source.
>> +
>> +  clock-names:
>> +    items:
>> +      - const: pwm
>> +      - const: pclk
>> +      - const: osc
>> +      - const: rc
>> +
>> +  rockchip,clk-src:
>> +    description: |
>> +      Select the clock source of the PWM controller. The "pwm" clock comes
>> +      from the CRU, "osc" is the 24 MHz oscillator, and "rc" is the internal
>> +      RC oscillator.
>> +    $ref: /schemas/types.yaml#/definitions/string
>> +    enum: [pwm, osc, rc]
>> +    default: pwm
> 
> Why is this a fixed property of the hardware?
> 
> Should this not be a runtime decision, selecting that which best matches
> the current request?
> 

The clock source is fixed at board design time rather than chosen at
runtime. The CRU clock provides the highest precision, while OSC and RC
keep the PWM running in deeper suspend states. The required sleep level
of the PWM consumer is therefore decided when the board is designed. For
example, a breathing LED may use RC to stay active in deep suspend,
while a regulator may use OSC to work in shallow suspend.

I also considered keeping the CRU clock at runtime and switching to
OSC/RC on suspend, but PWM is commonly used for regulators and LEDs, and
switching the clock source would break the continuous PWM output. That
makes a runtime switch undesirable.

>> +
>> +  interrupts:
>> +    maxItems: 1
>> +    description: Used by the individual functions to signal events.
>> +
>> +  "#address-cells":
>> +    const: 0
>> +
>> +  "#size-cells":
>> +    const: 0
>> +
>> +  pwm:
>> +    type: object
>> +    allOf:
>> +      - $ref: /schemas/pwm/pwm.yaml#
>> +    additionalProperties: false
>> +    description: PWM generation function.
>> +
>> +    properties:
>> +      compatible:
>> +        const: rockchip,rk3576-pwm-output
>> +
>> +      "#pwm-cells":
>> +        const: 3
>> +
>> +    required:
>> +      - compatible
>> +      - "#pwm-cells"
> 
> Why is this not just part of the parent node?
> There's no conflict of resources, it looks like a convince to probe a
> driver rather than some actual property of the hardware.
> 
>> +  capture:
>> +    type: object
>> +    additionalProperties: false
>> +    description: PWM capture function, exposed through the counter framework.
>> +
>> +    properties:
>> +      compatible:
>> +        const: rockchip,rk3576-pwm-capture
>> +
>> +    required:
>> +      - compatible
> 
> Same here, no properties at all so this looks like it exists just to
> probe a driver conveniently.
> 
> Why can't you drop the child nodes entirely and do your pwm v
> tach/counter decision based on whether or not there is a #pwm-cells
> property in the node?

Agreed. Will follow your suggestion in v7.

I think the boards can use /delete-property/ to make that choice, since
there are only two functions now.

For the future: when we add more functions (say an A/B phase counter or
IR transmit), would a "rockchip,pwm-mode" property selecting the
function be acceptable, similar to "atmel,usart-mode" in
drivers/mfd/at91-usart.c and "atmel,flexcom-mode" in
drivers/mfd/atmel-flexcom.c, where the MFD core probes the matching
function driver based on the mode?

Best regards,
Damon

> 
>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +  - clocks
>> +  - clock-names
>> +  - interrupts
>> +  - "#address-cells"
>> +  - "#size-cells"
>> +
>> +additionalProperties: false
>> +
>> +examples:
>> +  - |
>> +    #include <dt-bindings/clock/rockchip,rk3576-cru.h>
>> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
>> +    #include <dt-bindings/interrupt-controller/irq.h>
>> +
>> +    soc {
>> +        #address-cells = <2>;
>> +        #size-cells = <2>;
>> +
>> +        pwm@2add0000 {
>> +            compatible = "rockchip,rk3576-pwm";
>> +            reg = <0x0 0x2add0000 0x0 0x1000>;
>> +            clocks = <&cru CLK_PWM1>, <&cru PCLK_PWM1>, <&cru CLK_OSC_PWM1>,
>> +                     <&cru CLK_RC_PWM1>;
>> +            clock-names = "pwm", "pclk", "osc", "rc";
>> +            interrupts = <GIC_SPI 102 IRQ_TYPE_LEVEL_HIGH>;
>> +            #address-cells = <0>;
>> +            #size-cells = <0>;
>> +
>> +            pwm {
>> +                compatible = "rockchip,rk3576-pwm-output";
>> +                #pwm-cells = <3>;
>> +            };
>> +
>> +            capture {
>> +                compatible = "rockchip,rk3576-pwm-capture";
>> +                status = "disabled";
>> +            };
>> +        };
>> +    };
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index 84cb98ef4c49..e98092b8eafe 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -24349,6 +24349,19 @@ F:	Documentation/userspace-api/media/v4l/metafmt-rkisp1.rst
>>   F:	drivers/media/platform/rockchip/rkisp1
>>   F:	include/uapi/linux/rkisp1-config.h
>>   
>> +ROCKCHIP PWM
>> +M:	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
>> +M:	Damon Ding <damon.ding@rock-chips.com>
>> +L:	linux-rockchip@lists.infradead.org
>> +L:	linux-pwm@vger.kernel.org
>> +L:	linux-iio@vger.kernel.org
>> +S:	Maintained
>> +F:	Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
>> +F:	drivers/counter/rockchip-pwm-capture.c
>> +F:	drivers/mfd/rockchip-pwm-v4.c
>> +F:	drivers/pwm/pwm-rockchip.c
>> +F:	include/linux/mfd/rockchip-pwm-v4.h
>> +
>>   ROCKCHIP RK3568 RANDOM NUMBER GENERATOR SUPPORT
>>   M:	Daniel Golle <daniel@makrotopia.org>
>>   M:	Aurelien Jarno <aurelien@aurel32.net>
>> -- 
>> 2.34.1
>>
>>

