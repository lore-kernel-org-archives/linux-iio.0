Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636153;
	b=YFQdzi7t+AI7DDv+V62RV0bxB+6S5jEzktM1e340P8bJVnN2wdtei/F4j2DY0J3ljfVD
	 ApEjrn75+IvZbiODmyvh23WO2uFxjaaglewYDbsRC80ft35jitgvx7fePiVC8KoBKUulC
	 l/x/8wBN95pWDjWvQTg8L1Chza8UZDxuYmAg4fqpu5Io5vBff64oiKa/QhDfl36liSBVi
	 gBBoNzFKaI+W1b48mnI7omTkDc31qxCMmTbZImO8o1yj7fWahrGCcfFBPTsjg0q8iTIl1
	 Ljey1L+b7245Q2wRT1DipL7VGf+cNtW2Kgv6hmGmbPO6tJToDy5yuRBnaMHSnjhlFnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636153;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Reply-To:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=PWFYaMIj8/rdYGSwtlzhgfmhMH3I5c3YPSG7gsCpB7o=;
	b=j5uwqYct0QqhU3KMp/tRxMirsf1sQJpghXcp65NuDcxurxIl4y9t5JGaYur5pUNMnefd
	 WF7B2D9hQ7Xt7M+PjnKovrDVbEzGD8AMmq3YsTSWrx2VcW13xoo5rnsEY9nW4PXlWnVl3
	 NAIUW0RB8p68LsFy6ewlOsTVNP15lZ5yTnOa38H+RgRYObD8TnTnGOB9jnDDWHotrdMgE
	 ykac7rATE72bxvHcPiLxAuliBhrPC+t2NB/0f55Vol38Ej21pNfe1tBbkYrJqcyRH91xI
	 XWS883l3pf59smVeR3fMkgoqBjd0qqrN4Mq0QmqcCX+v/rGlAITKoyKwfKPeHEZndvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gBBgz9KO;
	arc=none smtp.remote-ip=95.215.58.198
Received: from mta1.migadu.com (out-198.mta1.migadu.com [95.215.58.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 848BC606A31F
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 09:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 848BC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gBBgz9KO
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=t4tC30KuwQ3/3m/k+XmfkL1DxJpkz13P9KI3P1soNJc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796636150; v=1; x=1797240950;
 b=gBBgz9KOxJozdXHc0RMC6dEIiVIwIUuIqhzibIuNG8/ZFVcMjozBuinB2tq3mpg0rk56zI9H
 iDo1QvzGocVQyiBSUQNro12YzFI7UVRi6q76oSNQV0DKHC6qMMYKBphn43La9wqZWbQAv6bIX0O
 oAdXC0CUvlkPCPl5vnImbWl0=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0feeb4dfa4abaee5;
	Mon, 07 Dec 2026 09:35:50 +0000
X-Mizu-Trace-ID: 0feeb4dfa4abaee5
X-Migadu-Flow: FLOW_OUT
Message-ID: <c3561ebd-a3e4-4aff-aaa5-ed6a6626ddfa@linux.dev>
Date: Mon, 7 Dec 2026 11:35:45 +0200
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
Reply-To: mazziesaccount@gmail.com
Subject: Re: [PATCH 4/4] bd79703: Support ROHM BD7971x DACs
To: Jonathan Cameron <jic23@kernel.org>
Cc: Matti Vaittinen <mazziesaccount@gmail.com>,
 Matti Vaittinen <matti.vaittinen@fi.rohmeurope.com>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <cover.1796049052.git.mazziesaccount@gmail.com>
 <dad8730304665b9a8bed56c3b7b5eaf3d58c78fb.1796049052.git.mazziesaccount@gmail.com>
 <20261206002108.2caa9e4f@jic23-hlaptop>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <matti.vaittinen@linux.dev>
In-Reply-To: <20261206002108.2caa9e4f@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 06/12/2026 02:21, Jonathan Cameron wrote:
> On Wed, 2 Dec 2026 15:39:21 +0200
> Matti Vaittinen <matti.vaittinen@linux.dev> wrote:
> 
>> From: Matti Vaittinen <mazziesaccount@gmail.com>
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
>>
>> Signed-off-by: Matti Vaittinen <mazziesaccount@gmail.com>
> Trivial stuff only inline.
> 

Thanks! Fixed in v2.


-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
