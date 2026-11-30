Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027297;
	b=JVDJxujn3/CzDwkbTH7xBqp9Q+dI2uWmHv2eGITv9SjVP0tIO/yYUCaRHKfLvMbmRcaL
	 aPjG/7mT0S6Bvei1dMsgbqm8BojG8wZDntx3VyQrx1LmoDNWWLMkPfeJGR0nPIMVtHdfU
	 6tosA22w28sLKC99W5RlHfnr9dFaLN7E0IS2gVfmn0UcrQh1L/3tetd2u2lJ2cSUvdEse
	 9w+HDiyxGDHJ93zVC+wPh11Xy8fWxCfRFmff6zGuGeJvUkRb4VM9Oy/w1jmNuWgfkoSgs
	 PTt5RsRvMckwbOI6aDyM8lNvcmyF573KzMtMBkL0KFrFq0uplt1oZ8owGl/fVgyCrxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=sONLrCgGOUOK/8A9sFWU4RozMOJKLMgfkNJR8DBt/q8=;
	b=drcszAvsUx/+a2hTyl62/pC0xpXNRag34FWWYrNqi3J7d8YYPT50iY2dtWx08BoaKpS8
	 WtiAtCPCG/1vOOqcktDEWYg1/hWePHG8VTLiuAtG8SNBpUWE4WaJcizbtUl6LLvAc77Mi
	 2lJ/yyjJAHQXNNoUne3ijZbEVx8Qua/bT0XwyuIaWqPqYyT/LmOmQCSMlunJezMXM6UBD
	 hJrj8czVMOrJmwuJlhR2wrqa7DNgRguS0AETagjMJGcQ0N1z/If6PFdDa49bbrjZiot7A
	 C3WKA6ChD2lTzXKDZQSxSpw3+C8kmb4tAvpYUrmZRu/PIRP8yq9DQ6VmhtbG210N9+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nUh0qFsY;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B9FE606A325
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 08:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B9FE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nUh0qFsY
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c1a3374400so8218298e87.2
        for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 00:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796027295; x=1796632095; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sONLrCgGOUOK/8A9sFWU4RozMOJKLMgfkNJR8DBt/q8=;
        b=nUh0qFsYQBoKwjtqOCh50Nv4tJuQwWNWRxNajTQjHuZpGL9qKngqPZqBDX8ubtG6OR
         CLS+2Ij8kMJrjHqS802dyffXrYG1+H/FDJAdSB14wIvYxmeFap369Hxv5kdcXcRhnUuP
         WEJmuTpCN8QYNHsgzGf13ltEdx/bND30yoVRjgIA6I0ca7tQBtrGawueTeBX3Dq3Hvxs
         njJsoy/HwgqGHfPnZyPpwktI1hfhZjga+lhrd/42DjDEThu403HzqJDvQiD6i6//3sH7
         8UmGWuz38i2123zJCMX30iX2QlsXRj/TKkSWqcW1+xM5rq0IEcqA+7xv6p5naVIOsAnD
         CV+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027295; x=1796632095;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sONLrCgGOUOK/8A9sFWU4RozMOJKLMgfkNJR8DBt/q8=;
        b=CeMERUlvRUbcScEEFM53Xt6rEz+w5Gpd3AuAy4zkUS94bce1ajIfErq8p1fPfLiNSp
         blf01Qf+ppW6r3NsJ2iGd3j0bgXvihuWBPdSe7lVtzZ9FYYWqFoHRQ2G2uHKZ//SQU9N
         Ofb0NjBhuer0AXUhbaykoqhtf6+9Uniy1qN0Xs5l2tzf+vUiVqZyMwEju0lP9/jv/gbK
         odnYC6uknNx4+QWpGKxiGQ0LtolxHftAKmSxSoGS/j6F1tuVyawExIpjpPlwZc/Ldl6g
         kiHp/J33BKCOQ+xjj7z6QsgavKUkJdJyit5AxgW5N3NjNPyZqssqjOiaOPyNrszes3lG
         qL6Q==
X-Forwarded-Encrypted: i=1; AL+hErFOjLNzBBhEBvNaUnzq5R4SGa23JxUXm5BFqBZmQTmPYnxBLBNHi1ZP3QyXcyOpa7pDrawi5zXK3LI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/28r73m3Fs54aUWRl0qyt+AZmqQC05DiMds/D4HyNOcFh52SnZ
	Jt3N9wCP7gYtfW6gdYz4BEv+XfMC9gtvlSfNXAh4b+tJVDQQ/eJWU2mx
