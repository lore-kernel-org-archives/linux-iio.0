Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798626633;
	b=mLT3tiId4x49XTDFTu5DJNBe1I7wX3T+7DGRNx+IlmJO+EiolxLgUWpX3cyKFVZcm3XS
	 YjeooIcOCZjEj1Ex1+5Dw3NdcwVaTs+arqdc3BCsDQzBWBO5zRfaYKt7fwQRiCnp8Nd+j
	 EPqDpncfmG0BDAF6gYHEI+8WsX967R/axnnu97NThM/UgZNxZmvhStA8Qv0SfhJF7RmD7
	 Fb6yo48UE0y1wQK8HNBYNUG2ltTnjfRBOCy9cBtN/9HuCSfmxIYyb782BU72AuFhy+zid
	 7laNHUquCNNxXE0LufVXMOfy4kP3cjTQw29lsavX85opwgpy6oS1bQuuLSUUqUfTMLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=F4yFcrPeBWvBMkyijIknhoVnBXUF25VXw/xWiaIK4nA=;
	b=Yp4l6bztt+w/ZkFkYbn/3FIGI/p12s+Ts5QWHEdimg5cKrIOPPOJ8oqGCOoYaKSYH28c
	 Ch6lcdFbpl74fXZM7mYg5dJpCT2GVNYAwZHTyeQcV8ra/73oMwP4Z1wVkCZ+Je7UmAv0o
	 HDbvof3mAmxoyhgZ9qq+qzCwby11SGRbJ/fMkfv7lHLcQJ8PkrnQXK+6TDzKXrNawLjWn
	 qD9vbmd0poxI3vgGRgtGp25WQntw8lpQQB7qCXMDViJPiFsPLj9sGeqbf9SOTJbWK8IPP
	 FUNxf9XQNF6hSw6ZPwfEfu0sEbwUqzAjSDVV+kF9O1RHiX2QedAQhW4BgW+p5/+g17w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0OuL3sgK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB74606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 10:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEB74606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0OuL3sgK
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c568849c81so4704043e87.0
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 02:30:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798626631; cv=none;
        d=google.com; s=arc-20260327;
        b=sWWD14rdC+PYeZeVE0kqH8gFIlGxyrN9okkaG+bcxtF6JSz85XnmV2QM5JF2RW2nlx
         ksw+anFNi8/C6qJwr+D7hcVDVH/mohQH51fGZeYKXSI20DVtNKtBVP+Tqe81zZRoulIW
         LVtS+Q0R1PHJ8iw+FgkWgkwP/7QOTPC2S1oW5QdzoOvq2pQaQQ1LKWshhIi+XQGRSEcJ
         QUfi1x0CZZwiG+bXv2pWLe5PnxL7nPFFp1zBTBwA7ahJtMQMnT8jocAhk/YOdHrelekN
         3pmfKXeaRXYTVehPNJJg2sUi5Rgx/MQmYkl618Z7U9pU0hAdF13QCvQCvJP3/f3oQUY+
         U7rA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=F4yFcrPeBWvBMkyijIknhoVnBXUF25VXw/xWiaIK4nA=;
        fh=lAhfJqPXauc8ZDbTa1rbpNYY1trE3BRazwEhs3i1Hys=;
        b=FAvE12fh9sKki1sU3P7LbmQYJF4+8y8bhkKVuTvYZIgryk+QmupCHYiP0ljqCBBJZN
         hoYAsfHljxIt844MdHZDtjw2ZREuNPJ6huAKtgB7j+emwa0YgAhTo35UjyT9T2fGtAtj
         ndg2wyhsQWVv5CEEHxF/BWJ9YKEkfaCnWCMruc2ND8rcb7qoRIHN5GYgCxFEC4ksArsb
         kK28Eoj264FWbPoD6W6mKkscHHqkhvtH0AlRPFD2YysmwQD/djtAeteCP3eLFPLcD5AM
         hGXL3gWW5Ev1jwIHkwmfahZN8NIGO/DMnvbXZKygtgJfxozGnOh4vYwSbSigKSdFGeFK
         O4/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798626631; x=1799231431; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F4yFcrPeBWvBMkyijIknhoVnBXUF25VXw/xWiaIK4nA=;
        b=0OuL3sgKuJ84k8Ki70zkTfcBm37Fa1Ui0I664nux0RmqfGMFcW6icKFmk1guli2tkT
         pEZfSsraUM5qV3XpmI6b/XTgDaLjqYBOj7K/jWPSuyThhxoE/YCEl2xWruu+xFi0EGmb
         vCfeS7UR2ECdBqPsM5EekP17cZKg4qTswJPxbJrvwDYFNTn177CP6OfdgfT9MLB2V2PG
         MZmsSVJUHhrjMlGno9aV2TsvTVtcELFdpxqCW3RpqVgyRklaSjaXoXvK1bwig13NaIGd
         eFZL7/gowEplGhMo5Zm2CBoFI+sdsWExYtjiPLzQoo4XbKCBtQbSET/Jz7Hdy6Bz22Du
         sB1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798626631; x=1799231431;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=F4yFcrPeBWvBMkyijIknhoVnBXUF25VXw/xWiaIK4nA=;
        b=WXbXl2MRL+F894UvTfjsDYe1KF+H+YL9ZGo5nN43f3asoF+UM5KjWqeBajGW7ZpKci
         4R7MgwuIJQabV/ZBV7j9KlWaBaWvS8kkH5X+1Rc/ELLq3kpPZwPufbXKQOxI9ZfcwmpW
         xlupNBZZigw2njHNjMNMrOCj03pTxo6KRROc2WKauziZrBkZJnWDT0hyf0F980BBkSgb
         FBr00Qga7XpT4AnSmAFLHqlrUPVcml41XiTYDiIVCZOtXp3YGxoTccOnPYMrQ5Xat7L/
         SAZA3RP+fD8UwyqgW4GzmwE9zpiXNa8yr9bScRHf4z137QKDYFCnXOCggBSVZA1LixgD
         bFAQ==
