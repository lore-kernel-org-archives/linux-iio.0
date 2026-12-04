Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363547;
	b=eq/Cf7l6AmQaixn3J4xQ8sQjmJG9tp64rZ8aJ84c4aVyegCaMqUHo2+Ae00WQpWmmfre
	 HjoTC6Js9wbdLXDmo+fZRJPCmuBYFMq7VIB3xmJazNZAHlunYwbNCnyOdDfMdQOAMdQc7
	 fi3X6rMdEHwLf9H+NoEaCDtCN6IZWIX7nUxMOUMQdM8LrT3THfXOq9BpNJJ3nz23/yt4v
	 /KsI/Iba8ZDNmnDk4K/pC0s7PzfTWdpJ+WkIBU2nWnAsQxwqa+/GDkOStp7bTmQtDznUG
	 i5CPbNDgpUuzs0RUK+wKT1e3ZXq5mcVELw2zwm/omR1bV893l85m143ze1YfUpjzvZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3NY+mUktI2CFMFV+M1VPOT4Pb3KyGcxUxP8Hj79Om+8=;
	b=x2PtlTPc8Z4XsdkhuGu//AlFfJvZrJowHxTGH1gJWTXIKjB1eWBsDa/+mSCcgqMPzphA
	 R3+oZqRzfKm59WAiGFVeUwxka+xIwan7fhYzE49rv0LxHExAAYLNbWXCLxzeMb4WHy5so
	 JgkrRzNOoR7wBArlp+jd2rGB+ZqApW5O7QgTY/dolDaZNGikAWVyl1bSVPzeFddKl+ck7
	 DcMN1SduuW7Irf7Ztk/BNhSz5By+JzXUdNcl93/puwPHl6NnVXs1EP3ixh2W0Btg/tYjD
	 Lo3nWyjORSAEzzqqbA25wOh4ydTUx0KvqGmtTsN85AdE8uyG28QbtQMD/iRLQgISH/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n4KjIg9l;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18AF3606A32D
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 05:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18AF3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n4KjIg9l
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c14f3dab0cso313429e87.1
        for <linux-iio@vger.kernel.org>; Thu, 03 Dec 2026 21:52:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796363545; x=1796968345; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3NY+mUktI2CFMFV+M1VPOT4Pb3KyGcxUxP8Hj79Om+8=;
        b=n4KjIg9l9bEbE0TJFcDoVvq4IYyVvyOBjw+GpD/REzYuBf37kpVl/7sXj/YSj+09p8
         PjTT7RZvkiItNI/Unfj0hkpVfAOudw3TbvoOdrK+jQ7B/jHVXKVwkEI+/XqGkpzJScw6
         cBRa7V1/bD6mTbeUy2sgnNJgZXLNKAnMAg4s2hD9B4Mveeq/2VKDRNPfL6yykjxaGQ4a
         2bSG05C4e76JYkL0nkmvO6GhdnmXnjNPwvMCszV+eEHoCuz3Xys7VuZD1Uh5v7VvfHuF
         v3LTnoigQPhJFyz3LFFI5wFGUL5azTNlzrZAZlY40BtX/+VgNqDYX4EVvJjM04qqeq2K
         OWfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363545; x=1796968345;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3NY+mUktI2CFMFV+M1VPOT4Pb3KyGcxUxP8Hj79Om+8=;
        b=GEOi/cm/xXe8nuUvsMWrxFAxdNBboVKuAgNGMwzRtDukHqFmzAl/R2yRL0wHqPNnI/
         LZ3HWoE828MmJD41zkQ2fT5JzwjAdZIgsztrAdqQZITz3oPHKEG6OPnz8d0NpNrPaklD
         3ANNKLX6w7t/HglL1XcjJGiZ/39leT9JoN2SbV4ku6Sovy4pFWl3o38uFGyfJ/RZF5vm
         hK1RsHX1Vlsx9eqfbhIGmJi3Fych+No/AfyDFkUOKdYgnLf/+nz2AcP4Y3FGQmlnI/jK
         iyhoPW995d0RkUKJiPC772v3TAAav1rcGnHFkh6pTTbrJvdKaTHWAJxVBu67023CsYi2
         U3hw==
