Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971106;
	b=t6upRW2uFFFJqgcEiZPphDE0yfu7BDstD0KFXXRERb3MTNEWHwdNvQKRck6ed3a/y8hf
	 Fy00/fptPU+pjxPAOAGycwLJE9YT0zGXp74y/XUgkmR9NFzwo8QQwAJk3mTz70rZuWCmm
	 9LrAvyGI2jrVv/A8GKwLTOcY0GaWvJ9tugNDVbhEMqZqSX76iIemcLDalfxtq7vS0g7iq
	 Ql2aA/BixcMlhkd16OPn9BeY7OLOYxFbP1We2Uv/a5lQ8aLDWg2jl1r3iJtY4vSqWfmD5
	 69C9NjNr61Q+1jQ5H+8b3S7Bc8IzfnBTTl5VrzwWsX1nimPbQuv+PlP5EIjupMbmCYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TFcUJfIMH8E4AyTlehM5AjrohMw4Gc2stedU9kDtVeM=;
	b=tTi53gvl8UFUm7bR2OpA8fMJ4mH9ctRQGypnTdwiaevBZz/8opOax5x9Xtu/S6ghvgH2
	 Oh40DF86XY/e2tgwxiE3FsQB2zy6xQ0rNlUxn8SIAGCOPgm43UB2eBrddzDmxKlRrnD97
	 7ExL6fDAlBif5NxJjL1I9H8tZ9xI4+rlkJ/LAZoVuCXousTQZT0DnRoly6VAyH9/j2GA6
	 /I0ufvL4skqi5lkR43G/XzRTWyBh1L7I/q33c2TGMY2A4mLgGk0tiPTPaRxSkljXjFbGQ
	 6PYDIghzzOXE+EOfGLJmMnjVrjxhC8j2Ob10X6Ah9w3t2Dn1nv8+B++Qc6INYC3JPUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4GpPm1Z;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5251F606A325
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 06:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5251F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4GpPm1Z
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b439e37813so172276a91.3
        for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 22:38:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796971106; x=1797575906; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TFcUJfIMH8E4AyTlehM5AjrohMw4Gc2stedU9kDtVeM=;
        b=y4GpPm1ZvX2+EiiRq8Yj747Wk49pxoAoeXuJbU3+DbSPT22V4alMvobrD99GlBgz6w
         vdjYmr9WwQRXtcgifK+rTf9Tp/Eu6S1VEWs1E5LlUoLTHZD4nesqFmqIngqjjc9xXne7
         9AwpeZhMKZq8CIh1Qq8ULsiFfwzbnotnuOFSxZtn46ilZ3EMYtQgkt4p8FwnR9R7bHvj
         qQRYp6YivFdiZhQyM+iD2WyhgroBepoHaBEyYbCY6VQGL8p2O4bYxBDVkkGR7O6t/6WX
         9GI6e0Knxf95fsyKly+NOhtHPEOWwtHUhUHXTQLXaguW6ovdAyTeSpJVklV0FBMXu0gP
         CDnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796971106; x=1797575906;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TFcUJfIMH8E4AyTlehM5AjrohMw4Gc2stedU9kDtVeM=;
        b=tARfNfpVTc70dACK1gdNSHp7ZCJAvJzEvW5B4nlCGcQzjWIqDLbQiGLhRsX2lY37yu
         UkM4GUwxQHhrvrrl9zMQoRD1FgVy+Mj2DUzyBmpj7r2spNc6GFLylYOpCMccGDLGf9S5
         /OGTRY4+3BJ5JY5+EPhPpIjVQw1m64WhWzKyHiVRLC+Dta7Q8/ifRaOi0Z7AKCy/YCOM
         Zfoe/BI15J/p5nPbcIFFirbUJt7t12JPArQs4MwqmYkZhHU3G/XiXA3nPEtjnNwHUiqh
         NmxcLT5he52UgQhyh8d5ryJaQ6haWOFHPDZRlhHd3Xa1y5c0ZxlDHwIsVp7pDF7z2LvH
         TM7w==
