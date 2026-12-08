Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796767497;
	b=EanGb+OUC694CE0QMZR/M9sfve4xzOjpEoOTykxz2PJ+AfyMkFimmBnIMscrmV3MN4tq
	 bcKzxXDAPAixxkbBRy+1AKRzcbXN1k5elefR7GWKco+FIrXVf0cSqxopuAzotn54012oE
	 rM/xaPK7QtGmqfVU/48nqUtedRd/oFBg8BQ+ut4FFRTq0BuNzPGgyPwxK1EU1QfOOd9/f
	 Y4X8WKQPTUxbHM2cqKQTxQIKHGPsRmpJQCEjkRBJ0LBDTAjJKn5du3aaoMALquZ+MRjGT
	 1i+agEj+rpqGrur7ZGworxyensbMW3w3aXaaRKX8HLstmWWHMzHCLLek2+evh5X7+fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796767497;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=elTBabJbfANjit60uPXtWNNwnwkGNaqG41qdYCSbbpk=;
	b=jgU5Z/0v8XhzAIiw06CWuBrOWeTAnAf5zN0UH6qfbjzqldzqvTpBZcw+MqOnK5uvErE+
	 pLwHYJewN4BDPiWr2nZRFr/KmAMO1vWQP8GQQGaI06ypnCRUguQbQpgADwevBvPScGx0o
	 hc5kLZtROBjDZM90ag9NgH91Mo+DpPUb/lUfV5QrnR3+KjBs3J02SPES3RlFmsIu333/1
	 K6fIl14HK/JRsdIhz6P5s+FQUfdcNZ0NZlRsjQCApfr7IZbmd5H8HxSNem9ajI4EBIDIK
	 luAvh02uRvITU+v5yroFQps+hlHsbhW6w+5Zdk7kHfzIq4sJWlWahrgkppRWFf6+p6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=K1YT4mmP;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C77B606A31D;
	Tue,  8 Dec 2026 22:04:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C77B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=K1YT4mmP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=elTBabJbfANjit60uPXtWNNwnwkGNaqG41qdYCSbbpk=; b=K1YT4mmPWUscZTYab2D596lNWO
	4U2pbS1Gb3ckjGl5NaxhTFcWPXLqjYqY6/feVLnct0+n1yaEAL8cmvVfSr2AyqxsYwryIVweYUG+Y
	ZtRyae+Hjf31dDxqkv+JcyH4VaNXktkchZ/khIcDT4K9yCEOcoUxevLTrJYio0GUQlxE4u6fKmJok
	RUafCK1HeNUWzZXTqdZ0FkDei59KfyCW6hv0+fVyBY5E7jcVTSk1nDv9s51zmF0Qp3r0fNiEk/pRN
	2gB+HeiXPPJPd7oRz49Zp8g82cfu87Mzr5cv4e/DzZ3Xe0cAspK+cTXRD9J9ZpdUq4F982h/GXuaI
	XIBph5tw==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Conor Dooley <conor@kernel.org>
Cc: Damon Ding <damon.ding@rock-chips.com>,
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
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
Date: Tue, 08 Dec 2026 23:04:44 +0100
Message-ID: <EaL-0bImRs6JRp2icNWyxg@sntech.de>
In-Reply-To: <20261208-sharpener-shorter-987c41b2b587@spud>
References:
 <20261207123026.2491912-1-damon.ding@rock-chips.com>
 <Ts7gRT1FR8WjMu8wwO-syA@sntech.de>
 <20261208-sharpener-shorter-987c41b2b587@spud>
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

