Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798766974;
	b=j3SHcWAI8FbHg0c9h3ws6xYDAnZU4AkE+8vPGSskvqqXQilxcODT/3cRa9DkQjOheubu
	 KaKey6Vlks8KAqRMz/6C+bhwBaem3Ucu3CCYF4LvgZuof0O4ZVznqYrXUD1plcg77ZPq8
	 MtF0jQxsN9+aG8rV4V16D7VW2tTO3/I8d3RYQCZ5ak04qrGfvq5q3RX/c0AumIMgDP209
	 rYfNyqNXaV/acO4HibnCj2hb6LFaR334gD0F9UQ06mFUWZlJBIe9TsdeghgrrtrUcSB0w
	 uZr2EQQXKMjOvXKlhNti9vCh+1kec0DIlkrQqCnY3vxsCkC2YAI3LLyA2/LPtD4LhPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798766974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=SI73hJqZjcb26TkXuO19sFR5AA9byAvXuywD6yWonTo=;
	b=OYwtXcn1M9y9NRBihPwrXA4c/ooDaLh8EMbIAXARWDNAOeIhpkfa3HFj3owzgffwuzpn
	 jpjipWOPBH9P7K9g3xWOwwh14dmNHASP6XYY5fTZYa8FvYogsyLgeeCYkzEToWxz2qvFR
	 2i3v+U8wkxZmVupdCYahJiaiZ87kXZk7GDhMUYIZr6f3OvDXXuvsXr0429cN7n0Hryyaq
	 AJ4yJspydfgokwHd+RdvxJZVFPAJBcLX2nZkzZyQsjVIkT+NbYDYRrT2/r27WZIS9Q2X6
	 bEAarcKfKJCmXNdU12ZsHr3nuWVW0cFXpIHWaz7XHHRBXA0YbUc9Hx7IlQ2nVVvm9Zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fnw8GX06;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D11B606A31F
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 01:29:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D11B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fnw8GX06
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3bed8664bbcso71069381fa.1
        for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 17:29:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798766972; cv=none;
        d=google.com; s=arc-20260327;
        b=gMdZ2j8TtNQkkASqWE39ZZiCmurMEQ4yB4DSk/w8V64YbILQL/Adbq6CLCPrrjn73e
         Bevy9tf3fsyyHMPWrfVXsUjgdAXdmSGwVfnslYO4CrueGm1vYqjIR9HKfFRk0OdTJbRT
         xYof/Yhm4fEEfAOm3U/z8He3xAF5zexv1Z22/d++GiQFBIsD8Ip2mj2qCDc1S8saxdPb
         Sa+aEs0QEvWDKO3R6gC7/4rw+rzejDLUKvKRoNC9GscisvhEJYCB0ngjYx4xHEtENsR0
         RgDq++aUzgD+BhZRm1+33haucqYsOjeGNNqo978dnKsnXg++mMxWf50L6IZgkx2wFkA2
         KkaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=SI73hJqZjcb26TkXuO19sFR5AA9byAvXuywD6yWonTo=;
        fh=qQoCZGYZMSMk5dHMdhfvtgKhqWFLsP99ZvtpyvleUHA=;
        b=IibBj+ZsdLE30Q+3c8Wxjc0g6wxxnNAjNp+MQNYpLPVqFld9Agobb/vAAzvkN/xvjZ
         lIMb1dHmZQ3xgYrMg9Flaibb1vEYrfrw4eSIOCeSz2jpofbjIXotZXYCR5KEwDfkQpWw
         hv5Z7ewfggH+UkyiwOF+kV+7hGpKKo4Pqnzlj+gviwFjGeZjqzWj+AQ5Clv8V0hC9dkf
         RHE6t7rV7ophYgSAEqMmNdI3RvzxXK/4MTzS8Z5qKZwnpHX/cFvAfAXN5KH+q2jxC8KS
         g5y/OdIfry3TIHt5B1GYlMMPrcWItQyhB2L2Q2JaU5F1HBOuGfvhVUby9FvqblLoi86o
         9+dw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798766972; x=1799371772; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SI73hJqZjcb26TkXuO19sFR5AA9byAvXuywD6yWonTo=;
        b=Fnw8GX06y5DkGBK0jAkqqsJzxFEB96W65bW4W3mXNcTYy1k2yxFLzsYgEf+pL7LvFu
         7/HJIR2lixrZoNE61wboPP1ZpejwS8SzECIq5DrFCfdN8CDDLUzKSWKB/kbR5XEYWTt9
         IH+AmSZJL9fFDMqDmQTGrDfFj4geST7yXRTSiFbiUN/yCfkTXOPUHkFrpUAk1dxCWSQP
         W8fHqpRSUZ7kMjRqXqN30v4D/hLzjPEapqEtz4uvm5+8hi3xGJVd6QiDLhhNsQY44P/d
         sFf3edvs2wXOnc+cvAqg181AzwDHW/D1TgSHOrPTzfw1C2o3ml63mAl/8PMoxnk94Bmn
         wnuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798766972; x=1799371772;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SI73hJqZjcb26TkXuO19sFR5AA9byAvXuywD6yWonTo=;
        b=VP7THB/zBB321bab6QPpdicw/No/ZfUqTUmJisBfNJkPiKOz+9mXrdVtFbBePApijY
         G4mjVGmHlYQyRv6LMebR7667WzE1Pi28AfdxLxM/yxv4VVj3Vdg1sEaM05Wh/jcFqQN0
         Krrtmrvriw1jBrrqeeV9sJdOwoy6E2VbQjPRh1Qo9t/F7GKQU/LvguTSpogUk9LvPfAP
         4rehqj4GQXAjXnBVfHICjIyOsQ3tBOsr3Wqq/3Uf096zXdvJYd8+OuS+YqiQUAS6BLrK
         WWa3UKzMzS8jt59hc0ybpDImkK6Q3KqRYCKwgLW2MoVt6UActHDqGoKa5oaaEZXIdA42
         17TA==
