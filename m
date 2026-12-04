Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376326;
	b=StJKeTAS322gbNHOd0gopy30mjQVtbApYcl0deg9knN3EhncG/dr7cOdxukT9VwBVMmT
	 2nnVJNVguqI6Gzd008MTfxkYOEER6QolMaIeXUo/vykOvfT1TbV3m1tKG5y13xKE2lTK0
	 M23sd/1oWsZcCDXO1Y3QlO0OwMNMS2DKnHeGVpW6GWTEJyzYTA+eykcDwbIbGTwcZGQbe
	 GRYp13dZAznzTMTKgLKRB4DNFQvPY1NxQC/LMekVjqaufsaxkzDrWUdga7uM36VAKMeAk
	 jS44Q+lRgy0y8ZSLe9U9NhW1IiFp/3MiMA0Ic+CM02MWRg8sEaS+/W6ScY0EgVZmCaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pdob32CVUeJV2wZBsQbISlocDo7JXQRSW8U4lyqun3I=;
	b=B/faYc02Z3KE+7dVHbWyWZWK4DGWr5uhoKcPnmJhQLNplov2jlxZ+UEd3ojQl/tPMp/Z
	 EJ1WSGfLIvfe5DJqG4ezjlC1WFsjCcNdQ8URTtQJowCNy+rOVLw65wexIUJDw3Fwy4Eoo
	 vT/XNo0+x7HcMe/QXt7Q0PmNMVDBYyqjHnTuH9lGPIeKWRwlMQ4rv5Paz+bsdJiZjsh9E
	 P/kQ8p+aAzGGdly0iN+WoY6lPghZ1p8G6fTP7lKVybXAXY5qv44RJMgFiAiwN0KY8SuLr
	 rHWAYVF6fB4vmPe3OAM/CDDe0D2YTaa0VUfokKpzzNwn5l4gY5sTJNFwqHpffQ7tL+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nLYV60mV;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 052E8606A336
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 09:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 052E8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nLYV60mV
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386c336eab8so2378030eec.0
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 01:25:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796376325; x=1796981125; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pdob32CVUeJV2wZBsQbISlocDo7JXQRSW8U4lyqun3I=;
        b=nLYV60mVeqTL2gIbaZhzKMfhAsl0fcCKRDTDuZapNgwB2hT8Y8FOYNnniQsqweftZ/
         JTWL1IRP5JShGMl5wCdPGl6KoD8uEjiAHaqIjCpMNStmCza6o7R5b1/3bzteb5s/SpRh
         vi2H1Ctl0qDjbNc40WBIuBC9X2glKZHfyT/VNDKPONHBwgz4qsVYGbpFGe0dz9OjidLW
         nLrZlJxhDySOUgYV+b90FOxHBmWrGXf1k6teTQ5ERLYjtc6/uKBVTf6PI89dZsdphVn3
         sw6GmtJkqqmvqTbcciYzMNPnnAKMelW6gb4rKYvxAuxqO4DvnZqCCXaZAoFvQ7XAsNvD
         J4Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376325; x=1796981125;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pdob32CVUeJV2wZBsQbISlocDo7JXQRSW8U4lyqun3I=;
        b=k3we7bY5YV1vArQ2TJUnnHuh0qnaEfZwXKDKa/0KmN6fP1MxIF7OuB598ku/6qOwjK
         263VFjrRz8tn6OPPb6ytneG2UZG0f+wM94EeWL2A6s3B5ozDuhu1qYo4ylJ/y8CjTu2y
         ObWOBVrnY5TPCqXnsWQ8OYsEDLvTuUlTGTfw7tVIfE9oKsFzuPtScqY444gfpzbYpkSg
         Z3eyMOKgEduOrgvqTY8iPiOAt28b7kpN9A2uLwwcAuqu53hEtCqGWTlY5vG1mK9r0iCl
         Up/PT7vqbhg5oSpR5AdUWfzBQkDJhFp9Z9+M9ct3UBBE8lB2LivEf1Hy29Z+q/Pks/9q
         B/5g==
X-Forwarded-Encrypted: i=1; AL+hErF4N4Kkx4spvWsyewlET8RnERRGEnH+JtKRBxmwhGCPpBOrQ+UAvsU2ST53aZKDA9FiU8Yn/h5x31s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/nFT+On4sGtZ1YXV56Y84L1zoVt9DnqZRALJKKb430yEKpGBTM
	NdMIExC0fadX22c11DvTAuata//SNjwh8RqUpIvjzp2d6Vj6dBusVZuZhmnU43NDs4Fa8A==
