Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732930;
	b=Ez7h1hWLcsP1l24ideyHz72kp7AbaGYp15fV2FzDnREUbyS2dwDPBcP7jexXku/bOO4j
	 /KxUlwZJ6DsgnS7gf8ayDgioLf4/TFxNY2ZRsfdaANy8KJYI1OBW4RAUEtH291PIex6Y/
	 sNMQAQjJHIkpPRuBG+81/l3gz4bVvVpX0j+5xAQ6+y1fHlSZZUUlVWQlwc+VNWKUHvOJn
	 GL6gWuCFecVRZtJomm5YVDWxacltclnCBtt07cHadZktwkIk9CaWMhwdgwahVeMv7SZsd
	 i2LaihIsen0HiSoGedZnuTUTgUcs1l1rLKIrLsD/HCrn8tNKJObEmNLgd0w7SCuSQOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732930;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=D/OIIo3BaPIveSXW2tR8aHxy7cUk1oQfUCQBtr+lwFs=;
	b=YruZmTIVIY8UicRlu+K1MbmvmuQE5KwtU7X7y4OGfDxnse9a05dPcnNcpU06hUfueSjn
	 pRGzgIg8DwmkyPeLbp8HlwHLQJ5sD9TxBTX4Eu0nQcBH/L3mdGvPt1KWpgQcCLBkvzVOw
	 QDASTM4G5jCrE+rHy0sXjsqKXlE/qv4dSKZcIRjgb1ay4Dif/3166xPDDRhg5h+MC9Apm
	 m2IYFiTA2MTAocnH2p7wdWTd/VDb0sPqiN8rewLILbtDq/74VbILqAcmMj9oV0L8c7W2p
	 7vKHOyt+CyIFE5CNjoNZPbsME3gKXm5pp/8IC8OCoozGZ5PBKVzIuVklo7UXwwetZbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=oSdaoKyF;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F3AD606A31D;
	Tue,  8 Dec 2026 12:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F3AD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=oSdaoKyF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=D/OIIo3BaPIveSXW2tR8aHxy7cUk1oQfUCQBtr+lwFs=; b=oSdaoKyFgx/YWi8cEdNa6ZabBK
	jJenU7R7cM8W7c0tbqJyPJ6w0Y4F9DkySGIzHgf5sXBB/mWFAkqHPuQIhuziuhiZJR5hkkb3tATUO
	jJSo+Rut/zQot/gjOefvgO2BhExeayrHvPv3ayzcEgL+xABIyyueGyAwH9S8tjKHuDwhPyYAxoEuy
	JQrYJRfNkKdKw4Jt2/yesXqOfgu7baJcP3RjU9k5lyl8ENA54OJaiLud32FaDaGHXQ6lNThP3G9KO
	IenhmnYnHpVMzY3Gn8e5pmUjwHYt1+7HIuVVzE5+xA4nZYli5iTR7a7nHC11MTqD07v4OOErzOtAm
	e8GqHG5A==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Conor Dooley <conor@kernel.org>, Damon Ding <damon.ding@rock-chips.com>
Cc: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
 Uwe =?UTF-8?B?S2xlaW5lLUvDtm5pZw==?= <ukleinek@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, William Breathitt Gray <wbg@kernel.org>,
 Lee Jones <lee@kernel.org>, Amin Gattout <amin.gattout@gmail.com>,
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
Subject:
 Re: [PATCH v6 1/5] dt-bindings: pwm: Add a new binding for
 rockchip,rk3576-pwm
Date: Tue, 08 Dec 2026 13:28:28 +0100
Message-ID: <Ts7gRT1FR8WjMu8wwO-syA@sntech.de>
In-Reply-To: <575c8c31-c2ef-495e-bf1f-eee11fbc3b19@rock-chips.com>
References:
 <20261207123026.2491912-1-damon.ding@rock-chips.com>
 <20261207-reenter-headwear-dfdcc44f6ab3@spud>
 <575c8c31-c2ef-495e-bf1f-eee11fbc3b19@rock-chips.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Am Dienstag, 8. Dezember 2026, 07:54:37 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Damon Ding:
