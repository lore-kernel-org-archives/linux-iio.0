Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938183;
	b=ECix98z9gsTVRVXjZxg5OOQynLd38qXqqN/cjH1yVDYuPY21OtSuo/lqjs0B5ZeCwZd1
	 ymea06melpglJv53HtqPJAKCLWarLcMB4fN+SDBvQqNUEYAVFcWxJx9iAl1xq5f879Msb
	 4Whr1gsaVWGbCq0MWigfQ20LpJJKck8UQPyc5/LH1YuflP/LO6IK/kMd7lJmU4Kx6aZRI
	 qyc0jgAy3mZz33Sdt++T4bMaBofEwFn4UgY77I0m9fGTKXS3iuVx7mdM1Rf5lm/y2Nzp7
	 Ok1QG94gdENf06vDFBh90BuvU8GZCbJ8KjyFYmpSUngcDxuQJWzrHzuxlM399gEWY2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=cOOwxA5sqIG4nKtYMEh6JL+YYi9Kl8yfUyowgUlDjGA=;
	b=DPrF52eVSwCR7Hu6Y9EQZzmjeher9cGIfbI9mUBjY8VrGAdB1sx+jCdp8upTrLQgO3Ln
	 Yq/Xi9a3xjSgXj/k6FtgEMEZyBR/LL9qqyDIDwO5z6YJnCbbbzaxUih/u2objI/9sD1Fb
	 zAdH7swUxbUBoE5v+Hchdq9bS2jpDHZkDPWkzglcmUUewJDRd5h5ByZtmZDOWVIIAPplb
	 W964lX98bzyyz+V+fOladlhQWYDyVB3hiYxcqKyKtmQyyDKCjJx/5wiNJWlLEZ00kZgzt
	 mXWzdPSeVyK6kc9PRudhPd0fdT+W3dpEpC1NLjGpZeZwe1ex2mCpXqIb7+sWDKcsy9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QJDTSixI;
	arc=none smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE69606A31A
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 21:29:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBE69606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QJDTSixI
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-57728d859e9so179394b6e.1
        for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 13:29:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796938182; x=1797542982; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cOOwxA5sqIG4nKtYMEh6JL+YYi9Kl8yfUyowgUlDjGA=;
        b=QJDTSixI3VzI6GhovclvUCBk3nrbdMkSrZJ4e9eNmybesJ2Z1wv/HYnQiptjBjmNWE
         Odh/elUaG7AL6yzjIFKkPV0Krfof0Ho6B+nzvt+yBpp9+ULS5yxzdY8bt81n8pssReJX
         lmklkD6rTLoBTTNHfhs1Lyf0og8wxp26TEl6/sCiqJsSBHfB59/edj2T39B6CgtGuBDZ
         ixn9iqHiKtyISMZIabJpPEfIHnxt4xFSHuL9XMlep2KZdZyKzxyeAdwuKrjoQw+YrIS4
         cmLeOTdSAQn0QL+7ZjVCY0z2ACA1QuUgkgj43N4CGX17tNG8Y4lkiI2cfkSaaZ9e52E4
         ++mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938182; x=1797542982;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cOOwxA5sqIG4nKtYMEh6JL+YYi9Kl8yfUyowgUlDjGA=;
        b=yy/Sh5zlfbaiPFkBQAOEz419A05eWMBNPA8UBR55I3hdpUA9bHbzsI5W/NNziOx3qu
         es4emqUyzQNaI6xTcaXUxPGiWJl4c+w4TNH0MB8WO6MyogFj79/Q1Gup63jqohuG4V7o
         haQsPQYGndJ8tWqw8+OM80UhquWrqF+8y841mxwHufy1Xh11j3Q1Pdr3Hetb/iZFICfS
         6KTP0X3gXONf/25d+nIpDWub/Zkj6hWNf3SHqnRzDCx+9YDp5fK0ifvDysfs8TBHX96C
         hEh+QLFByme9W6N3/7NWfYsG5ZvRWC7WolhQO/UIdzx6I2KlNKvmDk4p42UPlHFLNTJs
         sa4Q==
X-Forwarded-Encrypted: i=1; AL+hErFlzDAtI18l1dZv3tEEaCiGOr99s209DVNayd4+nGFD9veIv/2RJZ4LhePdRp9MlzScmynAaU0syVc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OGOaaN2XMyFhq0Dn3905CTu2ewFVAvCDWK3EP8hHshDWh+Q7D
	6jRbNEpupfP5ixJzDIeHwav/OlBR4Y3Hwu14ecKTQi1Y2ysjLfrPu+nqlKslNWPm7fE=
