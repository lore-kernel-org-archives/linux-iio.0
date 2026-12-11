Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.214
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970252;
	b=i8mdD4FkuejDEQEFCVCXEnLSl0Y+HdJQ+M7kV9uVlsblL3SQXBb7y+2Q/4H1wSRpPdYe
	 bVwP+2r7EBnTPJfR5DvNnm52s5LtkC2TEPyam9ppymvGX3dIHk3jxo9tx8OwaKfSd72L3
	 5vB3ES8nQFDX+gG95ap9DO72ensw8Ncfvfi3Zv0pwfRXSR50A3HqsoO9LXTLLHJTLAvoT
	 vRdz1Zx5Lg4+xQOLVdj3ZuTVOrzNNiXMRbNISSeDYujq/Z0Vj2tum8d/WweGoPlpBxGKV
	 hLbuDftUcmHa4ko6OzAv2dcXVGocnh3JUcHnHwl/KuPMQtpfRsncHmTX5mt6Fluy0zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970252;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=tUsTynvn5c23AM1p8SQVPFAdwWExplVvd+3X5ZoCHa4=;
	b=cPU78MrzEu/6OV6d98RwaOlWzEEwDgnTmxCODFH3r1XLrNjBro6/EAZojqVOElGHGoGu
	 uJyUBQao8kUHOeUPKzCCSfKuIjz2/JndB1/41QPiBoSUd3SI7LYOZwbwynCOIaatVNr5l
	 3XnNjmV4MM5HBsocv9TK+EhbzDriuUHcOhM4VWzV19RYnrkx95IpqccXLVRKW7n7QD/KC
	 r7FhszDHWGmEYqc7hBMf24Nr3isS7EkRQL9R1d+UfsHgNEv6pJYo2FLDBKOkwZkthR0kf
	 7nx/uWVxmZ8cbXDy1OlDAscuNjBeo5I/ItPUFeLaebdcQQHAmiYo1axR7u14VCRjWZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gfCnRgor;
	arc=none smtp.remote-ip=91.218.175.214
Received: from mta0.migadu.com (out-214.mta0.migadu.com [91.218.175.214])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDAD2606A680
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 06:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDAD2606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gfCnRgor
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=M+9JWfqlVQJh1jdhxoqrU5ewBq/OM6UEjyp2f9G1gMI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796970250; v=1; x=1797575050;
 b=gfCnRgorRykvbcbRighw6Jd1pZ247C6brXSnqYTAkVEFdmNRZwcbbA+li4tkrZNl/Nq/se8T
 fYB/mN1bF8bjvtc1J5RKgffoO39MNI3+6LscNxUjGUvePa16tZG+eQcnV1QhSuoqWGwFYhZdWeR
 W0Phg+w0Cw90gu/NV8tAhv/M=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f10451734f8c5cab;
	Fri, 11 Dec 2026 06:24:09 +0000
X-Mizu-Trace-ID: f10451734f8c5cab
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] iio: trigger: Initialize pollfunc IRQ to zero
From: Siratul Islam <siratul.islam@linux.dev>
To: Chi-Wen Weng <cwweng.linux@gmail.com>
Cc: jic23@kernel.org, andy@kernel.org, dlechner@baylibre.com, 
 nuno.sa@analog.com, benato.denis96@gmail.com, linux-iio@vger.kernel.org, 
 cwweng@nuvoton.com, stable@vger.kernel.org
In-Reply-To: <20261211000816.2455201-1-cwweng.linux@gmail.com>
References: <20261211000816.2455201-1-cwweng.linux@gmail.com>
Date: Fri, 11 Dec 2026 12:23:56 +0600
Message-Id: <179697023644.4241.1093094121794209048.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796970247; l=1429;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=M+9JWfqlVQJh1jdhxoqrU5ewBq/OM6UEjyp2f9G1gMI=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QBTVxf/VKO11I8gMpczht4crIWbHEnMRXvjD89wGxxKzH/7/idzxFm3pvzSZDVrOhxVtkyQn18O
 y2cjH1h/kWgE=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

> The suspend and resume triggering helpers check whether pf->irq
> is positive before operating on the associated IRQ.
> 
> However, iio_alloc_pollfunc() leaves pf->irq uninitialized until
> the pollfunc is first attached to a trigger. Calling these helpers
> before the first attachment may therefore operate on an invalid
> or unrelated IRQ.
> 
> Initialize pf->irq to zero when allocating the pollfunc,
> consistent with the normal detach path.
> 
> Fixes: 2837efdc7cef ("iio: trigger: allow devices to suspend/resume theirs associated trigger")
> Link: https://lore.kernel.org/all/20261129001728.41b338e1@jic23-hlaptop/
> Cc: stable@vger.kernel.org
> Signed-off-by: Chi-Wen Weng <cwweng@nuvoton.com>
Following the lifecycle of pf->irq, I found another instance if it where
it does not clear its value to 0 in "iio_trigger_attach_poll_func" after
attach failure.
But I won't ask you to change it in this patch. I'll send another.
>
> diff --git a/drivers/iio/industrialio-trigger.c b/drivers/iio/industrialio-trigger.c
> index 1078ffa8e06a..f4bfcf470713 100644
> --- a/drivers/iio/industrialio-trigger.c
> +++ b/drivers/iio/industrialio-trigger.c
> @@ -386,6 +386,7 @@ struct iio_poll_func
>  	pf->thread = thread;
>  	pf->type = type;
>  	pf->indio_dev = indio_dev;
> +	pf->irq = 0;
>  
>  	return pf;
>  }

Reviewed-by: Siratul Islam <siratul.islam@linux.dev>

-- 
Best regards,
Sirat

