Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573309;
	b=xw2XJmo31xko6MH+lOCQ8wqvlNj9n9RaSHrrh8a5jXo4tpk9PGMsbhVAdcFTmC4DPJvV
	 VeQYoduS66CrF2o1+a23Cc7jyu4+iIiY0Pl6rrk6O1JB6TFEf3FUk+Ecm06n+Xflr3zg2
	 LLh0kzsoMcTRynRhQ+iVA7nWUKABzcXUjcDpXucOMc+Cp2m+qlX+doMXBZAzIhL6fFh/k
	 BxPw1Sd2mb1d7h9OJxORRtvMUTWdgkKsNxjWPh0xmERuU+h4ZeFnXakxKbZcFn24TDiyv
	 Znmd10h9DONt1tICP856+Hw22xXCzzSKAyTkU8QRzPeUEL4P4S1IE9NmLWOe4Rqm/eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=z1nzDbGti3Wmg53FQ0NHWdly2eIgJg7tJVxSGkW+huM=;
	b=yT/RtncXFlyySftEFQjNiA7tPJ3aGWGX8p485trYwLs/6gSRSPb7sQa+ZYOHwDuHUNZN
	 JmALzfbXo8hMhjfbQA/QutuZYo8lT/BacNR2nmaxVQsaAC7xOhZrEe17YMbsyqXH2d1YI
	 9GOP5UFoQTFsjwtJlF/f1FNS/ZQuB4rtbPoAIl4aMFjEu+gpWXkODxh3TNEnj/xEJYNdQ
	 J1uzFRHbdGsZEROnbVkWztRXJAmhwSktVIjaVsYWZKrTz9LVKNjHH8Fd118wxqYhsFOhD
	 HjnSK3SrPSM6t1KNxb8v5kxWj8F+vh/Wr/3Z/4PCk96Ug5zn7KXGeQ3zcDRS/HnyNZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDIEnRhS;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 506B5606A31F
	for <linux-iio@vger.kernel.org>; Sun,  6 Dec 2026 16:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 506B5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDIEnRhS
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-170135e43c7so6530318c88.0
        for <linux-iio@vger.kernel.org>; Sun, 06 Dec 2026 08:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796573308; x=1797178108; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z1nzDbGti3Wmg53FQ0NHWdly2eIgJg7tJVxSGkW+huM=;
        b=CDIEnRhSMH4UmR90Zckx61d3cmidbaJ623CJb6oxp1I21ItQj/PZ+g1UCOiOHg3+Uw
         oPgPBqnKqlvWznYV7SrvRmSf6a8Me3pWQHDrpNkdB90BiZLl4Hfg+TGI3CFCYdkCOWTD
         znvyyxSd2WHoa+I3RYJxqMMKP7U52EhOFOXuAauSyNigCkc1Kw8Vmb03ufOSkJEWx+iF
         +0GYB9hHOdOFxjHm3SiVvaZaClqw8UaGc2Y5cTJr6nsXqrReuIImrkwLuccQtpfWvtCL
         wzoCP/8mqUwqsmHIQukKcOGd4dW4qhy5pTGlB3sNf6dcZMJ2sU3ubypc5zsDJXTBcSzg
         NFjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796573308; x=1797178108;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z1nzDbGti3Wmg53FQ0NHWdly2eIgJg7tJVxSGkW+huM=;
        b=q56DaxslqF9fWU3AlVepyoKJj/hz6iQrwY9QyFnAWtXA0+D5QPbCL2fLff0SjT6QJG
         Oo7VCVlg6bfUl11MP1LEdRvumkwF3ifpTndTwM4YguUv/QNU7Z1lW62fzUtLPRy/6EKs
         yI1KvW/PHOPh9y7UGIXbja+KdGxhjhGmBPQ+1dJ9R617obx524Qjyvx5BJEmkIabZcjj
         qTJnv72lZQTdKVoH72QUsMkomyypMLKbvFC6TyXcWXtjRGdKQ0oAecc9GH9K+MrApg3u
         X2NUOu90lcysKawEQH+p4hX8Ft49Egv3Kcoc3il4AAbLv9SXq+KYgnXVYcRQR2aPNcIP
         KJbg==
