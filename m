Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797783434;
	b=k0ESwS2VkeY8RaGtyGnkJIDS3NwD0QFhE83A+ASAEiicLQmhdLaoXFsA1M3W/9SGjCiK
	 d57+DOe38swIQvb0D8NgIQuo7r5b7wuMpafDZph2GGVt8WAuOS7ITmWEbb+toZmL8Daek
	 7mrwd/GFXHF9El2BQD1eZQOuNGEtYRmBkrOc6HuvJMXST5haQNAPzjLL2HKpx0J8Gxyop
	 o0bk+hj9fCWuTPwAVeRSOHSJK8CXynjr0J9Y+vloTD1uN+Oqvi8wAgZ2mutTJmmCp8rOT
	 g46LNIklHAXkvW8Q7c4Fx5mXix2c24iIYZo7EG3saaDvhPVXSqgxpSsUICC0qcmG8eQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=pPZTbiMTaic8c8ENCEVY3cU+cdUz6wUloamnHYxdT24=;
	b=Vmb1LtnPNPQKeFKmxGdEkFvZU8i+xnjTEMymesvWZbBdezfgtsjZZjY1d3zF6nkcX01u
	 rn26p1TsjOUX0/rQl8hI0J1spGijo7UHMft5TY0WN+HsiXxR8Q1r2YpmYQ1C9I2YfXkdx
	 q6KNTzadsqFOuYIspaetOGkoENvsU2d6ueDmT8xfY0AMmqGWixKabQ23UDuFOwotv2cNO
	 FmzbW9ZiNLL9mMUdghBUbHW6SpZMX733iHzpxrL4gBaI13ZcYMvWubsrQWKLw4wPQBaxV
	 JLoRCMh+vXbk1fb45JQrSZl8NjlNXNJ9JJr8khsSvX0BdXWSr3iYoVM4ngzoKqkwb/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHKeBe1M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11276606A31A
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 16:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11276606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHKeBe1M
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c8e6b96538so3774190a12.2
        for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 08:17:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797783432; cv=none;
        d=google.com; s=arc-20260327;
        b=Pcq36moKFaQppKdQbM4GIsX2yyA0H1697EbICfq15eU5NfrAOhueNbe9zja1M+SWLj
         je50ZnarkqSN2V2wrktPnhJvw4qCOtc3SJ4mNkICkVCExRjPFSTT5G87eLtMbc3uTu0F
         k3rLhJ1DaTLWKSeVFJLl8nxJAlDDSke5qxk+PqZjxQvQ9hb496XmoHggSxYvCfMXzFpZ
         ySpNbcvH+k76dzvIoJ0jJZFHne+eVmi7pwYwjrI6Wdw0ubrdOKQ9N76s25FyCQ9UdJfy
         CwTsUGoFvWzT9ISId30E4ONzKY05xGng0O3I9n2o0C6Ni+/1M4qZlraeFztekOtDmW0Q
         H5qA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=pPZTbiMTaic8c8ENCEVY3cU+cdUz6wUloamnHYxdT24=;
        fh=6oTw8CLfmEk/cSvIS5bjTnOOmlkaIKPxwuioMMYPO28=;
        b=W2T2N4gRaXEXTFj+/wMaNbLfEqGtwokz04ivymIQIHmieJOT7pO/0u1xShnTzwfMdA
         jqFus6ZstIc76VS6wb+nELerXHhUOGgL28xEsu1stU0KM5sKq3X1vTzXqgz6YT5epsAj
         V3Zjcm6DNQ5H6vGJ3g3Jy9hGcTazY0tRMZVyP14ILtvdOn/jLYwPv3fleOhCRGTqXsq0
         DIMGWkoyV4Aq5G0e64DBG1oReL4C5YqJeZYvVmdJt5Rv+sSRRaXLdCJFy/lycBiaRSZ3
         jK0f8aZ4KOoZQQxGMMy6ptPHkMHjZ7X4FDmQA7UmD0iTBIHBjhMPCk37NVvb0EllNJPZ
         6Ayg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797783432; x=1798388232; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pPZTbiMTaic8c8ENCEVY3cU+cdUz6wUloamnHYxdT24=;
        b=xHKeBe1MA6pfRsRZNcPT2QRFq6Rn9wRist93L+Bm+mQUBQTnezq74ysYa3ePN+908D
         6PK3Dt9p/M7cB/V3/sj513CaUleFXyi3WunNVsLv6t6KqKCiHET6RKegWSDP98I/RHio
         ntD6ng8nswYjriEWw0aIBcX7KafaVh6cp7aUFcbv4dMnmrPJa6DfvxCks3i6uMznoWBk
         NpBmKxjbjO/7qtgiORiKRzKKlx7+urtA3T+vdRqNh6SzMl5iisw1ZHLNsMWUkt5RmOfr
         3kwuU3XAE7lgjHWIRCGYWk2iblflTtLKYSAmn4GpJaMyyjfsmtO9Ix2LPvlafAw4k3uS
         Xu1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797783432; x=1798388232;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pPZTbiMTaic8c8ENCEVY3cU+cdUz6wUloamnHYxdT24=;
        b=v7kRA6UyKAmoE59Y+vTTSwp68Z0HoHXdnwGPLrKD6PHzqjjId5BOcuwgZePytIxE5s
         UEg9SudMA/P+daeAZR80YN54jxCzVtQRejqVQFnDqxXT46OFMxdoxVx7/aqVt9cgU4RC
         i0vNTE8Q1ekzaf1ddutER/uayuKaR6mEDVlZ7cl9kMUP2lcCGox2vRiFIrVWjMZJBtvj
         LbE7K/CcYzpImjAohdohI5FJRM30TOXrk3x9KQElMB/TNNs2OT7XYvOfn332vJPS898l
         79wlHTaX9HDnXkGfLcNGwWmKf4OF5SjZ9EvgCE80STLjicZ1Xhb1zf3YgWTQ4IaoUeY/
         o6Mw==
