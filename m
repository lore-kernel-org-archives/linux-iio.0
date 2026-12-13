Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198531;
	b=AfIgLZsqeW+tjdxpbMVhrYhVfxadpTJqV1rCTRm31TZKtski41Q+/CaIPe7r2/KKoLx8
	 y6j7DFCvGFSi+7B6hjlh5hhS8vpRAzTkAMzd4OBDPQ5/DI78Z8fJLXhdOCwamqpxx6Tgj
	 g6eEJmGR3jcN60zsMXbCIs5WObQ1l3hPzzpPLri8JPQUR3S8AgQ0S1vafXEbhi6AEObbp
	 NRxOmPLPBGQU5CbY0Se7Yg8eDYBbui8W1xzkj3KK45+qGvLMAVrqSm7buZkYoQ6Xov0Zj
	 2Ooyl19GmK0WLmi1NZOi6ivBHuZFAJZUQmYiKffcnTmq2Augg1rj6cyucTyKfNoIMUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wye8vx5RtvyfNGwV53Xe41kmLWnqqzj7TAGIeMkuGgI=;
	b=WTcb9pfxbZQiq485+ZsPzu/fKdgBj21TZFK8mH1nD4RrcDEdxyS1jUHHATjupP69yYDj
	 K3QPVqY0m9Iy48JTYL6dfn8XJX3tNQKyF60lIb+6HTT72DkbveZsn6qARU7P+PR7407lq
	 niTjK7/EmA+ySQ0b8peW3WU4QnTcfwKCTBIaG0djkT62U4V9KCXBaiJaW1YeCms0Kcj9j
	 gn1ooNOS8oAEXFBg7ajWPKv0jWRaDh1xbii6qGNsaHqch0NvwYesJ+XvLAMMymLamlIuM
	 p9iE9RQ1Pw3V1enBaV6vr3mX2VjVOEm8daHKsg5xMqOszlACG1i+vH8C5+x+T5fWq0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FDG4pxlH;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE1D606A329
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 21:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EE1D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FDG4pxlH
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so2833853a12.1
        for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 13:48:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797198530; x=1797803330; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wye8vx5RtvyfNGwV53Xe41kmLWnqqzj7TAGIeMkuGgI=;
        b=FDG4pxlHnebTOZMZC4Gr2A6A+LR0ljiQlheG2Z0r7tKEOi38P7TLdaWBKqFAQf5B4x
         NLYvvx9AVG/EEChPY9dM6q2dmMHcRsV52nPRw8FPlOGCVwfSzfPjvPJJinEBbvSJmVq7
         l3XQ8Kb8qRrZggx/uK4c0nG/HwnAifvNzKUsPjFScShbDieDGJCQuFYrSCLisT1ccRnq
         A4u06fDCF2cqYauLQRAse+1H4bkdiV6xD10+h6J53oKlT/h2c6yG3pZa2Sz6eUcee0yv
         7kS118MetFLcXFakQ2fPlaTtSeopjxsy4DAr63pj7sTziYfxrR7/ux87J39OVLzcXq0z
         plnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797198530; x=1797803330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wye8vx5RtvyfNGwV53Xe41kmLWnqqzj7TAGIeMkuGgI=;
        b=hUMu1wCh5rIYuc4rXeLF/nhm6kpgrwpmWAmWqbuo48LnqmFGgCsHxvVPdldpbA3fiO
         AGreZsoBGPD6tXjjakw885lVkFSn5fWFpA2W2yOem/k7QlEjCmYDFIJGtapT+63W9qVq
         M/h+OZniyQFeKva1ET4/p+IYz/jAMGfaWSYaKzB0zPlffLY9nuafaeruklYlz4804/uZ
         fIKKj/Yq/YXdwGEgPkC/oClWcq2giI1lmscUa/SrQIe49C4XIUG7Zv0dwH60PZtFdQhK
         0d4SWFA3n2lIwWzmTGfNR68UUcmfSu/qxqAaVCwL7UTPmzj2nsBThjN6FjHeio8jEXdd
         7agg==
X-Forwarded-Encrypted: i=1; AL+hErFGW13Pldc1+pVr2ISrzHgvyuit60le476oE58vEsNosjJGrTH0p0qQPxWBPYB9n2qxUhmloFdHWas=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLwgsgLRR/XIh+fOSSB/QSIPPN9YFrOZ002rLAhrV00o5qnaji
	AClBhutYT38rGdDP1CJl6dd5z0ghDWzkdSznkDhGCRLH67JpTqOOVoNo
