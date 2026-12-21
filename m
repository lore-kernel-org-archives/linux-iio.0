Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838804;
	b=ulcK9tRNSd+7Frdteogql89zOjbOTWlZ/dbS3A3QKoQ7OoD0+oEtoz/DbfEQDpK2tUyy
	 X6hWokTgIuWlAtoHMr1CSW5NrLmpTuN8z7ZUt6P7q4WjVNKO59gRBJx9ayNJgO1eWexy0
	 duUK/k3HN6T+ae5bqDGGx3v/xvX5B2lsDELlphiYaz2tgNXIXDZyzmaKIJjvZrKngdAnb
	 yTiCioCR7dauiokR68J/27sWnDEqcoJsIGh9pq/uBjo6DBYjPmeRq3UcqDGzFzIQ6AaA0
	 k6ZW/xzDOJS/1M+/eA6KX82eiOvVEDjFy0IaqcQgzt/qTw4lY8Vt7AWh1uXNKnWlW9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kWKuZiUvKZg5r0I6q/kqT7e/EwHuzE97bzshmRtj560=;
	b=H7yiZ5fv0W1/QuHt8ng/H/qyyOAb4Qre936wtnjlOzlBDWhy/H7lFEKgCdtuIrUDXeLg
	 zVR99T9DAnBRRMjHrx7nXwWWIvGOpMXAN2rfGChihxuLpdRo9y541WgGA2x3R6GesVT5L
	 pmG4JKj70BsidAQb+rEqeXdc4QLQz11w1Y9W3GggCOUNr6pCGwKFOP99Uszyybh8nkRbG
	 G5EMvUgBToGRr4Wgu+lVxd+FfZ5LHCDOPu9bNntl3rSRifTxGuyHcI0K34US0faSBblve
	 uSNBemXSC16ZdktZAc6TB3ZYSp0XDPjPhevCPXcYUYmj94ov+ymeeuRPbjd5EdIT4zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=atDCtloX;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F355606A333
	for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 07:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F355606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=atDCtloX
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c568849c81so2523229e87.0
        for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 23:40:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797838802; x=1798443602; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kWKuZiUvKZg5r0I6q/kqT7e/EwHuzE97bzshmRtj560=;
        b=atDCtloXFyvzzGv/8Voh2UEK8XvyEqNYIUwBlV+ZgioP7r4D/b3+gNmDkZbtNVEeX7
         GfMxeF9WKachfDgbwUfm3QeMxNP6KyT85boPyp+QFdYLzv4xH2sPM6ELwHmbEQqzEQ5o
         +Ox2zo8XgcW/C2M/D4Hv+iJTv8dsG32BfuGC9HhvRTUMvrOFCamelGdU+gGu/Zpk0ybX
         oBLAxnshv35WroWawExZiveu0suOZ8ii1Dt1ZYXOuYmEKGc6X3RWIQEmDwz3QEzmXgt8
         hw0mdWFwaen7lzk7yyoUEJEKMLrGs4v8zObyLJxXAyPNmeZoDWpAvF3IDD5iUp9Fs5dq
         fhfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797838802; x=1798443602;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kWKuZiUvKZg5r0I6q/kqT7e/EwHuzE97bzshmRtj560=;
        b=rcFqsfhYEvxQi8gQ3EF9fCIIxe/Q4tWvKi73p+2OUcSECXDwErrRlC1YgS7Meep8a9
         1opO/PfJhPVfpAgHBOPXP/WKMUhO8Hx+Qq9PiW/bD0S2ToOz7D18FjHCqT2Qkcqo5oqD
         NJX2/9JbIQz7iXkaHb2W2NWFso6/SYIcaaUsWml6OEUvv9WjGrm9Q/L3A2pOieC4wnZ1
         P00bi4jsmZ/VsuT1OmiPf2fxR6iMykSVZCJj3O13vQsY2Wy5nmochIDaQ1d32yALGEeC
         YJ4JsBdoJz0MjCesRMis1EW3l89foiOacG2x4aXPm0zZ9mATYaTuAjDAccPD3H+avTwn
         7xdg==
X-Forwarded-Encrypted: i=1; AL+hErFJflBznq77KzDM0LPCZx9FWvfoJSNDPE4C/PaQQd1Y38hdFhlPkO5hKlrtp6pFVUTyCpkgiHvt/tU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFA99MB4UoghnvP0+/2Ip5c3mK9jnwj2xXrjNSnOfJ+NGNkv6Hu
	9NZh/Y4zAaTnHya0Nu9o9kSK7F8xBgBoh7uQ7bPjpdUPtFXkUBj9EGeO
