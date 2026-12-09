Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825247;
	b=0NDHatKWMFNI3cNFVlPRWCvtvO0PMNbYNx38O+KYd+b5JX0Kcwuyi56uHUobsJLehYNq
	 i9/G5Lo6mUb0ePFPBV8nLiQfLABFG75e5Qz7SqMza4NApJ8niIuLUdjLYJOYOLzbg2YI/
	 86RDe0sB4CCHl4W982n5UKVVqJf6lK/kgTd5ljD5fmyUDcHO6vSGF+OsfiiehQK1RneO7
	 z0zFiIInc5hqEYlZS4Hr3R39zRw9NDtG+eDCWjuxHsSxAU1SeDE3JX0cN1eP39gWA38CS
	 9UweiIwmck98GjYST+VttCRBdhjOjPZfWY2wEqm+5uXMc5UFgNNnSFrVaowrVDl3KQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vzOTfGw/W3Ab2RFX1EsoUMxj6K0FUN+11uhJqw2yYo4=;
	b=j9sDHrFiUNBnvyFZ+gqtHf5xTZf6zlSkCescS8230/JaKiKmFSZmpiYteTNWmXhOAZPv
	 Wn7aOF/bXQG89AlrHmKo6uKovW/3lDVN3jFaFXRV9Jx3g+AewfkkVXbRfLkVi4MvwZlfS
	 lLLzF71bvNL0vQwln0v1xP0xWABu7DeyrDVDe9Gcu0UVA98lj7BCA2LQoassnGQ8WUwkY
	 F5qpDPqIObU/WtqPPKKou7DcRNUgttKXPBPGasMLG3aV4jTu9UUtrs4ZtQDIdkRY7bkxm
	 hVzvv1EYsyEDeSb9gYn7RQA5+LbSF1Is9RCJNX9Ic1+wSjLW4UPoUpjf1FephX5IcHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SzBRhfRO;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CD94606A334
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 14:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CD94606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SzBRhfRO
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so7146825e9.3
        for <linux-iio@vger.kernel.org>; Wed, 09 Dec 2026 06:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796825245; x=1797430045; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vzOTfGw/W3Ab2RFX1EsoUMxj6K0FUN+11uhJqw2yYo4=;
        b=SzBRhfRO9ypscAxC+gqRbyfZYIAPerEgXwnFbrkNX8/Xv8/gSLPSY92LgGn6NDenPs
         PNCqCjFfstWxcceg1UtvqyYaePwnr+aA+QsGmym8z2oVdF57R4lLhFcFd/M0C1lLeCcB
         mWyElcnwaOGHBYWw4bjubqG0uAALuxHIn72voWxqsCKaX+SqxMisM3lFx483ZUhfIjFx
         exxrSdFXsFC1nbVn3Rw/UTqmFIqebnK0HkIHgmVafqtT/R6+we7Wj+34fCSlG10K6JMt
         uprkwd05gXsINYJrLx2qkoR+76AyaWyP0EV0bl5Z7trVmAROB2ShGV8eQq5FSC8l0WSk
         82cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825245; x=1797430045;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vzOTfGw/W3Ab2RFX1EsoUMxj6K0FUN+11uhJqw2yYo4=;
        b=BKUTCB20SK4IBNlFX+goXtdYuDF27q7Mnl4zXHxaEmVP+Z2hsht4LhBFXUEo8f5qUp
         9V1CV+N6t3mzGRGh4KrKeMBPs0Qy/5PTuWO8nRR61xbsDSsGeBmZEe4TszPUYiXaEQN6
         kTNGwvO/Cqcm0nCQupbUj2Bzqla5RpQJ8vaCibsCUis48Rhyeg8xmtu60i6B/pq2ICgZ
         jT8ZuZKpn6VPaq9kiyb4odhOE+LwkR1URN/qaEmYrHcanJ8Dbb6OeTWzwok5YCSlQ5NK
         V3J/9MvjsNZfPR/J5VMbQLVo0jwixdzlaLUAuVc9k+ZrH/3zT/sCZUNM1UFa+wu8jVfY
         t2tw==
X-Forwarded-Encrypted: i=1; AL+hErFdg+w7JpFYypUBNAPA78qyiUJbXG1ZCuUiKbW1G0uw8l7EmviQVeYrzRvLQNfO0RF7BtLG7bGNcuU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9E3SMCnKdqzh+RXtm5y1wruRmWDf2aAabY4FREdWtZ0+hj3MwH
	6wEUMDtVf2Tt8tbN4MX4/Geayy32qzFQ9FovW56NcAY8ZiiyT2lxjeDa
