Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796471585;
	b=XIE31G97eutjcZd61U3x2YesiebNI+OgLgqEd4RcKyQhCW9rwbs/4ofaee4ydjZbgJz2
	 R6qM6x29vvetjqPuTI5MKrkc7abbv3sdxf5K2uZMcCky1vminbGcLq7pEEX1Jfb3EsDaE
	 BExWTGSThYudgy6KaP672MaEr1ZRqnXQ+N8eina08dzaoGik4iyM6sRNnwutQBmVH2C64
	 DsYNgZnwqENWVy53A9mqj1GsTEsqcy4kzwbTPTf6iBonaxJ+u1IJ5DhrX/DAstTo0tBp8
	 AARLaSdxfR33+MVqFcSRfZAOFmoEhGN/0ubEys6072K60XTFI3M2L63tcVH//+cvWeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796471585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Z10iLhMdOiNnR4C5ARy3tEjNAAaQWCxQu9UkRBzYL5A=;
	b=BYqU5pHk4XnSiVQBn8e6TeR97oPovY76V6nbPURDJ7VLk/QQlunL6j4342zUp9SqGMvD
	 EMsicGll6Lv0RfuIaCur8ZGTOln2i/pd61a+2dclmGoy3lxBcxNEi5D8+pBiJx+4Cax85
	 s4s9x96z4Q/r4BNjd2QQZ9bHgwan2uUw/iKVJL6jGlXemDahhVOsnxQzEkP+D7XRoV6W7
	 +tPpV2aWnMiZrbziOUjgZuZnuwoYnJZ8bhsWWR3Jje2M6ovf0uJfXHN33y+MPvZA3axnd
	 pRPnc3PTdr16aAXLvHcrGksga8GDk2oCJQ5gR+TMHHnsoDVrXrM33SmMSYFfH/HV9mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6mCwdwG;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C50E7606A333
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 11:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C50E7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6mCwdwG
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so1514886f8f.3
        for <linux-iio@vger.kernel.org>; Sat, 05 Dec 2026 03:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796471583; x=1797076383; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z10iLhMdOiNnR4C5ARy3tEjNAAaQWCxQu9UkRBzYL5A=;
        b=c6mCwdwGfGjF6rRErtX+ha65a5r47+N6xbK4y2bFZ3g3REjbvReIv6gOREMSSGGL3M
         mfBq3z7c+XKXKCmbSG5ycY5pGsh30yWEBUFEbe2Z3Pj5fK308qQWLRsMMvXwvjZAf8Gm
         iDTzhNzoQnSRZ7y1uR4ebTg4V/mMXDvhRpS5xg8ra/zSHeM8VP/KJX4V4aqiJeYw5r3M
         /NOHOnXDWuplDSdShswx/nHLQJVo0N65nDu5cZG4zNfpIKeibSQqHXS0IKPOK5BQWCCX
         ApneKfFZHZeDm2jPMBXx4GzNhI5fhOy6iYxYWRaH5i+n2eTUBzGsqDzOhNEWoL4L/8LD
         wESQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796471583; x=1797076383;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z10iLhMdOiNnR4C5ARy3tEjNAAaQWCxQu9UkRBzYL5A=;
        b=kiSn4EzFhr3BuphBf1nVeKAk8gf4uPqV/9P2QgdjeByouZkmgM67tEUXJcKpwBHHyW
         q8kSPuPV1W5A+WNNjfvK8mLQnEvV44b+yyuzaEp2vWrsJUUs0jd3EjRMnDnI57vvumoo
         Ul0mjsN/4kiDHbFb3oCDbTQL0a+D8iSOMYqa/fRlk+oH7WqsY/8XSK1LBN0cloNojtdC
         3O5BCNWi6/HMJR1VcE58LJxC0jCnbOfzfCjgqR6v5sbz6oBTDo2saZNheoVy5RJ/2SaF
         AGvoq9rv4k0AvH0gvQ4BqR7iWP4hBRunTMWLMtl1/U4Zq9nIquvxU/fRX6wj111jt/BT
         cz8g==
