Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150093;
	b=vDFTwZL5AbtzC/wx/gIPCFLpQtGGDwaaJSP/q7tSKb+5ze0iq1Ie9V3Ot3Fywz7so54F
	 EIxKua7ao6AOAkMdlpRk+fXWXBjULqMlksJYzDpPctLRwfH3zC750vYAZyfn+DXfVkgge
	 +c9kB1GA5hmtK3tlZOjHaILptub+CWHxr0aWtvi9FoA5X2pYu2jSF7n4kXpTMy9ikD/VB
	 Tog8auYZZn4x/IrqckF/60j7XLp2eEUTEKpUo/lRQReGt+78B/8l13zX9zBc0/JMipEg/
	 HiGyxCUjH8GxRPaPhg6wM1BU9zu2Sjv5t1tBbXVsdhSnRQ+c7kLA3e5LB/+EEE2xFPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150093;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=PspE0RgB1XZjphBpDKjk7X8aTfEcZM040b6ReY66918=;
	b=edNwgsLvReBI94lddc5368Q7/4wRPkDKn1/4TS+w0C8C+hgVM4+Wwwk1t2EHPLEv9p1h
	 hvus1i6sAgVaf1DxOjziyrCjAgoGNH05HUGk38PfnG7aVgKVw3XkX85Ccs8cI9GB9m3MF
	 PLx8VXyygLsb/Tn2k1bmelYKtMSzilLTCxHQwEIcbfvVdIWNA6FHe9utszox/xiDIbOyW
	 qGEBQsKCUbph1XWi4Xn0gckWIzSPXDc1jIUSMdy3LRDCgwJPeoKheiyWNR7sXOEyIKXkP
	 Hv3eP4XSOv6l0t5vP2yVoIzbCwYIw0dc4KNRnhOachD+0IVt5P12nH+MBmlaa+GGqig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=B5BAFBTJ;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 735E4606A327;
	Sun, 13 Dec 2026 08:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 735E4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=B5BAFBTJ
Received: from [127.0.1.1] (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b8430ec;
	Sun, 13 Dec 2026 16:21:29 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Date: Sun, 13 Dec 2026 16:21:30 +0800
Subject: [PATCH v2] iio: adc: berlin2-adc: initialize wait queue and lock
 before IRQs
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
Message-Id: <20261213-b185-v2-v2-1-b433a0ded4a2@stu.pku.edu.cn>
X-B4-Tracking: v=1; b=H4sIAIlVHmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyjHQUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nj3SRDC1PdMiNdAwsj8xQzoyQTM0szJaDqgqLUtMwKsEnRsbW1APm
 NashZAAAA
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Cc: Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.13.0
X-HM-Tid: 0aa26e7e222303a1kunm6fb6e1ea14aff9
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHU5MVk4eGk9PSU5IHRgYHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=B5BAFBTJ+CIBxMcTYSLV1C6+8jHHoUsioNL5Bc+iEjXje3eNsZMw9yFNcnWFb27eewA5UtzQROR4u7KBT2KQSv6H5NNQFW4MV44TdAaxCyqClbScs123tS2FTZM8U/mvC8ChU7Gj7vhiUwS+0LzQ+2Vh1r5/eYMYge6WN7I2a2c=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=PspE0RgB1XZjphBpDKjk7X8aTfEcZM040b6ReY66918=;
	h=date:mime-version:subject:message-id:from;

The wait queue and mutex are initialized after both IRQs are requested,
so a spurious interrupt can use them uninitialized.  Move both
initializations next to the private data setup.

Fixes: 70f1937911ca ("iio: adc: add support for Berlin")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Initialize the wait queue and mutex before requesting the ADC IRQs.
---
 drivers/iio/adc/berlin2-adc.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/adc/berlin2-adc.c b/drivers/iio/adc/berlin2-adc.c
index a67edf0bddaa..cd7d1a8030f9 100644
--- a/drivers/iio/adc/berlin2-adc.c
+++ b/drivers/iio/adc/berlin2-adc.c
@@ -302,6 +302,8 @@ static int berlin2_adc_probe(struct platform_device *pdev)
 	}
 
 	priv = iio_priv(indio_dev);
+	init_waitqueue_head(&priv->wq);
+	mutex_init(&priv->lock);
 
 	priv->regmap = syscon_node_to_regmap(parent_np);
 	of_node_put(parent_np);
@@ -326,9 +328,6 @@ static int berlin2_adc_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	init_waitqueue_head(&priv->wq);
-	mutex_init(&priv->lock);
-
 	indio_dev->name = dev_name(&pdev->dev);
 	indio_dev->modes = INDIO_DIRECT_MODE;
 	indio_dev->info = &berlin2_adc_info;

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261213-b185-v2-0827d62b4696

Best regards,
-- 
Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

