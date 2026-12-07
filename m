Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646556;
	b=YI0HivMNdofFxGxVF/sktjcBSOjcS+SsrBBUMcfWAguMjwZTwGEaIGvnd23D0UDH7rX9
	 RvE9dsBSKNwe9b7R9DNOI0d4xVozh7N/2JeHtPSf6hAWdsjyCqEqO3LjMd4cD9woS/aju
	 L1Hs43+V3NJD+IaNo+lk3R2iDs8S2gQ/VC4/Sw3FxC21yhVDl2LBFORek6eosVoC8/r2x
	 L+YvoL1gGH2KX9WFur7tHyvaQBaqKxChJs4x65rrxHFL0Uaps/326NYZvRWP/ETIN4lwZ
	 GcYvqWDD+gSMFATjkJ0y+4mBjk2zpf2Iu0aj1VRsNpOvazZ4u/wmCwpY8wHqpP2NQvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Q8WFwRFkh/tqQvwJHHln1vePGop6SbMBAfgQW0UcCDc=;
	b=QVocbRtNqWur/Jy25WBmAG8C6ZUx3NlfYUaYWYx0YKq53k7te589rGGtNL4HtPp8DSQj
	 +QZ5I/DWFP7oztMwS8jmOf5KDDWV2I76K7pGS+Uap8dM6mDrPBXRH/N9jiv4Lvm0z4ZAC
	 766XjJBt6QWLYzkaeoDGNcTSGMI7jcKtQ1+jMA4YFJipfTvr8Z+sCfNJ0OiF0Z5EdrMeL
	 C8gqizKNSsl1Th2iBzAP5YrQEJklP1piM7fxJacPJmyurp+8ADhPfzl1G2IPfQMX9QFDG
	 D6cPbCLmA7cZF2gZOIMLts1mILNE86l8W0yYAfjdrhmJkklkSv+2w1ATXVolMu6dFgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lFTcvyFX;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CDFA606A33B
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 12:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CDFA606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lFTcvyFX
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3a5476ed9so294367e87.1
        for <linux-iio@vger.kernel.org>; Mon, 07 Dec 2026 04:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796646554; x=1797251354; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q8WFwRFkh/tqQvwJHHln1vePGop6SbMBAfgQW0UcCDc=;
        b=lFTcvyFXUJ2gYo4hA3JPyCDUFoCA+1JrOhQFFV4Cwz4cWlHNhX3k6gV4AJn5Ozv2EA
         Ty7BOD+QuS1tOsrcFOdWjYvRMxekqe67d+hJa6JPkW5cInfDDePHDFm1mamB4tLgF7zm
         JtOLKa0rI3u19q4r7396cKWgWlDC49p03bzheMpARWhwFmNWgEMoA/vIs3dFBkbgfwqR
         XfIOsMbzpRtafnCPDjdX+OZxlXUlhyzHWFXL1RIhZQa75XYS6DWS53PjpmUkqNJ8BaLu
         93jK1EbR1K9pk+N+c+Bu6jgbHylAVcWOz0k1bQbg8ASGzE23IQwga80BhfAV1ViD920m
         E7SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646554; x=1797251354;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q8WFwRFkh/tqQvwJHHln1vePGop6SbMBAfgQW0UcCDc=;
        b=FxeSgRqbyms+vF4fIfFklX5kkkcalluykgIjdiQfweqiV+1PcOjVqR9FNgfqDQQx8Y
         X5bgTuBQR6xzgTTKLftNONAuPHSss5E3EBXz8j/F0oJGv5gsPmbiNPZsf65UR1BxVdvp
         zLhWYapNdyPtYf/TaE9Qajfas1eep6wS4tRDilk4UBPe2UX7HUA1PZUHxMaLFtiVQ/uz
         igsGbLLKck+D7s5aupcIyKCbgflliSYasUlvrNIO58NtnU1T0UUDYnKGzBR4h6jyem4I
         NyltecvKziUiKmOCtTFRrv+oZdJa2t9dqHZirUZnCW+LiJ2YWQzLIS2hLjsm68DG19xy
         Fqag==
X-Forwarded-Encrypted: i=1; AL+hErGMQqXeWpe9JlJ63HSueWHaiszxG6+PyVuGO1mbtbJ9FmiGAh/Pa0i4+R7riskWBi//zsjwAubfKIM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGd/l+Sgpzn76/93V0M5nHKmW51vhBS4LSaygbz9JmQcuwOrYb7
	rRaDVThK25yZIXAgmKIfXpQz7OIcydhMJNAnacBWE+/Y9X8BPWewdfjk
