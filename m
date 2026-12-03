Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319215;
	b=cs0ChdXn2BJl2Nw+m9109FV8g9UHUxGLc1N6XVuqZf3r2K8+NLI7SXIGgG2LASs7jHrm
	 OeGpCL4LQ75OJL0Uj+u7B887+iit1oq542Wa+oSmLJRS/pDWVwnOgSdFcCciZS9EQHsAn
	 4uQK6gci5i6e9rBW4hF7ES/3ejiw7sO+FVvhCAQ3XvYqczQJmfQ07GeQoB1ndPLBeFsqD
	 LPXGDtQRb8lAlVwKrd4eBWDRUj6y9mxMiyCNK1OqnS/RXdWIlYBQbga9LNWYIhobqlxVl
	 qVN6IL/kSsv1MYKCB0SuIrSRefYkuq2KhFyyMDBKBfAJKNQ7sDliHfpZcf34tfzYDqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=X9SkXSIflOawN3cmSCYDpAkbtmgIKCoseJjajaxAK5o=;
	b=FcLa/ch3BRuZx0qK1wJ2hs8u8GP1ktdGxtSekdNwhEQTFkcILIVRo0xX3OBSgaTSbDc+
	 HglHU6h4xB0tTPWKV62QyQHUfmNFeoV6eUi4CFfi4+pKKGe1NeZuXRpHrFMAEqBTrFmgI
	 2ABvCvO0gtON7mDPxkL0Zn4cusWgRjpAdYeWmMA9r5bOq/plF4e6LAgtJPfpNQ9sqjo44
	 L2XlqWxeRca71kNI8u4z2H0Is8C1P6TSRJ+9krhYQdP1uAjLFAYWAAOwLkVkwPr+pKFI7
	 KbE02EgW3AYobr9Ox/GaIt861uEfYzgbcNpbIb6vQTgarOJL9K5N+Sz/k2kRQBk371Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kUN4Ji4Y;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16822606A686
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 17:33:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16822606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kUN4Ji4Y
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so60545e9.3
        for <linux-iio@vger.kernel.org>; Thu, 03 Dec 2026 09:33:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319213; x=1796924013; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X9SkXSIflOawN3cmSCYDpAkbtmgIKCoseJjajaxAK5o=;
        b=kUN4Ji4Y0karxTz5iqAr9/D+6jhbvAynWWRp0m1olJtD6dlGuuSzeYpt+mvmNcmuyl
         khU89ZB1eckywNgqO7n9vTRGGRdU/LGnTz5WB+dvtRkjcx+om2buhDemCQyRwUBqR4t5
         WzLRtwxgH4EhoHaRXblYrzUY6bfPZOdbtRj/gHx4IEEwzXUOhWhsjT7lxHbDis7a1+hz
         kqc1wwpotbEFZ9l+Wxb12PTLgC/dWdN6SSrflEwzMuHdbpG/8NLijSPr6wcY7akarufb
         ceo1GCPiIyBNEIUBpMJSGidoKxrJZmLzEoWkA6dP3bzM9P2RHu5lJCtJm4CJSv/qwl4B
         reHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319213; x=1796924013;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X9SkXSIflOawN3cmSCYDpAkbtmgIKCoseJjajaxAK5o=;
        b=gR5fdnhyldBg2e+/rtpoComAV+gF12s32qhfe2WtUb7sk92rtraXs2hTWSTeJiq0d2
         zRAGLF8SpeSTWc6cOMJvHNBUsu1t3tHVgWqj5OVFhd0M62ZpqBvJIr/vBtG6mTdayV04
         9jICPYVl+KoNiBn3LmxWAOrk+ypzPIn3xwbZq5402eFOrXbwHDcvmSuRtcW5rvcJbCSv
         +sg3cGA/mye6M5zIPR+nghOa8ZLFqrLHZ+vudlOTy7k+t0Bk85OfZdpxAKkXDsT648Hz
         UZAiBNf7nC+zQCO58uW3E1LRC9l8jtenwgqhzBzAsCtigdQn4DKMLmrJIJUwKqN3pmsP
         7M4g==
