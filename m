Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674392;
	b=z/E1DFNoNvGVD0cdIb0CR05G90rh1ps1dXs6+SwDIReLUeZmjJXzUWZRzIaHi1TD6h92
	 J2l63tzIGr7C392UegWtxfekabSVcM5VE1kM6KnD1PJsl+sLfWQV+brOcGkvMF0yKiVPB
	 AfjesBzeJn4AA8f9FpK5jUTb8S3WmLrIVlnfvtU7oSG3WaKFYLTzi9Yu0YQ5b4Eq81HZo
	 9UVO3gW5Rrur8qg7IqcTr/yibpgTJ18Ohlhq7HfiNDhk9uVxrG2pUjtAemGprVvwAjXEW
	 UmSGOljvMvOnprDyp7GibiCwshfQhlKNoDXseIqRUa6u0zqvvMuBcaon+mJ/Wb/FB9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tJ5UuFxUMLB2XArg9yTybVgfHVSWm47bDoDb1cdPkMU=;
	b=xN8VoPtBdrs7lMMeb3G0poMX+JsR9M1X5SLt4fQNA0lr3Sppcfa2sW/ipir9oo/B3hHD
	 dtqZBBFi6VkFwlYK/Km5LFhAHwTo4uCyxwiwOgKF83UJZmkyw/5gPHUvl0n6hmnn3wwoI
	 OQQzl/NYOqGFixBnTvbsX43wGojAhCsGnS4Uk+L93a6n42nZSLlLQ5S5LRfhbU2auluvH
	 SbgldACzlkAXR90fS1OSOFC9tMcuHcF4Wac5fCs9tDknBgRvwDUTybOUG9QxWb0CUF6PW
	 w22d1+5Rq6Ylry5PqcG92m8t0AYHwp3KxWCTanM272Z7qtGrkodTEdGvWnBBpo3BAZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=QQCO3+wv;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB123606A684
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 20:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB123606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=QQCO3+wv
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4b467581b98so29399655e9.0
        for <linux-iio@vger.kernel.org>; Mon, 07 Dec 2026 12:13:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1796674390; x=1797279190; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tJ5UuFxUMLB2XArg9yTybVgfHVSWm47bDoDb1cdPkMU=;
        b=QQCO3+wvsEASWt/m5XI67fShalRU4EeA4lTWP+R8QSEXEAVKBwN1fZRWwaFt0eKh/v
         59zkDXnEk9w2BNwVgRLhpt6YXmS8w13TVHJac9QX6Bn6a2Nqj0xzTiHu1ysS6Fit0ORU
         kzdrCiK84bI7vlxhTLNFfAbLaGf2lCXmGMFgrLZIb5oxPnSyKJu4+8oLmNlWxnvtTw14
         jOenVbKCEKDS9hHYFSpKn66WApd46N018xyS/MJA/LqyYHKenMe2Peo6R+leFM41pcWg
         25Bq4x92uWHv41HaLnYZVKmXI/kD4EfXpvta1ou0f+/QQushGjkTLdVczAyqxUI3CxDi
         KflA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674390; x=1797279190;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tJ5UuFxUMLB2XArg9yTybVgfHVSWm47bDoDb1cdPkMU=;
        b=HMXlxeoE50FTQQCA9ckwcWA0kdjVBYHhU9H9qCmlWyaYPbRL1ueeumgw8dSuh+OeZ7
         UIgJATWF+x3RcIHvLM1Akwq0guTYqY1D2MVRaiA+xpBgscDensy4kXDrJDiZbu44Iw4V
         897sgWi10Vjx1IDAH3mGJk6O8UfomHsUv/igVxSTAFNcFQ8MpzBzc5fBWe7KqG0eU00h
         uXFhsxs8ODtiBWKtPsMHAg4i2z39XSArCgrnTmLfpM0JmKqjlMIV5jzEHQJoXcKG9H2Y
         pJ+qK9Ii+KBv9PE1qnvlAZbmk5fscJYgSByRTKt+zmX7LAkNYnsy21va2I27w5I4GA/s
         CVQg==
