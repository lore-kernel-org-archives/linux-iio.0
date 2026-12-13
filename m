Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150107;
	b=mCTl3pxEaXo5MxLwb8nYGich2QzpRWjesvUpxKpPIBf79iGz5YvtlVrMhAriVb8KGjLx
	 ZCOlXJkn/kN8Kh2yyOVvIorbWbwEPq4De35p7mhuAVNbqXUyL8uURJkSYXcmLpEgcxQC5
	 ahoS7UfhwYUQiWrc5Je+EmGaaEZBhbHv+3c6GvvpLfxXE4+jU3LXxR5NP6WWK9JbUpXMH
	 ltUPP+Wx5BoY8+H3H5eO6YwyTuR05Oe7KILUxXnrIQusQnv88ql2zIK1Rp77immv2Fvhq
	 OHuIZZt8Gto6wO5m9NHDRKCRMAgO6BTbGV14q5QfGz9XnZd7zvM71Prk4dMMmthB6Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150107;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=NgYBam4gb1MTIOaTZsVq8EdcrTP10C6wPjzy4fkrtnM=;
	b=ckU1kdK1z0nQwStTdskgOZAm2FrKpMHhRNyyPlCfmo6bG5omdJIMh/Zioa8890hy0o2W
	 2B5wyUbFVhIgiMH9P4ZPgNSsFqFgoluaHWhm7hnT7GJVuY2XKQtPjn2kiH/uX4d3mHV98
	 O9fVdzxO3ZmDoahCoAQAHOeleWdepYw8a90oaMRnfAkeYFJo3KxqWixWB2Ig4UbANTLCt
	 DVH1U9NpH20xhL/AqetTeFqJtQVEDAHSmfXYMPLoIRg4SlmZQS2SfNF6C3+ieoxeV+aRi
	 XkTUpwV3ZWUNUVdlUnomZyTw+SbWh4NgGZZsbwMfLQchWXjfXNx13cF6OtuniCSruEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=AaWyG5r8;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 262D1606A69B;
	Sun, 13 Dec 2026 08:21:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 262D1606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=AaWyG5r8
Received: from [127.0.1.1] (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b844673;
	Sun, 13 Dec 2026 16:21:43 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Date: Sun, 13 Dec 2026 16:21:43 +0800
Subject: [PATCH v2] iio: light: vl6180: init completion before requesting
 IRQ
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
Message-Id: <20261213-b192-v2-v2-1-8aa4fa9f95c3@stu.pku.edu.cn>
X-B4-Tracking: v=1; b=H4sIAJZVHmsC/zXMTQqDMBCG4avIrJvgTNM/V71HcWGTsQ6FKIkRR
 bx7o1Bm9Q4fzwqRg3CEqlgh8CRRep+DTgXYrvEfVuJyA5V0RUJSb3yQmkjZcr/SGscMeT0EbmU
 +pFedu5M49mE54An379/ALFzORhOZO91QoVpS49s0Cz/jmPTwTZpd0tZDvW3bDywGgD2jAAAA
To: Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org
Cc: David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
X-Mailer: b4 0.13.0
X-HM-Tid: 0aa26e7e56bc03a1kunmf1f5506f14b036
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGB5IVktKT0MYTk8eGUJCT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=AaWyG5r8s7H6RV/EHjTPpsn9E8q5FxvK5nhfSlB7F9oNTS9wK4hKrA/1Tq64nQ+Ec1iGyabMayHPcqH6YIumw9oTYhMnDwZZY1SoAHzBnvfRenXH6JoAXvGjZRzbyW5y0rXjbCjvMVzaB6gPqjSlPcZdOqa6Cv+vpmcyGfC9uHI=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=NgYBam4gb1MTIOaTZsVq8EdcrTP10C6wPjzy4fkrtnM=;
	h=date:mime-version:subject:message-id:from;

The threaded handler can run before devm_request_threaded_irq() returns
and complete() an uninitialized completion.  Initialize it first.

Fixes: 3a545861716b ("iio: light: vl6180: Added Interrupt support for single shot access")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Initialize the completion before requesting the threaded IRQ.
---
 drivers/iio/light/vl6180.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/light/vl6180.c b/drivers/iio/light/vl6180.c
index aef8a5333442..219345866a9a 100644
--- a/drivers/iio/light/vl6180.c
+++ b/drivers/iio/light/vl6180.c
@@ -716,6 +716,8 @@ static int vl6180_probe(struct i2c_client *client)
 		return ret;
 
 	if (client->irq) {
+		init_completion(&data->completion);
+
 		ret = devm_request_threaded_irq(&client->dev, client->irq,
 						NULL, vl6180_threaded_irq,
 						IRQF_ONESHOT,
@@ -723,8 +725,6 @@ static int vl6180_probe(struct i2c_client *client)
 		if (ret)
 			return ret;
 
-		init_completion(&data->completion);
-
 		data->trig = devm_iio_trigger_alloc(&client->dev, "%s-dev%d",
 						indio_dev->name, iio_device_id(indio_dev));
 		if (!data->trig)

---
base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
change-id: 20261212-b192-v2-c0c0c00c4dee

Best regards,
-- 
Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

