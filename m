Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022400;
	b=XhLE6hWjDz7hqi3vQG95w4ZCz7f0G9+GZJ+C0Im0UPuiKUqO/CqCntLgHSfiA3P7p/Cd
	 ylm7abTtcG2tgq7mEuikv1+/nbxcjzq671kbMHmojQU0QjYsd2WApMLg88n+Zr9FK4l2a
	 O00d+0NuWwOsXWqB1KUMAVZFyWH58V+SqzNPuiq9UnJBBt659fOU+c23I/H47YEX1FG4s
	 tUp/lYUUiBimBXdN+knX+X72xpWmvhSWoeZoMYGtj67H+iPTKXD/GZct13FgZc1PeJ6oe
	 XFF2Z+SZp1kzdbi1F0sQpmPgnb3Lg00oo0HfR/BdA+FC4op0oCGeE1ehfCOjOomuivQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=wUM7U4/rZXuWhYza4lJSbwNESwd0D/5EYQWHlueyUM0=;
	b=byPNlo05W2NJWBhaNdmvwBSszUusZQASur7UsdP7Hex/W8+0aBkd3IlF3Ov/TpBkOFR1
	 FCeO6dSgF36A8VKicU8S7ZAq2vL6ubacbCXEz2zXqw28cgfD/fUYYw9CEnPHWUvqOqopX
	 akdWzbJLQr48FZ5nk7M1JzQFvsxJFSWBR1x1LXSY6UO/3fl+bNyOZwTg2Gir/aimv5LFa
	 /7OEg30ND2JEY2WV2PSo4/BEZPSYeINHLwKcxg0liiELG4ViZKYyBfe6EV1jrsiHptpCF
	 oQDx8IeMrCCW5dlbk6dsMCjZpm/HfX+Iu3kzePaaHLs3Xi2YwJSfw/uPSG1ZMWdRZ8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=spnYhIfx;
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7614A606A31C
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 07:06:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7614A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=spnYhIfx
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3adf87fc0c6so86615661fa.0
        for <linux-iio@vger.kernel.org>; Sun, 29 Nov 2026 23:06:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796022399; x=1796627199; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wUM7U4/rZXuWhYza4lJSbwNESwd0D/5EYQWHlueyUM0=;
        b=spnYhIfx++z8Mn9joWJm0677qAemQ3aZnPo0GsHQyKHRXNakma9XlycsROx6/o684y
         7FSSkdXtuPqy3R1loETrwrZ9sIdic38UwaM1E0lBNt81autMC/WSMh/gexYNAgmk9DS2
         57Gbzuy+MK2lQlaSrDznDgwkfMysfneWzyKukDheuAS6XBkJY99O6eF7QbVh0GiQphhZ
         BMVz+UjuGGIb1+zC/jd18tiyNPIYj+/Y6YC1yyl/Bu2umq/VrvTCSHRmIVyp+kqxx+Ij
         yZWJEJclToUDFOmlLcEXNhu6m+UvnTZOaoMZ1hTJwBKW4IxnXU/Kyx94ZTUfgo0nnjuf
         lYNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022399; x=1796627199;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wUM7U4/rZXuWhYza4lJSbwNESwd0D/5EYQWHlueyUM0=;
        b=C7TqLffvHxAy3OYiL9Gh+wNiACxl0tTcwA0k2PaKoDA0ebYugmJ0tJDdId22lsfx0t
         Y1fZFvL/HVGwDlvdpyayNf4EW5uOyy4hiFblLTgTd+jVMkxb4Y2vuu6L6b8YI3oSb28b
         LjTqHpr3uojgy7s9mskiOS1aCQlKJnvaKj+4H25Tb29bnocTAyIHcZpylLFWrvlG16rQ
         XSM6m+ExzFn9xq3qqvTp/9kM04ZwmStkN9YMgDiP/y05BijlU9Vq1LNEWlrawKaUX4FK
         +lP1+cJpE3dPLUZLfi/HS6L4Mf+P8suYO40HycQ2e6G7xI76nyihZsYYg71LcQtnfEHl
         JWWw==