X-Forwarded-Encrypted: i=1; AL+hErExcOIxfAW3AJeBHF/7O7LCeS0L9cCMi2lum84pNJ6z0ENIv1sA2t5vnMS/tied5mSvZNmbbd07Xb8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIjfAXHcdDaJuyfHCfMYLzmJLiMqckeho1ep0+ZJNJN9sN7CAb
	Zy2U1X43gXkeYP9hPTh82Zjyk5NZAPOIBVXVZNqRDLTHp2GUZLoi58TH
X-Gm-Gg: AZFdTZfq0uIPKsmKpe4RB7Lps/bQwAYxBWei82Q3QTL+uQihi83+W5DtRAX74y5D6eG
	rfQLEBFtmKacuixF2zWFz7/QvL6mSKFournnq1sQepDNJP8tNRQjAL1xdoz8m3YIVnR2jsc+e/H
	4QtSAQvKN7Cvf6gp6i7MBB+MX64+UmFyJCj0vlc7VLe383mfOw0pIV6WZEvIGfiVHvOsmrBh+s5
	Ws6jnDpqZUJQzpLka1EB4YQow9ZI+uaxwMt785a6qMYVpOP6BrPTW0V2j14UlwlOhYN0FKlUJYP
	zs/oJKaMuLKJrob88ihjzl8GTcjXDhYFecB0+lqXtL0Br7YSLvUnQ8uobAcbpPIQV5u/KHvFkEP
	BY5VCdZlLJKnQQH50ltAIh5LuStXTS04THPidruOoFS+f6IGKkZ4F0cZdoCnIDLoX/yrMj0+Tvl
	/B5mOBZRLwcDx2UZuBbi6pYBfzzo66e9CUP/lMo3wDzFyh+aGl41U4WKXvwDEjeOnPX7DdbHGTM
	SxSIfMjSxR+CeGVjHd4U1zaR0tJpRXY4jIijRWtg9wj2lEP9WJvJzbhK/9AR9pBrld4CJycyYs/
	7EOIZ+pFG8dbnXjmF6gtF9S6TWRrhhH8X69RRMO+ivEtM0UkdZYaD82tpy9nP/lx9eKVnhf83eI
	2WDfu
X-Received: by 2002:a17:90b:2e46:b0:3ab:7031:d962 with SMTP id 98e67ed59e1d1-3b8ba82bf30mr1397649a91.41.1796971105609;
        Thu, 10 Dec 2026 22:38:25 -0800 (PST)
Received: from [172.19.1.42] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b927fbd8sm1558972a91.1.2026.12.10.22.38.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 22:38:25 -0800 (PST)
Message-ID: <fc6c2b92-4389-4342-accf-f9a50acd5ae9@gmail.com>
Date: Fri, 11 Dec 2026 14:38:22 +0800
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
Subject: Re: [PATCH v2] iio: trigger: Initialize pollfunc IRQ to zero
To: Siratul Islam <siratul.islam@linux.dev>
Cc: jic23@kernel.org, andy@kernel.org, dlechner@baylibre.com,
 nuno.sa@analog.com, benato.denis96@gmail.com, linux-iio@vger.kernel.org,
 cwweng@nuvoton.com, stable@vger.kernel.org
References: <20261211000816.2455201-1-cwweng.linux@gmail.com>
 <179697023644.4241.1093094121794209048.b4-review@b4>
Content-Language: en-US
From: Chi-Wen Weng <cwweng.linux@gmail.com>
In-Reply-To: <179697023644.4241.1093094121794209048.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On Fri, Dec 11, 2026, Siratul Islam wrote:
 > Following the lifecycle of pf->irq, I found another instance if it where
 > it does not clear its value to 0 in "iio_trigger_attach_poll_func" after
 > attach failure. But I won't ask you to change it in this patch. I'll
 > send another.

Thanks for the review!

I noticed that issue too. I originally planned to fix both in the
same patch.

However, the triggered-event path ignores the return value of
iio_trigger_attach_poll_func(). Clearing pf->irq on attach failure
could therefore cause a subsequent detach to pass IRQ 0 to
iio_trigger_put_irq().

I think we need to fix the triggered-event error handling first.
That's why I left the attach error path out of this patch.

Thanks,
Chi-Wen