X-Forwarded-Encrypted: i=1; AL+hErGD5c5E2jVKohvTBEj4HwGnYLF00f4sdVuauky2IbEsmlqqIdVyYOespKQ8IGYttMOpoP2lXDhzo2U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHW1Fc1osGgnrF20sx04YtRLJF0nPbNjT12i9yLFoNsLhdFnlEs
	Gmst1LnDB942x830MSBXgk1keMDH3B+r6IOLXOtWJo9P0LW7L/uvelBPShssjYs7tuL/mr855U0
	FSpHOqrQth6vbCk7VCB2CrxkGfP9d4C4=
X-Gm-Gg: AZFdTZetLW5P/S6lLucNKoYH6yRTi+y7MEGirmQGrfWHUbDuKMm20ixYtuWMP7Wflbz
	Wt1CI0fY85NTq2XLmVH3jWbXOTyCCSMughDe+jnW2rFcRLtlTUInD/GzCtAQswIQa8Jbr8bvizn
	8AbTbwPs3moONfQAHseOSQh6uUBNsa55PbQ8qzdZnM9OoMgl8H7HOVbLvsU7h462dRlU8mmIko8
	r1FtMoue90g5MjXaQg+Qyuh1YRXDBYilUTCmnN7ljjrhO4TyJWgBo16KkXu7sR0a9kCP3z9kuzu
	oY972sUdjIW7WFMQiTfn35lELhXcZkhkB+L5TsGui9NPeSBeth4T6/WbvdoyPAmYONYp+cNM0uD
	pIdhsGSG0/WjdKeV9YWsSbuzltV0hK3681+RLOcDC4GPlBmaRKafPPSI0Z5eSAIgi/e+RH4RTr7
	wuQVOKN1kWrw1A6YZyGw4BszqRz36DmfmhFmStKFDwJpUcB36ejDL3hhHuu44wPg==
X-Received: by 2002:a05:6512:3b89:b0:5c5:ca15:9a5b with SMTP id
 2adb3069b0e04-5c5ca159d5dmr5985084e87.54.1798626630572; Wed, 30 Dec 2026
 02:30:30 -0800 (PST)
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
 <20261230042634.107495-3-zichun.zhang.dev@gmail.com> <e4f876cc-4553-4976-92a6-2d782500aafe@kernel.org>
In-Reply-To: <e4f876cc-4553-4976-92a6-2d782500aafe@kernel.org>
From: zichun zhang <zichun.zhang.dev@gmail.com>
Date: Wed, 30 Dec 2026 18:30:18 +0800
X-Gm-Features: Aa3M54ox6YiHV6752F-4hIZzJyAzd7voSS2SDD4mkne3hkshYGRXeXPPaEh8jFo
Message-ID: <CAHp7He4gvmtVNfM4EjFLkKVMXT31XkLM1r0foDxkMOL=a_dP2A@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] iio: imu: Add initial support for Bosch BMI423
To: Joshua Crofts <crofts@kernel.org>
Cc: jic23@kernel.org, jagathjog1996@gmail.com, dlechner@baylibre.com, 
	nuno.sa@analog.com, andy@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, linux-iio@vger.kernel.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Joshua,

Thanks for the review!

> + array_size.h, err.h, bits.h, types.h, asm/byteorder.h

Agreed. I'll add the missing includes if I send a v3.

> Could a regcache be useful here?

I don't see much benefit from enabling regcache at this stage.

The configuration registers are only accessed during probe.
During normal operation, the driver only reads live sensor data
and returns fixed scale values.

I'd prefer to keep regcache disabled for now and revisit it when
adding runtime configuration or power management support.

> +types.h, err.h, delay.h, array_size.h, dev_printk.h

Likewise for the I2C driver.

Best regards,
Zhang Zichun