X-Forwarded-Encrypted: i=1; AL+hErFle6088ItFxmglJafFgBXj+Y0BJ0p2GSKHTSZBkfU0Jf+5iS5Ot1Q8FmDzow+n7GHnd5Ah/KCBw5Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcMS4oIPQdvT7waDmg4nkqv2Sa9WhUL3q3b5jRtR38onaDxQ6c
	594XasWM8dZYYP8gxYDmn/lnaD9yLcVGxycaq8mZw+wLbXHgSMUNHXvOBxSQxi4klx/kV0KeaVO
	O+gQMalk9V6FL71dKIT3YDOYsbf1VOUA=
X-Gm-Gg: AZFdTZfG721mWqZ7TnqJs9TKqcvnbFscGFQhn+LECP9ia2E5Wx0se8+ztXO5wIEOPfk
	pYUKw5PDIdvtpNtUEGd/mxFBhWDq0PaLIrYm/s7DgtAzZ6uN0uB7LHFB+b9zvCT8eDQe5AXEKsc
	oSEiY6VDAPl1A/iwxekrRc7t5Vr33CR9PvBCU1zFkiKt8EJ2RDNAK2aagHI2M7648njS85qhyEF
	+ZdjxqaDVoro+aCa0DJp88ZiQ/Q4EBF/JZPcbCSSHDmhiuaaOknkxdGhC9+66o9HO6F99bYq2qR
	kjnVzvrPlEXvPERtl7zYsp3ntJap0cR0Oy2xpLm2aNdkVLbfaq9E8o6WI+4UasF77TpogM/dZ9v
	pCGHWnV5bJQyp+tAaQQ5nTUH2HMAisL54AO22LKMCStYavCGbsX8pTrso7Xy7ujHxwmAwuhGXf6
	8YnGzwYv0UwnNZ5i8/G8b8k44a07kEs/XjfR0UymEdnUR+avEZrYXoRA3kNiNPBw==
X-Received: by 2002:a2e:be9c:0:b0:3b0:2b04:e3ef with SMTP id
 38308e7fff4ca-3c24ecf50d2mr55385181fa.0.1798766972291; Thu, 31 Dec 2026
 17:29:32 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230042634.107495-1-zichun.zhang.dev@gmail.com>
 <20261230042634.107495-3-zichun.zhang.dev@gmail.com> <20261231173744.4719672c@jic23-hlaptop>
In-Reply-To: <20261231173744.4719672c@jic23-hlaptop>
From: zichun zhang <zichun.zhang.dev@gmail.com>
Date: Fri, 1 Jan 2027 09:29:19 +0800
X-Gm-Features: Aa3M54pZGHBpc8wGVAOAwrS1-WUNjlgzxkcaIAVbK1jQZvxQgh4vhsHxkM99Bh8
Message-ID: <CAHp7He6S0qwV6OfAej95x2fw9AWGx7ZEdLtHczad7Ej0YqDZBw@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] iio: imu: Add initial support for Bosch BMI423
To: Jonathan Cameron <jic23@kernel.org>
Cc: jagathjog1996@gmail.com, dlechner@baylibre.com, nuno.sa@analog.com, 
	andy@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Jonathan,

Thanks for the review!

> A couple of trivial things given you'll be doing a v3 for those headers
> Joshua spotted.

I'll add the missing headers Joshua pointed out and use unsigned int
for the register values as suggested by Sashiko in v3.

> Inconsistent spacing. I don't mind if you have a line here of not but
> you don't on the one above and you do here. Pick one or the other.

I'll remove the extra blank lines for consistency.

> I'd do that unconditionally.  It adds a trivial sleep on error and who
> knows where the error occurred it might need it anyway!

That makes sense. I'll make the delay unconditional.

Best regards,
Zhang Zichun
