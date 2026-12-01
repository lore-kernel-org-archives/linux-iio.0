Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123928;
	b=HZSo8jcA3KON5pSBeKQh01354/un2LLFTAjEut2wIf8hlHBxV6mpvQt9ac/qeBsIT5gC
	 Z6JJdi+EOYHKLAavs1b532EZ/Wyd4TwlR/NcTwpY4T5ixp6WTodJkJk/CPcy5Uy0uqFuK
	 15zOdWH4XTaaRdKCwEp4gjndx1996z01WDrPWoKmO9RMjxF/3B/+QUCGVBfBE/2p3G9gu
	 IuXuGJda224Z8WHtbpzC1wkW7DVHD3R8bCgeEoVSo6yiFAvv8hBPwvQs/KAzzwcA5Sjye
	 2luLhVgUS3Yppo0plSEGSx6lMJN+d6NrfO74quVYWr1QynW4363Wmxgv6getuhztvFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123928;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gmail-Original-Message-ID:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=NJ58oZKxsA4yrYFvlYVVxKMkntm5mU7iRYAH6TPwUKA=;
	b=AUc1Re/PxCBjwJ/c/clSjlCR0/MH5gmjz0U2ZMIiYe/tHvNZ7hrX6j9B6t+SSWDQw/s1
	 xhD9X23ReNdHU6JaFaMzj0fTz7ad9mljK8UCeBX4VRifcJ1wb6qn/zKuoa0fwob4w+P0e
	 DZXZ/Ljs6p0wCBLviyRBxrITkh8y5jmDhYr1f54scPAqdSnG64c4BPdN78VKeg6+y/BRp
	 AfrIWJxHkVjo++78Y8SIA61bxXbMs4U82muNzeZHfO2Z8ENJG+A8+0wUR1sfWIJbfhaqE
	 TIWtHKWlAzcIieixLCHkkk4KTT0tPRL9FO+i9sdqQMG++aA2h1sgpXp9ARUMY44aBTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.217.53
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com [209.85.217.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10F60606A32A
	for <linux-iio@vger.kernel.org>; Tue,  1 Dec 2026 11:18:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10F60606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-7d2da166818so6955778137.0
        for <linux-iio@vger.kernel.org>; Tue, 01 Dec 2026 03:18:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123926; x=1796728726;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NJ58oZKxsA4yrYFvlYVVxKMkntm5mU7iRYAH6TPwUKA=;
        b=hqDRpF8QdggUuNAMxLPxFrGq/K87W5Q/HytJeQEvIErBdaWeLf3aYilOjzdIh3EiME
         ph1wla+ucH61GUyqkvccOLQ0saODKQxcOu+U8642e/ZJdGVu/t2iBFeRISQDyfk9j1Ei
         xF4qptrHQfqGtdlrIEJs8eQptyKTwBD2Ak29ZdVuzET5G8alPsQD9QpTYkWHYZIclubP
         1GguPAImpy+fjyIrk81OfTWMx+yaSZOuFzoqTbR/hP6B0j1WqNF4SSLigp0JphJua6C8
         j0vjFS5+HX3hBWYkvO2/atdtMXANoXTbAmmPx7DP36mvJIAPNXyNQhXFavgDkkfK/3Tu
         ISxg==
X-Gm-Message-State: APuU4Z/TNaBlmp+tJUaBcgbvQoaKuAH6BLlXge1+kHgqf6+un6pIX5LL
	IEHBfqSbDsvEVmpsZX519oSLjQmskvwhihaIaklXCfkc9Aal6/YscCCFBsF9WKIt
X-Gm-Gg: AZFdTZed+d8e+ICI0Tt3WET4IFNY+QfJ5lYXothTF17mSNZ2pgh2Mixj5kATibzGdBL
	LAs8w032E7sXi3IazyxWzG43MqMhUI+dpdKHv36KZP9TyOioHYlqVwXMaSgaZqV1OFGg6ek5sT/
	6jjywS5ZbK+TyuQKZ08gnYfiNZ1s+/ClYYVLxXp3qNQTszOaGsZfu5exTZb35NdpmsDfDf9iKkT
	+pDy07r0JZcViL26FAwnh7VtlexZPvqm4Ue5TgnxL1O6LDL4ktgj7AcGAal7ft+uuSlfMnL5d1i
	FxIyZMIwSBs4c0UsYlY0aSswRgTLancxhhtJAT4V/2tQBqaFC52bprBaIM0cw7SKwQ2hjy2t226
	BgU8CcsKHiHmgjVvPZbpyWbqu6SMhJH+7dOnEDGlaw7qV+VDcfua7ThfleSWgk0SHGuKgAqbJkk
	PWe+P9AyaJWsn5+Ono5mc1m6TMHS9xPuNT/ol5TxQHcphtMQW3vaW3Jq3hHJCW49MxxoY0oikJu
	YUr5pK98xfM235weV99Ov5yKJDJW9ZoZSk3SvVYV+dG8WKw2PJUFyXR8/LqEuZJkzHJ3YLGJztd
	R6DEko/EGdNsAgtm2h4Oe2xjmElUk4bao6e7JRCWpKMRyF3c4IttaMX6/t+BDhbq9g==
X-Received: by 2002:a05:6102:26d3:b0:7cc:26a8:e716 with SMTP id ada2fe7eead31-7d739460f96mr22321250137.18.1796123925949;
        Tue, 01 Dec 2026 03:18:45 -0800 (PST)
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com. [209.85.217.54])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d6e7d76b74sm37710124137.1.2026.12.01.03.18.44
        for <linux-iio@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 03:18:45 -0800 (PST)
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-7d2e14babc8so6778740137.2
        for <linux-iio@vger.kernel.org>; Tue, 01 Dec 2026 03:18:44 -0800 (PST)