X-Gm-Message-State: APuU4Z/LDdnGkjYLQ9atLktjgiZd4yJfOmYfPVyAHcdzFkPzg7BesD7b
	29ys0TVJoF4Dfy2D/AeDfbG1PGTaDM+gaPQgh2NuNqG8sAH+y/7I8sTE
X-Gm-Gg: AZFdTZcUQFJOzna7lJBGgHJPWv4mzpZ0qqevQlK3K/ZgqlEZwKEpOm8RHNFchpaeZaF
	rgTn42A+zWgNi2VMaQ7KhctOulcCn1oq85zNC3qS3EhJlm12RQlabHRhZce1VF2epIncR8c19f9
	4TDVRVxBgFJhLtnz0UeOq229WHIBaKN2j8UeYbxzzAmT9aqPYWAGoipR8MPaMxcgxjC5eMJOYam
	d6WaxYwRk2fMZl8fjAAWzv9NvRDTJRLU27t/YvPaAn6dMYTa3t3JWqvWHoZhkKCa0GDKc1cqJ//
	eQ8N1xqBfEgufuBp0jBaYnaVPapgCM07yVnzLfFx48lEwnml3qlGRRafxnTercVefUE383slpkW
	1APTWvTxgaARgcnuPLKP48hn15yszL5OjO4enoQVo7zF/AmExsIMxUcMI2XunulqgnUtvkF1Ljq
	C7cPz0dUGpAn5VXGTi+YaqSn6+GkY6/iTx2P4asxZCgGMGWuvV/G1QKVnJvF+VrAfmSvRMLOyWh
	X4dzZdoaVF/hDoRMpP0VJzmuvfYfL1WGLBFnAXdFpr/000/cLC5dE4P6r3wfi3UHXAnAjwMb5KK
	21jwqbqDatpwtJqrmD/guavTuHzOm0T6EVifjTkZfPhT3iUQ+FnnqA==
X-Received: by 2002:a05:600c:c8c:b0:4b7:6942:39bd with SMTP id 5b1f17b1804b1-4bb88820e06mr882698025e9.26.1796319213521;
        Thu, 03 Dec 2026 09:33:33 -0800 (PST)
Received: from [192.168.100.235] ([154.182.95.194])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0066657sm74447655e9.11.2026.12.03.09.33.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:33:33 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Thu, 03 Dec 2026 19:30:07 +0200
Subject: [PATCH v6 3/8] iio: adc: at91_adc: switch to
 device_get_match_data()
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
Message-Id: <20261203-at91-adc-v6-v6-3-bfa754299f54@gmail.com>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
In-Reply-To: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Maxime Ripard <mripard@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 u.kleine-koenig@baylibre.com
Cc: linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796319202; l=1094;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=6/D9wcx7kB20KhDkUZTYcYG2A0XHXOEPOcFLF30Hulc=;
 b=HZgHmZbPLMXv788/BUcfkbS4VssDbyI+NievHCrNrhboNUspwB2+HHu4iJcWK5z63/QZh0NkH
 YAgoCrOYu82CiRTCw9nvF3P4jJ09B29O98F+Rg5up1uadBQZGBPVPm+
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=

Replace of_device_get_match_data() with device_get_match_data() and
reject a missing match with -ENODATA instead of deferring the failure to
the first st->caps dereference.

Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index 9e7fa4adfc40..9439eef7b564 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -18,6 +18,7 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/sched.h>
 #include <linux/slab.h>
 #include <linux/wait.h>
@@ -1010,7 +1011,9 @@ static int at91_adc_probe(struct platform_device *pdev)
 
 	st = iio_priv(idev);
 
-	st->caps = of_device_get_match_data(&pdev->dev);
+	st->caps = device_get_match_data(&pdev->dev);
+	if (!st->caps)
+		return -ENODATA;
 
 	st->use_external = of_property_read_bool(node, "atmel,adc-use-external-triggers");
 

-- 
2.56.0

