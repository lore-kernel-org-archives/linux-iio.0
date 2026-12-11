Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.53.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952623;
	b=ZE9ikJ/RnUPSvmM1fLxd0uk6hmkzvAzby/DKjDt/VFpem9DZlleuNDkv6iVACGXiTGnJ
	 xqT3MGx9hVd/O6V0OrJorFPw5O7Okp/AY8UKMrhAdEGqcFWHa0fMikd/clJLDQ/V9SXmC
	 FnyhCxzlWmVb9wZODQpntwsTEZm7O4M4aHfFlgXFk6zIYFAET8ofntaclu+lycYLhjJaX
	 jWVX7TN6vV9UV5w3Jr5VRnLgzvhIinZjmMEHCIo6PGpGyppC9MPla+/LMjbxuEfYzDn1k
	 hflTWFsjOHRzHZ0P9iRsrA91zH56gLtodctOP7YFJPB7K/229IWahK2Ki7rMPHrxKUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952623;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=Zi0EXHBJUxt68YjmdRIdi3Cy8ShtBbRI8u3h0Bub9ys=;
	b=XZrsq2WbO5mlX1aPP00/wuHiU8B4xFeO2paEIL4hrZE8L9oJMVJFdocuFrKSlwO5jOiM
	 HlrHqLZkbbdkMIDt0b9NrRNJsJ43viqlXGfhl5ZlFJgytyI69xIDQHDY8SSw/Zmx2PJBO
	 Qe/MjQQMXc1LbtvuTe5QMTjgYXX4TspHTXQ0sCK4YZgz8BNGgDpaowqJQdcuV4oAo140L
	 pB/Y1W9GE7ygJdnnzxBpgmpna5YZlhF5qMoh+pI9o8uxPSBu++djKHjww2fGeYxg/Rh/k
	 TlW3MV49Wa+BPMwDYUB+wNXN7WVAGormWTXR1H3LHzqy4r0HYv57RijvRbMhDY3DCJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=DC5oT2+B;
	arc=none smtp.remote-ip=160.236.53.34
