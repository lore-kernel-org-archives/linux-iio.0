Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042309;
	b=NHmLVlPLX0ib+sNu3yJ+j/+9PzQyQQcwY29+0wlXMV8KlYhU4XT6oNeK/AhF4XMll5k/
	 xWwfmHaxuhZw+cCgaHVKxnntljsf7PjnJc+KO2oAYxj+Eaw6XKDdIbXAV0NjEy01rhIr8
	 hhYnot7ROsvCnZFugLhK7DKsaB9zFoSjUEcFb0JCnMzN3qjV3Iw32Pj1d0XbeynfzIt2e
	 k1o1xnEa6/2lH1q/zysUZPEMyLjrphZ1z4C8ZTdKlJMnBTrdz//CNuVXKBrCal5mZr6ql
	 Hb276+/XkQDN3o9fhK3YIXQFVn14bfYkD3zb/jpa6gAQTlJSUlfjpHkgHKmILxIM1dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042309;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=g4h//K7XqIv+P/P3f39w7toYVUWosEppn0M1TzJN1wY=;
	b=MqZ7kfEUNb8YFyFS7hGHMZifI4QbgdIsQ8Qaz+4/OjYq3mheto93hn9VOCjoEf4YJOdR
	 pkY6JcCU+lUxdhUVFqdyIg50kqTXtMCTABXkn29lyc+CYBeR5JD9xdciFir42YjkiVpv5
	 uNRC0BysYFX6VVhhlIHd9rXJPe6jgCYM7P9m+mNK6QGxuzlox7fSeh09BpfDdI0aUzSO2
	 p8Ysu6YvZPqrGvc5D+i9zCGbUgdPva2LdRi6lvvz1rCK3KQdq/S7qS3RvygGWHdxHYXA4
	 pS3r9vwReuko3WKQAd6dnNKbxqCukAn3zP1ZMPyrwn4qEiMs1pObuy2qWFqYw5zcnIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jC51cFzm;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03E27606A329;
	Mon, 30 Nov 2026 12:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03E27606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jC51cFzm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=g4
	h//K7XqIv+P/P3f39w7toYVUWosEppn0M1TzJN1wY=; b=jC51cFzmsQEReXzI3X
	0HHwDnChUQbzaVuaJWgz7vcML0zwIk6HFj3pls7bo+MJ1HMCILgQ+snBWVem/zU7
	xrUDbqEDufGkF/5AgX3AceOwcZfmhaK25dRibGPDcFtdVNp9e/jJjJTI8Pwh+CXd
	hg+cbdwQR2aclb0AM7H0lm5lM=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wAHDpcjbg1r9eNxKg--.61698S2;
	Mon, 30 Nov 2026 20:37:56 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] iio: adc: ti-ads112c14: select triggered buffer support
Date: Mon, 30 Nov 2026 20:37:54 +0800
Message-ID: <20261130123754.73282-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wAHDpcjbg1r9eNxKg--.61698S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tF1xWr1xtr48XrW8trWrZrb_yoW8Jw13pw
	sIk3Wjyrn7uF4kta1Uuay8uFW5WwsxXrWYga18Jas0va98Ca43ua4qq3Wag34DtF43GrZr
	try3Ga18CayrA3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zMhFIrUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gTCi2sNbiQq8gAA3X

The ADS112C14 buffered-read path uses the IIO triggered-buffer
helpers. Continuous mode also registers and polls an IIO trigger.
TI_ADS112C14 does not select either buffer support or the
triggered-buffer provider, so configurations without another IIO
driver enabling them cannot build the driver.

Select IIO_BUFFER and IIO_TRIGGERED_BUFFER. The latter also selects
the trigger and kfifo support used by these paths.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 31640de34d5a ("iio: adc: ti-ads112c14: add support for buffered read")
Fixes: 3e274d73aada ("iio: adc: ti-ads112c14: add continuous mode support")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/iio/adc/Kconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
index a802d8e..29db3da 100644
--- a/drivers/iio/adc/Kconfig
+++ b/drivers/iio/adc/Kconfig
@@ -1881,6 +1881,8 @@ config TI_ADS112C14
 	depends on I2C
 	select CRC8
 	select REGMAP
+	select IIO_BUFFER
+	select IIO_TRIGGERED_BUFFER
 	help
 	  If you say yes here you get support for Texas Instruments ADS112C14,
 	  ADS122C14 ADC chips.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

