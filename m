Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249076;
	b=JuXXjShFMB4k9jvQ6RlE6tUNnj5/9Ih9bPGskk8zlUFihN6Jp2tTDqa9V4iaZ6+4yCPN
	 LqvbpFfkJzVcrcKhib3nY7Zpwfuv3KYyHS/0GigHv57o9FvGLMN2BZ0bmQC6vH+rXJySV
	 zXfmhozU9IsArlU4Bw2ZWcrfAYPgWdWQAVih573a920Bi3E6A23fxT+BdTyWYVNDFIbaN
	 K3BLgaFOMBHttdM34mu0pJIgdAKcd27jNOoeDKnNTMK0wW4KbVKEIx5C4Vf2Hh9eSWnis
	 y0hRUw8iEnw85T/kGmfbGboCxSK64W1MVKVQdD1tUyNyheZ07T61SgCQthfUWfWLkJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tLysUPoAETtycdbMDCntvMiKO74cmyEHnC5rBG+VhQw=;
	b=U4uYvbIQQQLvFnwZLUjvZZe1X8AI+rT77mr07BEZdFyxFqVU84bRtXfrfy8UnQqsvKGd
	 qXiX5E82DekYurvihgr1Ikd1LRaxhFTNYkFPlpFlzfYQpPnWMzeJcnFacucLOlylBPOx5
	 SsnsYvyiRf2SoPndhahF7/goq7HylUYFbILYzohCaMm8pWJtpbDqaD7XcsmZhZGxwWhXc
	 zd2mwNBjsmBSjNFjNtqIfWJ/3QDViyPaVJ48BU7RPeVfAoT4UY0CuZAwLFbZcP989/Qu9
	 DFJ44cze0huvNhGiuPBQDnrfSOUX38RPZbolx79viNrR6FxuxH6u925gMXT/cv4xcXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMtQigPe;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB2F8606A31D
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 11:51:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB2F8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMtQigPe
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so23012335e9.3
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 03:51:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797249074; x=1797853874; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tLysUPoAETtycdbMDCntvMiKO74cmyEHnC5rBG+VhQw=;
        b=iMtQigPe9Ox1Mj3ts6ppFbjssYfnhth8AgyoG8X8cl9sxp7OCXKkfKMiEetFTSdgrJ
         NSq+yQw6kR8MbvhIcpo7i8kLrWiPjo6RRHH+WAQyoI7OUGyF1RtFl2jXPZnQMzF4GGSG
         9SkKqCN4Rb/8dS1Wy68pqtqXE5sYZTvTOnA75bVrYkmlNcaDkDkhc7EvPlShsTUhTBS3
         ad9fcCeuojy9OoTUPnbwJnEJi53LYiXMeWqYx1Kcbzib089E8Diu6QGlkBbiZ/OAgzBa
         LTjWdfOixzUoN9eqHkXjosIOM6L9Ht+mNP573cf7CoM927E/Gs2jKA/PhniJ9Udb8bsG
         Miuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797249074; x=1797853874;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tLysUPoAETtycdbMDCntvMiKO74cmyEHnC5rBG+VhQw=;
        b=fRR5okdUB1fBRYH6Ka+qz1/k+VvkS1JKO7gWBBPB59c0/tzbC+fyoGV8tWtuLCVt0q
         +C74m+Fs+MwlfFDJeXokC9mqis4RdderMwM2wkNLF8gxxksqk27ojc2a65MONBINFT0H
         HjXJJduElYvFIDfEJ6Fi6VlSOcExzZ0JlzvBEpY89fyMN9UzVqI8iq1UCIYujjtgoeg+
         TApT7v17KtK/RXCctqSuw4qOhkKo3vEvv6tOle4jGE9QRzQR9w9/AYVQ1vwoa3E4YesN
         tspzAG0rIJy58hH9Ds592RkcVKRX/xoJQVeNYOfAXw9FkPhmLXXInQr3GxibOXZ9wN58
         ClQA==
X-Forwarded-Encrypted: i=1; AL+hErFsn1zpVaxapiMzV0kXBgxRHXsTyYA+4CNCA4/XSoI9FQ3ZIvjo3JyKPHJdkVPJYYSQxd7ruFe7zwU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tZcDy7Y8Y5+BT9HmxwSmeA5zmG46wJX5HJvR+pKQDNaNhR+D2
	CotKJYL078Ov1GsGQpX8iPzZX5OT7kufW5FxDApCuL4FGSZbBGpAEDHx
