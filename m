Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=154.81.10.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787444;
	b=N1DKfLoC2fT9WVfBrw0XbnyO8Ov6Ndu8fvQHhT0wxNpsJhwdH/atZm3HVh5EbyRxnoS6
	 ORE+kettJjbFDuBz4I382ZV3+nt59VIf2SJhrz4XJhuQfj8tpxdiUEk+vQhs1y/mj278X
	 gA859LO1MQ85AraA0fRwtjMbBumT1bUrH3g7+yXvUUsl0tymbAtR+dSrVGhe9TG3+iUAP
	 6QEQOmkFkRZnqrhMGcxi/w4vrvxQRz97NnYjCf2tZVz2mUvbMWNC34ZngqYwtno1ll1KE
	 KRZHBD4su7+Z4gwp+3Z3SoCE81OFeWa6B8QNIsxCzqykqKk+u8KC7Ge8bSPbETTSHTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787444;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=6NgiZamNszqRciNQYSr6X7QiSDxa9H/GazRHkoh+Tvo=;
	b=tIV1t8NB4IARUrutDSIt+OMVfJuv1goQjEAvvO0uqA7dERbW4O6/IqbO/IT/GnGC+JED
	 73nrU5HQXlX1xKdmRlnD3HjRyS+0aSTMWAk37rngE2VJMUcfEah98fJ3A+01MsdwzTQCZ
	 WYEfjN4FVmKuewDeQoc+zD1jQJniHnTB28CwM78IaEHdSXK3emvgjlkP37SQNcQZM4Z5E
	 OmjSyD6t1pR5hEHZWI50UNMFRf0xh5gv/fRYVmE4kBYQ+zZdBO4d8X/wutmQCEmxae9rw
	 q3NmJBTSKpGbEAxpF+B2jxo2NBGwY82U89D2XYTgsSUcCStxEUWRwItmW26RvrEiaTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=JFPo3hRt;
	arc=none smtp.remote-ip=154.81.10.142
Received: from mail-m10142.netease.com (mail-m10142.netease.com [154.81.10.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E92606A330;
	Wed,  9 Dec 2026 03:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54E92606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=JFPo3hRt
Received: from [172.16.12.74] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 703dc16e6;
	Wed, 9 Dec 2026 11:37:11 +0800 (GMT+08:00)
Message-ID: <ee472afd-265c-4bce-993b-422949a8d34b@rock-chips.com>
Date: Wed, 9 Dec 2026 11:37:12 +0800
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
 <575c8c31-c2ef-495e-bf1f-eee11fbc3b19@rock-chips.com>
 <20261208-friction-crabbing-cd2dc56b2358@spud>
Content-Language: en-US
From: Damon Ding <damon.ding@rock-chips.com>
In-Reply-To: <20261208-friction-crabbing-cd2dc56b2358@spud>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa258e0687903a8kunm31a4f2fc5f3ab
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTh4ZVkJLSkMdHh9KTklOTlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUJCSU
	5KVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=JFPo3hRtv9ZM1gb3EwsZufUijCPGLuq2KIOgoEYA8zF+ART2zEDRVS3qPH/KO2xqYA7aNyMTCxwxnlGNzJAJiUiJUI2DiDrD0BklZHbEEqVPv1y4e1B5DozAXY4F+3fkhXIEwDTrtcoGFbOqzACqvX63mIxUUdITeyABZsVw9gQ=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=6NgiZamNszqRciNQYSr6X7QiSDxa9H/GazRHkoh+Tvo=;
	h=date:mime-version:subject:message-id:from;

Hi Conor,

On 12/9/2026 3:42 AM, Conor Dooley wrote:
> On Tue, Dec 08, 2026 at 02:54:37PM +0800, Damon Ding wrote:
> 
>>>> +
>>>> +  interrupts:
>>>> +    maxItems: 1
>>>> +    description: Used by the individual functions to signal events.
>>>> +
>>>> +  "#address-cells":
>>>> +    const: 0
>>>> +
>>>> +  "#size-cells":
>>>> +    const: 0
>>>> +
>>>> +  pwm:
>>>> +    type: object
>>>> +    allOf:
>>>> +      - $ref: /schemas/pwm/pwm.yaml#
>>>> +    additionalProperties: false
>>>> +    description: PWM generation function.
>>>> +
>>>> +    properties:
>>>> +      compatible:
>>>> +        const: rockchip,rk3576-pwm-output
>>>> +
>>>> +      "#pwm-cells":
>>>> +        const: 3
>>>> +
>>>> +    required:
>>>> +      - compatible
>>>> +      - "#pwm-cells"
>>>
>>> Why is this not just part of the parent node?
>>> There's no conflict of resources, it looks like a convince to probe a
>>> driver rather than some actual property of the hardware.
>>>
>>>> +  capture:
>>>> +    type: object
>>>> +    additionalProperties: false
>>>> +    description: PWM capture function, exposed through the counter framework.
>>>> +
>>>> +    properties:
>>>> +      compatible:
>>>> +        const: rockchip,rk3576-pwm-capture
>>>> +
>>>> +    required:
>>>> +      - compatible
>>>
>>> Same here, no properties at all so this looks like it exists just to
>>> probe a driver conveniently.
>>>
>>> Why can't you drop the child nodes entirely and do your pwm v
>>> tach/counter decision based on whether or not there is a #pwm-cells
>>> property in the node?
>>
>> Agreed. Will follow your suggestion in v7.
>>
>> I think the boards can use /delete-property/ to make that choice, since
>> there are only two functions now.
>>
>> For the future: when we add more functions (say an A/B phase counter or
>> IR transmit), would a "rockchip,pwm-mode" property selecting the
>> function be acceptable, similar to "atmel,usart-mode" in
>> drivers/mfd/at91-usart.c and "atmel,flexcom-mode" in
>> drivers/mfd/atmel-flexcom.c, where the MFD core probes the matching
>> function driver based on the mode?
> 
> It's going to be hard to add this after the fact though, because what is
> the default that no property represents? The current binding brings in
> two modes - counter and PWM.
> 
> This kind of thing is why we like having bindings complete from their
> addition, even if the drivers don't make use of the features.
> 
> A/B phase counter sounds more like a counter mode than a PWM mode. IR
> transmit on the other hand does seem like a PWM-ish thing, but how does
> it actually work? Seems like something that would require more
> properties than just a mode in order to use properly, like a carrier
> frequency or similar?

Let me list all PWMv4 IP functions, all mutually exclusive. This series
only implements the first two:

1. PWM TX: standard PWM output
2. Capture: measure pulse durations on input
3. Frequency meter/Counter: measure input signal frequency or count
input edges
4. A/B phase counter: quadrature encoder, motor control
5. IR TX: infrared transmit
6. IR RX: infrared receive

#pwm-cells is fine for PWM TX vs capture. But 3/4 all fit the counter
subsystem and are mutually exclusive with capture; a generic counter
mode would still need extra properties to differentiate them. IR RX
works with the standard `linux,rc-map-name`, while IR TX has no matching
standard binding.

So I'm wondering whether a dedicated `rockchip,pwm-mode` property to
select the mode up front would be a better fit.

Best regards,
Damon