X-Gm-Gg: AZFdTZdXh93JJQYKj7SNHbNXa39uLWd6xX5ZEg825DZ476Oa7X6kxP3phvBJ6Ql/gtX
	7dce5L/WSuogQ4lcUIy54iU3EMbkivU1e/4JuE5Fx1Z1BBQlNkkJRWdu/MFiq8/ZCVj6PDojdSw
	Wj5zBQGC57Juf2oimHDq0gyopOF2EGQo0jqgzU1H8HP/76yokX2HKY7fbHFHcv2ur6TN0l29rhm
	VgmGh3egVTfYkSURKOsF2kpgA2//ttJp8phde5hU4EXz3gjdopngYEWgq8U2wVP38IL3j7N5BoL
	9F8HZj84noR6XiEHvk+blc27pPvqsfQl/NEvLJ8nAmbabKoKXsFpi2J419Yx2XUem4qYe1KQ4xu
	FVDsGCITusRCYc293XY/KeilbybcY3Q7NmSw4+WRAzSb5h/hbqxHPJHkLI5pf9nvxOGzHuGnlov
	pON+nRU9cBRK69ZgrSELPPd052JvQFr+7jULAFeI0dTdTvA6txjdM2eILbxWpj2MaIsrxgUrgX9
	pKPYKP6/q+X9jZAwd2kOCAEl+Dp7+28JMECbyz8qlkQvLb/4DmsZoox32sMUqWmycwiJ8EZETmV
	CFYoefvYIzOiL4De4xoh/LGrnfovtIL3lHV0mIWHMLaCrM/2CNuanD1l7IGzuhZUpa7aYwPWJNT
	N5O+aZi7UDg==
X-Received: by 2002:a05:6512:b96:b0:5c3:1984:3a33 with SMTP id 2adb3069b0e04-5c341a355d5mr2710899e87.12.1796027294769;
        Mon, 30 Nov 2026 00:28:14 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae804ee2b0sm82592541fa.11.2026.11.30.00.28.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:28:14 -0800 (PST)
Message-ID: <d99a933c-f4dc-41f5-ad1a-35415281e961@gmail.com>
Date: Mon, 30 Nov 2026 10:28:13 +0200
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
Subject: Re: [PATCH] iio: dac: rohm-bd79703: Fix full-scale voltages
To: Jonathan Cameron <jic23@kernel.org>,
 Matti Vaittinen <matti.vaittinen@linux.dev>
Cc: David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
References: <0723d51fa973f0204e1c436c08a784b7b1cca795.1795699121.git.mazziesaccount@gmail.com>
 <20261128035336.0ad3ba76@jic23-hlaptop>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <20261128035336.0ad3ba76@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 28/11/2026 05:53, Jonathan Cameron wrote:
> On Thu, 26 Nov 2026 15:23:10 +0200
> Matti Vaittinen <matti.vaittinen@linux.dev> wrote:
> 
>> From: Matti Vaittinen <mazziesaccount@gmail.com>
>>
>> The BD79702 and BD79703 have a VFS pin which can be used to supply a
>> full-scale voltage to be output with maximum DAC word. The driver
>> assumes this voltage is the full-scale voltage for all of the DAC
>> channels. This, however, is not true.
>>
>> The VFS-pin voltage is only used for the first half of the channels. Eg.
>> on BD79703, channels AO1 and AO2 use VFS, AO3 and, AO4 use the VCC.
>> Similarly, the BD79703 channels AO1, AO2, and, AO3 use VFS, AO4, AO5, and
>> AO6 use the VCC.
>>
>> Fix the driver to use correct full-scale voltages (VCC instead of VFS) on
>> the last channels of the BD79702 and BD79703. The BD79700 and BD79701
>> logic should not be changed.
>>
>> NOTE: This change is visible to the user-space, it makes the scale a
>> per-channel property so the sysFS file out_voltage_scale gets replaced
>> by per-channel variants out_voltageN_scale
>>
>> Fixes: af6aca656a85 ("iio: dac: Support ROHM BD79703 DAC")
>> Signed-off-by: Matti Vaittinen <mazziesaccount@gmail.com>
> Enjoy the side discussion. I'm going to take the expedient path and
> just merge this. Applied to the fixes-togreg branch of iio.git.

Thanks for applying the fix!
> This wins one of those awards for generally odd things to build
> in hardware.

I kind of understand the idea of the HW design. It allows having two 
different scale outputs from single IC. For example, 0-3V and 0-5V, 
while having all the DAC steps available for both scales. There may be 
designs which benefit from this.

But I agree it is odd, and it totally caught me off guard. I only 
noticed this when started adding support for the series of next 
generation DAC ICs, bd7971[0-3]. They have the same design. It does not 
really help that data-sheets do not explicitly say the VCC is used as a 
full-scale voltage for some of the outputs. I just happened to notice 
the VFS pin was actually said to be full-scale voltage for AO1, AO2 and 
AO3 on a device having 6 channels. The full-scale voltage for the rest 
of the outputs just weren't mentioned at all.

Then, one of the block diagrams did have VCC written to a box for some 
AOs and VFS for others, but at least I missed this when I wrote drivers 
for BD7970x. Oh, and I used same voltage for VCC and VFS in my test 
setups :rolleyes:

Well, I confirmed this from the HQ designers - hopefully the fix does 
not come too late to some of the users... This had a real chance of 
frying-up something :|

Yours,
   -- Matti

-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
