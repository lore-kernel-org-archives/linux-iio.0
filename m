Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319213;
	b=LJDl8ruKUD3DmTOgWtbVWL9LzIB5E4zaGmINcEM0EV2MUA6elxkuH/xUraadPkxXNXGJ
	 0yDRYDA47nNeoKq0v6fV9CFDsbbvMYyC1XU8hBdlZWGB0P8j0sYHgwQCbMNY3TUtdSl5G
	 izgwhfkwwQ7c16RIAHDreNjAzJvqNvGb8VSJg0KUbdgzR9alT/5a8t6hY12RyS4/UWyN9
	 mX/nnO8rs/Mae4oGvlTZ3d8ekkN8jP2l+yNJ4ndyynYWV5mFrfm2r9sagIlnXDuwKXEZl
	 VJQ8IloBoYf50QU9qHbR0+eoam21ArG3wbyVkM5OI9O8B8UOinQOYyka3rprPLeKDUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=wNqCrKfDeVMf2KvCc+Tm/YEBZdLYDpw6QNo54GsfyCI=;
	b=DbMH2D+oj4STHGYvRyxVdjvTCM5cxWqCOkQq1ilIXM3nhcN9lK5l0eqsQhgKHxW5bWf6
	 NDNUtKFSDBfOeeLM0cYwn9t/QfxPFbCqaD5SIRoD3fTzmt0o7LL7GOSVrVOzwucdH/SzL
	 zqgxrr6ceNKBLMiVEcKaPaRHoJ2lwmJvW35FZmoWd5qA+QcIbNt2QuE5VfQxYPugkUZbA
	 jOiWTtyu/jlUSZ2sPdymmmOlb1msB5jaTw6zfUtY5+2hkdiILeGzq4RH5O+SDQsqASP0+
	 fV+9UrCB0cb5uDtWGBmDpEW4RsxI4D8u6K0HpfK5tdE8af05iA0ifhnWtA3nydqQwYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLr3KgjF;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3D3D606A68F
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 17:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3D3D606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLr3KgjF
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4b467581b98so117615e9.0
        for <linux-iio@vger.kernel.org>; Thu, 03 Dec 2026 09:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319211; x=1796924011; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wNqCrKfDeVMf2KvCc+Tm/YEBZdLYDpw6QNo54GsfyCI=;
        b=QLr3KgjFQXWzu8+BuyDxMSWl+mMZPlJENAZ+7AaT1Xz5Mnyji7uXmWv68ufgTlfnCe
         a7s3o/3svvAIhLV0UbhrsVQHF0rwDW+zkkTBDAs7paIB/J3z+Vxo+4JzWQeUoBfEnxC5
         xMbP1+cJqsXXTWFb7x9Y5LtwW00wps7sfIxUqam3VEZXoTYmdzawBCzhXouBcy97ufgk
         1qAzXjCFXgyLFCxG4DEkP3yPun1IXpn6Ng5jgxfD1vkuKhZdjtvNG6f9FQVReL5k1ymr
         QeTFcNJ6L3PqnDrk+//hutU60kt6ZG1zeHqBOZTAbZyn9ZqSA/IB/6DxL0v89kjHBsAk
         xMxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319211; x=1796924011;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wNqCrKfDeVMf2KvCc+Tm/YEBZdLYDpw6QNo54GsfyCI=;
        b=K/6/OFiQB649iFvKHXO1QgPh/yCW6cWMGEZsIAzeUea0PfUxuSRDelmGMWaLn64jiN
         SD19ldDakrfITeowQjkBBrZByaNTNdbHP99t7jR+HABKNxmdUff8GWELecoxuBK4nHia
         rVxx6UZbMU+gQRa4MM6knSfC7LvhXNuJ+caa9jcGbc4a2xcEAIhPbz2FrqZgeH8k2zpR
         14PQgEalKf2IvL4jOxZOLMixpfYJzigAWQ6bxaA5qdJHs24BsTpSFopdQW5iPajngQyd
         1Zs0jjs1wwKbmyK8VJ3/kyVK7ipoHNuzpTpLhgZpaKuCEj2GXPVeHaOQyEi7NevIda6K
         hXAw==
