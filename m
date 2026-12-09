Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=47.251.158.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783732;
	b=rDA4kJkzZlNmdUyPjtI/P9kKaZL9i42RTfFMoPyGWOq23RpZ0CVMiYDNydlkW48kZ5c9
	 PK78jsjqRNe9U61uwIKonik3QBgrqf7RXnbQ5Jo7jBpFSS653yCBxNnWojzVbGmgjU2jP
	 kYTPa6u1ZlO0LIOUGJGXw9HpLCfY5zUgUQ1lu29b0VP/rqUwmXBCrqVZupOqAI+Y4Kf1V
	 ID32ciP1DYAD4oD+X6Zmnlvdr2dIveJkMpGqzc7KRMBLEnn3bPXQd/NoHZIvMKVrdGYK5
	 KYS2dd2iWMFkWD1nDpY8l2vyLxCo+ydo1g8B88DVu8fgfudtZl98OcbdLNhOym1N6aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783732;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=tl8VdDylyF21e0qhCdbVumKghV+2eNTLsMiqEfYreH0=;
	b=jD/yRtabcPzDEfPfEienSk57BNS9k2Uml56QnmLj2fc+7uUe538jObUoAlvgiJQV1Anz
	 8ZIKA0HIrmwpf/CbS7rBECsk3jN6LqfIFcCkZiM3Z1gEqJ7+JNR+LY7/jltnvPMfctqY8
	 GzKofUO63iV6QP6xsbde1ZP5bvI9QEKZpgsbrzM4hEt9qC98KnpWDW9tAMPo4P4cS/RW2
	 f+OMMdKJasLxPGk8blnmVbAJ8Z2u83Yx4O3Rfx0D9RNDeUrYuWX2tBTJflJqOfGbhPmEa
	 NJlO01pVkRbWM568Y/Uc1O7PJRAnYtmtpd0eKCIVCPyOjTKQWr03yLVLxrpm9avB69w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b="U2/VOqGI";
	arc=none smtp.remote-ip=47.251.158.179
Received: from mail-m158179.netease.com (mail-m158179.netease.com [47.251.158.179])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E37D606A320;
	Wed,  9 Dec 2026 02:35:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E37D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=U2/VOqGI
