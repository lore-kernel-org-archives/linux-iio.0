Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798017076;
	b=zEXI7DIFgvaHbbtP6MyjQkTj42aJTRlawbs7kTLKkK3qD+brjlcxoNuyXGsr586bjCnC
	 XlkoyENQpZZXV7uZVwqr2LvUvl/ZBe3roYg6AON1aUj0RG46gSei9XJUihrGmp2Sddhmy
	 MiBnR5usOqdK0Wu02B+4w2FUL1baSZCGIEbmtcuPPeHupqvTvWkesksDTNPUnIiPPx7EJ
	 /qUbYTwmqEgwhizy1NFvN3JyCN/iHR1g1wi6w8elRNNWKXdQ/cGXdEwmnkjQdco5T93pP
	 U3Z0CSWEzMav/HUtRZtq5p6t4aDxIoM1SXD+Zix20107PPSc6zKk5HAgBge+Q6QpMHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=YV1wy0vLBbx+aHkiOb9nkaz3kRRXl/jt1peWTUAK1Os=;
	b=iY9XJXpjFWkR/+4HuImyaH46cr8vVGDmsQ0I3rn3amkWDz9d7dSrlxLqUQ9MFwpibiK0
	 LJccT4I05/aU8f38AkqEj5gxzcfdceJvY5RDbXAnlxExwoirX03s2pOwMedaVySVl2/sc
	 1MeVtiIoyu1s6XYVnGoiENgbeYOsbW1W+HMxH6MTuE/hpWe1NnvH+iud9kYhS4ZrqxJ05
	 8Qe6muKsP7hGpag2neUkzJvHL5mLr0oaJvVnkuHuEIPJWnwvm/9jCu5eqVzkywEreSGg1
	 Fu3ugec9jFzC6PnBPd6Gbidv778qrJ75FYGX6rTBtFyUSqVv89LQBNQ32pX6CcrTGAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="Ywopja/4";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A891A606A336
	for <linux-iio@vger.kernel.org>; Wed, 23 Dec 2026 09:11:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A891A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ywopja/4
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-49d05d51553so11845585e9.2
        for <linux-iio@vger.kernel.org>; Wed, 23 Dec 2026 01:11:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798017074; x=1798621874; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YV1wy0vLBbx+aHkiOb9nkaz3kRRXl/jt1peWTUAK1Os=;
        b=Ywopja/4DNnEpEu7OjPeHKk7A3/H//Nr+Ws3Sx+3doq40cP+sfa5HznxmMLwMr6+Ia
         GbwZHWYhIVdOzV/NVANmp3Qca1qEX/a8A7q0YxvfI88LeP+mNWTkufcvF/kB2o5MLSG9
         omJnul9r8i9KRiav7ntP0IiC8rYC8RmT66p6aPK6jpA3p95k3n+DaMX9/Jef5K7qarGJ
         pJTrtWrSs/3/znDmaakjWYB9brBmch+NdzMrh0XcWatWJmntJzVfdp3v/Cqyolwj+He0
         v+OvH8zWCodI9C3Mlwyt9Kr8zBR/EpdikBVevTXlTva6hHPW3qYkRuip/duyPIe3Z3A7
         8t1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798017074; x=1798621874;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YV1wy0vLBbx+aHkiOb9nkaz3kRRXl/jt1peWTUAK1Os=;
        b=kvLUZpKLuGzVdAEXOtoXeydu456LVuAk/GUMESbzVfgYddHY8iLlcaWcXeZAqf5hL6
         +d4TjtUXctBKrLKOYt+EBhuTSNtqRDz1up1p2kDVT3KGaZWi+Uk/C0YiwoYFmOQYJAmz
         FG5ViQoW/r/7YJT5pWStG2rz0WQt2Bt9NQQG1Tphp/U9h/ZkV40Fjjp79FYcSrwxhABP
         tN46ZTCShOwksdtRXkZeVCVRaSTTeDW0p5Pc031FLxbFr6kjbywX/ebVe9v4Kq+EtfUv
         M2tsSjUQepM3GqwnMwiPG5VNobF8zXPc9N+GkHaOedlINTvBOa/Az1YL7hkwfKHqJe3u
         v2uQ==
