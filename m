Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394786;
	b=iCMbGVtzz8+KimwwF6IRZuaXTmyWHBza4AGq8bWPhtF4yIyDjsqHjw5pEVwFdfI33z2t
	 bHiWTBUQPQ44XJtJfAVqorYQ8pRN+Eqo0Ss5oQMLDKi9haS2xeuORk/djAC6Xc/vR2DPf
	 v2/hRzksGbCWIij6MPJ73V6VSoQQQZwfJvuPNMugW3u7HpTPx4GascY10RI5exnBrUwMv
	 kMzwFXNth49MwR/3EN1rqjFuT9D078ch6ddymaXYamYS4UuHM/UVKENl8TLrBKGlAH9h1
	 iE3Ohk/gsljHUdcgFlCG81Vdm9D0qmE5mMh3FS8KnPf6p892otqRC+XTicrfnl4WZPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QO5BhAyLqCb0hYwS9qMtCDAdtmfmi/RgGKo3vII6cak=;
	b=WfaOzCUmhT7iwHNt3nvTNVI/Oc0X/YGm0GZNIaiEUhjTwgsLQoavjr/G85xvIagNXihw
	 WI2b4kQylR7a1MlkVK/2xPqM9KTrs7XAb4pfqRmgIdjSSGAHbm77DUf64qvd76s4cUyal
	 i1Y7vznfWMwxMXSqB3zNU8h7qU/3kGGb2eZ2NGQ89atP3U8I2NCrArGYP8kbH2jRngFPV
	 mXQodx+jNPbF/aiqAj50pKX7BycK9OMFhrcwBlmEMFk416S2essdSppo2KAPevv2EaK4/
	 cZTpEpnnwYw1oMwhTceNxlJ/lKLW3Sj5ipxH/qyNbTGHpqAP1vKnBWbTHcSfedDnFiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TexeZam7;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A363D606A32C
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 14:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A363D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TexeZam7
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso686661f8f.0
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 06:33:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394784; x=1796999584; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QO5BhAyLqCb0hYwS9qMtCDAdtmfmi/RgGKo3vII6cak=;
        b=TexeZam7VGsiywYRBNpPyTU2LgcmSlwuPhMZbiMMp4dyJXcgsxPYTTBjZJaSX4rjPF
         J4r63ge18NbkL8311mM+lykzjv/M+KpLHDEsk2ICjwbRxiVlkt7Oms9AbShP6jBpHzFR
         kAPhDRnlCX0Ybqfo6yvWVZdNq84pLze6KvCOhc0X2F41hU2Y+pYgtnMtRmq6T85tLCto
         Fw34gnFxoaiQE5WPNqr0svrFi7GCsl5FiABaKuqqQQ7L5ljWSpWe+SXYG00uVZS+5TMv
         +23EdkRMBwHIngMF1Sml6l0fR2VJ2lH68WJYbPG+NYHVPp2cll52oRI3vr96fl2xwYMw
         mpgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394784; x=1796999584;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QO5BhAyLqCb0hYwS9qMtCDAdtmfmi/RgGKo3vII6cak=;
        b=whzltnXzmu6Vmb+6tjZwLM16i+umteI6t/VXyqVrnRkTPWFj3UFTfGmQjKsTG5aWAj
         gb/RsIJXfX5jUqxuL91WsA5oUPNeuSbjoNlzMTJuNs5aUnkq0r5M+rJ8hIgqlbuerJ1r
         QsgTmijju+YSDo0WckfQnOrtrKC2qz4+FoKlkQ/8qwmCn5jz0vzA+fj0vM23HCsfwhfn
         eBMqRFoUpvNASAm8DEZ+FA12LNWVnL4bWzkePeWUkFkr4dUDatLWejFtSfD+iSr5U7Zx
         Vy4GSNsYT4fABZ3VAPeW/negx1/PldxhC9+TDc/KZTvXMrNrfb9iRhTiSzARsVmkpfBP
         l0+A==
X-Forwarded-Encrypted: i=1; AL+hErGFbOWepap2M1MJWCY6K5d9wr5Aiyy0+YQsUcw+RF/zUALTvf07amzcVwDkb2YZAHvvVPfZV32QP+s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfXytVj+VrzRVfv5CaYWrW2XZ+lcjl01hh+j0cgMH8XpBaCiD6
	irhkkxifB9x8HVcT3Xfr/sJ207+A3glpHmjhaUqyMx4fNtJWsYelXFvK
