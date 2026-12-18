Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576523;
	b=NOOy7YRQqC737kWl5X+1QasTbudz1Q4FRez3qamzl2gKIaUh56t8m0wSUoH9nVPdTpWg
	 UO+wNtZ/oyOVOA/AwTgYUpaaxwQWwxhuwCOYeBhSYt52knVbfHWI3h3pwZk7c6oPCDmDX
	 gObZpHyXHUkXfiT1OuVrkWuIbUiBClDh2UcHaZI4+NvvzTVkilwEQ+bD/scsZL9uOeYI4
	 2BM0cK6r5A9qOwe3Uzux7j/8NbJeLkD8mG0VCuPUL/WP/3qcBxnzozsDUjPL52hf78Ngp
	 9fl421HiIozc5klr513Zp8M552WXDU6DOgyKt+x1VT9QJhzuCGZ9jaDLkmAQn73rgXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=kAiQQnkItABlASeamdqTi6VCloy/oXA/bWeaQXbyvXo=;
	b=I6v3EBd0S+pkM5uOCkStJOtsc/AQ37yUJBA7EUZ9DokEH6r7Rk5LowsdcDXJRLk7MrUj
	 yBN46TFhNpMp5pxwhfltn2gQ2vfpxgJhQVHByLY8hkn76fNYD7y6/ZiU7j478x9zWgneo
	 C5es7HVve/c7DEqn9qYFGLKeY+YkNgqQJP3aa1djpR2/yYamda+x7eVDmP/XcXInO8XxP
	 saHYcd6VDBOPGhi39BydBsRdDn+bhS1PcLQCFcL0Ej8lCKfee5Dz2eIruXrNe0k/vlCab
	 cwuudg3vgQrUPLTFKNpy0uSu7g8zgbLdT/3LMM/QAG26Edfsjal3CLeHLIvX4DJ4UEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nw7a4U4V;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ACEC606A32E
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 06:48:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ACEC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nw7a4U4V
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3aff86b9d91so14967571fa.2
        for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 22:48:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576521; x=1798181321; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kAiQQnkItABlASeamdqTi6VCloy/oXA/bWeaQXbyvXo=;
        b=nw7a4U4VkL7PXNcHR53Tn6T6OUnc0WybF3zWHSfsv7kLDMy9xyqkJQRXGEW6XTlWey
         ynPDtiDs6lIEoNgLmzQxyxV81TOBmKH5v1QmbmgfFkxjqProLReKU1kqzRpbRO41bmkx
         w6MX8ptT02H4Pq/EakQTuzZPWIcXjfAafFVF7hCc+KLhA4luJ5fVnTzrvOb67HG0DrwX
         KSxekT3qjKOuMstIauC/cdsSHbJdNJ2FkojLE2Z9h2YOVctRNPEV9uQCkG7PpYLbYxZb
         /A4mMKzG9HkJ33adRgMLeLEY5hCZkz5EHdpUaqbR97DvNDNkG/GvrycNAyXOoj/UBYwu
         p9gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576521; x=1798181321;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kAiQQnkItABlASeamdqTi6VCloy/oXA/bWeaQXbyvXo=;
        b=mexdZdjXv54AjUEtZxNmwo+yhC/DsBWYDbT1ht5felEEDPWMFJSPx/KeycwbTG2Khn
         Ib19iL3WpSWAG2N9N4sWj02fVsxHSlFElpGUBgBUdmNhQtk/KdE7rwsusWivXXcKVqv6
         c2sMLp1fjMo232r1L2Tpu3thcYICWYVpACZSMXFMeQLu0Xw5UVJOSGbChmAQCimpJtAe
         uVwv4bOGR2SbEIGgst/wZxQw2idvVbNsOnnRWGx/qr1scE40yF2jPYye0xDGG2po6HAF
         35Z6xU1MkqOExT6L/JG2WuoJkefzJk6/bh/FzfcCOFZDRiGqel32zg45mVokvipJ8h98
         MblQ==
X-Gm-Message-State: AB4q+uH2JbJcApyPqpol5SWafm9pJhRX2Mo5KqEYx0dft5kfu2BYgu8F
	1t8coAMfMxlp60ePQNr8pGkCMNOBojnvrudG/hb3zUIucrjUUiJtQYUo