X-Forwarded-Encrypted: i=1; AL+hErEYy9wLalt+wP9i5dNkuJ5hTpnXEDD9jonnFCggFi+xaI66EhHRKmr4KId/JSdN931erCn7fQ3LMgg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHP3FiFANc2wXaytQQtk652UZKnGJ7JqEl+eMSUccpMbuNva5Bw
	tedcWoAktIyOMd2jxwYStyFJvr9FTuwXLrW8xlJt8+EC0WLCa1weTtgL7fQU5gkcF1I=
X-Gm-Gg: AZFdTZdeKmnZWuJc1DwMB99zOfaRkFjJgVGWHZDjTKf6zYsHZ3DN3tY/9jEBnXfAZhk
	Ut08sYBzdM8mOEl0nWlXCSrapIrdTl7a1kcXgqib2nmMAfxGjycAf85WG2QGO/kq2bpxV/utZqD
	lOgUa/eX2dqBS+72Gg00AU1eu+coC7z8TwoUEZp37cKvnCL6TupCKgLJ2ygZSkcQ3DNkGF2A3vc
	EHcHU5PDOUcuW+AwYzgtl7dYvIzLtcI3W/AlDoGU02ah5l3yAjVWbC4Ahyd8HEy7DCLZxfNhI2q
	yiv8wlLm8FJog6+KmZn9huLhuZz73YoACmxBa0/s2GZq9525X7xUEO7OKUL6IZf1ZWVvPF+cBdF
	dECQ2u4SaQIGeJ9ufdaODF1qNw3+2qJ2JerA6Ch7gN2KKWuhk+2Hfw9M5Nn5GSejjGyIGmOG+KM
	rx/lYsunNQcVZpyryjJrFEIr8Q/oS7NTAyN/2X95zp+MOrDRit+jLF1vILlFUT0koIa+Nt0gsVe
	SXAq8NPWTRSP9IkkhEezYW71G3r9ORiv/eHJrfrlcYDkoM127oMhZNA9tyxojfPa7VLsGobyBd8
	dIP8iOF/S940CU4UJV9pWBDqcc9uXSym3+NoHtgKNYsxM08B5gZX8Gs=
X-Received: by 2002:a05:600c:46d0:b0:4bd:ceba:e606 with SMTP id 5b1f17b1804b1-4bdcf8d0975mr93901035e9.23.1798017074041;
        Wed, 23 Dec 2026 01:11:14 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm116187585e9.3.2026.12.23.01.11.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:11:12 -0800 (PST)
Message-ID: <97fdf54576e6a422e89432801766d0d763256fee.camel@linaro.org>
Subject: Re: [PATCH v2 00/18] iio: adc: add Samsung S2MPG10/S2MPG11 power
 meter
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Jonathan Cameron <jic23@kernel.org>, Andy Shevchenko <andy@kernel.org>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com,
 linux-samsung-soc@vger.kernel.org, 	mfd@lists.linux.dev,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Conor
 Dooley	 <conor.dooley@microchip.com>, Lee Jones <lee@kernel.org>, David
 Lechner	 <dlechner@baylibre.com>, Nuno =?ISO-8859-1?Q?S=E1?=
 <nuno.sa@analog.com>,  Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,  Peter Griffin
 <peter.griffin@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, Alim
 Akhtar	 <alim.akhtar@samsung.com>
Date: Wed, 23 Dec 2026 09:11:59 +0000
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-17 at 22:34 +0000, Andr=C3=A9 Draszik wrote:
> The Samsung S2MPG10 and S2MPG11 PMICs, used on Google Pixel 6 (oriole)
> and Pixel 6 Pro (raven), contain an on-chip power meter. Each PMIC
> measures the power or current of up to eight of its buck converter and
> LDO outputs, and of three external rails sensed across shunt resistors,
> using a multiplexed 12-bit ADC, and accumulates the power samples.

Andy, Jonathan, thanks for taking the time to review this series and
valuable feedback.

I plan on going through your comments in the new year.

Thanks,
Andre'
