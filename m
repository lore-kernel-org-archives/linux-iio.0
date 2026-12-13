Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150105;
	b=QSISdHs2rFMwC3/ldMS6KBC+2043Yx9rxJaRjkYdVQsRUVSQzoUFUqAOx/0EA5CFCWvE
	 74XNYQomz71tyCaHbQW3B/1LnoRWh4+FbZ1vvQpNxDvjHv9xNmpnuWWxj2pLSdimLmby4
	 q3W19sd6wbTt7kDbbNw+O6RUo0M8Ak98jX9dkbWM/lLTFJJwgC+uLBJoVoe4Yjee5jaJP
	 /HDwmnHBQZdXvBiIOm+wBjEIFAB4FITNcQlCW7APsrXaQzcFs3C4WKCruK0f+P6VM0rWh
	 4HAwlieWQLAXP78yiXr84FOYiNycF679qqsmCYNIc/LEMCBUGc0UIzNuHmjxAOlfrvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150105;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=bO8jrOAq1l3tjKs2GbPTFN/bnXVe2Em58tSSjMKTJqI=;
	b=gAF4t+w6iAFwbge4e7KdmrVYY96eoBMnontL1tTZmjhdu2HpEeY4UIS4O1pOGGHIAe1e
	 NjI1IQzSfpDvCPsjf1iCxJYYD534UiBGNfxYk0r82+ytN/xhLPm2VBhp5zjp4rNz3ehH0
	 BNLW5IaCInzV8wG4kmMAllXUwixpBx+JbAH2QKl1NUp4QhC3hLLqlndAUvjRyfjToaquF
	 /jPzGaGALHTyhZh9vvT7IWe3dv7Gye5qGAwdi6P9n1LbeyOslzyi+sb+uewKFxpEEUxBM
	 W0RdazKz4cMhNlFr2KCiMQON29TH6ohHfmJqfXVd2GJb+/k1AbDL3CVkCt3VGNMDoBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=BR8p9ri2;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CAA5606A68D;
	Sun, 13 Dec 2026 08:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CAA5606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=BR8p9ri2
Received: from [127.0.1.1] (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b844660;
	Sun, 13 Dec 2026 16:21:41 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Date: Sun, 13 Dec 2026 16:21:42 +0800
Subject: [PATCH v2] iio: light: st_uvis25: allocate trigger before
 request_irq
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
Message-Id: <20261213-b191-v2-v2-1-85c9c515dbcc@stu.pku.edu.cn>
X-B4-Tracking: v=1; b=H4sIAJVVHmsC/zXMQQqDMBCF4avIrJvQmVRtXPUexYXVsQ6FKIkRR
 bx7U6HL//H4dgjshQNU2Q6eFwkyuhR0yaAdGvdmJV1qoCsVSEjqhRbVQsreTd6wKTA3JaT35Lm
 X9ZSedepBwjz67YQX/K1/A9FSjqiJbqU1hUK1xcb1cRV+hDnq6RM1d1G3DurjOL6wWVlhowAAA
 A==
To: Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org
Cc: David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
X-Mailer: b4 0.13.0
X-HM-Tid: 0aa26e7e503503a1kunm66fcba7d14b030
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZT0tKVksaTh5NQx9LGB1OSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=BR8p9ri2ZTQNik3iZLQPD94c/LhoaV6xt/ph+gK5nNvFBW8/aeqfxy8SMz4J6tCihRHPS5S7nK8HbsCQakGDgyRqd0PstQk+Bb973lLXs7m14rY7yBx5NXXSxPuz/ay0XiIKeJHLddeREw+ba1jVFBzd2WVUOyRoNeT3epw5r3c=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=bO8jrOAq1l3tjKs2GbPTFN/bnXVe2Em58tSSjMKTJqI=;
	h=date:mime-version:subject:message-id:from;

The interrupt thread can run as soon as request_threaded_irq() returns
and dereferences hw->trig, which is allocated later.  Allocate the
trigger first.

Fixes: 3025c8688c1e ("iio: light: add support for UVIS25 sensor")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Allocate the trigger before requesting the IRQ.
---
 drivers/iio/light/st_uvis25_core.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/iio/light/st_uvis25_core.c b/drivers/iio/light/st_uvis25_core.c
index 94d5261b2663..d9d0ff5d09dc 100644
--- a/drivers/iio/light/st_uvis25_core.c
+++ b/drivers/iio/light/st_uvis25_core.c
@@ -192,13 +192,6 @@ static int st_uvis25_allocate_trigger(struct iio_dev *iio_dev)
 	if (err < 0)
 		return err;
 
-	err = devm_request_threaded_irq(dev, hw->irq, NULL,
-					st_uvis25_trigger_handler_thread,
-					irq_type | IRQF_ONESHOT,
-					iio_dev->name, hw);
-	if (err)
-		return err;
-
 	hw->trig = devm_iio_trigger_alloc(dev, "%s-trigger",
 					  iio_dev->name);
 	if (!hw->trig)
@@ -206,6 +199,13 @@ static int st_uvis25_allocate_trigger(struct iio_dev *iio_dev)
 
 	iio_trigger_set_drvdata(hw->trig, iio_dev);
 
+	err = devm_request_threaded_irq(dev, hw->irq, NULL,
+					st_uvis25_trigger_handler_thread,
+					irq_type | IRQF_ONESHOT,
+					iio_dev->name, hw);
+	if (err)
+		return err;
+
 	return devm_iio_trigger_register(dev, hw->trig);
 }
 

---
base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
change-id: 20261212-b191-v2-9835ae361537

Best regards,
-- 
Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