X-Forwarded-Encrypted: i=1; AL+hErGpvfLeafMAQYGGOLPTBAMvxQpVAT31wbNQElSGVVAvfE1u7Xn+EBU3ikFpemhgQgdMqz6MehuCcCw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/13Ij/z7M09oYhs7BSh5i1FnMC/uwd5g9lS9wroVQ4BgDnbnW
	few09sw+scNkGLwrjZluxiHkAVcqQakZxEz2rx7Vwly/Ds6j39mvybKHiZJKELIS/ArOnWMd+2h
	ll6ckHYrGgumHRthPKPkEeHKAZA4BUmY=
X-Gm-Gg: AZFdTZd/UDAy2AdF0i7rCmPLlT+ZDu8w+0kzr4aVS0sY93D9OILKY5v7xnnyim972DX
	QSNHCrrCow7euMkVLh4mreSeSgA3i+5QG+Xmh91gk5B+HWUsr/y3KNtMf1mNUifppjR8nNZMpZt
	ubPPH6vb0YFWNF1vYZFOIdpta2a+fn9mrpuFrsts4JCXGBAIgG/0zwHM6mwUccSPDhS9ZsZsxM3
	Gs/WX3s2VYKkcPpqIWPoPMecRCkBGk1O3nbTA1NnI5Q/tIB0kMOUzQF//Lb/n3se3BFA05ou8pX
	zXqgZdLrY4rCIhjOX4YIj0bphv3pHsgxJ1jc8DG7kAHXFK9uyHWT25vd9T5sYkcmikcczu1+s7L
	4MpFh4SJoRj5X6YbM5+I6RrMG1DiMhPlTPFmWs80v2CCsqvYraUi5/rFkS5525BGl7Z4jEvv5c7
	clEhiwYa+P1RLZ71+V/prjhuCYZ8haAmjC9/J+MCsLeH0JwFJ0fh6/jgrZNoVyLOU2JDbKaXM=
X-Received: by 2002:a05:6402:42c4:b0:6ce:6a8c:ff59 with SMTP id
 4fb4d7f45d1cf-6ce6a8cffc8mr1961205a12.2.1797783431950; Sun, 20 Dec 2026
 08:17:11 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220111542.13918-1-istiaqmahbub84@gmail.com> <179778047719.1837.8498604887221919514.b4-review@b4>
In-Reply-To: <179778047719.1837.8498604887221919514.b4-review@b4>
From: "Md. Istiaq Mahbub" <istiaqmahbub84@gmail.com>
Date: Sun, 20 Dec 2026 17:16:36 +0100
X-Gm-Features: Aa3M54oXcDjyPGsr4zAAPVTxYs_btK_CdSfPGgGY1rW-0s9DneeRhV0fmpnRFFI
Message-ID: <CAD2TYpTumFGrCUo3DMP=ehuvZGeV7Hcy70PwapoE763Aa0+PCg@mail.gmail.com>
Subject: Re: [PATCH v2] iio: light: veml6030: Mark ALS_INT volatile and precious
To: Siratul Islam <siratul.islam@linux.dev>
Cc: Javier Carrasco <javier.carrasco.cruz@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
	linux-iio@vger.kernel.org, David Lechner <dlechner@baylibre.com>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rishi Gupta <gupt21@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 20, 2026 at 4:28 PM Siratul Islam wrote:
> I was wondering if this should be a series instead of a single patch.
> The precious table could be a patch on its own.

Hi Siratul,
Thanks for the review!

I kept both changes together because making ALS_INT volatile lets a
regmap debugfs dump read the register directly. Since reading ALS_INT
clears the flags, the dump can consume a pending event before the IRQ
handler runs.

I reproduced this in QEMU with a clear-on-read I2C mock. With v1, a
register dump before the IRQ handler ran cleared the pending flag.
With v2, the dump skipped ALS_INT and userspace received the event.

If you prefer a series, I can mark ALS_INT precious in the first
patchand make it volatile in the second.

Best regards,
Md. Istiaq
