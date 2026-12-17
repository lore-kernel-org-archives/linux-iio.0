Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516832;
	b=CcituquqM4xPnOIB1aA92p0YAo0uceomfPmOTRlZ0Cvd+0QA7eqhZ8pXIKnPmPINywtC
	 5knPSK0D6JxFv5EzIrk7vKJ6EDJnz4Ub1Po6HGrx+0x2biPdwUtXqUKeZTSZqg5Fzxcb0
	 dx17VwNgQUU//EfK8nMwc4S5q5LnQZ9bWVhQpPJABEaEVuOz9D/XKq3zHeUxkU13neP0E
	 ayXJWLyNUBRHUKs9Uusyqx9YI98ctHJulztZmAYhLbBdZqpGo1Vs61QNiTpnQy5j/XCxD
	 9DMluaraYbg1jZxpb127oYmv19qWsfUzFJPIQpbolDIlum9O77QjBMWISBDioTBY+QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516832;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BeStqUpybOQEWf9m4iv5Wtm19YI7yDCCpdEivwl8u0k=;
	b=hLo0ropB1VZFpsQkKzdnJPPlD3e0agmXwQTJP//Uc49tUfYiO2qVrUUQ3J+kOcBVjcRe
	 S745+R+5Eh5UBOrIjZyr9bdqpNEwip2KceUZGHbZIfki+5oQcM6Nl5w6vr4kE32Sxcmas
	 9KhofHo4jHCibwC46qNuJbHhbtsuykebif8SQFBx7lCzBbOmMFkPcNbuhDGHIk+XecdQC
	 XmLg0Qp+kQSexl0sZRAJY/PoUuole6pPdvZu2Ax3gv/RCj2JIP6kZV9k/OHy2M07IQpBj
	 Amhc/K8Zz1tCLMsKOgoGwU79XjU7CYnYZzhjNzrQz4squA9B7nConvUDuQaY+viRlTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lb1lO1tW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52A01606A31D;
	Thu, 17 Dec 2026 14:13:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lb1lO1tW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB4171F00936;
	Thu, 17 Dec 2026 14:13:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516832;
	bh=BeStqUpybOQEWf9m4iv5Wtm19YI7yDCCpdEivwl8u0k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lb1lO1tWctXop/9vcR3zcwB/ILfMjK6/R5Ex3K8S1YxJ5bTb67hVuSgbWSnFzYLy+
	 FEDjooTBNMd7k1DQTEoVPLeicbEq+E+4pVaHc9NINS3zCO3arwWFGfgZsMGpjob/qe
	 CiIJQjglAXIY55C2G2lGYkF8NVPBbqSrFF2L1eHZjsx4/kpiycPYGKNRJISpLomq8q
	 kfSehZZgLIJ+oRT1ka5bqej/kzMtReQLtMpoxSs/i56gwvHRVLat1g+Jba7DaD2AHK
	 gVxR8V4eHB7QzwgLAewH2MagP5GiNkkWnhQoWzB0E1U5RBZ553I4BSmlNXmTSpQnUE
	 JArd0boCcaMVg==
Date: Thu, 17 Dec 2026 08:13:50 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Damon Ding <damon.ding@rock-chips.com>
Cc: Michael Riesch <michael.riesch@collabora.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	devicetree@vger.kernel.org, linux-iio@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	mfd@lists.linux.dev, Lee Jones <lee@kernel.org>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	William Breathitt Gray <wbg@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexey Charkov <alchark@flipper.net>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Amin Gattout <amin.gattout@gmail.com>, linux-pwm@vger.kernel.org,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Subject: Re: [PATCH v9 1/5] dt-bindings: pwm: Add Rockchip RK3576 PWMv4
 controller
Message-ID: <179751683023.3790388.1160812709136640616.robh@kernel.org>
References: <20261215121235.3176738-1-damon.ding@rock-chips.com>
 <20261215121235.3176738-2-damon.ding@rock-chips.com>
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
In-Reply-To: <20261215121235.3176738-2-damon.ding@rock-chips.com>


On Tue, 15 Dec 2026 20:12:31 +0800, Damon Ding wrote:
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
> Changes in v9:
> - Align the "#pwm-cells" description with the schema: the property is
>   required for the PWM function but not forbidden for the other modes.
>   (Sashiko)
> 
> Changes in v8:
> - Simplify the "#pwm-cells" constraint to require it only when the
>   "rockchip,pwm-mode" property is absent or "pwm", instead of
>   forbidding it for the other modes. (Rob)
> - Put pinctrl-0 before pinctrl-names to satisfy dt-check-style.
>   (Sashiko)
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
> ---
>  .../bindings/pwm/rockchip,rk3576-pwm.yaml     | 121 ++++++++++++++++++
>  MAINTAINERS                                   |  10 ++
>  2 files changed, 131 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

