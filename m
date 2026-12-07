Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644098;
	b=qk/7AL6QKb3lQDxTNqUe4fhLuEnhRf+j3wlb6H+5BifxT+grgJC15lijAU+mgD4+PXbF
	 rCrNW86Kh55QCDJj5YgPmMLFUonjwkDKQqaoDu/hBr594YJ5Xc3mOVeK93MyWfWVqVneE
	 7jvmHKJbxeWYPLZWrN9VXv67HNPRrkc4Nm6Dbj5gvRGKtw2d5IIcwbEVDzsQ6uOQLjDu1
	 XBFtyW9vSqCbS3KiA/F36SQz2bwxUwpHVKVWtgDTOLHQ0iimcw/ndmYMyrayOegourPss
	 F7CoryHrX3wqFFzTHyV+yClBNL/zyAUlsp1oWFbeuHD+E83XNLGYkgzPQZj2CINLFKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+aTuU4gK/s1ZcaT/Rym1Lv2i9MnThe4StM0D3aDCfGU=;
	b=iDLlhuk7KA39LvlrOSttulNO8kcaK84z+sTdnPzcCu3uZFCYYzo9eNz9uVcFynZ6oDEQ
	 1j27vgmnfUnETI6sknzVtJAf3pA2mrirp/IUzWZFs2xZ/BCoI2quS2zzRbu43A9ldZ0p/
	 oj0Oc1MnUPL3amQV+oS01HOHyVLc8ApMuiRg2KmidBQM8mwxBdHDyoY5gnRcxYGLKIaP8
	 IHRlsY3PpL5DwtFYBu0y9mlKT27DYM6tNIUXQIekVD6Y18ESyy/lcgHQKfeeKnD+J0ake
	 MW1HptromsvUe6Rb6x5O5WOHVHp0Q8FGycAKyZuSRnfoKWcMQ81Qs1uWTq8MNaXlL+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VyzAK0YI;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0380606A31F
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 11:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0380606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VyzAK0YI
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3a79f3793so32213e87.3
        for <linux-iio@vger.kernel.org>; Mon, 07 Dec 2026 03:48:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644091; x=1797248891; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+aTuU4gK/s1ZcaT/Rym1Lv2i9MnThe4StM0D3aDCfGU=;
        b=VyzAK0YIoT1apt+toCAl2TBeJPlRGMXcVPIHhIMYZV9q26rbPv/kZCJOGslfLm0ihF
         +VwxN/QtCdJiBAfQ6n4f75gasgUS5425NiO98cPTwTcvUNojFtHZnuo3MjIctqTyiXLZ
         mHQopMM5mlW3ymvX/tnQoeH59ou5yz7f1kw96q+iqKsREfxtmqWrKHzAZDCSL/aBsuEx
         DRak8M8BIYGx1+SRh9sYA8Nv2r1aFGhsW08PWlK1mJm/L4sq41ZsCjKGH/RGnKBqRHza
         W6vav+Gh91ZwXDYkIorUCpmbdGH8uxOGq/g1svxWjNamp53IPLASABorMiSbo22lPJd3
         aU0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644091; x=1797248891;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+aTuU4gK/s1ZcaT/Rym1Lv2i9MnThe4StM0D3aDCfGU=;
        b=oigQPYdDqqVmQgzWL8OH+o9EHagT+iFWSBhOD5LsWZcRg2DhvdHeUyllfpISXtk5IQ
         ZZ+Ee71NBAzOUi3ZLMZWIVpozFZnXLyDfFp4bsNCLs2bQI4PYRSMFt7pzeLtf3dDXs44
         UFk80khLO13h9+eOZeQl6npxAuh2A19ykuCL+hKtnLz2mKih8ZeCJfbh7dTlRPd6KSSt
         lE+flFEXrvnQ7Xs3cLhn0zENaXkrHwzKwS6eUvJB28lpkieAx8Xiry/EVGqmRZZMuyNE
         W46vd4VZf0AsMjZg1bUODhc6UeMVIn8MhAjeQoxRMGTd60ry/oRoelkNWJYg2T81LdSc
         uf7A==