X-Gm-Gg: AZFdTZfEd64TAhExXt5LTxkUvnGi6dQ3GnIK2ybfV47WDSVv8rEvh10vsqxPXLswKGV
	0SWt2vhCd+tsE90WSmG3x5NLL0iQxVMhOohmOkPHH1VJc0G/ireQeZeB3/dQLJ4I3MNDDVRMcc5
	2X9h6D6iTDGKNHIITPmfw2jZDglB2VDe0Mnm49c3nLyqAnQ7OMhRfe9plmK3J96LSGPTl5c7gG7
	HIs777XHvtfefJG6b9XDBIrgnKWNbxvkwdhfvPfCbWIiPqBOJ6XpMIwx+ILCY9fa+CzAemXeiQu
	4JBXXw4OsISxZNtnALlYDbdorjVVQf1HWJP7+1CS6EM5TDB6b3YZONVjgTZ3NooU/O8gy0OInbl
	I9Fc/ncSlDCitpuZA4q+zilsX6OFeJzM2RxVffTPSlD+9V5m4YSR8E8FhGGdJOnE0/iHFeNfoRS
	uYA0lPNn3KjEFS15nTr5jBWwrmJa+cGMAMDsKkXnBBhnu2l3XbI8VRXwW7Nvekb+C+rPoP3aUYr
	V9RscOiDufuydnmnfHXnA49Jaz2ZMfLVt55Dbxon9UA69RM+8e/pjMj7FYwZkGb7YknJDLmlx2q
	C2CHLoLKXZ686lkfyqth016motOId48vKOI5VhPez8qbHDE9QG1UTLofpl9zVWP2fkKugyjsoPO
	fdBRcimMNQg==
X-Received: by 2002:a05:6000:2612:b0:4ab:c3f8:9f65 with SMTP id ffacd0b85a97d-4d1e86121d4mr4616202f8f.26.1796394783847;
        Fri, 04 Dec 2026 06:33:03 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm5972068f8f.41.2026.12.04.06.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:33:03 -0800 (PST)
Date: Fri, 4 Dec 2026 14:33:02 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>, Claudiu Beznea
 <claudiu.beznea@tuxon.dev>, Maxime Ripard <mripard@kernel.org>, Greg
 Kroah-Hartman <gregkh@linuxfoundation.org>, u.kleine-koenig@baylibre.com,
 linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, Joshua Crofts <crofts@kernel.org>
Subject: Re: [PATCH v6 7/8] iio: adc: at91_adc: use HZ_PER_KHZ instead of
 raw 1000
Message-ID: <20261204143302.3aa7b7ed@pumpkin>
In-Reply-To: <20261203-at91-adc-v6-v6-7-bfa754299f54@gmail.com>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
	<20261203-at91-adc-v6-v6-7-bfa754299f54@gmail.com>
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

On Thu, 03 Dec 2026 19:30:11 +0200
Abdelnasser Hussein <abdelnasserhussein11@gmail.com> wrote:

> Convert adc_clk to kHz with HZ_PER_KHZ instead of the open-coded
> divisor in at91_adc_probe().
> 
> Reviewed-by: Joshua Crofts <crofts@kernel.org>
> Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
> ---
>  drivers/iio/adc/at91_adc.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
> index ca998dc91af4..ed3431b17ad8 100644
> --- a/drivers/iio/adc/at91_adc.c
> +++ b/drivers/iio/adc/at91_adc.c
> @@ -20,6 +20,7 @@
>  #include <linux/property.h>
>  #include <linux/sched.h>
>  #include <linux/slab.h>
> +#include <linux/units.h>
>  #include <linux/wait.h>
>  
>  #include <linux/iio/iio.h>
> @@ -1113,7 +1114,7 @@ static int at91_adc_probe(struct platform_device *pdev)
>  	 */
>  	mstrclk = clk_get_rate(st->clk);
>  	adc_clk = clk_get_rate(st->adc_clk);
> -	adc_clk_khz = adc_clk / 1000;
> +	adc_clk_khz = adc_clk / HZ_PER_KHZ;

That doesn't seem to be the correct name for the division.
HZ_PER_KHZ is (named) for converting between Hz and kHz,
but you are converting between MHz and kHz so it is worse than
the literal 1000.

It is also entirely pointless churn.

David

>  
>  	dev_dbg(dev, "Master clock is set as: %d Hz, adc_clk should set as: %d Hz\n",
>  		mstrclk, adc_clk);
> 