> Hi Conor,
>=20
> On 12/8/2026 3:48 AM, Conor Dooley wrote:
> > On Mon, Dec 07, 2026 at 08:30:22PM +0800, Damon Ding wrote:
> >> From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
> >>
> >> The Rockchip RK3576 SoC has a newer PWM controller IP revision than
> >> previous Rockchip SoCs. This IP, called "PWMv4" by Rockchip, introduces
> >> several new features, and consequently differs in its bindings.
> >>
> >> Instead of expanding the ever-growing rockchip-pwm binding that already
> >> has an if-condition, add an entirely new binding to handle this.
> >>
> >> The PWMv4 hardware is a multi-function block: PWM generation, capture
> >> and other functions share the same register range, clocks and
> >> interrupt. Model the shared resources in the controller node and
> >> describe the individual functions as child nodes, whose drivers live in
> >> their respective subsystems. Only one function may be enabled per
> >> channel at a time, so the function is selected statically by enabling
> >> the matching child node.
> >>
> >> The controller can use the "pwm", "osc" or "rc" clock as its working
> >> clock. And the interrupt is used to signal events of the individual
> >> functions, such as the end of a capture.
> >>
> >> Signed-off-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
> >> Signed-off-by: Damon Ding <damon.ding@rock-chips.com>
> >>
> >> ---
> >>
> >> Changes in v6:
> >> - Model the PWMv4 block as a multi-function controller node with
> >>    function child nodes instead of a single PWM controller node.
> >> - Add child bindings for the PWM generation and capture functions.
> >> - Rename the MAINTAINERS section from "ROCKCHIP MFPWM" to
> >>    "ROCKCHIP PWM".
> >> - Describe the clocks as controller working clocks, and select the
> >>    source statically via "rockchip,clk-src".
> >> - Drop the Reviewed-by tags, as the binding was substantially reworked.
> >> ---
> >>   .../bindings/pwm/rockchip,rk3576-pwm.yaml     | 140 ++++++++++++++++=
++
> >>   MAINTAINERS                                   |  13 ++
> >>   2 files changed, 153 insertions(+)
> >>   create mode 100644 Documentation/devicetree/bindings/pwm/rockchip,rk=
3576-pwm.yaml
> >>
> >> diff --git a/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm=
=2Eyaml b/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
> >> new file mode 100644
> >> index 000000000000..b9ab894c9485
> >> --- /dev/null
> >> +++ b/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
> >> @@ -0,0 +1,140 @@
> >> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> >> +%YAML 1.2
> >> +---
> >> +$id: http://devicetree.org/schemas/pwm/rockchip,rk3576-pwm.yaml#
> >> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> >> +
> >> +title: Rockchip PWMv4 controller
> >> +
> >> +maintainers:
> >> +  - Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
> >> +  - Damon Ding <damon.ding@rock-chips.com>
> >> +
> >> +description: |
> >> +  The Rockchip PWMv4 controller is a multi-function hardware block fo=
und on
> >> +  several Rockchip SoCs, such as the RK3576. It supports generating P=
WM
> >> +  signals, capturing PWM signals and several other functions that sha=
re the
> >> +  same register range, clocks and interrupt.
> >=20
> >> +  The node describes the shared resources of a single channel. The in=
dividual
> >> +  functions are described by child nodes, whose drivers live in their
> >> +  respective subsystems. Only one function may be enabled per channel=
 at a
> >=20
> > Driver subsystems have nothing to do with a binding.
> >=20
>=20
> Got it. The binding should describe the hardware instead.
>=20
> Will drop the driver-related comments in v7.
>=20
> >> +  time, as they share the mode bits in the control register; the func=
tion is
> >> +  selected statically by enabling the matching child node.
> >> +
> >> +  The controller can use the "pwm", "osc" or "rc" clock as its workin=
g clock.
> >> +  And the interrupt is used to signal events of the individual functi=
ons, such
> >> +  as the end of a capture.
> >> +
> >> +properties:
> >> +  compatible:
> >> +    const: rockchip,rk3576-pwm
> >> +
> >> +  reg:
> >> +    maxItems: 1
> >> +
> >> +  clocks:
> >> +    items:
> >> +      - description: Working clock of the controller, from a configur=
able PLL.
> >> +      - description: APB bus clock used for register accesses.
> >> +      - description: 24 MHz crystal oscillator clock, fixed alternati=
ve source.
> >> +      - description: 400 kHz RC oscillator clock, fixed alternative s=
ource.
> >> +
> >> +  clock-names:
> >> +    items:
> >> +      - const: pwm
> >> +      - const: pclk
> >> +      - const: osc
> >> +      - const: rc
> >> +
> >> +  rockchip,clk-src:
> >> +    description: |
> >> +      Select the clock source of the PWM controller. The "pwm" clock =
comes
> >> +      from the CRU, "osc" is the 24 MHz oscillator, and "rc" is the i=
nternal
> >> +      RC oscillator.
> >> +    $ref: /schemas/types.yaml#/definitions/string
> >> +    enum: [pwm, osc, rc]
> >> +    default: pwm
> >=20
> > Why is this a fixed property of the hardware?
> >=20
> > Should this not be a runtime decision, selecting that which best matches
> > the current request?
> >=20
>=20
> The clock source is fixed at board design time rather than chosen at
> runtime. The CRU clock provides the highest precision, while OSC and RC
> keep the PWM running in deeper suspend states. The required sleep level
> of the PWM consumer is therefore decided when the board is designed. For
> example, a breathing LED may use RC to stay active in deep suspend,
> while a regulator may use OSC to work in shallow suspend.
>=20
> I also considered keeping the CRU clock at runtime and switching to
> OSC/RC on suspend, but PWM is commonly used for regulators and LEDs, and
> switching the clock source would break the continuous PWM output. That
> makes a runtime switch undesirable.

Hmm, the firefly-rk3576-pc is the only schematics I have for a rk3576,
so this might be inaccurate. But I'm wondering where the board-level
design choice for the clock source should be visible.

I do understand that a pwm driving a regulator should not change it's
clock-rate/-parent while running, but where does that affect you while
the pwm _is_ running?

As far as I know both the regulator and pwm frameworks go to great
lengths to not touch running settings when creating regulator instances?

So the only thing touching the clock-rate is rockchip_pwm_v4_write_wf()
the pwm write waveform callback, and this should be called just when new
pwm settings are written anyway?

Am I missing something?


Heiko