X-Forwarded-Encrypted: i=1; AL+hErHh+tpIYMEqWSCG59R5VwG8lQPImXn35q4elybrAUaCOy2olWgfxVJ/Vy+zyj7UqEmXLlT4OGuSw7Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xgiYZIje2A9XcaaQXBIxNTNwT0FR/oE0naFECCxXYEFhgMXRl
	ZkHo2OCf6URk0TLuAcTerUGpbmMQsHCIi6TQ6T96lshfGcN96T2tR1yx
X-Gm-Gg: AZFdTZenm5NCgEZNgzEMi2AHFS6NMmYIjNtcrq9pkkT/ytorNDgMpOe8YCKctUGFnVL
	r/GmXr/gYlB6JVWfEJRQRig8VfxNtQd0uAYSMq6O3CqlQxdV4EjwiAd3wpBZh06dcv/36TwNrY3
	km7G7OAyhXcorP3pTf9aiWbi5EcNbdD304gSHGNJBgK/kWgNmq0sHC45eq/pfI8AsBDYcPeJnYK
	poDO/2LgeXslWzK/xBJxa7sTA4GfzLfmTKCcuoDOqVJyiWBMqNOHbkazhPaYgO6IlwY0Tt70xzD
	uzvk/IihFMNt9L1KkFMc0qjoUy4xaLkj+Ff2gmh5T7AVpf8Z9ke7WlvtwHtHJDAMlJF74MEsvyu
	TsmTrU4Dnt18MjOcp5jnD6q4Yd7z799MrfVPiPS5R6zdV1h6onnFonpWs+b2nb/A8GO9M7oddO0
	fFdC+aFe2kfXberHkxlE6zti/ab9Ws3GNwqx4M2jeH08EsFHxXCbzVaeIDHn/C8moO/O1+Cl7dJ
	BXFyBpj/fPCtW+nf5ochIIzAyD2Tcfx0gos3daUw34Z/WeDW157IofbE0R91NPKQ1kyHIQJ7qcq
	FGBE1oDMRi/cU+t76oVgsZbJDUGXZZO6QoLR8WcJSlkZdgXnq1ZEEFdyRuMjcfiXnLi9UDMQFts
	ktMVJag1t
X-Received: by 2002:a05:6512:a86:b0:5c3:5bd9:4b8a with SMTP id 2adb3069b0e04-5c3861a9f2amr187830e87.39.1796363545088;
        Thu, 03 Dec 2026 21:52:25 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b00378ebc6sm4119511fa.14.2026.12.03.21.52.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 21:52:23 -0800 (PST)
Message-ID: <25fbd4d2-1629-4eee-b398-5122bb3ac08a@gmail.com>
Date: Fri, 4 Dec 2026 07:52:21 +0200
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
Subject: Re: [PATCH 2/4] dt-bindings: iio: dac: Add ROHM BD7971x
To: Conor Dooley <conor@kernel.org>
Cc: Conor Dooley <conor.dooley@microchip.com>,
 Matti Vaittinen <matti.vaittinen@fi.rohmeurope.com>,
 Matti Vaittinen <matti.vaittinen@linux.dev>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <cover.1796049052.git.mazziesaccount@gmail.com>
 <003d2b6ccbf816cee396698808555a62cb3068bc.1796049052.git.mazziesaccount@gmail.com>
 <20261202-stingy-hungry-8fe162c0d9d4@spud>
 <5d4fa0ce-3804-438e-ae07-8418ad00256f@gmail.com>
 <20261203-splotchy-factor-bbd31ec6fd3b@wendy>
 <f67c5392-cae2-450d-bb00-0ad58cb88c01@gmail.com>
 <20261203-nephew-sliceable-d4971671b194@spud>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <20261203-nephew-sliceable-d4971671b194@spud>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 18:36, Conor Dooley wrote:
