Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150104;
	b=dWOyb7lsjWBLE3PZpFY2C99zmxz9l/Nb909/+2USHmZvSvC5Ynx93U8FTJorw3LVU/1u
	 p/isF3BdY/cshD9118oKDrRprh7GGRPNM8/Fja1lvlKM6qRbR6Rl0eF0nnLvFzudEThxd
	 /PGo6cCF8U29xlc9MMsOTpDLHd2yrYh5jdIor+XZi97tzVqeOGcqSt87A+0vHl40e5LN8
	 glwW1YZwMZw7TZ2uZ/K446B1OTmID5cKAWZd006dW7W1SxrSknqIE22torJRbb6FrL6hk
	 vVz71y0T9CTsWoismN0j/4jl7OMrol7I6KRW3A/VKufqb6nHS4atxqDrLDnnEYA2GMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150104;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=rf6i28pJZPfpEzT1W2BYoaLJ22OH76wM5Hbcpa0gTHc=;
	b=vQBa1vYc7gfm+0ydyV5J6sojXU2WIfsCWFs61py2tdTT9CEaHUq9r82WzRvlUrkF46DE
	 bcMArGqtZulcuspBJIlgzeTEvbVcve6WrXo6GNP0ZUHuEFtD15udhr/M6VmbvpoVpg4bW
	 P+ivBAaSemOgjX4IBxwS/vio44ctzjcApcZUN3uEOxLFALBmRVZcv3fK9pB/abK5ikLgK
	 1augNoH6Bv9cl4Av0CY3SFrxiMMBSZGgNWlYKI02kumN+YlnhxBrGEL8PuUylbaoB6e3f
	 3Mvn84Ehzq7uyYOKlrWtp/BHXWZGGjGyqAeCprtx/izdcHRpsgsVjSMNq9Rg4LyYCqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=eXWefnpt;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D87E2606A334;
	Sun, 13 Dec 2026 08:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D87E2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=eXWefnpt
Received: from [127.0.1.1] (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b84462c;
	Sun, 13 Dec 2026 16:21:39 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Date: Sun, 13 Dec 2026 16:21:40 +0800
Subject: [PATCH v2] iio: light: opt4060: init completion before IRQ request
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
Message-Id: <20261213-b190-v2-v2-1-975ed901fedb@stu.pku.edu.cn>
X-B4-Tracking: v=1; b=H4sIAJNVHmsC/zXMywqDMBCF4VeRWTchM3jBrvoexYU1Yx0KURITF
 PHdmwpd/ofDd0BgLxzgXhzgOUmQ2eWgWwHD1Ls3K7G5gQzVSEjqha1RiRSWFpEqO1JjIL8Xz6N
 sl/Tsck8S1tnvF5zwt/4NxJYaajVRVZqmVqj22LsxbsKPsEa9fKJmG/XgoDvP8wvWLACxowAAA
 A==
To: Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org
Cc: David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Pan Chuang <panchuang@vivo.com>, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.13.0
X-HM-Tid: 0aa26e7e495103a1kunmdea81bdf14b01e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZT0wdVk4fQkNDSE9CHhlDTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=eXWefnptMowJb2+ZwGOiH/7zQg8/SJGtu4tC+TEPQADtLSd4zsI95tdAXkyisiXThXNdu9Mp5+rF5i3QDSOHDzzLMbJKHBruvxZ8LjtftAqA5Jht8vhztL+0k6NIUCSA+K3FbwA19DdH34BOzq0dfMI462vqGHy8ZC8hARNBBHc=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=rf6i28pJZPfpEzT1W2BYoaLJ22OH76wM5Hbcpa0gTHc=;
	h=date:mime-version:subject:message-id:from;

The threaded handler can run before devm_request_threaded_irq() returns
and complete() an uninitialized completion.  Initialize it before
requesting the IRQ.

Fixes: 0c6db4506ad0 ("iio: light: Add support for TI OPT4060 color sensor")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Initialize the completion before requesting the threaded IRQ.
---
 drivers/iio/light/opt4060.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/light/opt4060.c b/drivers/iio/light/opt4060.c
index 8253a6a8bee4..09cc95c0349c 100644
--- a/drivers/iio/light/opt4060.c
+++ b/drivers/iio/light/opt4060.c
@@ -1201,14 +1201,14 @@ static int opt4060_setup_trigger(struct opt4060_chip *chip, struct iio_dev *idev
 	if (!name)
 		return -ENOMEM;
 
+	init_completion(&chip->completion);
+
 	ret = devm_request_threaded_irq(chip->dev, chip->irq, NULL, opt4060_irq_thread,
 					IRQF_TRIGGER_FALLING | IRQF_ONESHOT,
 					name, idev);
 	if (ret)
 		return ret;
 
-	init_completion(&chip->completion);
-
 	ret = devm_mutex_init(chip->dev, &chip->irq_setting_lock);
 	if (ret)
 		return ret;

---
base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
change-id: 20261212-b190-v2-14d1125df270

Best regards,
-- 
Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