X-Forwarded-Encrypted: i=1; AL+hErEOVcDvQ7PGf3qteoXOjVMQl41Q3spqKf3s09J0g3LTZRA/sZ9qu2Gr7ssPxFWmnCgYDCy8q2Zq2f8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFh8lpPrSbbKRwXax6xDoOj5Asa922zcei2cTFvm9Wcdjh+rwbK
	R6xnOxM5YQYI7yFND0QhCIwyDsFwDAaEgrI5W+mv7Z/V0HDlyQ/8z47rPI7c5o3G
X-Gm-Gg: AZFdTZfNTwZWjYxqMFQIZvAe204v6MYuuN6MTdawRmPsWQSXpOkK1WyO+3PzHOSXrF+
	AZrMIzliggh1GOzmr9eg/wz82akfVKQWkBjbxbJomg09q5Q/gsorCQQm1VSUxRiTErHC1XVpMUJ
	AWJnAPIwIukW3BqNlbLaKdrWDPZk4bqi0cq00dMUHX0TjRdC3+blzO4h9MKW0fmnjiADipod7Ck
	sR37ZeQE0rUVS0DNOEnDjCDRRh6enLh1OHSBwofAkVTdS7SbI+qNMUvpg1ghuQxXareNmJFAmSD
	LuY0OUyuHia1kZm/sXk3OIgrVgH1vD4hh3o4nvFOAAaTDA7JYSTyjwz7b83fvR1kvWSaY0lBPe6
	y3S8vEpIKjc7pz9rwbAxqRgm86m+iCE0dtuyAW5XPM1rs1/Go3FFKXy3sm0F0B6HCR3O7sJ8UDj
	8VyzLy0GCKuSikjx/DzC8zV5nte4Z23QBM/2LuUZUd9D/uAwCU2jPs1y4AirG7LYVYSgscUqL/Q
	pp9gC82Zr6ZXzK3MlkbH2IDTrAmRMrwHYd/DbqIGt2DQkHRe2eWnMlEI7gHbMwFwgZzJB8ennnn
	Eq2TO89QC7FJlXRT66pjsHy4a0nzau7K2Xh/xewleMSMs7GBI26wDWhGmjWn5lyWNm4Ogqr9XyP
	XVi/u3F9d
X-Received: by 2002:a05:6512:ad5:b0:5bf:d653:ff04 with SMTP id 2adb3069b0e04-5c3861cc211mr2252563e87.60.1796644090636;
        Mon, 07 Dec 2026 03:48:10 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b01e08ec4dsm16871131fa.26.2026.12.07.03.48.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:48:10 -0800 (PST)
Message-ID: <297b742b-3a91-4733-ad27-9e1321195bca@gmail.com>
Date: Mon, 7 Dec 2026 13:48:08 +0200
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
Subject: Re: [PATCH v2 4/4] iio: dac: bd79703: Support ROHM BD7971x DACs
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Matti Vaittinen <matti.vaittinen@fi.rohmeurope.com>,
 Matti Vaittinen <matti.vaittinen@linux.dev>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Kim Seer Paller <kimseer.paller@analog.com>,
 Ariana Lazar <ariana.lazar@microchip.com>,
 Rodrigo Alencar <rodrigo.alencar@analog.com>,
 Joshua Crofts <joshua.crofts1@gmail.com>,
 Janani Sunil <janani.sunil@analog.com>,
 Alexis Czezar Torreno <alexisczezar.torreno@analog.com>,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <cover.1796635514.git.mazziesaccount@gmail.com>
 <02a34b309cc7a7276d5abe3793e329e030f31f32.1796635514.git.mazziesaccount@gmail.com>
 <axaU_7h35oD_UNG_@ashevche-desk.local>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <axaU_7h35oD_UNG_@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 07/12/2026 13:14, Andy Shevchenko wrote:
