Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042885;
	b=uLKqyVrinRpK9NeixSe4Q4DXiDXoXZ+UNtxHm7uIbI0kj9xSynNDE3EVQDNVFjx3FIZC
	 eoOh6ZmoviS16c4jSO+koAtWD6IGyQb8an0IYjpRAxKpKOqTgyR+h8d11+tAErdIeBUHa
	 L9tVJZeKp1gybg0za6cqjAA7vqzl41Ah4xgB9fNjavVpte16DSuexe5YiIIkgLmSAjYSU
	 eFwyHHQqIGkeTONSnNQZCk4MQgHlHRYdJ3xr4WMhwEkYBeoScV3ZuJXc893563bYLn7e1
	 2rFlDVb4Sixr/MwFrT4DwoQLsh8qFKVlgsxLErT+4h3r8y3YVXp/8kEWGmuHOrRkHew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042885;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ibKoacmzGSb6yFDvBNTUqP87lpPuRi6x/lq4B8tRvnA=;
	b=4FQQ1+ZwQTv7TizCZrSlWpTJh8iKTXfsmSxV0jK58OKMsOLngtIhtKANvuzqfBfD8MI4
	 g7VeVT+fAjZ3AbLBQIY9wQpfWuSIf9O+Q2YfTSaIJUToUgx96/mDKcDfwom7Husf2pKvK
	 Saozkame1sEZCYcsDf2dQh80LXZYTR7fGCGnwh9xiLQhhMrF7MnqRHNNt1rVyOolrgZuq
	 3nUgJQQ5VefpnSKRCtpk61MpLcNJhjHjJyy985826GInx2+KiZTE0jUmvrwAHbXhXmGAy
	 XpXaFbm4ExV2SfQaMeNfOx95i+74DREGb2GyiRURwqJ04U46VT478pxG8RuElfefA/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HYeAKcyA;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE2A6606A31A;
	Wed, 23 Dec 2026 16:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE2A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HYeAKcyA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=ibKoacmzGSb6yFDvBNTUqP87lpPuRi6x/lq4B8tRvnA=; b=HYeAKcyATPqSpdQd8XYmj/VKR7
	QCPykzcRKKHagUVLdRAq0PtcM4sxH5iSkwhCTT+CEteIVP1yEhr0KJNeUMxgfjJq4zwPlsj8bE7/d
	3Rg7d2G9NK+CwaizaqOb5Mkv1PKQVXt1AxV05eEyOgcu6Vx4hJ8PqfvuwEXOQ2BgZjQnHuXDzMWMC
	ntFUCxvXn+pqqRgi5fJ3JFvx2UN8q7Oueh2aSSswvSudp4x077IeNYdRaM4qYD5Y6rQnp9ruKToEw
	N0OXQ+R9pJZ3VsuloVVvhA/UCLibu23kB+X3kbvoCooVZIQFOtMYElCR1BTY6NydOuCRV1nmirOI8
	mVBt3Z0Q==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgP5Z-0000000DnTY-2Xl7;
	Wed, 23 Dec 2026 16:21:17 +0000
Message-ID: <454cbbdb-b198-4617-b1bf-bb073d47dc05@infradead.org>
Date: Wed, 23 Dec 2026 08:21:16 -0800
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
Subject: Re: [PATCH] docs: iio: Link to the hwmon documentation
To: Andy Shevchenko <andriy.shevchenko@intel.com>,
 Jared Frazier <cscidev001@gmail.com>
Cc: jic23@kernel.org, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, linux-iio@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261223112013.46640-1-cscidev001@gmail.com>
 <ayvvhHYsyznUUvFB@ashevche-desk.local>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <ayvvhHYsyznUUvFB@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/23/26 7:57 AM, Andy Shevchenko wrote:
> On Wed, Dec 23, 2026 at 12:20:12PM +0100, Jared Frazier wrote:
>> Link both mentions of hwmon in the IIO introduction to the hardware
>> monitoring documentation. Rewrap the paragraph to keep the source lines
>> within 80 columns.
>>
>> I proposed the links and chose the final line breaks. I used an LLM to
>> interpret the kernel's submission guidelines, suggest the Sphinx link
>> syntax, and draft the commit message.
> 
> Move this paragraph to the comment block after '---' line below.
> 
>> Assisted-by: LLM
> 
> No tag is required.
> 
>> Signed-off-by: Jared Frazier <cscidev001@gmail.com>
> 
> ...
> 
>> +:doc:`hwmon <../../hwmon/index>` and :doc:`input <../input>` subsystems.
>> +:doc:`Hwmon <../../hwmon/index>` is directed at low sample rate sensors used to
>> +monitor and control the system itself, like fan speed control or temperature
>> +measurement. :doc:`Input <../input>` is, as its name suggests,
> 
> Wouldn't be better to use full pathnames as other documentation files do, like
> Documentation/hwmon/index.rst?

Yes, please. automarkup will pull the titles into the generated output.

-- 
~Randy