X-Gm-Gg: AZFdTZcdaFWN74FPbWtq5E4bppMgHBYR6lzJ2KU1E6MuuCPRnvVc2+0j6CEnzt1MrPJ
	Y/P8aR8GFf1wOWxfDPN6jx+FH9Pp3//srXrcU79fZjJrg5Drq7cPQ2cqC0jaqQnKbQ1jwGruO81
	wkB4wEaBodNxY4pgduAvR1U+2/saxqyAPyN+7Wn0US7taKuPDfEY8gAN/ZQGvcvZpA+GPPsyuoY
	DT3pOjQnZxwJW7RqSOKRRw15IXGmqf1RkGNZeaXzgU2Z/Fy136ubTDYtmflBSTCbnxb8P0DGEdP
	pl5ZKT9oi6S1soqcHAJ4f4URXwklZoWs3IvgzTky3SX4v96gM6QpGGImMDCTRpOrn7B77FeMhf6
	bdXAril05UsncsMntbNrsJnG29qbGVgnPoSlnQI5ssOsWI57Yitoz9A2KyMaCRs2o/4A1LuZraO
	COkjhK60qiY+B8rrPU9arWry3H/+W70Cq7qMsEElITwd8plAunZuBnivE6ODygG3jvgoN6urd6i
	/AsPEbfdqsh04IwvVxHdOlfkGLQC51T9wS8ckui/hfahUGgCjx1H9Qsk87lS5ZR22Fyia5oljTL
	OLB3QNPPKlyq3akPxB3Av1GdLYiKJ+N5hoYUyGfLk1ekGdKCongFol8QlRMszPXWwxMZCIu/X59
	vsJQmtrx9f9E40up/iavKBfKdKQsRq6o=
X-Received: by 2002:a05:6512:2526:b0:5c5:3c5b:2a49 with SMTP id 2adb3069b0e04-5c55ac45ab3mr1138104e87.7.1797576521023;
        Thu, 17 Dec 2026 22:48:41 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040ca62sm2228743e87.53.2026.12.17.22.48.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 22:48:40 -0800 (PST)
Message-ID: <8de6e465-cdd6-4ee6-a1e4-45bfaa78df1e@gmail.com>
Date: Fri, 18 Dec 2026 08:48:39 +0200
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
Subject: Re: [PATCH 1/4] dt-bindings: iio: accel: kionix,kx022a: allow SPI
 properties
From: Matti Vaittinen <mazziesaccount@gmail.com>
To: rva333@protonmail.com, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org
References: <20261217-6768-kx022-v1-0-490d0ccd4c57@protonmail.com>
 <20261217-6768-kx022-v1-1-490d0ccd4c57@protonmail.com>
 <d50238a2-9b85-4093-97e9-7742059b27df@gmail.com>
Content-Language: en-US, en-AU, en-GB, en-BW
In-Reply-To: <d50238a2-9b85-4093-97e9-7742059b27df@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 18/12/2026 08:34, Matti Vaittinen wrote:
> On 17/12/2026 15:30, Roman Vivchar via B4 Relay wrote:
>> From: Roman Vivchar <rva333@protonmail.com>
>>
>> The description says that the chip can be accessed using SPI, but
>> currently properties like spi-max-frequency will fail the check. Add
>> support for them.
> 
> Great! Thanks for adding this. I actually think this could also have a 
> Fixes-tag, since omitting SPI properties feels like a bug.
> 
>> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> 
> Acked-by: Matti Vaittinen

O_o ??

Acked-by: Matti Vaittinen <mazziesaccount@gmail.com>

(Sorry for the noise!)

>> ---
>>   Documentation/devicetree/bindings/iio/accel/kionix,kx022a.yaml | 5 + 
>> +++-
>>   1 file changed, 4 insertions(+), 1 deletion(-)
>>
>> diff --git a/Documentation/devicetree/bindings/iio/accel/ 
>> kionix,kx022a.yaml b/Documentation/devicetree/bindings/iio/accel/ 
>> kionix,kx022a.yaml
>> index f07c70e51c45..2e2b516c9e5f 100644
>> --- a/Documentation/devicetree/bindings/iio/accel/kionix,kx022a.yaml
>> +++ b/Documentation/devicetree/bindings/iio/accel/kionix,kx022a.yaml
>> @@ -50,7 +50,10 @@ required:
>>     - reg
>>     - interrupts
>> -additionalProperties: false
>> +allOf:
>> +  - $ref: /schemas/spi/spi-peripheral-props.yaml#
>> +
>> +unevaluatedProperties: false
>>   examples:
>>     - |
>>
> 
> 


-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