X-Forwarded-Encrypted: i=1; AL+hErFPfItXV1d1GfABJYhmEM6gfoz3C6CSYiXzTp8xjcyJH13GPvnPd7TRZATq/QJFa0OmBMAkcLpSXKk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Ip9EeGQg1apj57h57DYDeePMDEyOG7mfyqnkucpHWwpp0Seqm
	NtinoFo5a+CJZr4ctDNkf6lxJWilzE6iD2gjFehU785b6cwaj7o19ykY
X-Gm-Gg: AZFdTZfs4o4QAlAb7xkm2YdhX+tG5PdFWfmNEqoF6CE7BgQte0H7XNNAP76ir4XJWZy
	RyTL5fCCdQI80UNwifaDmvpqdlHPco0HDNxh6oBPkyffrG2kbfTsQ1Mtz82Qx8cozt9jtask549
	+47ha0i6+TRmqKCr3LKriH9YcUJ0JywJ1W8llbnxmlYeM6i5LTz1GzUO0q5jKW8+8pPW++HBSK1
	w+cGOrfvWsuH4mLNycpRPkANxUEObTC6txaWBJAOzkPMnhthyshJEPT6I3PF1mstcXvaKba+Hei
	FtC2HiY8iNzI0/CVOWRQg1Y3gIBVnp6r+6NOoJbt2GA9zpKcibKjVyNctAukUWH7KOENrittE91
	fwiaEZe/7Yg83vTCxhECK5vWcOIMdVJlv++AGAjirPn0hhTGSJEvWDJNh01ZjMdw1DnNvOZGygG
	hdxbLLc9DWR0adL+6omLmzgIsRH96IqFTS+RM+zBJTiLPIk0mwz5QNqJi48IWAd6k0jCns9pp6O
	CEyMg2/YsnbiSwWIPxsAxlXi79OAJzXCWtyZFOMgtytO6L0bkvcRqMBRsuFI/ikpCwgdlejb3pK
	8npRkQOgdlk0aBjH91DbwiLjhS/uYvSDwo4SZpcbpCBLrlJr6YxfAWW0mKYChf3a5SyXQGVo34O
	6BE+ximLTwA==
X-Received: by 2002:a05:651c:54f:b0:3ac:e14b:4233 with SMTP id 38308e7fff4ca-3ae7fa6909dmr114780141fa.26.1796022398374;
        Sun, 29 Nov 2026 23:06:38 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae8050fd5csm81800991fa.17.2026.11.29.23.06.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 23:06:36 -0800 (PST)
Message-ID: <8648a626-cfdf-4f6e-ada2-a3970934faa5@gmail.com>
Date: Mon, 30 Nov 2026 09:06:35 +0200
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
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Joshua Crofts <crofts@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
References: <0723d51fa973f0204e1c436c08a784b7b1cca795.1795699121.git.mazziesaccount@gmail.com>
 <3ec029d6-d53d-4cd9-8582-a15cfd3eb4d1@kernel.org>
 <036d044a-67ef-4716-aa0a-cdf3108c12e4@gmail.com>
 <awljZLpARRVUFqbI@ashevche-desk.local>
 <9291049f-987e-4402-b32c-12c33c7aaa33@gmail.com>
 <awly0_hYZ07aeRYV@ashevche-desk.local> <awmoX6cXt140LTDk@ashevche-desk.local>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <awmoX6cXt140LTDk@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 27/11/2026 17:57, Andy Shevchenko wrote:
> On Fri, Nov 27, 2026 at 02:08:51PM +0200, Andy Shevchenko wrote:
>> On Fri, Nov 27, 2026 at 01:46:12PM +0200, Matti Vaittinen wrote:
>>> On 27/11/2026 13:03, Andy Shevchenko wrote:
> 
> ...
> 
>>> No. There is zero reason to use capitals in variable/member names when
>>> intent is clear. It only hurts reading with zero real benefits.
>>
>> It's clear for *you* or somebody else who is not the first day in IIO
>> development, always put yourself into the position of unprepared reader.
>> SI is known for much longer than computer even exist.
> 
> Correction: SI as a modern system is known from 1960 (updated in 2019),
> but the early prototype was published in 1901 and extended in 1921. The
> whole idea began in 1875 on conference in Paris for the standard metre
> and kilogram.

Thanks for the history lesson :) I didn't know about this. While I 
consider the age of SI system being 100% irrelevant to the naming vcc_mv 
Vs vcc_mV - it is still interesting little fact.

Yours,
	-- Matti

-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