X-Gm-Gg: AZFdTZeUb5wkqgf/xpGoRMk9XFo5FqE8z7xT/3suIFpIwUe1r6OvLyy/+TjmRUh/dPX
	u7ggI3n+nv5sjYfseCBGHMqYOVuOspiCQune1V0TDTMx3vQgtMSD/V0ts4b4fzB3g5xRNxJ8lPv
	JHIJ9NUWOcO9m4mCUhwP87ym88hBuchpq/fZByxgTa4pekcx0JZ+lvKCzRfp7XY02LDIIkgsB0G
	zbNeXaGzV3cpqJZx8IVJzaV1immFI6EJgXtOrwHiaEVV2k10bTARxa4WOOZmDgJCbr0px1XpqQ1
	p4MrIYRGW1Oa7qKy5Tojz/q6Ue3erx9ihJfmGSk9M8tHb1zjIPjdxXgQTyzLzeflf/kf0vGQAK2
	gXPVp0Aes2SznBsW3JGhH0Q/0Ia4vpt/wq9Q8xvjznC5yyvSeUWjVly3SNiZ5k9pNIm75PRmXbQ
	Ggh9jI+Hz+63zkfv1s96sx+CMuT+FET8i764HvgcxGzZdd5CzKSXnc4tLdsNP78iJxz4Hf3lQGz
	mn6MkB6GcISQzDug8yk8vTlfMlO1A4s/BEolQchYe/VNlhNbyw72aJc8vhgDlMuz0rLFjCMEHeL
	wrUthMXSN5lYnFuc8pNB8R8179pWmh0Sz1oG9e399rsWiIY9mmk57BeO3MOIbq0p1zh3L+3u/8H
	0DlLLg9HLOGByFEotBQgiqiYHiOdEhh+UMrHcjVGqbMBRLvGvRCRG
X-Received: by 2002:a05:600d:3:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bc155dbf70mr121205e9.26.1796825244915;
        Wed, 09 Dec 2026 06:07:24 -0800 (PST)
Received: from [172.24.138.145] (ipservice-092-208-244-106.092.208.pools.vodafone-ip.de. [92.208.244.106])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a521b70sm6933287f8f.58.2026.12.09.06.07.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:07:24 -0800 (PST)
Message-ID: <01ec2ff1-bc47-4310-9c98-5bc6403aa2ce@gmail.com>
Date: Wed, 9 Dec 2026 15:07:23 +0100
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
Subject: Re: [PATCH 01/18] dt-bindings: iio: adc: ad4170-4: Restrict AD4170-4
 only properties
To: Conor Dooley <conor@kernel.org>, Janani Sunil <janani.sunil@analog.com>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Ana-Maria Cusco <ana-maria.cusco@analog.com>,
 Conor Dooley <conor.dooley@microchip.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux@analog.com, devicetree@vger.kernel.org
References: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
 <20261203-ad419x-release-v1-1-18578ab50524@analog.com>
 <20261204-yiddish-gauntlet-64a38b6b68d6@spud>
Content-Language: en-US
From: Janani Sunil <jananisunil.dev@gmail.com>
In-Reply-To: <20261204-yiddish-gauntlet-64a38b6b68d6@spud>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/4/26 18:46, Conor Dooley wrote:
> On Thu, Dec 03, 2026 at 04:19:41PM +0100, Janani Sunil wrote:
>> The binding also covers AD4190-4 and AD4195-4, which lack the integrated
>> DAC, the XTAL1/XTAL2 pins and the third and fourth excitation current
>> sources of AD4170-4. Gate all three on the compatible so only AD4170-4
>> can select them.
>>
>> AD4190-4 and AD4195-4 also cannot AC excite a bridge through their GPIO
>> outputs, their CHOP_ADC AC excitation codes being reserved. Require both
>> excitation pins and both nonzero excitation currents for AC excited
>> bridges on those devices, so that chopping of the IOUT0 and IOUT1
>> excitation currents remains the only AC excitation mode.
>>
>> Fixes: 1b3cee41235b ("dt-bindings: iio: adc: Add AD4170-4")
>> Signed-off-by: Janani Sunil <janani.sunil@analog.com>
>> ---
>>   .../devicetree/bindings/iio/adc/adi,ad4170-4.yaml  | 81 ++++++++++++++++++++--
>>   1 file changed, 75 insertions(+), 6 deletions(-)
>>
>> diff --git a/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml b/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
>> index da93213d12d4..ef5ca2ed8210 100644
>> --- a/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
>> +++ b/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
>> @@ -134,17 +134,86 @@ properties:
>>         maximum: 8
>>   
>>   allOf:
>> -  # Some devices don't have integrated DAC
>> +  # Only AD4170-4 has an integrated DAC. On the other devices, the DAC output is
>> +  # not routed to the multiplexer either, making mux input number 20 reserved.
>>     - if:
>>         properties:
>>           compatible:
>> -          contains:
>> -            enum:
>> -              - adi,ad4190-4
>> -              - adi,ad4195-4
>> +          not:
>> +            contains:
>> +              const: adi,ad4170-4
>>       then:
>>         properties:
>>           ldac-gpios: false
>> +      patternProperties:
>> +        "^channel@[0-9a-f]$":
>> +          properties:
>> +            diff-channels:
>> +              items:
>> +                anyOf:
>> +                  - maximum: 19
>> +                  - minimum: 21
>> +
>> +  # Only AD4170-4 can be clocked by an external crystal. The other devices
>> +  # have no XTAL1 and XTAL2 pins.
>> +  - if:
>> +      properties:
>> +        compatible:
>> +          not:
>> +            contains:
>> +              const: adi,ad4170-4
>> +    then:
>> +      properties:
>> +        clock-names:
>> +          const: ext-clk
> huh, doesn't this say implement the opposite of the comment?

ext-clk and xtal correspond to two different clock select settings. The restriction is to allow only the ad4170-4 to choose ext-clk.

