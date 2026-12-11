Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969273;
	b=SQSyRjVeXGaV2pGnygJY/Zv7jHb7Qa1auYSqwk60UgxdIqVoTOK5X3UTpU6hwB7tpxUK
	 okjcM/hzkHfEq9Pbpil68A0da2vDkjJgKHYvmIOZzmsTiuKxV4BGN3aiAAAKSL4g+dkHm
	 +jjt4fXj7mcbDyEmXm6mBeZ2K98yESy0VzIE0ZBO+cAwzFMCJH/5v6MQvMlzmjZpM6nhG
	 DbulAAgCNl7+K+Os8RRSN1Sbof+Lb9ixidhsWzNj5tn2TntyAB1tAIPzvps+dXJej5vmx
	 NIfNwboms6mgfjuds7AKORSoD1usoLvipUViOjIWgPljjrP5aPKg98dWeyU3EXfQ50Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n/o+KdlAQOdJoFsrUVk4Pwcg9WiRwxYqGqB2UYDqVSg=;
	b=Tv/njMiKPPzjYGO+W/6K6eX7d30uFVG2AmJLAolzj3GcSYNT2Qy1Vg1SivWOw9XWwk6E
	 YEiJXjaB4Dw0xcbDpDClNy8V4tjNA3fgZZ48M+UKou7Iov2KSbnanz5KsNH08jFqa7U18
	 Qi8D+XT+H1g3LJ7/WE+ThUhhVYKFCzLpVWWoBqMS+egeShLKRk4QpzqwvlsyCyns/2a8g
	 X3mJiALWHNQSJd6hyLclO8Jn2bG52WPy43kT78L5KooG6IRCQz++D58WbIndfw3HrD/hp
	 JBlmiOPcBGNsgK4LUPz8fU8+behyKldJ7Khyie8kSrZK1zT4UguK7fy6Gmtf14/PJdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hr95Ob6M;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE5F0606A32F
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 06:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE5F0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hr95Ob6M
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0213202fdso3040215ad.3
        for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 22:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969272; x=1797574072; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n/o+KdlAQOdJoFsrUVk4Pwcg9WiRwxYqGqB2UYDqVSg=;
        b=hr95Ob6MI5mgOUki5LGKi+PparYygcRH5Ac3CvGtpRIO0Y1c0vZzeXnXsTC7fPBthc
         SHxc9rWr/OY6jieUlEZHTjP4DhAj7lGkKQwVRVwgyfHW2/iWd/uYiYYBo3g5YpJ90yCa
         WCstE92fNBs/vGa2YzwxulXAH2Aj4srv/n+x14MJxX1XvtbAPt6YxuBpWhCNjlSzarOs
         9np/ksSBxmzBH4cPIuSatEEXKo6jHxNUDPky+WjHM2+KDUWC12l+P/wMpS+cefkWpHER
         zeEQCAFzyiD9mdv48ZpZN4cm+gkyiqDWVxLSmPlj7S7yKTvw2qV53VOx8tpAHqWQL/8T
         JqRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969272; x=1797574072;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n/o+KdlAQOdJoFsrUVk4Pwcg9WiRwxYqGqB2UYDqVSg=;
        b=oenfQbY3PCnHRKhl1/TTAWu0FFY6r7Ip/sVEyhq0C4fek1QA8qqOYUXf4liu8watzs
         sY+WrKcEGIADZQ4XT/H86MXcQBEEjFjeH7v2vofLvutdtJRx6sbCXlClEP6TA7YN2LjP
         bRC6VEKF8k6VKxMW8RXS9aPB91t2b+Szhto5ZwVlUmg5ZAJrkDDsYHc4WHRARSrDT80H
         tn0bSc5JXir5rVjD7wNDuChSPv+BgO/yKsm406EnVtQ/0IpuxeA9Iamog6YV12gPSAB9
         2UzSSZ5Z2XruYehThVP+4vIUVV4Pl5wqFQYJLT7KI1jguR6wR5Z60tA5nAErhD7stNBX
         VQfw==