X-Gm-Gg: AZFdTZe58ZXXYc0v8zSsyxfYXooeQFzq8g67oXD4dLI5DL1O34ioFWUI/p1EAhM8UHz
	3OkY+VaRtvspR4nUlGGQ7Ea7MxEqm/j/1phRF2IBEw+0hBsggPdQkoTvOz/AIKWATJ1N5e6NTNE
	ccn2NYEW/XjncWXoKnB9CFadVq14nR2GQiXqbZUgwOfirb+g8DC7e0tXUHt2qxg3FZKTKd2HtJH
	WT5CgYWiB361pGeoKfLmcK4vpq4s3OhV+47M45/FxJiBhxuep086O00AgqF/54hx9Ca31tPsom6
	4P6yVGNUhEiusq0H48bl8zZJVS2W1ZqfuhshZ34goVVhYgtEwFY6V34EVa8Kgj/QL8Y2Gl9IDSS
	hDsbKk4Mp72ggJdroxkubRtw1dP16DZYJe927uXBplrZ1sJwAnAbVITo+NB/zC/jJPtMHBkOUc5
	iWQjw5Q6b/gGLiflrYYQ9bK3sjDRRA6zEmI7exFT7Jy+2Gt3WXai4QXaAO1tAV02eTefSIJnp+4
	cNZHZMp+BkFp3Z2/d1QgFnUgpq3PjNV/lWpLDmT0VJUOlJJ6UEReGuck0+/y9VZTc/BrWiPcBZl
	ihjP4uq3D5W4swSSpnNGfQlXfO1/fbkDmB640yTw1aUwvB5Kgn6hPpSi9StD1hiOfV6dHa+N4Ko
	rqnPaUwLy
X-Received: by 2002:a05:6512:224d:b0:5c1:5bf9:83fa with SMTP id 2adb3069b0e04-5c38616f224mr2566909e87.35.1796646554365;
        Mon, 07 Dec 2026 04:29:14 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3a223e439sm450876e87.0.2026.12.07.04.29.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:29:13 -0800 (PST)
Message-ID: <e6077e77-1fce-4316-8704-06fb04a84071@gmail.com>
Date: Mon, 7 Dec 2026 14:29:12 +0200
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
 <297b742b-3a91-4733-ad27-9e1321195bca@gmail.com>
 <axahl_Ad1Ren2Ytz@ashevche-desk.local>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <axahl_Ad1Ren2Ytz@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 07/12/2026 14:07, Andy Shevchenko wrote:
> On Mon, Dec 07, 2026 at 01:48:08PM +0200, Matti Vaittinen wrote:
>> On 07/12/2026 13:14, Andy Shevchenko wrote:
>>> On Mon, Dec 07, 2026 at 11:34:10AM +0200, Matti Vaittinen wrote:
> 
> ...
> 
>>>>    config BD79703
>>>> -	tristate "ROHM Semiconductor BD79703 DAC driver"
>>>> +	tristate "ROHM Semiconductor BD797xx DAC driver"
>>>
>>> This...
>>>
>>>> - * BD79703 ROHM Digital to Analog converter
>>>> + * Driver for the ROHM BD79703 and similar Digital to Analog converters.
>>>
>>> ...this...
>>>
>>>> -MODULE_DESCRIPTION("ROHM BD79703 DAC driver");
>>>> +MODULE_DESCRIPTION("Driver for ROHM BD79703 DAC et al.");
>>>
>>> ...and this have three (!) different texts. Please, unify to have
>>> the same or very similar one.
>>
>> I suppose I can do this, although my personal opinion is that this is again
>> a _very_ silly requirement. I am wondering what artificial problem this
>> solves...
> 
> It solves these:
> - whenever we change one text, we may see that there is another that most
> likely needs an update
> - grep on the tristate makes it easier to find the driver without parsing
> Makefile
> - the same information in the `modinfo` makes user easily to see if the
> module at the config is the same that is mentioned in the module description.

Thanks for the explanation. I don't think I agree with the first bullet 
though.

For the second one, I think it is valid to some extent. I am not at all 
worried that people seeing:

tristate "ROHM Semiconductor BD797xx DAC driver"

and

Driver for the ROHM BD79703 and similar Digital to Analog converters.

or

Driver for ROHM BD79703 DAC et al.

couldn't very easily see they are a match. I still think same part 
number should be usable for grep. For example doing:

grep -RIn tristate |grep <part-from-source-or-modinfo>

would ideally produce a match. So, while I don't agree with the "should 
be very similar" -requirement, I do agree that it'd be nice to have 
similar part number in all of these.

> I do not (obbiously) consider this "_very_ silly" requirement.
> I would refrain from using 'silly' too often, I think you implied
> 'insignificant' which I even *might* agree with (to some extent).

I really meant that _I_ consider this silly. I also explained why I 
think so below.

>> Furthermore and in general, the requirements for a first line of a header
>> comment is completely different from the requirements for a single line of
>> help-text, that is also baked into a binary. Also, requirements for the
>> first line of a config text is different from the above mentioned
>> requirements. Finally, even if the text serve same type of purpose, the
>> purpose is still different for each of them. Hence, it is just natural they
>> _can_ be different, and it would be better if we didn't invent yet another
>> "general rule of thumb", just for the sake of inventing it. That'll actually
>> degrade the outcome.

TLDR; I will do some rewording so that same part-number can be found 
from the KConfig tristate, file header and modinfo. I'll wait for a 
couple of days to see if others have anything to add before respinning. 
I'll add a dt-binding fix-up patch to next version as well (to reject 
the vfs-supply on parts not having the VFS-pin).

Oh, thanks for the review.

Yours,
	-- Matti

-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