X-Gm-Gg: AZFdTZddPZxBd/knoNgFq3+dIwOQlqyzGHE3GNL6Z+WMH1GuxKzmeztyQcZSy5yOJXw
	LGZ4aDGYwfPchJOQPG2lRXgzIi6LGtcnavf/8sa/wc4IxpGN5KsYu2xdn7CN3xVtGn3XzT9XUG7
	Z4yF60RikF3lml6uYnMcseArbNZ+j0LyToBs8DaU4iPhBOnN8/S2Y8j3uMrJIQ/YEpMwh5FTfHB
	NY2FcurENU5b9eqD6LVhr4GR8zmos3L9ZfOuuf5S+sqPXsMEcA7l+IEpw8dDBAhWQHHPOJneID0
	kRxwFqeT46I3H9FSagRsGNH5cxNns6B/TnZ4wJunq55excPDmF3pKKaUMOtzFy/yU97UIb56K9F
	fGeVOg5HihF9cVxZc9mRxVlnffMPPpMijlp+Q8Dzd5xldyOxbRizXh6Z1Yr5J5oyqJG115PcoAw
	JchfI94FoytfcfbnyAn97oWHbfjl4hXWc7OysTke65s2cRSmnSaMeWnWay4kAGI//IjVLSLT01+
	YAwUud6EtT5t04mIAZnlBWPkUVMmseCnBybMGsPdk7xMCauUa01wLUievvbl1W18FPWlhIWpXmz
	U3LzBbiLatN6c1s2fI0wy/xriUp4a8OqAdZ9gckefbP/yDiX2HrTywb3kPb0ZdOmLb+6c6wawQC
	7y+DLNAAyDsMsWd5GtYkhAGwoqjHsPY4=
X-Received: by 2002:ac2:4e12:0:b0:5c3:185a:89cb with SMTP id 2adb3069b0e04-5c58072baa9mr1310060e87.0.1797838802215;
        Sun, 20 Dec 2026 23:40:02 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea27319sm1274247e87.83.2026.12.20.23.40.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 23:40:01 -0800 (PST)
Message-ID: <c9a0c4e1-fddc-4d8d-b6c8-889ea0570de3@gmail.com>
Date: Mon, 21 Dec 2026 09:40:00 +0200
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
Subject: Re: [PATCH 3/4] iio: accel: kx022a: support per-chip ODR mapping and
 watermark callbacks
To: Roman Vivchar <rva333@protonmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner
 <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org, devicetree@vger.kernel.org
References: <20261217-6768-kx022-v1-0-490d0ccd4c57@protonmail.com>
 <20261217-6768-kx022-v1-3-490d0ccd4c57@protonmail.com>
 <6b5117b8-80e5-4bd4-bcd2-0208fc512320@gmail.com>
 <_g6GcnIpCTqvBRFmtg8UiA7C8UnoubPGk2IJa8ndiw4MbJ9PobvDNUuwNj_joxdiA069oewXwMG4v_oFrJs6uxfJQAcP8x_z8em2wes7vkk=@protonmail.com>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <_g6GcnIpCTqvBRFmtg8UiA7C8UnoubPGk2IJa8ndiw4MbJ9PobvDNUuwNj_joxdiA069oewXwMG4v_oFrJs6uxfJQAcP8x_z8em2wes7vkk=@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Roman,

On 20/12/2026 14:24, Roman Vivchar wrote:
> Hi Matti,
> 
> On Friday, December 18th, 2026 at 11:11 AM, Matti Vaittinen <mazziesaccount@gmail.com> wrote:
> 
>> On 17/12/2026 15:31, Roman Vivchar via B4 Relay wrote:
>>> From: Roman Vivchar <rva333@protonmail.com>
>>>
>>> Prepare driver for supporting other accelerometers that use different
>>> output data rate encoding, fewer G-range entries, and a bigger FIFO
>>> watermark.
>>>
>>> Add per-chip ODR register value mapping, FIFO watermark configuration
>>> callback to kx022a_chip_info struct and bump stored watermark to u16.
>>> Also, add bounds check in the kx022a_reg2scale() function.
>>>
>>> No functional change for existing chips.
>>>
>>> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
).
>   
>> If all the ODRs can't be supported (for power-mode/resolution related
>> reasons), then we might either initialize the unavailable ODRs to -1 in
>> ODR table, and do direct indexing with check that the ODR is not -1. (We
>> need to keep the max ODR index check though, to see we aren't accessing
>> out of bounds). Or, we could add a sensor specific odr_check() function,
>> which can validate the ODR before calling this one. Such an odr_check()
>> could then be the proper place to ensure the correct power-mode for
>> requested ODR.
> 
> I'm not sure if odr_check() is a good idea. With high-power mode
> implemented, it should be simple write to CNTL1 in the __kx022a_write_raw()
> function.
> 
> Also, since kx120 seems to be the only chip with high ODRs, do you prefer
> per-chip field like 'val >= data->chip_info->hires_odr_threshold' or
> 'val >= KX120_HIRES_ODR_THRESHOLD'?

Sorry for a very brief comment. I am out of the office, avoiding the 
computer, and further reviews from me will probably get delayed to early 
January. :)

I'd prefer the per-chip field as I know some of the other ICs do also 
have higher ODRs supported (as stated in the comment for KX022A - but 
ones I've worked with have had a smaller FIFO, meaning that using high 
rates would have caused heavy traffic on I2C/SPI bus. Now that the logic 
gets added to the driver, supporting higher ODRs on other variants 
becomes a low hanging fruit and it may make sense to support them for 
some specific use-cases.

Regarding the logic, I am unsure how should the decision about 
"low-power" Vs. "performance" -mode be done? Should it be in-driver or 
do you think it needs a per application (userspace) or per board 
(devicetree) control (or all)? Perhaps some more experienced (than me) 
peeps in IIO can suggest a known good approach?

Yours,
	-- Matti

-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