X-Gm-Message-State: APuU4Z/cy/DKMq7BiBwLNjhpN2o6SDujHmBNnsdnk2r1E5v74wqTZyTx
	/zoPaiOicujDDDdk5YY68ZOOHFq1QbdR4iaMXf82ZNvzbbPGC2jDFRhC
X-Gm-Gg: AZFdTZe5YsoIJFVki/Xtj1yy0e79FDpPdHGAu4IA8LBHwQ08Vqf/qrXEyVmcawCrT85
	4TF70FEOCQUIXhaHvi9tvZ2bvp5Yrw8G0DtTEhUE6lz8jQe4ejZWetcJR5DDBxW5aDZqtvo0Ni3
	imG4qMqGQy3RT+KccyW/BnxhEoTWui4YolEk5gldYNAssgdW/LBtmQIA9Tx8RfYm5h7yIvs7aIM
	mamK5yu5iDQvnZwLllZAeaqxi2EfCVzwJQ6o4WtHiFnaccGuHRw6G3Et9RSlXh6526EU4hniyhS
	mB+aatMEDawRmj4Pff7A1Ujp4rV+e+Lz3L2Pr8eT1P82hWnW9xul1IuJrLwey3E4iQNEbu38wPY
	2jUGNcr7Z2V5x/wUgW0GM2vxDyw4dgz4iHGbrR9zCQ+FtjoU0HURziUW7xygwFYHUSpDLmSmRZZ
	FInJ3jrljKAI1MgRiRsIITVb+CrMcLbJQzM1lcBxbz3YAgDdD2EMci3HQxCILhlpZk77K2iwZaJ
	Fr3bdg0NwNcYPb2QVdt+OZ25kCYi9gsoeetCJ9Tlh9PIh6el1ZeqakMUFNtTKJYwDvEh56Nr4qO
	hIEPWWBG3nSo4aXVvmQFwru8iEJ01EUnu4ZtMYfygxe62gYdAPmH
X-Received: by 2002:a05:600c:a55:b0:4a1:992f:d0e7 with SMTP id 5b1f17b1804b1-4bb889234a7mr837953805e9.16.1796319211177;
        Thu, 03 Dec 2026 09:33:31 -0800 (PST)
Received: from [192.168.100.235] ([154.182.95.194])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0066657sm74447655e9.11.2026.12.03.09.33.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:33:30 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Thu, 03 Dec 2026 19:30:06 +0200
Subject: [PATCH v6 2/8] iio: adc: at91_adc: drop duplicate IRQ allocation
 error message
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
Message-Id: <20261203-at91-adc-v6-v6-2-bfa754299f54@gmail.com>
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
 Abdelnasser Hussein <abdelnasserhussein11@gmail.com>, 
 Joshua Crofts <crofts@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796319202; l=885;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=qIxLqYRFTRYM/ARBWUaRKzBxu3BiTfpKDSf6JwjT9KQ=;
 b=1j4sVTq1r5VEHb2qBH4mhts6PpFQ+SNlxvD14zrFJXoJ/gNkIhG0FeXIIlOokBEgzEUZGrD+a
 u2eEFrG09L8CH9RhCiFJL0ed2ytovS9PUPh0Wa/zEQsXA20VRc8Cav5
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=

Return the devm_request_irq() error directly from at91_adc_probe()
instead of reporting it again with dev_err_probe().

Reviewed-by: Joshua Crofts <crofts@kernel.org>
Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index a4b1d08e8081..9e7fa4adfc40 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -1082,8 +1082,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 				       at91_adc_rl_interrupt, 0,
 				       pdev->dev.driver->name, idev);
 	if (ret)
-		return dev_err_probe(&pdev->dev, ret,
-				     "Failed to allocate IRQ.\n");
+		return ret;
 
 	st->clk = devm_clk_get_enabled(&pdev->dev, "adc_clk");
 	if (IS_ERR(st->clk))

-- 
2.56.0