> On Mon, Dec 07, 2026 at 11:34:10AM +0200, Matti Vaittinen wrote:
>>
>> The BD7971x are logically similar to BD7970x. Main difference is the
>> amount of bits in DAC-word. The BD7970x had 8-bit DAC whereas the
>> BD7971x use 10-bit DAC word.
>>
>> The SPI data format differs. The BD7971x requires two least significant
>> bits to be zeroes, and carries the DAC word in following 10 bits. The
>> channel number is in highest 4 bits.
>>
>> Add support for the BD7971x family of DACs.
> 
> ...
> 
>>   config BD79703
>> -	tristate "ROHM Semiconductor BD79703 DAC driver"
>> +	tristate "ROHM Semiconductor BD797xx DAC driver"
> 
> This...
> 
>>   	depends on SPI
>>   	select REGMAP_SPI
>>   	help
>> -	  Say yes here to build support for ROHM Semiconductor BD79703 Digital
>> -	  to Analog Converter (DAC).
>> +	  Say yes here to build support for a few ROHM Semiconductor Digital to
>> +	  Analog Converters (DAC).
>> +
>> +	  | 8-bit   |  10-bit | channels | voltage ranges |
>> +	  | BD79700 | BD79710 |    2     |  1 (VCC)       |
>> +	  | BD79701 | BD79711 |    3     |  1 (VCC)       |
>> +	  | BD79702 | BD79712 |    4     |  2 (VFS, VCC)  |
>> +	  | BD79703 | BD79713 |    6     |  2 (VFS, VCC)  |
> 
> This is an interesting approach, does it look like a table in the help? What if

Yes. I see it as a table, (but I am biased). If you ask whether the help 
is actually rendered as a table in same way as markdown:

| col 1 | col2 |
----------------
| foo   | bar  |
| baz   | baf  |


might be rendered by a viewer - then no. It is displayed as monospace 
text. (Tested only with `make menuconf` from a terminal, which I tend to 
use anyways).

> the screen terminal is narrow, does it look okay? Also it's not how we have it's

It looks okay to me. I mean, rows aren't messed up. The rightmost side 
of the help is just not visible if it doesn't fit. And, since most of 
the other lines are longer than the table (which is less than 60 chars 
wide), the problem of end of the lines not being visible hits other 
parts of the text long before reaching this table. So, if one is 
interested in the help text, he needs anyways widen the terminal to read 
the help.

> done in the many other drivers that support number of chips. Not that I insist
> to follow the style, but just questioning the chosen approach.

I tried a few other approaches, but the table was finally the cleanest 
way to explain the differences while having the part-IDs properly visible.

> 
> ...
> 
>> - * BD79703 ROHM Digital to Analog converter
>> + * Driver for the ROHM BD79703 and similar Digital to Analog converters.
> 
> ...this...
> 
> ...
> 
>> -MODULE_DESCRIPTION("ROHM BD79703 DAC driver");
>> +MODULE_DESCRIPTION("Driver for ROHM BD79703 DAC et al.");
> 
> ...and this have three (!) different texts. Please, unify to have
> the same or very similar one.

I suppose I can do this, although my personal opinion is that this is 
again a _very_ silly requirement. I am wondering what artificial problem 
this solves...

Furthermore and in general, the requirements for a first line of a 
header comment is completely different from the requirements for a 
single line of help-text, that is also baked into a binary. Also, 
requirements for the first line of a config text is different from the 
above mentioned requirements. Finally, even if the text serve same type 
of purpose, the purpose is still different for each of them. Hence, it 
is just natural they _can_ be different, and it would be better if we 
didn't invent yet another "general rule of thumb", just for the sake of 
inventing it. That'll actually degrade the outcome.

Yours,
	-- Matti

-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
