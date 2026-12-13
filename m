Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150096;
	b=b1MD+33FE8Tsm9usmEijpZ0prb+MNXqeSHn4AePFy/xlDC5AtSBnZ+laVnBGpln0MJr1
	 iUfGASYK129pmWnhiZRJ9zMtFuXzm8TatsRGQOF1X0v+wwdoPxEAb0oRp6SzaSSFLmgXK
	 jrM5W8aZGhZaOgvYxmy5OUKPKgSie6Il1TRTcklDLgIdV0/FJAeFfD1y+vcpB5lVw9ZfH
	 Wnycvsx1a0sthT5XRR3eflgcEAUSe0FHRpu0WQIjpD5wxlQ6j4zSpB+vXUpNj8c4+ZnLt
	 xDzCNI8FKGxGnPiXhElwVBZc62lfD5dN1oRPpYg3zaYrmp85WaZWjqarwjncEtMW8fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150096;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=9miGqNHe6U3fCivMta+2DmTwkoPrUqXBt7iEsqCFfVA=;
	b=Vk+XWv/NZgofzQJu7zUCnWUBzaQWde4ilfv81eZJ9E0nrMuDScusf3OyvG4dvPXELpTV
	 BBufrFA5huf/+gmqi9fS0/Gg8DjCblF7rqEaeGvB0JE5cUWjpDq09wPyXXYk2gTSdKDdv
	 vxggqJlQ9+C7v9SiwWzJYI5nTq4WzsGopaWdnYMp2boK84e3JNImQDoHrSUIOJRdtxi2k
	 rWXhANjxVPbf6jPP6ye++i0Xyi4kjY6nL8j/HIOjfoapfRkWereWxDP3n3XwUr8u/WT4L
	 m62JAidjulT6g065NCYyZQNaZO70Gks6z9TEe9R+DDvm6QbJ/eeNdMiqv1LHWrW6zjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=AhXHOL1v;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2367606A32F;
	Sun, 13 Dec 2026 08:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2367606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=AhXHOL1v
Received: from [127.0.1.1] (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b844591;
	Sun, 13 Dec 2026 16:21:31 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Date: Sun, 13 Dec 2026 16:21:32 +0800
Subject: [PATCH v2] iio: adc: npcm: initialize wait queue before requesting
 the IRQ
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
Message-Id: <20261213-b186-v2-v2-1-d8cb7f1621fd@stu.pku.edu.cn>
X-B4-Tracking: v=1; b=H4sIAItVHmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyjHQUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nj3SRDCzPdMiPdlFQLE0ODRJPUlFQDJaDqgqLUtMwKsEnRsbW1AHx
 BUKxZAAAA
To: Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>, 
 Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, 
 Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, openbmc@lists.ozlabs.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.13.0
X-HM-Tid: 0aa26e7e294c03a1kunm516f3d4d14affe
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTRkeVkoaGkxOGkIeTh8fQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=AhXHOL1vDo7IBtcZ5FNOWrg7pby+UeQ+3/HbMkYAAc+T93grL49qUGkkk1LqR6zHNm1wa+V+N5Dm1IPhYQeyHWFN1NHHZkGYWJWvHv5NOl+JJOodnZpuagw9TpSchhgAPENeFk3b9trVFEu+RdEYYas2IK7g7fnBpqjn3ORs27I=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=9miGqNHe6U3fCivMta+2DmTwkoPrUqXBt7iEsqCFfVA=;
	h=date:mime-version:subject:message-id:from;

The wait queue is initialized after the IRQ is requested, so the handler
can wait on it before it exists.  Move init_waitqueue_head() next to
mutex_init() at the top of probe.

Fixes: 9bf85fbc9d8f ("iio: adc: add NPCM ADC driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Initialize the wait queue together with the mutex before requesting the IRQ.
---
 drivers/iio/adc/npcm_adc.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/iio/adc/npcm_adc.c b/drivers/iio/adc/npcm_adc.c
index a25c15b38759..5cad9b8a89d9 100644
--- a/drivers/iio/adc/npcm_adc.c
+++ b/drivers/iio/adc/npcm_adc.c
@@ -219,6 +219,7 @@ static int npcm_adc_probe(struct platform_device *pdev)
 		return -EINVAL;
 
 	mutex_init(&info->lock);
+	init_waitqueue_head(&info->wq);
 
 	info->dev = &pdev->dev;
 
@@ -275,8 +276,6 @@ static int npcm_adc_probe(struct platform_device *pdev)
 			  info->regs + NPCM_ADCCON);
 	}
 
-	init_waitqueue_head(&info->wq);
-
 	reg_con = ioread32(info->regs + NPCM_ADCCON);
 	reg_con |= NPCM_ADC_ENABLE;
 

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261213-b186-v2-de8410a4ede0

Best regards,
-- 
Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