X-Forwarded-Encrypted: i=1; AL+hErHya+O4N1uI8S29wt6++08PNZAWQclGF8VHrpLIvfYYsTF2T4Vehh+r4qUb1pfGUZwFUaqBzY10BoU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrMKzwfAo5e/tzChIi0QWx98eAqS6rLwbstugT1VZ/rSe/90Du
	PwhU0PY/gyddc84Sd62X/2G8CypIVZk3GqPtguR1iBfhTM+7qKFMNa7g
X-Gm-Gg: AZFdTZe+p7xp2K8ODOPTIu2CjQNmspq5VXoKUoZhILHvFb5CV0+sy8OT8h2ER3ktHCw
	bRN8a/s/jvc1y9twrh4xJrMcL4+bpd4UAWuIC5DjwpVnz3dYBBKFM6Tl12eMJRt9/8nbDAKn6r+
	KnHMeAtlRahOf1cZCESSVi9n7roZBNxkcxI7Uplhd2lI27Zsn1eXw6odbR6xTqUSIP6iNWS+/vy
	YIfqtPpAg+N5Brt2Db2IWLXWDUGwA0OZEiCotJ3jRTSDhFp71/uWabKo0R6fQl7ohXK76tZzdAL
	cyPHjvsJqnay0xB2cXkWCM+MWAevXDNnBGqgLPE3gGuchArJatN5fe+cD9FNpo0UWplweSeJ4ea
	duGuY2nZYxl9CqpB8DbicxO34OLuXKLCfkuifVUHzMU3e6ZgsL+CH2fTW/04RTxH81Q5GWbhgJ7
	sBfRtEXJ+SRodoyFs+0FgqMAMdV/kwR6kNxzW8xUxbSDqwcbmOrMQdssV4eWpOyNwkd6PUWh2MJ
	fQt37FSewbtguEJiy7zlLNGLFSl/R4Sl3CrUeQ7/k2eHlb0gJKgEvnoA6mhpomVa8EM/EOhvE6g
	XKYaVATT4YzybXDxmAuUX1rlb4GHFBRwtMAj8CR01dOsuXoLvLBrFPNPhmX6qkxz
X-Received: by 2002:a05:6000:25c3:b0:48e:7508:bc20 with SMTP id ffacd0b85a97d-4d1e291c3b1mr10926262f8f.2.1796471583113;
        Sat, 05 Dec 2026 03:53:03 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm10496566f8f.28.2026.12.05.03.53.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 03:53:02 -0800 (PST)
Date: Sat, 5 Dec 2026 11:53:01 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>, Jonathan Cameron
 <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Nicolas Ferre <nicolas.ferre@microchip.com>, Alexandre Belloni
 <alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>,
 Maxime Ripard <mripard@kernel.org>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, u.kleine-koenig@baylibre.com,
 linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, Joshua Crofts <crofts@kernel.org>
Subject: Re: [PATCH v6 7/8] iio: adc: at91_adc: use HZ_PER_KHZ instead of
 raw 1000
Message-ID: <20261205115301.02c2a170@pumpkin>
In-Reply-To: <axLTiX7d6VUKpopD@ashevche-desk.local>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
	<20261203-at91-adc-v6-v6-7-bfa754299f54@gmail.com>
	<20261204143302.3aa7b7ed@pumpkin>
	<axLTiX7d6VUKpopD@ashevche-desk.local>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 4 Dec 2026 16:51:53 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Fri, Dec 04, 2026 at 02:33:02PM +0000, David Laight wrote:
> > On Thu, 03 Dec 2026 19:30:11 +0200
> > Abdelnasser Hussein <abdelnasserhussein11@gmail.com> wrote:  
> 
> ...
> 
> > >	adc_clk = clk_get_rate(st->adc_clk);
> > > -	adc_clk_khz = adc_clk / 1000;
> > > +	adc_clk_khz = adc_clk / HZ_PER_KHZ;  
> > 
> > That doesn't seem to be the correct name for the division.
> > HZ_PER_KHZ is (named) for converting between Hz and kHz,
> > but you are converting between MHz and kHz so it is worse than
> > the literal 1000.  
> 
> Can you elaborate? adc_clk is in Hz, and dividing by 1000 (HZ_PER_KHZ)
> we convert the Hz to kHz.
> 

My brain hurts :-(
I do just prefer the constants...

David

