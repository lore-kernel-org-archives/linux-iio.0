Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797122005;
	b=QeU0m/cNuSYynJ0TYc4MmyahH2e06NryQhZNg25thDC/0L64OcBba1YkBtL1j2ukeSXl
	 hZS6K4VhAK94Na/wHu5bSE43wRLEXiaoCQBvpS4oik39hKTtGdTIVt05dPVq9vkcKFvTd
	 K0EhkO5n/fiYW9GSy4A7yEw0HZjYteeMbYdi3CpvQlyuRln2RKuvLkiopZnl9L2auq0NH
	 EzZOPkxYM3SB3gFASRjGDKETasDHDKffz1jsOMWbbRBuU/BhWnDd0aVZi9CG8XvT4z9gb
	 klGKMBiotXeC4iGLLvk1BifEso9ivkLiwEQZGvf0nyedJhGrJ7ljszEFgvtnrtnqqVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797122005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZeI3q65fSOPXaLFhesp8Z1SwQtJGaNd0weHqCacC7x4=;
	b=OEDOC9RWd/1wl9zfhTgXJRqiNSb15yozqoHUynlq+vcD6kl27pZv8K0tNp+mGgboA3Uu
	 LXK7ZIcCIYIphILK9EiT3n0fZc7fVkzOIV1rBvvPlDZt4u28Ily6FWJGJxzxeIpYWvCVu
	 xhf246rwI28iOG1XYiyiIw1uTNXAg0+rqzmmkEvpoYhz8ofPvNcl/+uAR2Vjb2gl0Kwoe
	 GwnjntNXlkZfrEzj6VBmXUOnfsQjXH64ASYnXxO9qpDH+FnV8SP6R4Qt83tOAsmeNYyfM
	 gmtuDp0xA4kom8tIivo4VnOqddHhAjeZbEf+6dCMsfV+uLyQQZ4ki636KiOPsZMhFIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="a/3zn1UB";
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F1E606A329
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 00:33:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47F1E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a/3zn1UB
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b62e916f9dso296691c88.1
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 16:33:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797122004; x=1797726804; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZeI3q65fSOPXaLFhesp8Z1SwQtJGaNd0weHqCacC7x4=;
        b=a/3zn1UBHFqSdo4jud5vgxPot95J8GKjB9BUSfis1+3caW9iYJncwqXiMIdHYpgLd3
         FSYfxnUZab8on1MtJ0QUALQZ65fZYwG36Z6N/ad3EU6YHNbHgyNrM1/NV7XDPBPLHZfW
         d9rQASN2TqgoPuCMIZEAAfST5jtWRrxAXXZc3cpyMTs9kFudmBClgFzQYlN73QI3YZ0r
         SrGtpdbt/gq0GZKZPLe1u4+vcaEEm4JU4OOb9XtenFiAV8tDpWMNOG6hd0ZLLBSNkkom
         TRCGydCLBSkuxb112Kww+789i11N4gi6KZxGaY9szr7k0ZPlVy5BfSzsIlsIJD/uJiJD
         1o6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797122004; x=1797726804;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZeI3q65fSOPXaLFhesp8Z1SwQtJGaNd0weHqCacC7x4=;
        b=Z26yFz9wzG5ePYKROau08rp4IIRsT8JOOvKPtVtVlsDktrEOoLsLIyVnkCQBCfD5Nx
         n9zkngxuJ74Kz/l5qdALkD51wIoHfxP+RI1ol9+w2ODaMZeVznVEw8EZuZ3L4rSfPi6o
         Q8BKg+0S0QVcs/62T5tVoRygs82kcoIAPFzHJ04wAR4Qb0IUYiLgCQufh1Ddtrw0X2DM
         45qJKS6jDtHuEiG7TMsc8Vp2tCGT/OTC764LpxOSDo5JucVkUeWoZ+g86pNc5yErmCY1
         YMw5tmz7X2dJNlcDzSvbbGGkzgpEcV2pElwggLKImUbZeYwLiHLKwPd+zvkET5OglZNm
         fXYA==
X-Forwarded-Encrypted: i=1; AL+hErGf7XGedE0ZXPslbIyuuVzVkTb9AmZhPpJC4H/hHz/wqxtbZlqJA8+K6w/wDekR4gJkbS4Q3ZNs7ZU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ne16SMN7bth5qbFwqCI/mkIElwFFAW7wpGB8zRkjbk9OKOc/6
	LvZ4mk8KR250t9a6I9TOSrT/x4ReBm98XF0OV0g68dJgflgAiCDRgizJ
X-Gm-Gg: AZFdTZe0q8pUeLqpe5WyjHajk27aMzU6y309mI4GfO6uMOOCbOhqWykOvlwV6GdcQ+M
	xJuRhL0gm7IAPRPiqWwHbGtWI0NLDJuCS9yOfZU48z/EvOlTkHP9JPTQUM0xAFKrV+D1k3c1K/1
	U8xeKyX8w/I37oPv/PA1RawyfA0ntehiq1Rdb8sHpltQKUJdrfD+cq39TiH4wBCUFVCT56BSj8P
	IQjAKILMAraawlpPb3k9lUsUSdcbkX7eo5ITNk2GPJwyDWj9Mv78zJZ37NezQddBKw9wMHwPqJP
	hNxFQfl5mKPzxhqhJlD/Fa0ffURKdLz7Pe2gcYciu0GwEeSTr+leHFyP7247hj6Mi9ZO4qJPvO1
	MXvm86FQ1fC3fapp4nSeTVg8MjmDLY9JwqpUHIasXIsAwbbozbaoCSHhpPNcJ4EkNbU+vC8oR6P
	Cdt2ls/87Az8fW+6uBmf31McSB6NbC3jYhRqxdMRTOBLSOhU8CncmJWHOHgo1aoIYGh9JVagXMs
	QtIv7scKhEj83asUb5tRLN+iNt8PP8o+YYNc+OF357uImwid1oA93WaRXgZNyG4JKm1ChzVdU5M
	BuS3YmBIZOX5YuF1j9eHf5htKdJQMHriSFzGKTsIDreLCN/k4goXQivu9RvtSuhxWMi8K9uV27G
	BsRXaASgbP3d/GC7DzoKZuMRM19JyaWIs5ITpzgsdBl/6xyd2f1KQEg68y1vbor0vowZP7c9ReV
	4lmdDMb++8FnIdwSuZYoy4Wvk2TLQSlBIVFOU/sQXA4gsUaVr6UBUx0sfw058XxBI=
X-Received: by 2002:a05:7023:a47:20b0:1b6:15cc:b81e with SMTP id a92af1059eb24-1b62532bd9fmr1393417c88.26.1797122004461;
        Sat, 12 Dec 2026 16:33:24 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.237])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622123a51sm11449084c88.3.2026.12.12.16.33.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:33:24 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Jonathan Cameron <jic23@kernel.org>,
	linux-iio@vger.kernel.org,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: adc: npcm: initialize the wait queue before requesting the IRQ
Date: Sun, 13 Dec 2026 06:03:12 +0530
Message-ID: <20261213003312.225414-2-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212034854.2883955-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212034854.2883955-1-yuanfuxie@stu.pku.edu.cn>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, Dec 12, 2026 at 11:48:53AM +0800, Yuanfu Xie wrote:
> +	init_waitqueue_head(&info->wq);
> +
>  	irq = platform_get_irq(pdev, 0);

The fix looks right, but please put this next to mutex_init(&info->lock)
at the top of probe, so the basic init stays together (Jonathan asked
the same on berlin2-adc). The commit message can also be much shorter.

Thanks,
Arnav