X-Forwarded-Encrypted: i=1; AL+hErFL6tUnt0QsHpxIIKCCUqiIeH5SYEn38RVXyTINfwnoI2Kg2UkBLSJXXPDvD0ZFRnuaikZHk5s5FXw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7GvEvsugRwnAyzsvHuQrAunzKgFg6BYnR18nZb0cTVhkc4pD0
	4mfI4+zOGtE/DxxzNJ9XsAyPrw3XNsw3kv9E6J6WuxpQvzeTQoRNVtWp
X-Gm-Gg: AZFdTZf/dfJRfu0rkZ982CIJbDD5UbrPQ7DykD88DTNW19j1ESlMV3D3teM2tFwKZLM
	cPkUMGGZeOTle2+ma96vNsgwXuTKvje1DNyERWQBkJmYLCAZij7pHqR4gGLgRuV8WASPtymbMPP
	4+a5iSEOgWRr1uLoi9nIgGuQ4HGq85+AEvLs5q/vRH2IsTt9WhdT1tbFoSbjxhz3+KjsnVJ7qjD
	sV8cPI71aYIgzphl+vJkK5Cd7q57KhJUXH62zS3Wresp92dKhxFiCrp/kUvTGteM5tW1kCLlVvv
	wM/HAaK5vwmT1sKr5kSh3g8X9++w6wvME8JJuj9sSDzR5ZwPWvnP1um+EaBRG7pzH3REvRHIHzR
	3ezyDrBh3gVUR/y7yIP212NFZdYXKdBtbxIE4BY1bAyrTW9+ccPXH8aDouRBwC9YFj21IKD9B0c
	zeY0HHnBOmy19jbdw6QfU4ByIaWutnMLZilxKSoa6r31iWwXkZDR7J0AMTjDKt8fVtIFe0K+RTO
	UEazU5N487wlPF9IeBXIA5+O299NZx/AnC4F4Gg97LItp97kVORA0Okn8v7CoHznzTmzlQT/j0l
	ZnQogitVMTKtidrREDS16VlnJogBY9f86TTPR3MuwcSPQRyAwYGmJ6BZZyO0ksCK0u/X2wLNXe/
	+4A==
X-Received: by 2002:a17:903:144f:b0:2f1:8f60:3b88 with SMTP id d9443c01a7336-2f47bc838ffmr17543875ad.53.1796969272141;
        Thu, 10 Dec 2026 22:07:52 -0800 (PST)
Received: from debian.ari ([47.30.31.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d976640sm8705945ad.18.2026.12.10.22.07.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:07:51 -0800 (PST)
From: Archit Anant <architanant5@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	andy@kernel.org,
	nuno.sa@analog.com,
	u.kleine-koenig@baylibre.com,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	joshua.crofts1@gmail.com,
	Archit Anant <architanant5@gmail.com>
Subject: [PATCH v7 04/11] iio: adc: ti-ads1015: return -ENODATA when match data is missing
Date: Fri, 11 Dec 2026 11:37:08 +0530
Message-Id: <20261211060715.22557-5-architanant5@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261211060715.22557-1-architanant5@gmail.com>
References: <20261211060715.22557-1-architanant5@gmail.com>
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

When i2c_get_match_data() returns NULL, it indicates that driver match
data is absent rather than an invalid argument being provided.

Return -ENODATA instead of -EINVAL to more accurately reflect the failure.

Signed-off-by: Archit Anant <architanant5@gmail.com>
---
 drivers/iio/adc/ti-ads1015.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/adc/ti-ads1015.c b/drivers/iio/adc/ti-ads1015.c
index af3ba6b75c410..d18a2ac1205ff 100644
--- a/drivers/iio/adc/ti-ads1015.c
+++ b/drivers/iio/adc/ti-ads1015.c
@@ -974,7 +974,7 @@ static int ads1015_probe(struct i2c_client *client)
 
 	chip = i2c_get_match_data(client);
 	if (!chip)
-		return dev_err_probe(&client->dev, -EINVAL, "Unknown chip\n");
+		return dev_err_probe(dev, -ENODATA, "Unknown chip\n");
 
 	indio_dev = devm_iio_device_alloc(dev, sizeof(*data));
 	if (!indio_dev)
-- 
2.39.5

