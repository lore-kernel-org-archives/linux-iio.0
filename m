Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575464;
	b=XBu1BessmV75JLOkJBSJjlmewwWJJw2ZY5fHlEAeukCtvgVXkTd8uJRVr+9sQOYdx0wR
	 Gs1rYxdvGWtLeBYk5FA2nZyphn7B3/9RC5Oq5DRPWWo0DUU/lGDLQm0I0B71+dzFAkc9u
	 Q+3d+1KAn0sylLt7DR08/7ZSWvLPg5/EZtLV4uGdJHea15d0df3+ivR9P0wYq04RCowuX
	 7h/80LJ8RPcVDbZjLqNBDG0tA84pzWmosSUi/xXO1vPn/BTdcTIisCRJsdpe3JWCr5ybr
	 taMKE5Xewc7OMRqKnbqXhgitpmkzJKnzqAcSGGTnMPDsUHxws3OSRVE1gxslt8sS8bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KbOjVPo2ew5vanI35GN3BGVkCjJ5wi9530CcSIdE2B8=;
	b=gltQfrqDVzogV3Qnt/WrHDPYcR2XOnrG4C//eaAl867gAo4VrCQdwmKViw1t1hbT9eKj
	 tm4/r5ekAQHjxJAnd39fHa5GEPRCL2wRt5gBkoew58loq0zdt16z3aXE9Ph0RYRUwW9e/
	 Y4CkZ9ZrhaIdhsV+DSoyk6hjqYXJzEQ0qDdhma4vrM23U1wx4unNXlxxIE6bzXTp4FmCY
	 JY3zjAS7PLLlVar7Uk/PR9HsDSd2WiOmEBqzumIE1YXv1YDK6YCqPDLNAPD2+vkJF3HzA
	 P9fzSpZfTRqXdiyTdGqAUt8BjoBczTdCdy2IFbO+JKcNlPhmXOj9gXfLa1RPlcG6Fsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kNQzrgVU;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 084B4606A6B8
	for <linux-iio@vger.kernel.org>; Sun,  6 Dec 2026 16:44:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 084B4606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kNQzrgVU
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5552e47aaaso40812666b.0
        for <linux-iio@vger.kernel.org>; Sun, 06 Dec 2026 08:44:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575462; x=1797180262; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KbOjVPo2ew5vanI35GN3BGVkCjJ5wi9530CcSIdE2B8=;
        b=kNQzrgVUstBGR4mxRst8ju6SFoQT2XEDHomux1O31jEbkV6PdpcVLQLSpBzCPLo9bG
         UAimHHtCtbbUUGBE+O4eAubHDghJh3KtJAgRrkqlztdvtU0mJkD9ZqUsn6TGqru/uGhO
         U4Y6KoGSNbgBKm5nPXS4d+riCxIfpCUkrM3XctprmgBganJX/sJMuwiDWrwXgTV8g6km
         s9EYI30F3R98nzgiHiAKdtdG2uRtrqf9b/6thmd2sZrdO98n/etAAnE+wQURh1vlmrq1
         UtUbQWb96TBT9knoQv8B/cLfPpfBwmGE9mDQgVNfW5HrnPf1KcsMh1l9cxuSY9/94+ji
         xaNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575462; x=1797180262;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KbOjVPo2ew5vanI35GN3BGVkCjJ5wi9530CcSIdE2B8=;
        b=lDtmei2Qq9aO+DaPeTnTwXk29cevsLWy2P8bIt1LJAUn7/oy+zQbq03Pd2C+Baiw9s
         F4WeiWXG6uW5y9talWwAzUovskaJnWcK6j4TCkutH8XdVhwYFYByPN8JZSYct4m1xOkw
         l/+/vwOJID7t/xSswXdW2P0Lw6AiRnEKvlZQWkgEagpqAnAYrK0sLgavMPrOJYU07PkG
         ZObLAGuL02NyQmd/2yFgZM/Lw/BoWdDGanGHca0o33HN9Xo40IekNVOom1hpkPLRw7V8
         MTeL67h8k/Wmtp8Koy94x2UN13YG5cbVhZS+dJZByG1+7toPeVdwb3vBMpiSfX0DxL87
         7ycQ==
X-Forwarded-Encrypted: i=1; AL+hErFS9zTYbiSei0UrwuG/eF1vYZgHU+IYml6aLPz8QsvNvEsNsuchyj49ReSOmrEVjL8rxxEIPHP/1zI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OK8PipkYwamrsmGuTsV85HzN009wCCxGu+mTEst1NMdFxj6Gz
	Y66r3PISyyJ6U786AAK1PrEUR+5myvh9WU3lBrfLHGKv1ohrA+kNXR9a