X-Forwarded-Encrypted: i=1; AL+hErGvozraGTuaQyxUkTbAQmI+KttR/gLwTgvH/QRpvLSsAWoHrae+scuoxC/hHqyNSqaawR4DCmujBm0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzDA8v80sDJ+srlLfLguAYpW8v0SJIi35tYv5k4pXGj701cL3c
	Z5l8OB9Da0QvhvoXsVfV+dU1M7ZSlGh6M7aROstj/k3LtkAl+V1w+dPy
X-Gm-Gg: AZFdTZfESW5e5PKkgQ+uKmtAtI0xxIGEcludg4Dp8Q+HOd6c6JTptU59rcB6WxWH5yL
	EEg7c41Sgs09w0DujBOm1BAbHJhvzw6/48p1hlcqcrfT05e6iyzLaFYvgzPaszBsbmY46lbewOA
	gXDFZ0r0YRbWvJ5GJZ0/TgwVxjJ+7urWgBK9zE74/oMj3z52xapq0k0Ji468p1Puw7rL2+sv5HC
	6+063BDz859SmO1yzLYzwR7bpyAdIv1oC0YgN25nv/yT4sp2Ggg9kO6aT5wXuv0637Oy2tMDQiv
	IV5HeowAHT0PsK3GkMQuM2qiHLrtwZ2gNVIzn4aFzJsJV1GFUSJha8+VHPggi7qN0lWI3vOpH4N
	XDE7nV+XYOkv4jYe6o72LBsQ91iOGMzhxqsONkbPYLtejjKA85uVVEto15EgbQe3RC1TxiZRH7P
	28VCgSVHSa3+EW0LrbBQyk6ZEt7CIjGrLNCcZFQX4kW4IBtlIcSZ1zJ59l5eOw8dbxvVmEoHt8Z
	/Gul5ElZPZTH6soST7ZY+H7Rx/u4Z/D2Mz5Uw3QrByNwcRAKoa42QTDpIQvN4h4qvo7LrMjiDvX
	3YEYK32QbWkj6qF/IKVDGwYwnlaBc8rOzK+Ax78iWeRaEjXLojBntRRjVq9rmirOn3eE8HL2kvj
	oPLzfJfJdCMW1gvbd7+Rcohtki57V4m4axQsWqvFsYqEP7KZFTdvAmT0g8ipDTbKDK/rSg2xLQw
	i16/Mtfskan/RtGGWoU8LbvZdxZbomWySM1HHua6dU/pd2fA2ZBbIeJnGDsD2xrbg=
X-Received: by 2002:a05:7301:1604:b0:386:bc42:b5bd with SMTP id 5a478bee46e88-38752130265mr8673752eec.25.1796573308403;
        Sun, 06 Dec 2026 08:08:28 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm31426791eec.15.2026.12.06.08.08.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:08:27 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	linux-iio@vger.kernel.org,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>
Subject: Re: [PATCH] iio: light: tsl4531: Use local struct device pointer in probe
Date: Sun,  6 Dec 2026 21:38:22 +0530
Message-ID: <20261206160822.223756-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206113424.94257-1-vineet789thakran@gmail.com>
References: <20261206113424.94257-1-vineet789thakran@gmail.com>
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

On Sun, Dec 06, 2026 at 11:34:24AM +0000, Vineet Thakran wrote:
> tsl4531_probe() already has a local struct device pointer. Use it for
> the remaining &client->dev uses in the function too.
>
> No functional change.

With v3 ("Use device-managed cleanup in probe") applied first, this
leaves no &client->dev in probe, builds with W=1 without warnings, and
checkpatch --strict is clean.

Reviewed-by: Arnav Kapoor <kapoorarnav43@gmail.com>
