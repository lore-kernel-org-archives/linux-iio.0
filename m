Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042421;
	b=098r7yKX0F4Plagav6Udf6tqiwL3H1lKIcsgSUIHzleTkKR9Umk7NXPOwod0q5TuoBI3
	 Oz4Bvp3Ruf6CyQrSCmB+HkmHuo2pa6Ur7IP6kDKa7ytRkVR/csQVWBSfh5NKZE9MkswOX
	 9PXApVGwFHNxWoAvDCVgPxQz4kHcGm33V55jC/Ra6aUWN0OhXzV35+vpIwpaWVULjQJaj
	 9FD0pp3veJ1IXDAyR1LYCoVk+t/8rVQi3pOHVi9MKpvH0MJe9jZ9NCeRpfUQ85jmnOVHF
	 FgeaGcLfF7S5Vu+QGMGz2TLC2GMNIewZkjlIhKoPmUUNPn0UaNlZEvxzdsRTxE4Qr7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042421;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=aHFYfggSPUHRY83FL+ITBg8somOtuHXPwo9YhTW9bJM=;
	b=iUKysDHzlclekEW2HqaQV6KDszzvqo9k1hfu5nYVRwjQgUWYDKcSqOuRL7MBC2pwyUAW
	 O8ppvpfAj9/MNCYjNVMhh8YEDfvMkeN0PxWJOl2kjHzRaEzYKsFB6Byv/rYHPdn7SsSW7
	 9CPtgX77C5YsmqzV/8LWRxkNlYIQnSeKyFH0fZarQZJdJXyefz9T+Hkgj+b7jyzmoBhC4
	 xDgfLnEPZGUObPjHSRsw6vVOBdNmz8wOOoNELPMNpE4RMSjx81Cvv5H1ng/FkhQNDLiUW
	 CEx3ckCq7dqWUUEKpNBnTyz0esT7AOII1n/77so1wObO+WCAGSD7b2vH7Xjs5ixxQmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=T4xPYCAe;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A4B1606A320;
	Mon, 30 Nov 2026 12:40:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A4B1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=T4xPYCAe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=aH
	FYfggSPUHRY83FL+ITBg8somOtuHXPwo9YhTW9bJM=; b=T4xPYCAeP6F10NMFb5
	AQZ3ltFJwRAUEXrhOTHG535fypvGkgENqdfM8UgylxG+8Y9IPVz0aGuS+//551+k
	yyT5ysEN5iQRkNBK2EWCm5CQVDYuJ2P/Xk9hZlHggtsEo558EYicS1y4FWEaN8LE
	uIW0eeSSrGKOuP3xZjkJJudLg=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgBnIBacbg1rC3EhIg--.33103S2;
	Mon, 30 Nov 2026 20:39:56 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] iio: light: vl6180: select triggered buffer support
Date: Mon, 30 Nov 2026 20:39:54 +0800
Message-ID: <20261130123954.73722-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PSgvCgBnIBacbg1rC3EhIg--.33103S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WFWrXFykuF47Aw4fJr48Xrb_yoW8JF43pa
	n3Ga4akrnrua18Jws8Ca4xWFy5CanxX3y2gFWvg3s0q3y5uF9xua48t3yS93s8JrsxGrW7
	tF9Y9a4UGayDAFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pMg4frUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7R3gqWsNbp1wXAAA3A

The VL6180 continuous-mode implementation registers and polls an IIO
trigger and uses the triggered-buffer helpers, but VL6180 does not
select the corresponding support. The driver cannot be built when
the trigger infrastructure is absent, and buffer helpers also need a
matching provider.

Select IIO_BUFFER and IIO_TRIGGERED_BUFFER instead of relying on
other drivers to enable them.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: eeebe3937cfc ("iio: light: vl6180: Add support for Continuous Mode")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/iio/light/Kconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/light/Kconfig b/drivers/iio/light/Kconfig
index 462fff1..b8e6ac1 100644
--- a/drivers/iio/light/Kconfig
+++ b/drivers/iio/light/Kconfig
@@ -803,6 +803,8 @@ config VEML6075
 config VL6180
 	tristate "VL6180 ALS, range and proximity sensor"
 	depends on I2C
+	select IIO_BUFFER
+	select IIO_TRIGGERED_BUFFER
 	help
 	  Say Y here if you want to build a driver for the STMicroelectronics
 	  VL6180 combined ambient light, range and proximity sensor.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