X-Gm-Gg: AZFdTZfAmBZL5feuPd1OjhXSPyWNeaMSNW5veoixy0zw/Tg2qzjawDdM/DiFsMu/VjX
	/KSMl5APjacwQlOCGTI8+AgHMc/1jy/yTJc//OmKoScWaaTT7K8zer4h9s9N5ftY5vhLR0VyVH/
	x3DtLyT2AvytwsOhvPz2Kmh/zkyydjIh4gY84Sc+DJaeMpwuUDVd95fq/3K0NYCmCw/zQs+WW1z
	/PuVKvxfOnHoN8XOu/JjRLSL2bULBwbI+SsWIXOfF8m6+mSwCZGoZTS+iZXpGQsA4U9jI3WHPw9
	EC0rK3owiWMhfh1JFF+Yb6bL0e+nuB/E3ss+7cp37Y7pMHnjY0vddAxInNJH4iUh+i+nX78lQwH
	QQ2pYpNHkhMXyNLw3MfGhsjqAFeAo/lWkj/coSYfe08a6rof9UO6BUqc5D4K4/673LOTpbPuBEK
	5g/j30QNaoC4jtqwe1mPy+PlT+BinGoGMhmyjRxCgQs+dqbhW8YtBZaS4z7bec3Hs83w+idZe9A
	j8ySfeNVXGYhuTAoTzmsVlQ8wO0kq9HrWkPkh8zPd4lpiNVIk9wqGd6puSLsHVTGC3ptG/ai3sT
	bPuKQ+yK8nzhSUtGj+KXjWIAnFP7cB82Z3yV0vUwugW/jyA=
X-Received: by 2002:a17:907:60c9:b0:c51:282b:5489 with SMTP id a640c23a62f3a-c5261a3985fmr488732366b.3.1796575462229;
        Sun, 06 Dec 2026 08:44:22 -0800 (PST)
Received: from localhost.localdomain ([195.155.168.196])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b724esm348230866b.42.2026.12.06.08.44.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:21 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>,
	jic23@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	crofts@kernel.org
Subject: Re: [PATCH v4 0/2] iio: proximity: add Imagis ISG5320A (Samsung Galaxy XCover5)
Date: Sun,  6 Dec 2026 19:44:19 +0300
Message-ID: <20261206164418.1881017-2-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axPwm2b85mMpF6CD@ashevche-desk.local>
References: <axPwm2b85mMpF6CD@ashevche-desk.local>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, Dec 05, 2026 at 01:08:11PM +0200, Andy Shevchenko wrote:
> > Andy asked on v1 why this is a brand new driver: mainline has no driver
> > for this chip or its register map. The two Imagis drivers in the tree,
> > drivers/input/touchscreen/imagis.c (IST30xx touchscreen controllers)
> > and drivers/input/misc/isa1200.c (a haptic driver), are for unrelated
> > devices, and the SAR drivers in drivers/iio/proximity are for chips
> > from other vendors (Semtech, Awinic, TYHX).
>
> Right, but sometimes different vendors doesn't mean completely different IPs.
> Have you checked for similarities? (I think it's implied by "mainline has no
> driver for this chip or its register map".)

Yes, I compared the register map and the programming model against the
existing IIO SAR/proximity drivers before writing a new one, not just the
names:

  - Semtech sx9310/sx9324/sx9360/sx9500 (sx_common core): status in
    STAT0/STAT1 with CONVDONE/FAR/CLOSE as an IRQ mask (BIT(3)/BIT(5)/
    BIT(6)), phase- and PROX_CTRL-based configuration, no protect or
    soft-reset handshake.
  - Awinic aw96103: 16-bit register addresses (IRQSRC 0xF080, RESET
    0xFF0C, CHIPID 0xFF10 reading 0xa961), configured from a firmware
    blob.
  - TYHX hx9023s: CHIP_ID 0x1D, PROX_STATUS 0x6B, also firmware-driven.

The ISG5320A matches none of them. It is an 8-bit register map with a
single IRQSTS byte (CLOSE/FAR in BIT(4)), a protect-unlock handshake
(write 0xDE to 0xCD) and soft reset (0xDE to 0xFD), and a two-stage
coarse/fine (CFCAL via SCANCTRL1) then baseline (BFCAL via SCANCTRL2)
calibration; a sample is a 16-bit CDC value and its 16-bit baseline. None
of that register-level behaviour is shared with the Semtech, Awinic or
TYHX parts. The only thing in common is the generic "capacitive SAR with
a CLOSE/FAR interrupt" model, which is already abstracted by the IIO
proximity channel and threshold-event ABI this driver plugs into.

So there is no register-level IP to reuse, which is why this is a separate
driver rather than an extension of an existing one. I'll add a short
version of this to the cover letter in the next revision.

Thanks,
Adil