X-Received: by 2002:a05:6102:290b:b0:7cc:828b:421b with SMTP id
 ada2fe7eead31-7d7393aff24mr24595410137.6.1796123924681; Tue, 01 Dec 2026
 03:18:44 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1792792325.git.marcelo.schmitt@analog.com> <129d38f50d44c804d657d067a9c77691ec4b9d74.1792792325.git.marcelo.schmitt@analog.com>
In-Reply-To: <129d38f50d44c804d657d067a9c77691ec4b9d74.1792792325.git.marcelo.schmitt@analog.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Tue, 1 Dec 2026 12:18:33 +0100
X-Gmail-Original-Message-ID: <CAMuHMdWhgcYhcjyqWDnFE8a-uFpLcoV+4_pNsWuBDyQWB0UXNQ@mail.gmail.com>
X-Gm-Features: Aa3M54pJvAiG1HGIP34evPZCz96s3fgZlxfnDI3rdxmPPrJ8pgjTQmAnrPSDvFc
Message-ID: <CAMuHMdWhgcYhcjyqWDnFE8a-uFpLcoV+4_pNsWuBDyQWB0UXNQ@mail.gmail.com>
Subject: Re: [PATCH v6 15/16] iio: adc: ad4134: Support high-speed data capture
To: Marcelo Schmitt <marcelo.schmitt@analog.com>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux@analog.com, jic23@kernel.org, 
	nuno.sa@analog.com, dlechner@baylibre.com, andy@kernel.org, 
	Michael.Hennerich@analog.com, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org, 
	marcelo.schmitt1@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Marcelo,

On Sat, 24 Oct 2026 at 00:38, Marcelo Schmitt
<marcelo.schmitt@analog.com> wrote:
> Make use of SPI transfer offloading to speed up data capture, enabling data
> acquisition at faster sample rates (up to 1.496 MSPS). In this operation
> mode, a PWM connected to ADC ODR pin and single-shot reads can't be
> supported due to that.
>
> Signed-off-by: Marcelo Schmitt <marcelo.schmitt@analog.com>

Thanks for your patch, which is now commit 12c531a201c92635 ("iio:
adc: ad4134: Support high-speed data capture") in iio/togreg.

> --- a/drivers/iio/adc/Kconfig
> +++ b/drivers/iio/adc/Kconfig
> @@ -123,9 +123,14 @@ config AD4130
>  config AD4134
>         tristate "Analog Devices AD4134 ADC Driver"
>         depends on SPI
> +       depends on PWM

Just wondering: as the PWM input is optional, would it make sense to
not let the driver itself depend on PWM, but only the code implementing
this feature?  That way users don't have to enable CONFIG_PWM to use
this driver without PWM input.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