X-Gm-Gg: AZFdTZcuSUMfwmU9U4gpjuzmuLR7uMq4R8CEw996Ocd7IoSD4jlPxIAZZoSqEOF6gqh
	5H/UszQTIOi7V7JRVy63odRCAWFdMSq3B6Q9c5JjpEWvHNuqEvzvmbwC1n4A7m9mzjJdNIcjCC0
	funnS26xUu1I6LW5nXRyZGR8jPGDxBFrFh6eJZGkP++cw+ebIXDNxuTvoo/rFoID/IiidmIpuQD
	XN4zrWGOyW7SUOBc935VyWV6iQJY+z7wbSZtD42yBvcgSexEcYh34WioBgkVwtcIUKwSlFSs+n5
	zdaRtI1sEjXU4GzrjSebShJq++4B64LYaMtb6GGMxVSLea59WE13ixXGuAErex9TmswDhGlx/wI
	Czf01x22V+FOAOUGWJlhAo/ZY1i1eWHmiHBC8TnKZ3e0HUTy9ioDhEb/KiMFNqzkRBc4KuAWp0Z
	40OzKYf+jmjyGGdBVHW0y4SXJiZZx80BSw0dvT1j+9x820cxJfvfPKZeZW7tzcBjD5wAi1SghPi
	r4R2dMdRGsTd8x0uKweLO74Z1kKonpLR/m2Rw9M5jEw7bzQvf09o6F8LFeY2SUsGKFUSALRBJvb
	osnVUstBpYnfPhBR5p9qspkkqHR8lIPO6bNhndxUedA37B9laT9RGKk6mFSXIQ==
X-Received: by 2002:a05:600c:8a18:b0:4bd:848b:553c with SMTP id 5b1f17b1804b1-4bd848b56ddmr27713595e9.8.1797249074194;
        Mon, 14 Dec 2026 03:51:14 -0800 (PST)
Received: from [172.24.138.145] ([137.71.226.102])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd815efcf1sm89018135e9.4.2026.12.14.03.51.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:51:13 -0800 (PST)
Message-ID: <159be00e-828e-4b61-a199-cb5d680aa7b7@gmail.com>
Date: Mon, 14 Dec 2026 12:51:11 +0100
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
Subject: Re: [PATCH v2 07/18] iio: adc: ad4170-4: Fix output data rate on
 AD4190-4 and AD4195-4
To: Janani Sunil <janani.sunil@analog.com>,
 Marcelo Schmitt <marcelo.schmitt@analog.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Ana-Maria Cusco <ana-maria.cusco@analog.com>
Cc: Conor Dooley <conor.dooley@microchip.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux@analog.com, devicetree@vger.kernel.org
References: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
 <20261210-ad419x-release-v2-7-f51041539ebe@analog.com>
Content-Language: en-US
From: Janani Sunil <jananisunil.dev@gmail.com>
In-Reply-To: <20261210-ad419x-release-v2-7-f51041539ebe@analog.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


>
> @@ -2471,7 +2476,7 @@ static int ad4170_clock_select(struct iio_dev *indio_dev)
>   
>   	if (!ext_clk) {
>   		/* Use internal clock reference */
> -		st->mclk_hz = AD4170_INT_CLOCK_16MHZ;
> +		st->mclk_hz = AD4170_INT_CLOCK_16MHZ / st->chip->clock_div;
>   		st->clock_ctrl |= FIELD_PREP(AD4170_CLOCK_CTRL_CLOCKSEL_MSK,
>   					     AD4170_CLOCK_CTRL_CLOCKSEL_INT_OUT);
>   
> @@ -2498,6 +2503,8 @@ static int ad4170_clock_select(struct iio_dev *indio_dev)
>   				     st->mclk_hz);
>   	}
>   
> +	st->mclk_hz /= st->chip->clock_div;
> +
>   	return 0;
>   }
>   

[Severity: Medium]

Does writing st->clock_ctrl to AD4170_CLOCK_CTRL_REG clear the hardware

CLOCKDIV reset default on AD4190-4 and AD4195-4?

ad4170_clock_select() divides st->mclk_hz assuming CLOCKDIV keeps its

divide-by-2 reset default, but st->clock_ctrl is zero-initialized and only

gets the 2-bit CLOCKSEL field set.

Right after ad4170_clock_select() returns, ad4170_parse_firmware() calls

regmap_write(st->regmap, AD4170_CLOCK_CTRL_REG, st->clock_ctrl), zeroing

bits 15..2 (including CLOCKDIV).  ad4170_sel_clk() performs the same

16-bit write in the clock provider callbacks.

Clobbering CLOCKDIV leaves st->mclk_hz mismatched with the hardware ADC

clock, halving reported output data rates and doubling settling timeouts

(or programming a reserved divider encoding).

Using regmap_update_bits() with AD4170_CLOCK_CTRL_CLOCKSEL_MSK in both

places, or explicitly programming CLOCKDIV in st->clock_ctrl, would keep

the hardware divider and st->mclk_hz in sync.

-- 

Sashiko AI review · https://sashiko.dev/#/patchset/20261210-ad419x-release-v2-0-f51041539ebe@analog.com?part=7



CLOCKDIV[5:4] resets to 0b00, which translates to divide by 2 on the device. The full CLOCK_CTRL writes in the ad4170_parse_firmware() and the ad4170_sel_clk() writes 0b00 to that field. The hardware therefore uses the divide by 2 configuration to determine the sampling rate and for the settling time calculations.


Best Regards,
Janani Sunil