Am Dienstag, 8. Dezember 2026, 20:54:25 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Conor Dooley:
> On Tue, Dec 08, 2026 at 01:28:28PM +0100, Heiko St=C3=BCbner wrote:
> > Am Dienstag, 8. Dezember 2026, 07:54:37 Mitteleurop=C3=A4ische Normalze=
it schrieb Damon Ding:
> > > Hi Conor,
> > >=20
> > > On 12/8/2026 3:48 AM, Conor Dooley wrote:
> > > > On Mon, Dec 07, 2026 at 08:30:22PM +0800, Damon Ding wrote:
> > > >> From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
> > > >>
> > > >> The Rockchip RK3576 SoC has a newer PWM controller IP revision than
> > > >> previous Rockchip SoCs. This IP, called "PWMv4" by Rockchip, intro=
duces
> > > >> several new features, and consequently differs in its bindings.
> > > >>
> > > >> Instead of expanding the ever-growing rockchip-pwm binding that al=
ready
> > > >> has an if-condition, add an entirely new binding to handle this.
> > > >>
> > > >> The PWMv4 hardware is a multi-function block: PWM generation, capt=
ure
> > > >> and other functions share the same register range, clocks and
> > > >> interrupt. Model the shared resources in the controller node and
> > > >> describe the individual functions as child nodes, whose drivers li=
ve in
> > > >> their respective subsystems. Only one function may be enabled per
> > > >> channel at a time, so the function is selected statically by enabl=
ing
> > > >> the matching child node.
> > > >>
> > > >> The controller can use the "pwm", "osc" or "rc" clock as its worki=
ng
> > > >> clock. And the interrupt is used to signal events of the individual
> > > >> functions, such as the end of a capture.
> > > >>
> > > >> Signed-off-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.co=
m>
> > > >> Signed-off-by: Damon Ding <damon.ding@rock-chips.com>
> > > >>
> > > >> ---
> > > >>
> > > >> Changes in v6:
> > > >> - Model the PWMv4 block as a multi-function controller node with
> > > >>    function child nodes instead of a single PWM controller node.
> > > >> - Add child bindings for the PWM generation and capture functions.
> > > >> - Rename the MAINTAINERS section from "ROCKCHIP MFPWM" to
> > > >>    "ROCKCHIP PWM".
> > > >> - Describe the clocks as controller working clocks, and select the
> > > >>    source statically via "rockchip,clk-src".
> > > >> - Drop the Reviewed-by tags, as the binding was substantially rewo=
rked.
> > > >> ---
> > > >>   .../bindings/pwm/rockchip,rk3576-pwm.yaml     | 140 ++++++++++++=
++++++
> > > >>   MAINTAINERS                                   |  13 ++
> > > >>   2 files changed, 153 insertions(+)
> > > >>   create mode 100644 Documentation/devicetree/bindings/pwm/rockchi=
p,rk3576-pwm.yaml
> > > >>
> > > >> diff --git a/Documentation/devicetree/bindings/pwm/rockchip,rk3576=
=2Dpwm.yaml b/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
> > > >> new file mode 100644
> > > >> index 000000000000..b9ab894c9485
> > > >> --- /dev/null
> > > >> +++ b/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.ya=
ml
> > > >> @@ -0,0 +1,140 @@
> > > >> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > > >> +%YAML 1.2
> > > >> +---
> > > >> +$id: http://devicetree.org/schemas/pwm/rockchip,rk3576-pwm.yaml#
> > > >> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > > >> +
> > > >> +title: Rockchip PWMv4 controller
> > > >> +
> > > >> +maintainers:
> > > >> +  - Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
> > > >> +  - Damon Ding <damon.ding@rock-chips.com>
> > > >> +
> > > >> +description: |
> > > >> +  The Rockchip PWMv4 controller is a multi-function hardware bloc=
k found on
> > > >> +  several Rockchip SoCs, such as the RK3576. It supports generati=
ng PWM
> > > >> +  signals, capturing PWM signals and several other functions that=
 share the
