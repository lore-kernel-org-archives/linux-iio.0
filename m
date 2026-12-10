Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912424;
	b=TdJEzGNflFk8i2UbH3+VLSsp66D7x9rq0RtPgHMICeXvs2lSLQGg9vC1Q7eGMkwYNwc2
	 aThUpupi2iR9GL1ODoE79Qp6i1CCDSBjLuNQd7tdusE3CmCt9AXIjOgGElwg7bsl+Ui74
	 UNv9a0T8xIX8fkobdlbUwzZf7fbVnQnZHhgUw4J0WwhdM/YITSBc2iuEmbsCmGU5G4kEl
	 1BydmzJ9JwRAUI1A4OGpcDarDsgoniLIApw2BdVHhCDiMXxEdVcSnWUsnNF1gcslP8Li+
	 7bgjfaR1J6CY4FIRFulEd8wZ+isjaYTrORmbHV/xQSRz00svPfPwf4/cy4kaHcVM03A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912424;
	h=Received:DKIM-Signature:Date:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:From:Cc:To:In-Reply-To:References:Message-Id:Subject;
	bh=HYvD0l27dHHO6l3b7pqE37zpW4FB6YeCH0b+ojcJO9o=;
	b=pyzpflBtMxGhGb/ogr9uT3AcxKB1h3i8a2Neyp/hVCbnD2a7rpE8OYLEJyHE0KzYw81t
	 aYh1RQLCxiYn8YGO+9PUTAQKd5tsXL7XKKUsxk8lRTil8V+G6WJDgyAKelEWpKUKPYLmO
	 CVSO8RodFgooF5WN3Hts46UDWsHMeq445nt5I3wTlkPIZ62YBwT6vhVzkhGYH14ra1uqF
	 qPtSJq13BdFvoOJ9XDVByvWnkdy08DhQFNi5LPdBUrhJmmsrwEgvSYWPE3lFx3nasdV6P
	 1uhFkbdccRwZJGNYaPGs7wKisKJun2MJgpmLZvAJSgmmB1yEwoKyEhzX1DkvhofD0rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k6xBap2r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC0C4606A687;
	Thu, 10 Dec 2026 14:20:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k6xBap2r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 283ED1F00A1D;
	Thu, 10 Dec 2026 14:20:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912424;
	bh=HYvD0l27dHHO6l3b7pqE37zpW4FB6YeCH0b+ojcJO9o=;
	h=Date:From:Cc:To:In-Reply-To:References:Subject;
	b=k6xBap2rUjnHQVKKLB2NZJ/zgfrMSZwdkgq6JcwT0byZaUEqv2Iknlq8734u/JcnK
	 l25Yhj8KNKtQiIut+gLXrdPJY7JS84eFkt+omeqq0sQdK86f19U1xTdbRXb2Xlvcco
	 eBRnMEx8xxL4cC/V+H82fxhMdO2gZU5wCA50valU7SI49Td26+cr7qBeIG9nmiSl1B
	 pXJSeNAhKmuoEE658L+nzdSjdGid1kziqTWr2iadzGoy9jwKOFUSgFo59dh7oLvY1m
	 RDo1EkC1tjAPJiBemNFyi9m2AYSllCqRQCxsPmHsO3ka6tM3N5FuCbkqVtB1SmE5ge
	 U2r7Uu8YeqpIQ==
Date: Thu, 10 Dec 2026 08:20:23 -0600
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: "Rob Herring (Arm)" <robh@kernel.org>
Cc: Lee Jones <lee@kernel.org>, 
 Detlev Casanova <detlev.casanova@collabora.com>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Michael Riesch <michael.riesch@collabora.com>, 
 Amin Gattout <amin.gattout@gmail.com>, linux-rockchip@lists.infradead.org, 
 linux-pwm@vger.kernel.org, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Shawn Lin <shawn.lin@rock-chips.com>, 
 William Breathitt Gray <wbg@kernel.org>, 
 Alexey Charkov <alchark@flipper.net>, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, mfd@lists.linux.dev, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-iio@vger.kernel.org, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, linux-kernel@vger.kernel.org
To: Damon Ding <damon.ding@rock-chips.com>
In-Reply-To: <20261210100131.2726134-2-damon.ding@rock-chips.com>
References: <20261210100131.2726134-1-damon.ding@rock-chips.com>
 <20261210100131.2726134-2-damon.ding@rock-chips.com>
Message-Id: <179691238994.3053604.12460640284617696113.robh@kernel.org>
Subject: Re: [PATCH v7 1/5] dt-bindings: pwm: Add Rockchip RK3576 PWMv4
 controller


On Thu, 10 Dec 2026 18:01:27 +0800, Damon Ding wrote:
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

My bot found errors running 'make dt_binding_check' on your patch:

yamllint warnings/errors:
./Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml:91:31: [warning] too few spaces after comma (commas)

dtschema/dtc warnings/errors:
Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.example.dtb: pwm@2add0000 (rockchip,rk3576-pwm): "#pwm-cells" is a required property
	from schema $id: http://devicetree.org/schemas/pwm/rockchip,rk3576-pwm.yaml

doc reference errors (make refcheckdocs):

See https://patchwork.kernel.org/project/devicetree/patch/20261210100131.2726134-2-damon.ding@rock-chips.com

The base for the series is generally the latest rc1. A different dependency
should be noted in *this* patch.

If you already ran 'make dt_binding_check' and didn't see the above
error(s), then make sure 'yamllint' is installed and dt-schema is up to
date:

pip3 install dtschema --upgrade

Please check and re-submit after running the above command yourself. Note
that DT_SCHEMA_FILES can be set to your schema file to speed up checking
your schema. However, it must be unset to test all examples with your schema.

