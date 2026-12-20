Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769373;
	b=odf6ST/xhJx5NBViES4v4IeznrS56cyqeVXWV/AAPTZvZwdINne/h0MtGL1h8AZsZFzG
	 gsJKs17abWqysCKmpNVbjHMkQHzlbwqWwU57iYk8fhBluz8Jwb1hcvWszkfG5i2D85G6D
	 TQOt+vRF+oZIycbapQvukabnhxFZBwZkbtzgXery0omeaJDNvMdcyXsWmfim8FyOiUyve
	 fNgcQhv8Poo1Qx+Y/pcmIum6KBUI5f6uXGmcX5yBr7/ndW9o8eWuutmj5XmAnVNh0XjJD
	 E1+bHvAOvPfBtsSr9b/2D7+JG7DzPeTi1uTSpkhhAJ7jQK+8XHROPba6obo+cqv6b+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=BvRd9TgcGklhjmCVaHzsSUJVgzhLOb90DM2dLLFYXnw=;
	b=ow075/It8FdkOBtcREROeM8VjT+hHk/QmO2Mzo2cUlLVHDg68GZI4CI6iATutuHOT/p1
	 Mio2QjJGzQwpt4qIdbrdau+CP3FRXVeLSNu9d4JMEj77OAw8NTJGxRkEEwGT7ebNNrIxX
	 5+dJ/pwA6MIg4ysRmnhWMZsxdQiepg90cNIVgw2HgVuyRHdmM84vaFJUuH8mbr916aQ+d
	 BBRfgC7Ti76oXpT5Otya19m8+ypeGVnNPVV1LLlR9FOAuKx7RN9foi15VO0eFWevd1+35
	 WQdC1Rr18oHeVGS58MSb6tuwtUvNcm+oG+LbwCG+UudOAfbpk6PQ5zEXLXyGZRdgc8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ONTA5szK;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D816606A335
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 12:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D816606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ONTA5szK
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso2164108f8f.2
        for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 04:22:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769371; x=1798374171; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BvRd9TgcGklhjmCVaHzsSUJVgzhLOb90DM2dLLFYXnw=;
        b=ONTA5szKhj9fcu1tc0PXkREFJgpPmerSibIzjHV4Pc+jwxhz2UDYYyHADfIZSvOq4g
         OFcND3JrrdQ2ncZ7hV/qfD3YvDh4EQkiwBIIm0aNXq3c966typHA2RWPAzC3aCgvwenP
         1wgA8Oo4AUJ8CwAhgaHLpMGXikroEtyXFbP4Sd5CF8s7B7HzSAu6UBmdgIJLt5dv9yNd
         pt/j8GtndniciXWTMairPFivqz1de6eLt4QEr9aGNjC7tdBG1hf2SAvNbw0sWdvV2njr
         Lz1l4K+YBpzkPyoD3OSfyL04Kl5/R3ch9DIxTtBrewzdpKs/FfjMt5DGZIUhpp8bv5gm
         H1Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769371; x=1798374171;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BvRd9TgcGklhjmCVaHzsSUJVgzhLOb90DM2dLLFYXnw=;
        b=VX97a4nCU6WWRLWQTtaE84ePtcLc6auByRmb83xiKNA0gpRyPvXe3iWiXxhUIt4Eda
         A9XprCXgFtuaImbJuHl4kFde50UKv5LiooRkemS4wR+XNph8wouED7TAkk321uioM9Um
         rND4y7bZLaeRWRXzbh0GQCYqSfkJvlQnfwEN7V8Ph6viSJfkb3SSvwwBgrjGh2dNYm9S
         DZSXzZTxRtLs6yIGKph8lsFtK1l52nHbSAkhq1DvMe0fONEDwcl7JGqSPnIiizsq738g
         MpdZ0o2uSfZyaSDvtaoQ0KyA0OfeGihD8UKt7jyDVffaFNw8ifPLYY2e9m6S+yMSr1lJ
         S7vQ==
X-Gm-Message-State: AB4q+uGK20KLn5l6iJibeEsRYHnVacOHd42F3w0OM1JVUpGzK0QwLA8L
	T26WfGEkjWy8BnWCWWK4houswYEx6+lMvvBR+7yEIOfaM+Jx09CH/R4nnktmidGo
X-Gm-Gg: AZFdTZdiMDKrY0Vu+dQrSfeksq5Qxkr3F+0jzrxTV2wgaA4Fm4CLNZHHvsjx7mHuc8h
	PrHYo/MY70tHPCeYUU41yTh7gVMOGqpAfC9mHC8Mkav5J96hTjMRKCsGtmIMCqn4d2hOA47TO5G
	5r7PPr6UxpcoEcYhlKJLrVlRSs95ttdsJYRj6+psPm0VTfvDTi6d+o5AJrlgRb7gowdDfSptXkc
	bg9rGDlhURNTTgAUQHRRBSUoGzqkLUhDmlHL6sos8P0ztr54VvsFUy+GF8krqnJfu+DNiwNj/iC
	y1197XR9sdTcPyCJNa8nRFuoXprHHoUVj0va2YxO9JHRDTmBziJdzkBb4CYM12maBww+zO9uNVY
	k5at6M//gb+BKDfsu70FanjfQbZdfdPgB50WV86YlGiJBwJDgZlBofQeX3wszKRedok7BTLcizB
	aeItnh115vmTrxYk4N1w+0R7I79m79VLdRTN5xewjoMoIb1c/mf+z7AcX/aGgjC1R3kYzifXJWh
	APdcFpZYuVCUDokhtKVQaY2LkpsaDzji+V+o0Coc3B0wn4Frc09y+lYOL5hkaz7Hrkrmm68eG+i
	Wapd3F3ZHB+w1LFu151/y6MuYjqtjZtghIgoUwBWknSTNvaJNFHNPJQZnJ2dJCAK2Yewopn1CQ=
	=
X-Received: by 2002:a05:6000:2601:b0:4e8:f317:f845 with SMTP id ffacd0b85a97d-4eee17f5840mr7530465f8f.23.1797769371559;
        Sun, 20 Dec 2026 04:22:51 -0800 (PST)
Received: from [192.168.100.235] ([154.182.98.151])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0354sm9900479f8f.41.2026.12.20.04.22.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:22:51 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Sun, 20 Dec 2026 14:21:17 +0200
Subject: [PATCH v7 03/10] iio: adc: at91_adc: drop duplicate IRQ allocation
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
Message-Id: <20261220-at91-adc-v7-v7-3-9ef936d4e3d9@gmail.com>
References: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
In-Reply-To: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Maxime Ripard <mripard@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Joshua Crofts <crofts@kernel.org>, 
 Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797769358; l=885;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=L3yFuL0iPaqfehM7rlXv79TpTPBV2M4gIKAjDHkJly8=;
 b=HJ8jgWDzhp0Iw65+fW+cGPMQ20HaVdAdDuV7r9nfel30xhJvix9wzBBsjzu4hf/arNSRKAFOS
 y4FBBJQgLuiDKvugqfSjN2X57ZmdAHr4RFtRVYbb2iL/GRANxD2SxxF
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
index ad9b1c4796ba..6da6e79b9181 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -1075,8 +1075,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 				       at91_adc_rl_interrupt, 0,
 				       pdev->dev.driver->name, idev);
 	if (ret)
-		return dev_err_probe(&pdev->dev, ret,
-				     "Failed to allocate IRQ.\n");
+		return ret;
 
 	st->clk = devm_clk_get_enabled(&pdev->dev, "adc_clk");
 	if (IS_ERR(st->clk))

-- 
2.56.1