Received: from mail-m1602365334.xmail.ntesmail.com (mail-m1602365334.xmail.ntesmail.com [160.236.53.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA6E6606A325;
	Fri, 11 Dec 2026 01:30:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA6E6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=DC5oT2+B
Received: from [172.16.12.74] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 708436089;
	Fri, 11 Dec 2026 09:30:08 +0800 (GMT+08:00)
Message-ID: <38b05233-2694-4f6a-a40d-aba4a09aa907@rock-chips.com>
Date: Fri, 11 Dec 2026 09:30:08 +0800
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
Subject: Re: [PATCH v7 1/5] dt-bindings: pwm: Add Rockchip RK3576 PWMv4
 controller
To: "Rob Herring (Arm)" <robh@kernel.org>
Cc: Lee Jones <lee@kernel.org>,
 Detlev Casanova <detlev.casanova@collabora.com>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
 Michael Riesch <michael.riesch@collabora.com>,
 Amin Gattout <amin.gattout@gmail.com>, linux-rockchip@lists.infradead.org,
 linux-pwm@vger.kernel.org,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
 Shawn Lin <shawn.lin@rock-chips.com>, William Breathitt Gray
 <wbg@kernel.org>, Alexey Charkov <alchark@flipper.net>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
 mfd@lists.linux.dev, Sebastian Reichel <sebastian.reichel@collabora.com>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-iio@vger.kernel.org,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, linux-kernel@vger.kernel.org
References: <20261210100131.2726134-1-damon.ding@rock-chips.com>
 <20261210100131.2726134-2-damon.ding@rock-chips.com>
 <179691238994.3053604.12460640284617696113.robh@kernel.org>
Content-Language: en-US
From: Damon Ding <damon.ding@rock-chips.com>
In-Reply-To: <179691238994.3053604.12460640284617696113.robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa262b8d01e03a8kunme22a254618c2b6
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHR1JVkJNGkhKGRhPGEwaHVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=DC5oT2+Bhr6wvo1RrS3ADZGHh0e7qcbSoHzEf7mx8M+v7hM98Pp/xT8ib3FPhbYMJQi4dbL/gcPDZjAbcnp68Hpw0icbH/8wWEEXgKarJhMyqOhNZGnoZD/iWVKDs6kjH7mjtQguPjEl6aT0ATctet1/SiqrLbuuWw6CFzs5mzw=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=Zi0EXHBJUxt68YjmdRIdi3Cy8ShtBbRI8u3h0Bub9ys=;
	h=date:mime-version:subject:message-id:from;

On 12/10/2026 10:20 PM, Rob Herring (Arm) wrote:
> 
> On Thu, 10 Dec 2026 18:01:27 +0800, Damon Ding wrote:
>> The Rockchip RK3576 SoC has a newer PWM controller IP revision than
>> previous Rockchip SoCs. This IP, called "PWMv4" by Rockchip, introduces
>> several new features, and consequently differs in its bindings.
>>
>> The PWMv4 hardware is a multi-function block: PWM generation, capture
>> and other functions share the same register range, clocks and
>> interrupt. Model the shared resources in the controller node; only one
>> function may be active per channel at a time, selected by the
>> "rockchip,pwm-mode" property.
>>
>> The controller can use the "pwm", "osc" or "rc" clock as its working
>> clock. And the interrupt is used to signal events of the individual
>> functions, such as the end of a capture.
>>
>> Also add a MAINTAINERS entry for the Rockchip PWM subsystem, which
>> takes over maintainership of the existing pwm-rockchip driver and its
>> binding.
>>
>> Co-developed-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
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
>>
>> Changes in v7:
>> - Drop the function child nodes and add "rockchip,pwm-mode" to select
>>    the channel function out of the six hardware functions (default PWM
>>    generation). "#pwm-cells" is tied to the PWM mode in the schema.
>> - Drop the now unnecessary #address-cells and #size-cells properties.
>>    (Sashiko)
>> - Describe the hardware only and reference pinctrl-consumer.yaml, as
>>    the channel node carries the pinctrl of the active function.
>>    (Sashiko)
>> - Move rockchip,clk-src after the standard properties. (Sashiko)
>> - Add the pwm-rockchip.yaml to the MAINTAINERS entry, and add the
>>    remaining files to it together with the patches introducing them.
>>    (Sashiko)
>> - Drop Nicolas from the maintainers of the new binding and the
>>    MAINTAINERS entry; he is welcome to be added back if he wants to
>>    continue maintaining Rockchip PWM.
>> ---
>>   .../bindings/pwm/rockchip,rk3576-pwm.yaml     | 147 ++++++++++++++++++
>>   MAINTAINERS                                   |  10 ++
>>   2 files changed, 157 insertions(+)
>>   create mode 100644 Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
>>
> 
> My bot found errors running 'make dt_binding_check' on your patch:
> 
> yamllint warnings/errors:
> ./Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml:91:31: [warning] too few spaces after comma (commas)
> 
> dtschema/dtc warnings/errors:
> Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.example.dtb: pwm@2add0000 (rockchip,rk3576-pwm): "#pwm-cells" is a required property
> 	from schema $id: http://devicetree.org/schemas/pwm/rockchip,rk3576-pwm.yaml
> 

Got it. Will fix in v8.

Best regards,
Damon

> doc reference errors (make refcheckdocs):
> 
> See https://patchwork.kernel.org/project/devicetree/patch/20261210100131.2726134-2-damon.ding@rock-chips.com
> 
> The base for the series is generally the latest rc1. A different dependency
> should be noted in *this* patch.
> 
> If you already ran 'make dt_binding_check' and didn't see the above
> error(s), then make sure 'yamllint' is installed and dt-schema is up to
> date:
> 
> pip3 install dtschema --upgrade
> 
> Please check and re-submit after running the above command yourself. Note
> that DT_SCHEMA_FILES can be set to your schema file to speed up checking
> your schema. However, it must be unset to test all examples with your schema.
> 
> 
> 