X-Gm-Gg: AZFdTZertMQnJWwsdqw9jusoaDXYmqSKmhHYvOGpquN8zgk63Zv2Yuzxj+x9d0kLXqV
	Uk6Zm7eIYgqkcDbEtWoq1zuX9KeIygSsA0Q89xeK234urfQ3VsPXURxSxAFvSaPSzTPy4onHfsX
	8NlFg6S1cC3Kt2HGVRQB6NrtWg3B6R2rhh7I3YcG/0Eoch08CA9w4rGpA2MCJKhaTeKxRbZttWX
	+pvROaWljRaWXRfhj0+L5vkfTcxlrAtRpoDRGPp+CwTKAxqTDGJXSy9hEkp/ZgyEN7DWzXi/oP4
	+04WnJ2qP15BuR+7vGh5FCdZjbl7NYgken9cNQ3Fmv0PYacpw2Z6BdhuNAvKEbK1d9ETuDLoVff
	tPoB+x3R4+Al6idQUeZSt4Ju2BIcb/vYoK3RKGWbOuWKJEbY//8YAY23E9su5YnW3qvkqIT+R9p
	ZVwbOLmxXMQz2LW1UMqRlZq8Cs3QnfoqPFANa36m2m/nD2p3vp8tyf+K69KAPYQdvmxUeJHCsvU
	N4xLf7C/7fvXLPl/Q3DW5PEAyip9rxF4w10HlHttDvCDcZdVOMPIM2An7mJyrYe/ri6AYGlQLoC
	PsSXIwGahclpMFDPDluLboSUhr/bJWdAxIYi2tWxnzRoC0o=
X-Received: by 2002:a05:6402:1955:b0:6c5:dff7:4f1c with SMTP id 4fb4d7f45d1cf-6c5dff75385mr383747a12.15.1797198529591;
        Sun, 13 Dec 2026 13:48:49 -0800 (PST)
Received: from localhost.localdomain ([195.155.168.196])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d5331cesm1464689a12.19.2026.12.13.13.48.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:48:47 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	Joshua Crofts <crofts@kernel.org>
Subject: Re: [PATCH v4 2/2] iio: proximity: add Imagis ISG5320A SAR sensor driver
Date: Mon, 14 Dec 2026 00:48:44 +0300
Message-ID: <20261213214843.2830338-2-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206234409.0ac7d635@jic23-hlaptop>
References: <20261206234409.0ac7d635@jic23-hlaptop>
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

On Sun, 6 Dec 2026 23:44:09 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

Thanks for the review. v5 is out; what it picks up from your comments,
and what is still open, below.

Done in v5:

> Any reason to not just make buf __be16 and be able to use
> be16_to_cpu() as well as making it obvious what the data type is.

Done, in both isg5320a_initialize() and isg5320a_read_sample(): the
bulk-read buffers are __be16[] and the fields are set with
be16_to_cpu(). <linux/unaligned.h> is dropped.

> 	for (unsigned int tries = 3...
> Might as well make the scope of that obvious.

Done.

> Also the need to check there is an irq.

Done: probe() now rejects client->irq <= 0 with dev_err_probe() before
the chip is powered and calibrated, so a device instantiated through
the i2c_device_id table cannot pass irq 0 to
devm_request_threaded_irq().

The synchronize_irq() in the events shutdown you liked is still there,
and events_off() now also keeps the state and the runtime PM reference
on an IRQFUNC-disable error so a retry is not short-circuited.

Also in v5, power management is now runtime-PM only: the chip is left as
it is over system sleep (RUNTIME_PM_OPS() alone, no
DEFINE_RUNTIME_DEV_PM_OPS()), which matches the vendor and lets an
enabled grip event still wake the system. I tested that on the device
(probe/bind, runtime suspend/resume, raw reads and grip events with the
exact code; the runtime-PM-only behaviour over an s2idle cycle on the
device).

Still open (I did not want to hold v5 on these; planned for the next
revision unless you would rather I respin):

> For some of the corners of error handling it may not be worth trying
> to paper over them. If we have to reset the device to recover that is
> fine.

Agreed in principle. Could you point me at the corners you have in
mind? Most error paths already just propagate the regmap error; the
chip is re-run through reset + initialize + mode_normal on the next
bring-up, so "reset to recover" is the existing model. I am happy to
drop any handling that only papers over a transient bus error.

> I'd be tempted to use the __must_held() marking for the function
> rather than runtime checks for this.

read_irq_status() still uses lockdep_assert_held() in v5. I can switch
it to __must_hold(&data->lock) if you prefer the static annotation over
the runtime check; I kept the runtime check for now so the lock-not-held
case is caught without sparse.

> Not sure I like the getting two references part of this ...
> Go back to old style manual handling of the pm state for this one.
> That may also mean manual unlocking depending on how you do it.

Not reworked in v5. I will switch events_on()/events_off() to manual
pm_runtime_get_sync()/put handling (with manual unlock) in the next
revision rather than the PM_RUNTIME_ACQUIRE_AUTOSUSPEND() +
pm_runtime_get_noresume() pair, so there is a single explicit reference.

Thanks again,
Adil