X-Gm-Gg: AZFdTZeNbeKI76efRppOimjoe97tFNdd8AP8EA5Y99N1DbpMn77gKwrjA4a7VHy+Y/+
	r8rWQwzmn6XgM0+Z/oT8Q5NSBBvpzwc1ZHhnNHs9+LtTFlljnO2GmZMZvl+/3YKhk21Lq252hCR
	Nnsb91HHDkT5LjqCuuLYLXQvr/9KgyluOLY9+qNHAnAmEg9RiRsYlWXmE+NcDifp32ePhoX6aMX
	q2bV4xD0CbhqyLmE4PKVp3onpDuCHjZYoRyCC/NtSiApv4HP9rKaXl1ONz9kq12aBizIYG479mm
	fvAnw3mAimA8s2rwJWv+99pBbZDvP8GMFQ4IROykbP0w8hXLxbpksFLaW9/7VPEwQC/Nzhplq/u
	JCMRSO4pk4LlhsEzsxPADhQPDf3PTOMz8B9nIBjBiP/oFxixoM44M/3vYGcitmaxBMStztfp9PO
	Ub3Q61fXpRry9yTWGsSG9S29HErayQRk7e9xMq+vYFycm0aqZFtJhwI1v/3Hkuq9N8vTWpbazMs
	ZH14ARN7fFiPP0pkpBDyFTC+Xhh3LYDKExXwYgekBvQWk3oZU0TZq68U4QoznjZ2Es9yk+SZW/O
	Rb+sWbYCAiZNDvHvx2wox2RtLvKUhqXn+YSmB2ZifIYeCfk+WluLS3gbagMdkEvn4qKgl+Nivcp
	hlaINJevTLtPcezoe9UjCB4Kc29uzuMHSTTJb50lrr2XYixGRBeEEf7WBH/nlnYfjK24PVPMKUN
	kEsjZns/WQ8kE33+gZAPWUABw2LG2iTOaUjfD/yuumLHs6FffJ3uChO/Q1M2qb2hE=
X-Received: by 2002:a05:7301:b05:b0:36a:79cd:12df with SMTP id 5a478bee46e88-387520f03fcmr1362504eec.9.1796376324914;
        Fri, 04 Dec 2026 01:25:24 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm6172872eec.28.2026.12.04.01.25.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:25:24 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jochen Henneberg <jh@henneberg-systemdesign.com>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maoyi Xie <maoyixie.tju@gmail.com>,
	linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: imu: bno555: Fix reset pin operation
Date: Fri,  4 Dec 2026 14:55:18 +0530
Message-ID: <20261204092518.690646-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <87y0a5s9jz.fsf@henneberg-systemdesign.com>
References: <20261203104944.17606-1-jh@henneberg-systemdesign.com> <axF8DAZgofjAIUnJ@ashevche-desk.local> <87y0a5s9jz.fsf@henneberg-systemdesign.com>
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

On Fri, Dec 04, 2026 at 10:02:24AM +0100, Jochen Henneberg wrote:
> Just pushed v2 with the reset controller but after thinking about this
> again it raised a question. The Kconfig does not enable
> RESET_CONTROLLER, however, the fallback function if the reset subsystem
> is not enabled returns ENOTSUPP which in case of this driver would cause
> a probe error. Is this intended even though the reset is optional? Or
> would it be better to select RESET_CONTROLLER from Kconfig?

I don't think the probe error can happen. With RESET_CONTROLLER=n,
the stubs in include/linux/reset.h only return -ENOTSUPP for the
non-optional getters. For the _optional_ ones they return NULL:

	return optional ? NULL : ERR_PTR(-ENOTSUPP);

So devm_reset_control_get_optional_exclusive() gives NULL, and the
driver falls back to the register reset as before. I built v2 with
RESET_CONTROLLER=n and it is fine. ad8366 did the same conversion
recently (ee4f8c56e46a, "iio: amplifiers: ad8366: replace reset-gpio
with reset controller") without touching Kconfig.

> But then, in
> case RESET_GPIO is not selected it will silently fail to setup the reset
> controller because that does not cause an error (GPIO lookup does simply
> not happen).

Right, __fwnode_reset_control_get() only looks at reset-gpios when
CONFIG_RESET_GPIO is enabled, and otherwise returns NULL for an
optional reset. If you want to cover that, "imply RESET_GPIO" in the
BOSCH_BNO055 Kconfig entry would enable it by default without forcing
it (drivers/net/dsa/lantiq/Kconfig does this). I'll leave it to Andy
and Jonathan whether they want that.

I have a few more comments on v2 itself, which I'll send there.

Thanks,
Arnav