> On Thu, Dec 03, 2026 at 02:10:12PM +0200, Matti Vaittinen wrote:
>> On 03/12/2026 10:35, Conor Dooley wrote:
>>> On Thu, Dec 03, 2026 at 08:54:56AM +0200, Matti Vaittinen wrote:
>>>> On 02/12/2026 20:05, Conor Dooley wrote:
>>>>> On Wed, Dec 02, 2026 at 03:38:53PM +0200, Matti Vaittinen wrote:
>>>>>> From: Matti Vaittinen <mazziesaccount@gmail.com>
>>>>>>
>>>>>> The ROHM BD7971[0-3] are very similar to the ROHM BD7970[0-3]. Main
>>>>>> difference is the amount of bits in the DAC word, BD7970x having 8-bit
>>>>>> DAC and BD7971x having 10-bit DAC.
>>>>>
>>>>>    From the driver there's more differences than this, and that's what
>>>>> justifies the devices not being comatible with one another.
>>>>
>>>> Thanks for the review (once again) Conor!
>>>>
>>>> I think the compatibility breaking changes are actually resulting from the
>>>> DAC-word size change. The bd7970x (previous, 8-bit DAC IC family)
>>>> SPI-protocol had only 8 bits reserved for the DAC-word. The SPI command was
>>>> placed in the 4 bits directly after the 8 DAC bits. Hence, the 10-bit DAC
>>>> word we have on BD7971x family, required SPI protocol to be changed.
>>>> Furthermore, the size of the DAC-word needs any ways to be visible to the
>>>> users so they can use the full range. Hence, the DAC-word change from 8-bit
>>>> to 10-bit really broke the compatibility.
>>>>
>>>> But yes, from the driver side the changes look following: The SPI command
>>>> was moved to the first 4 bits of the transfer, DAC word was increased to
>>>> 10-bits and it was also moved 2 bits left, while remaining last 2 bits are
>>>> now required to be zero.
>>>>
>>>> I can mention above to clarify things if you feel it is important, but this
>>>> really was required (well, DAC word shifting and zeroing the last 2 bits was
>>>> not) because the DAC size changed. Hence, from hardware description point of
>>>> view, the DAC change was the big thing.
>>>
>>> I believe you that the lack of fallbacks is a requirement, don't worry
>>> about that. I think we've crossed wires though - the 8/10-bit thing is
>>> already explained and it wasn't that I was looking for a note on. It's
>>> the lack of compatibility between all of the new devices that you're
>>> adding in this patch I was talking about.
>>> I presume the answer is going to be channel count/capability related.
>>
>> Hmm.. After re-reading the patch, the patch itself has this information:
>>
>> ...
>>
>>>>>>     description: |
>>>>>> -  The ROHM BD7970[0,1,2,3] are 8-bit DACs. The BD79700 has 2 channels,
>>>>>> -  BD79701 3 channels, BD79702 4 channels and BD79703 has 6 channels.
>>>>>> -  Datasheets for BD79702 and BD79703 can be found from
>>>>>> -  https://fscdn.rohm.com/en/products/databook/datasheet/ic/data_converter/dac/bd79702fv-lb_bd79703fv-lb-e.pdf
>>>>>> -  and for the BD79700 and the BD79701 from
>>>>>> -  https://fscdn.rohm.com/en/products/databook/datasheet/ic/data_converter/dac/bd79700fvm-lb_bd79701fvm-lb-e.pdf
>>>>>> +  The ROHM BD7970[0-3] are 8-bit DACs and BD7971[0-3] are 10-bit DACs. The
>>>>>> +  BD797x0 has 2 channels, BD797x1 3 channels, BD797x2 4 channels and BD797x3
>>>>>> +  has 6 channels.
>> You would like this to be explicitly stated said in the commit message too?
> 
> Yes, I would like it spelt out. Often channel differences don't produce
> incompatibility because it's taken care of by channel@### subnodes. In
> this patch, the diff doesn't cover the whole binding so I can't tell by
> looking at this that this is the incompatibility.

Ok.

> Notes about the sources of incompatibility is one of my person crusades,
> because checking that wastes a lot of time on trivial patches, that
> could otherwise be entirely reviewed from my mailer without checking the
> other patches in the series mid-reply.

Thanks for explaining the background! I never thought this from this 
point of view :) I see the importance now!

Yours,
	-- Matti

-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