> > > >> +  same register range, clocks and interrupt.
> > > >=20
> > > >> +  The node describes the shared resources of a single channel. Th=
e individual
> > > >> +  functions are described by child nodes, whose drivers live in t=
heir
> > > >> +  respective subsystems. Only one function may be enabled per cha=
nnel at a
> > > >=20
> > > > Driver subsystems have nothing to do with a binding.
> > > >=20
> > >=20
> > > Got it. The binding should describe the hardware instead.
> > >=20
> > > Will drop the driver-related comments in v7.
> > >=20
> > > >> +  time, as they share the mode bits in the control register; the =
function is
> > > >> +  selected statically by enabling the matching child node.
> > > >> +
> > > >> +  The controller can use the "pwm", "osc" or "rc" clock as its wo=
rking clock.
> > > >> +  And the interrupt is used to signal events of the individual fu=
nctions, such
> > > >> +  as the end of a capture.
> > > >> +
> > > >> +properties:
> > > >> +  compatible:
> > > >> +    const: rockchip,rk3576-pwm
> > > >> +
> > > >> +  reg:
> > > >> +    maxItems: 1
> > > >> +
> > > >> +  clocks:
> > > >> +    items:
> > > >> +      - description: Working clock of the controller, from a conf=
igurable PLL.
> > > >> +      - description: APB bus clock used for register accesses.
> > > >> +      - description: 24 MHz crystal oscillator clock, fixed alter=
native source.
> > > >> +      - description: 400 kHz RC oscillator clock, fixed alternati=
ve source.
> > > >> +
> > > >> +  clock-names:
> > > >> +    items:
> > > >> +      - const: pwm
> > > >> +      - const: pclk
> > > >> +      - const: osc
> > > >> +      - const: rc
> > > >> +
> > > >> +  rockchip,clk-src:
> > > >> +    description: |
> > > >> +      Select the clock source of the PWM controller. The "pwm" cl=
ock comes
> > > >> +      from the CRU, "osc" is the 24 MHz oscillator, and "rc" is t=
he internal
> > > >> +      RC oscillator.
> > > >> +    $ref: /schemas/types.yaml#/definitions/string
> > > >> +    enum: [pwm, osc, rc]
> > > >> +    default: pwm
> > > >=20
> > > > Why is this a fixed property of the hardware?
> > > >=20
> > > > Should this not be a runtime decision, selecting that which best ma=
tches
> > > > the current request?
> > > >=20
> > >=20
> > > The clock source is fixed at board design time rather than chosen at
> > > runtime. The CRU clock provides the highest precision, while OSC and =
RC
> > > keep the PWM running in deeper suspend states. The required sleep lev=
el
> > > of the PWM consumer is therefore decided when the board is designed. =
=46or
> > > example, a breathing LED may use RC to stay active in deep suspend,
> > > while a regulator may use OSC to work in shallow suspend.
> > >=20
> > > I also considered keeping the CRU clock at runtime and switching to
> > > OSC/RC on suspend, but PWM is commonly used for regulators and LEDs, =
and
> > > switching the clock source would break the continuous PWM output. That
> > > makes a runtime switch undesirable.
> >=20
> > Hmm, the firefly-rk3576-pc is the only schematics I have for a rk3576,
> > so this might be inaccurate. But I'm wondering where the board-level
> > design choice for the clock source should be visible.
> >=20
> > I do understand that a pwm driving a regulator should not change it's
> > clock-rate/-parent while running, but where does that affect you while
> > the pwm _is_ running?
> >=20
> > As far as I know both the regulator and pwm frameworks go to great
> > lengths to not touch running settings when creating regulator instances?
> >=20
> > So the only thing touching the clock-rate is rockchip_pwm_v4_write_wf()
> > the pwm write waveform callback, and this should be called just when new
> > pwm settings are written anyway?
> >=20
> > Am I missing something?
>=20
> I assume the case where linux is the one turning on the regulator on and
> then wants it to stay on during suspend, so needs to pick !pwm or
> similar?

right ... didn't think enough about suspend - that parts of the clock-tree
might get turned off - and only the individual clk inputs might be
available then.

So I guess the property in the binding is fine then?


Heiko