X-Forwarded-Encrypted: i=1; AL+hErHegI9YgNHiFhwB3LYyg/ebVw7yG7Lpp9bkfrwWJx7surRst7wNRtbNi+u3Xnnba0Y6sJFHFHtWmC8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zXlzSFLmFa9HOn0UQ0wks3aE/A5ZA4Ve7TyM13E0rPEdartJO
	iURHTSX8+6jiXkjqXGfzR5SbVNCcjRWQCKmfLPNIKLKrfUvZj675rvL7G4EEY4vvCl0=
X-Gm-Gg: AZFdTZfdT0Uujyu3UtCp6aUMvnrHp9OWYUnkWbYzFxdGctMgQO99xfRJtD9Q0hAYgpW
	OXRui8F6m6cf1VvHbksyckvjupbjhTlPfmpsQAv+IlgyA0TcLEcK/+kcl3ZgfTrVhW50pHeuSF3
	K+hiuOcQhhsDw12m1jaT9UIVl/FYXeOmNzds5DvIteKXVOJrB49zZzs5NVMJdefilgI8CkZ781m
	+PURcHbgEOhQvQrve6gh69Ki+zpRaTq3L4xm9XdFY15Xn9qam0nv6Q/D8hMknsOahE1/tmj9e8F
	17Kmsk5Wn6u5yQap0fDiX0XBaeAIU7AOm2gu58QV6LaTdREriFxRS9qnVtfX4jn4S3m895jQuBf
	SO/NxwIhFAagqVBt3v/JUbiAf25LtQQdjndBgr/eatp91PAI6DSLyDeWHOm74FdgFQrRqUvpsAY
	1OuL5rllN0wDkodzHq/cIMueqE8rularKOLP4fd4FPueP0eoc6lIn714rCwBIdAt7QfGL/2RrIF
	BQs8WN95U4drynZOewBwdBdUatO7n/P4qzg0+7C/fiBE1sfLjSS41zGsGyYWDclkED141Khc4su
	VkXlGAcACS5TkCoXWsPYcwZnpjNoyqDj3DQ=
X-Received: by 2002:a05:600c:3543:b0:4a2:a9:ed5a with SMTP id 5b1f17b1804b1-4bbeb8cf033mr229142835e9.8.1796674389808;
        Mon, 07 Dec 2026 12:13:09 -0800 (PST)
Received: from [192.168.50.4] ([82.78.167.35])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm25323467f8f.55.2026.12.07.12.13.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 12:13:09 -0800 (PST)
Message-ID: <59c8a7d6-0a8b-40b2-910b-493c913493f2@tuxon.dev>
Date: Mon, 7 Dec 2026 22:13:06 +0200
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
Subject: Re: [PATCH v7 10/18] nvmem: microchip-otpc: add tag-based packet
 lookup
To: Varshini Rajendran <varshini.rajendran@microchip.com>,
 Jonathan Cameron <jic23@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Eugen Hristev <ehristev@kernel.org>, David Lechner
 <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261202070458.87970-1-varshini.rajendran@microchip.com>
 <20261202070458.87970-11-varshini.rajendran@microchip.com>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <20261202070458.87970-11-varshini.rajendran@microchip.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/2/26 09:04, Varshini Rajendran wrote:
> Add support for accessing OTP packets by their tag which is a FourCC
> while preserving backward compatibility with the existing ID-based
> lookup.
> 
> The OTP memory layout can vary across devices and may change over time,
> making the packet ID approach unreliable when the memory map is not
> known in advance. The packet tag provides a reliable way to identify
> and access packets without prior knowledge of the OTP memory layout.
> 
> Two offset encodings are now supported:
>    1. Legacy ID-based: offset = OTP_PKT(id) = id * 4
>       Used in DT as: reg = <OTP_PKT(1) 76>;
>    2. TAG-based: offset = 4-byte ASCII packet tag (FourCC)
>       Used in DT as: reg = <0x41435354 0x4c>; (tag "ACST")
> 
> The driver resolves offsets matching valid legacy selectors (multiples
> of 4 within the packet count) through ID lookup, falling back to tag
> lookup for other valid values. This ensures existing device trees
> continue to work while enabling new tag-based access. During probe,
> packet meta data including the tag is read and cached.
> 
> The stride of the nvmem memory is set to 1 in order to support tag based
> offsets, comment in the header file is updated accordingly.
> 
> Signed-off-by: Varshini Rajendran<varshini.rajendran@microchip.com>

Reviewed-by: Claudiu Beznea <claudiu.beznea@kernel.org>
