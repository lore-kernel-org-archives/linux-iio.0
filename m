Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150089;
	b=EOkrTTDY5gimKWQ8V0aYcTuNUPczTUWx84QEEDtc5G4aJHRYtkMehT8e9M9p5XtTIunI
	 F+ebuoOfx4v3TgDFU8eimSbnHUMxawdSoY7VEL2iE4Za6i+7MQLWb0wynzZBDGdXB+yWG
	 q50XXKaEXK3CYaAuDI2gzIY2R1zOXLl/AbVXryqCkWP0DqHG1dOkLQi5XQT9nNAUeAO4K
	 qAWRKkk57tMs4JNFndE9T3FaPySVuY3fFYDlByRoUuxuCMAJHpR2ZTE5FhCG7swFlo6S2
	 xSg5g+3/QuLaw8nzOAsdmswPj9vz9ngDcIcPcegMM1A3ZdvOXUvyLnbPuNqyGNwI/Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150089;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=KP4J3vbSKPFV2Zkabf+gEi55rC3mPSHCbcBQlda9sJI=;
	b=XnGIORxp3rSgu1PRR814T5UkR5ak2mIxjJIbaOuZyRNsiXnaE6KVVXjbtb8PavuOUMnm
	 ZQWvX6YXuNWCcQZM+u2Uu+EOlc0tiPLkdbb7NAhsbJ2QWQy8hYdNbbVd+agby6gVxqzMH
	 sW2bIQ1k3Hp8KtA/Ovm24Yg8Ooy0IuoFjdKztDb2pY56owfkc7V9VRTlGC71XtZdTQ0j8
	 WshejJEgWScRrEmGsh24xlLONcjHzNZZq6lcqAN6rm5bFA95wAX+7sxWU1D7xI+K0bQvU
	 U2wi0mZHL9C/Blkk6C6iZHmLSFZ2XvxSdHsi8pqq7SPTNZgnAO2Z+3PfDC4ZbSWrvKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=VyhLEvgT;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE95606A33F;
	Sun, 13 Dec 2026 08:21:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AE95606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=VyhLEvgT
Received: from [127.0.1.1] (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b842b0c;
	Sun, 13 Dec 2026 16:21:18 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Date: Sun, 13 Dec 2026 16:21:19 +0800
Subject: [PATCH v2] iio: filter: admv8818: init lock before clk notifier
 registration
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
Message-Id: <20261213-b120-v2-v2-1-b40f351b05fc@stu.pku.edu.cn>
X-B4-Tracking: v=1; b=H4sIAH5VHmsC/zXMQQqDMBCF4avIrJuQGWtou/IexYXVSR0KURIji
 nj3pkKX3+Px7xA5CEd4FDsEXiTK6DPoUkA3tP7NSvpsIEMWCUm9kIxaSDH3XDp7tXfuIL+nwE7
 Ws/RssgeJ8xi2M7zgb/03DFJlsdKYecNSodpS611ahes4Jz19kuY+6c5DcxzHF8uM88ajAAAA
To: antoniu.miclaus@analog.com
Cc: nuno.sa@analog.com, Michael.Hennerich@analog.com, jic23@kernel.org, 
 dlechner@baylibre.com, andy@kernel.org, linux@analog.com, 
 linux-iio@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.13.0
X-HM-Tid: 0aa26e7df75b03a1kunm07f62d0414afbe
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDShlJVh8dSE0ZH0oeHR5KTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=VyhLEvgTKRHlWzYKpL8s933iyAtIlfbhtYlIMU22PoqIys7GXwT7PEGmA99DOlb/JAoDi6Xf9Fr0Z452mD3sA1mAg1uTpZXzoceRggetcv4xQzxtfh+gytTteN7mrw46nGqjGOETPAPvSncMhRNoeKE+IY25co+2CEAlfw3d3uE=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=KP4J3vbSKPFV2Zkabf+gEi55rC3mPSHCbcBQlda9sJI=;
	h=date:mime-version:subject:message-id:from;

clk_notifier_register() can run the rate-change callback before
mutex_init(&st->lock), and the callback takes that mutex.  Initialize
the mutex first.

Fixes: f34fe888ad05 ("iio:filter:admv8818: add support for ADMV8818")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Initialize the driver mutex before registering the clock notifier.
---
 drivers/iio/filter/admv8818.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/filter/admv8818.c b/drivers/iio/filter/admv8818.c
index b88689e60cc8..b29ffdc64fff 100644
--- a/drivers/iio/filter/admv8818.c
+++ b/drivers/iio/filter/admv8818.c
@@ -771,12 +771,12 @@ static int admv8818_probe(struct spi_device *spi)
 
 	st->spi = spi;
 
+	mutex_init(&st->lock);
+
 	ret = admv8818_clk_setup(st);
 	if (ret)
 		return ret;
 
-	mutex_init(&st->lock);
-
 	ret = admv8818_read_properties(st);
 	if (ret)
 		return ret;

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261212-b120-v2-eede3f6469ec

Best regards,
-- 
Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