Received: from [172.16.12.74] (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 703b39cb5;
	Wed, 9 Dec 2026 10:35:19 +0800 (GMT+08:00)
Message-ID: <5eaf4fd3-8b00-4457-99f8-516e9c5f1fb0@rock-chips.com>
Date: Wed, 9 Dec 2026 10:35:20 +0800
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
Subject: Re: [PATCH v6 1/5] dt-bindings: pwm: Add a new binding for
 rockchip,rk3576-pwm
To: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>,
 Conor Dooley <conor@kernel.org>
Cc: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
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
References: <20261207123026.2491912-1-damon.ding@rock-chips.com>
 <Ts7gRT1FR8WjMu8wwO-syA@sntech.de>
 <20261208-sharpener-shorter-987c41b2b587@spud>
 <EaL-0bImRs6JRp2icNWyxg@sntech.de>
Content-Language: en-US
From: Damon Ding <damon.ding@rock-chips.com>
In-Reply-To: <EaL-0bImRs6JRp2icNWyxg@sntech.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa258a7c5ba03a8kunm91dc7985553ca
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZQh9PQlYaT01ISUpMHk
	xIT0JWFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUpLSEpKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=U2/VOqGI1FZkq4UHoPACMP4N/TNChCkPeLz/hzJ8iWnlNrC6a2+XbCF4PWNhqPv7JSnROTGdjd4rNVg9fZTWK4g+zZJojVlMQTsH78l01e+3lHN1YAV2c67MIbE81eCqXw0ij1lax3S2vVfxnco3a1+/Jvn7Wchw2CP00vslUZ0=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=tl8VdDylyF21e0qhCdbVumKghV+2eNTLsMiqEfYreH0=;
	h=date:mime-version:subject:message-id:from;

On 12/9/2026 6:04 AM, Heiko Stübner wrote:
> Am Dienstag, 8. Dezember 2026, 20:54:25 Mitteleuropäische Normalzeit schrieb Conor Dooley:
>> On Tue, Dec 08, 2026 at 01:28:28PM +0100, Heiko Stübner wrote:
>>> Am Dienstag, 8. Dezember 2026, 07:54:37 Mitteleuropäische Normalzeit schrieb Damon Ding:
>>>> Hi Conor,
>>>>
>>>> On 12/8/2026 3:48 AM, Conor Dooley wrote:
>>>>> On Mon, Dec 07, 2026 at 08:30:22PM +0800, Damon Ding wrote:
>>>>>> From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
>>>>>>
>>>>>> The Rockchip RK3576 SoC has a newer PWM controller IP revision than
>>>>>> previous Rockchip SoCs. This IP, called "PWMv4" by Rockchip, introduces
>>>>>> several new features, and consequently differs in its bindings.
>>>>>>
>>>>>> Instead of expanding the ever-growing rockchip-pwm binding that already
>>>>>> has an if-condition, add an entirely new binding to handle this.
>>>>>>
>>>>>> The PWMv4 hardware is a multi-function block: PWM generation, capture
>>>>>> and other functions share the same register range, clocks and
>>>>>> interrupt. Model the shared resources in the controller node and
>>>>>> describe the individual functions as child nodes, whose drivers live in
>>>>>> their respective subsystems. Only one function may be enabled per
>>>>>> channel at a time, so the function is selected statically by enabling
>>>>>> the matching child node.
>>>>>>
>>>>>> The controller can use the "pwm", "osc" or "rc" clock as its working
>>>>>> clock. And the interrupt is used to signal events of the individual
>>>>>> functions, such as the end of a capture.
>>>>>>
>>>>>> Signed-off-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
>>>>>> Signed-off-by: Damon Ding <damon.ding@rock-chips.com>
>>>>>>
>>>>>> ---
>>>>>>
>>>>>> Changes in v6:
>>>>>> - Model the PWMv4 block as a multi-function controller node with
>>>>>>     function child nodes instead of a single PWM controller node.
>>>>>> - Add child bindings for the PWM generation and capture functions.
>>>>>> - Rename the MAINTAINERS section from "ROCKCHIP MFPWM" to
>>>>>>     "ROCKCHIP PWM".
>>>>>> - Describe the clocks as controller working clocks, and select the
>>>>>>     source statically via "rockchip,clk-src".
>>>>>> - Drop the Reviewed-by tags, as the binding was substantially reworked.
>>>>>> ---
>>>>>>    .../bindings/pwm/rockchip,rk3576-pwm.yaml     | 140 ++++++++++++++++++
>>>>>>    MAINTAINERS                                   |  13 ++
>>>>>>    2 files changed, 153 insertions(+)
>>>>>>    create mode 100644 Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
>>>>>>
>>>>>> diff --git a/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml b/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
>>>>>> new file mode 100644
>>>>>> index 000000000000..b9ab894c9485
>>>>>> --- /dev/null
>>>>>> +++ b/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
>>>>>> @@ -0,0 +1,140 @@
>>>>>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>>>>>> +%YAML 1.2
>>>>>> +---
>>>>>> +$id: http://devicetree.org/schemas/pwm/rockchip,rk3576-pwm.yaml#
>>>>>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>>>>>> +
>>>>>> +title: Rockchip PWMv4 controller
>>>>>> +
>>>>>> +maintainers:
>>>>>> +  - Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
>>>>>> +  - Damon Ding <damon.ding@rock-chips.com>
>>>>>> +
>>>>>> +description: |
>>>>>> +  The Rockchip PWMv4 controller is a multi-function hardware block found on
>>>>>> +  several Rockchip SoCs, such as the RK3576. It supports generating PWM
>>>>>> +  signals, capturing PWM signals and several other functions that share the
>>>>>> +  same register range, clocks and interrupt.
>>>>>
>>>>>> +  The node describes the shared resources of a single channel. The individual
>>>>>> +  functions are described by child nodes, whose drivers live in their
>>>>>> +  respective subsystems. Only one function may be enabled per channel at a
>>>>>
>>>>> Driver subsystems have nothing to do with a binding.
>>>>>
>>>>
>>>> Got it. The binding should describe the hardware instead.
>>>>
>>>> Will drop the driver-related comments in v7.
>>>>
>>>>>> +  time, as they share the mode bits in the control register; the function is
>>>>>> +  selected statically by enabling the matching child node.
>>>>>> +
>>>>>> +  The controller can use the "pwm", "osc" or "rc" clock as its working clock.
>>>>>> +  And the interrupt is used to signal events of the individual functions, such
>>>>>> +  as the end of a capture.
>>>>>> +
>>>>>> +properties:
>>>>>> +  compatible:
>>>>>> +    const: rockchip,rk3576-pwm
>>>>>> +
>>>>>> +  reg:
>>>>>> +    maxItems: 1
>>>>>> +
>>>>>> +  clocks:
>>>>>> +    items:
>>>>>> +      - description: Working clock of the controller, from a configurable PLL.
>>>>>> +      - description: APB bus clock used for register accesses.
>>>>>> +      - description: 24 MHz crystal oscillator clock, fixed alternative source.
>>>>>> +      - description: 400 kHz RC oscillator clock, fixed alternative source.
>>>>>> +
>>>>>> +  clock-names:
>>>>>> +    items:
>>>>>> +      - const: pwm
>>>>>> +      - const: pclk
>>>>>> +      - const: osc
>>>>>> +      - const: rc
>>>>>> +
>>>>>> +  rockchip,clk-src:
>>>>>> +    description: |
>>>>>> +      Select the clock source of the PWM controller. The "pwm" clock comes
>>>>>> +      from the CRU, "osc" is the 24 MHz oscillator, and "rc" is the internal
>>>>>> +      RC oscillator.
>>>>>> +    $ref: /schemas/types.yaml#/definitions/string
>>>>>> +    enum: [pwm, osc, rc]
>>>>>> +    default: pwm
>>>>>
>>>>> Why is this a fixed property of the hardware?
>>>>>
>>>>> Should this not be a runtime decision, selecting that which best matches
>>>>> the current request?
>>>>>
>>>>
>>>> The clock source is fixed at board design time rather than chosen at
>>>> runtime. The CRU clock provides the highest precision, while OSC and RC
>>>> keep the PWM running in deeper suspend states. The required sleep level
>>>> of the PWM consumer is therefore decided when the board is designed. For
>>>> example, a breathing LED may use RC to stay active in deep suspend,
>>>> while a regulator may use OSC to work in shallow suspend.
>>>>
>>>> I also considered keeping the CRU clock at runtime and switching to
>>>> OSC/RC on suspend, but PWM is commonly used for regulators and LEDs, and
>>>> switching the clock source would break the continuous PWM output. That
>>>> makes a runtime switch undesirable.
>>>
>>> Hmm, the firefly-rk3576-pc is the only schematics I have for a rk3576,
>>> so this might be inaccurate. But I'm wondering where the board-level
>>> design choice for the clock source should be visible.
>>>

Yes. In general we want the regulators in the PMU domain to keep working
in shallow suspend, where the CRU is powered down but the OSC is not. On
the RK3576 schematic these should be the regulators supplied from
PMUIO0/PMUIO1.

By the way, the on-board IR RX pin on some RK3576 boards also needs the
PWM to work from the OSC clock source, so that remote-control wakeup
works in shallow suspend.

>>> I do understand that a pwm driving a regulator should not change it's
>>> clock-rate/-parent while running, but where does that affect you while
>>> the pwm _is_ running?
>>>
>>> As far as I know both the regulator and pwm frameworks go to great
>>> lengths to not touch running settings when creating regulator instances?
>>>
>>> So the only thing touching the clock-rate is rockchip_pwm_v4_write_wf()
>>> the pwm write waveform callback, and this should be called just when new
>>> pwm settings are written anyway?
>>>
>>> Am I missing something?

Some details about the PWM on Rockchip platforms: the period and duty
registers hold the number of cycles of the working clock, not an
absolute time. For example, with a 100 MHz clock (the CRU source), a
value of 1000 gives 100 kHz; if the source were switched to the 24 MHz
OSC, the same 1000 would give 24 kHz. So switching the clock source
while the PWM is running changes the output frequency unexpectedly,
even if no register is written.

That is why the source has to be selected once at board design time
and is not a runtime decision: the frequency a consumer asks for is
only stable as long as the working clock stays the same.

>>
>> I assume the case where linux is the one turning on the regulator on and
>> then wants it to stay on during suspend, so needs to pick !pwm or
>> similar?
> 
> right ... didn't think enough about suspend - that parts of the clock-tree
> might get turned off - and only the individual clk inputs might be
> available then.
> 
> So I guess the property in the binding is fine then?
> 

Exactly as Conor assumed: the PWM itself cannot know whether it has to
keep working in shallow (OSC/RC source alive) or deep (RC source alive) 
suspend. This really has to be decided at board hardware design time.

Best regards,
Damon