X-Gm-Gg: AZFdTZecYXnt8XT8G6rZSBh8kswHhtCK1RYtA0vVLtvweWRF+n1pc4/WxthXUcxjVfA
	OSSOQeh0+6MVAlp5iJCZfE4wqOP8mlgWFGzQRKJWz5F9eBNGmp69y19OsxoNso33qIKk3AI7H5y
	y2rTnyqm5dsVAWC6BTddPeAD9IU8sSDDzbwT3cUgwIvYMYHS6++Qqc9dBU2qNfLdpPYxS+5ig39
	Zfp0ezcCsyCDvuqQWid62GbadchKdnXlTXqwcusHsIyzDwA1K849yUMIRda76tdhh+sYYm060JH
	+DkImi8qSFtFXiFE8jOWQsjbdSvt/pMqmXFza7eKceJSbtUu9TY0FV9WvQHWH8hHVD7G3K6NSp4
	XnpmKC25J4QhOWph6u9YZs1OBh92tLb1hdC7JQOHszSuEWvlCToF14QcHvguptL+wzMaJntMBsl
	SyiHYQVViUNccewM78DIeSMjqABHJxo7A/eSGS0uJ5ouUoCtayoorvEg+sTb5dWiuhvtKQg31XP
	mBMnnY6ilyXsx1z/eOQOeoHxt/v5Hfde/6u/e2nseg8I+TBQE/Fb+ExuJX51fJqdCfCV9hb55VF
	h8MAvKOCW/jghkGEaiRh48ONbGI2e8kMsLeAMMG1LXZxGiiHQv7gIaQyKXZcNgdA4DFnAd6ehY+
	Pecs=
X-Received: by 2002:a05:6808:23c5:b0:4fb:90ae:2b0c with SMTP id 5614622812f47-57fc63cd806mr697437b6e.68.1796938181693;
        Thu, 10 Dec 2026 13:29:41 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:4094:27eb:fcd5:65b7? ([2600:8803:e7e4:500:4094:27eb:fcd5:65b7])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fc9412191sm103682b6e.5.2026.12.10.13.29.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 13:29:40 -0800 (PST)
Message-ID: <08ed6ce5-073c-4f89-8585-43cda6b27ae7@baylibre.com>
Date: Thu, 10 Dec 2026 15:29:38 -0600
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
Subject: Re: [PATCH] iio: adc: ti-ads1018: use sampling_frequency for direct
 reads
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Kurt Borja <kuurtb@gmail.com>, Jonathan Cameron <jic23@kernel.org>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
References: <20261209-ti-ads1018-single-shot-samp-freq-v1-1-807334b481d8@baylibre.com>
 <axq2iOPjhGTMc17q@ashevche-desk.local>
Content-Language: en-US
From: David Lechner <dlechner@baylibre.com>
In-Reply-To: <axq2iOPjhGTMc17q@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 8:26 AM, Andy Shevchenko wrote:
> On Wed, Dec 09, 2026 at 03:23:55PM -0600, David Lechner (TI) wrote:
>> Use the data rate of the channel for single-shot conversions.
>>
>> Previously, direct reads of in_*_raw always converted at the fastest data
>> rate of the chip and ignored the per-channel sampling_frequency attribute,
>> which only took effect for buffered reads.
>>
>> On these delta-sigma ADCs the data rate sets how much the modulator output
>> is averaged, so ignoring it makes direct reads noisier than requested. On
>> an ADS1118 using the +/-0.256 V range with both inputs tied to GND and
>> sampling_frequency at the default 128 SPS, direct reads had 24.0 uVrms of
>> noise. With this change, they have 3.9 uVrms, the same as a buffered
>> capture at 128 SPS.
>>
>> The conversion delay was the delay of the first SPI transfer, in
>> microseconds. At 8 and 16 SPS the delay is 142858 and 71429 us, which
>> does not fit in the u16 value field of struct spi_delay and would wrap to
>> a much shorter delay. This could be made to work by chaining several
>> delays, but that would make the code more complex. Instead, split the
>> operation into a config write and a data read with fsleep() in between.
>>
>> On ADS1118, direct reads at the default 128 SPS now take about 9 ms
>> instead of about 1.3 ms. Setting sampling_frequency to the maximum
>> restores the old speed.
> 
> Can we use spi_write_then_read()?
> 

No, we need a time delay between the write and the read.

