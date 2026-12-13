Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150098;
	b=LBfDhhbME+ZoYuAetiEUh78kIbnkzZz8yL+pV6ucdhEIBruccSSVKfB3ApFdjtMPs7tX
	 68HqG5p3DR7XgI6KLwHa8O5srf+1CKv0NeaQzm7Vy58222zdEaVkQJfSO2mSIVAl7ZvYK
	 LQZfOqsbyKtaSjzxTub6NSDWxmBXQWzbOo9N3AS/XGzaPGDteXUEXP8KgQsAREYmYiVXL
	 xB/4Cz8IFrZtB/hY/6t8C6TMsd5xBUDPg3KhYdxI+WR9bSorbwDxDljCvqQtv3VPw6Stm
	 lmFIOlVtleuziPyuTI+ItRcPsVV9bNciRS6REmcy47g/2nbCaVnBKxsy1RWFbdCJ1mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150098;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=ewOyV3DkxTsw3D2GUf/7QL86Ebgnh5JSeI6MfAzyMmI=;
	b=b9b/2VI1YSSl3B7yLNLp5uoqAcyrrr8RK0AAWpkrHGAUpBsFtcJ8DqFJvX9+2Xp3rLEy
	 1ghwC1XK3sG4ufZVzRrSbN2dYYSmfO0lJtrcP44uEJYUZMhwo2FbD7uiyumSoW1Z0IwAm
	 clcXLN3IBKBfvA8G7ax1Jrhpma0hsjFlMcCDtpSpxfRA0vl5bhZKiD8eZoqLiP3DOacW3
	 Ouu/0oeNHnxqfkA2S9kYmz2F+6h9REZXTFKV2mldhLy8tnPwZXmmUl1n8uVwM/PBxOjcX
	 IoGU3ei3roXTbZepF6XkIqDhp9Qr3W0a9arDaREAssU828CLVkX0nOBxPYCKJGx/9WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="c4BlC3/E";
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E444606A687;
	Sun, 13 Dec 2026 08:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E444606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=c4BlC3/E
Received: from [127.0.1.1] (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b841635;
	Sun, 13 Dec 2026 16:21:33 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Date: Sun, 13 Dec 2026 16:21:34 +0800
Subject: [PATCH v2] iio: adc: nxp-sar-adc: request the IRQ after clock
 enable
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
Message-Id: <20261213-b187-v2-v2-1-95152df831e0@stu.pku.edu.cn>
X-B4-Tracking: v=1; b=H4sIAI1VHmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyjHQUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nj3SRDC3PdMiNdIyPz1GTDpMQUU8NkJaDqgqLUtMwKsEnRsbW1AAc
 0FHJZAAAA
To: Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org
Cc: David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Daniel Lezcano <daniel.lezcano@kernel.org>
X-Mailer: b4 0.13.0
X-HM-Tid: 0aa26e7e318203a1kunmbd5c850314b006
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGh1KVh1LTkIZQkMeT09IT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=c4BlC3/EKemFzGjtSvngQpnCW6z/Xqqgnnz0yb9vOGnxZ4MEBzyXMh4HXcXhwATtwuYE4jjNGVtzm8QdCgQDOSAg92Be7uf3r8EZFBAwafnGOmEv99bSE83jYjwQsSVUBSD+Up0Q8nBj9kIzYu1E7xilWdDDrmJYAkFF2KMNflU=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=ewOyV3DkxTsw3D2GUf/7QL86Ebgnh5JSeI6MfAzyMmI=;
	h=date:mime-version:subject:message-id:from;

The IRQ is requested before the clock is enabled and before the
completion is initialized, so the handler can read the ISR register
with the clock off and complete an uninitialized completion.  Move the
IRQ request after devm_clk_get_enabled() and init_completion() next to
spin_lock_init().

Fixes: 4434072a893e ("iio: adc: Add the NXP SAR ADC support for the s32g2/3 platforms")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Request the IRQ after the clock is enabled and initialize the completion next to the spinlock.
---
 drivers/iio/adc/nxp-sar-adc.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/iio/adc/nxp-sar-adc.c b/drivers/iio/adc/nxp-sar-adc.c
index 2f716a2f97b8..399b0cb3af4d 100644
--- a/drivers/iio/adc/nxp-sar-adc.c
+++ b/drivers/iio/adc/nxp-sar-adc.c
@@ -917,6 +917,7 @@ static int nxp_sar_adc_probe(struct platform_device *pdev)
 	info = iio_priv(indio_dev);
 	info->vref_mV = data->vref_mV;
 	spin_lock_init(&info->lock);
+	init_completion(&info->completion);
 	info->regs = devm_platform_get_and_ioremap_resource(pdev, 0, &mem);
 	if (IS_ERR(info->regs))
 		return dev_err_probe(dev, PTR_ERR(info->regs),
@@ -928,19 +929,17 @@ static int nxp_sar_adc_probe(struct platform_device *pdev)
 	if (irq < 0)
 		return irq;
 
-	ret = devm_request_irq(dev, irq, nxp_sar_adc_isr, 0, dev_name(dev),
-			       indio_dev);
-	if (ret < 0)
-		return ret;
-
 	info->clk = devm_clk_get_enabled(dev, NULL);
 	if (IS_ERR(info->clk))
 		return dev_err_probe(dev, PTR_ERR(info->clk),
 				     "Failed to get the clock\n");
 
-	platform_set_drvdata(pdev, indio_dev);
+	ret = devm_request_irq(dev, irq, nxp_sar_adc_isr, 0, dev_name(dev),
+			       indio_dev);
+	if (ret < 0)
+		return ret;
 
-	init_completion(&info->completion);
+	platform_set_drvdata(pdev, indio_dev);
 
 	indio_dev->name = data->model;
 	indio_dev->info = &nxp_sar_adc_iio_info;

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261213-b187-v2-227ec1bad51c

Best regards,
-- 
Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

