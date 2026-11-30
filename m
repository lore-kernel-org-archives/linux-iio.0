Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042379;
	b=gocx84PHyVvXfi7gtSOb8wjeFag8odiOpko7iMgLC0cgOiuHPqr5CGkhW++xfyxRJK+b
	 hMunFeI/2qqkT1mfAEEnDkRg86V/iH3rqTHocjcs2xOvFfir8/QYFYtQ7YgOMXNJRKqCt
	 5B7Sdct6lN9X3YGYAoffuamNjm2nnwIVh+HaRu13NmD/49nRrOt3tFNUUyykpOjBcxJvT
	 +RLNEfAMZ2GXFO+sS3u1T97H1eqw7cftd8btLTVXA6XBFv+mesTzY7x35QLfAlI5UkjSQ
	 fpAykT5zSXYJdnDRHEOLHzPAjumaMcCV57j3OpWEicV+434P85HQs6WfjjGZ8BtG5Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042379;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=o1iSAkNUrN+lAbUI595/9rnDoFg+bUvVui5+Bgeioa8=;
	b=BKsRe7Jg7Tw5JZb0Zx+aLogyUnKRHiacy3WBKmB9ets2PDw5DSWJOve8CIZZJ3Z1e5JS
	 QYCkChvrf9o+vCYO+FCB68b9HYU/lQPSgTaGVsxU0V846tv6kwzLbQX7aI4ZZK6wLUfzO
	 c1K5a7oJJxaGEgH+1wDaYxvoKzVERBM5zc4etWsRelvAQeauHpks/6+b5Uqm0Uzv0/eiv
	 3yMAahkVs0pg0Q1LiBghfrR7iI52F9vOdPF0103dYozBLPyiuAITfONvVtp6VWo/EK/rO
	 CwNn1KaHdpJXg5KZi3l4Nsl9TIa/YdCfoR+RBFdQe+GxvWdP4gmF0yUOGzCIFmNvyCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dJkp9nQI;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A59606A31C;
	Mon, 30 Nov 2026 12:39:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35A59606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dJkp9nQI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=o1
	iSAkNUrN+lAbUI595/9rnDoFg+bUvVui5+Bgeioa8=; b=dJkp9nQISO/hKEKNfE
	9Y/RlCiL6gRFtesD8M80NKV7D9lg5nwkxQnkEIQ+vLzaNSe6Y+h/BWBR0Dxb00Ao
	nzmJBzsEya/3Aqp8aaV8VnlZl3DVtBcVr0bXJi303DRkyzR0VsTDnIDkp+CliTcv
	Qg2bX4ICo0mRe6hoS+CJak+4w=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgDHfx5hbg1rw1EhIg--.35082S2;
	Mon, 30 Nov 2026 20:38:58 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	songqiang1304521@gmail.com,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] iio: proximity: vl53l0x: select triggered buffer support
Date: Mon, 30 Nov 2026 20:38:55 +0800
Message-ID: <20261130123855.73520-1-hppiscas@163.com>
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
X-CM-TRANSID:PSgvCgDHfx5hbg1rw1EhIg--.35082S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tF17AFyfWw1rJw1ruw48WFg_yoW8Gr1rpa
	90k345Jwnrur4Fyr47A3WruFyfu3sxJ3yj9F48J3s8Z3yYvFy29wn5tw43Wa4DArs7Gryj
	qr48Way0kF48AF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0z_byZ-UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7QLRmmsNbmJn2AAA3x

The VL53L0X interrupt and continuous-mode paths register and poll an
IIO trigger and set up a triggered buffer. VL53L0X_I2C does not
select those facilities, so enabling this driver without another IIO
buffer consumer can leave the trigger types and interfaces
unavailable during compilation.

Select IIO_BUFFER and IIO_TRIGGERED_BUFFER to provide the complete
buffer and trigger infrastructure used by the driver.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 762186c6e7b1 ("iio: proximity: vl53l0x-i2c: Added continuous mode support")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/iio/proximity/Kconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/proximity/Kconfig b/drivers/iio/proximity/Kconfig
index bb77fad..0793a53 100644
--- a/drivers/iio/proximity/Kconfig
+++ b/drivers/iio/proximity/Kconfig
@@ -236,6 +236,8 @@ config VCNL3020
 config VL53L0X_I2C
 	tristate "STMicroelectronics VL53L0X ToF ranger sensor (I2C)"
 	depends on I2C
+	select IIO_BUFFER
+	select IIO_TRIGGERED_BUFFER
 	help
 	  Say Y here to build a driver for STMicroelectronics VL53L0X
 	  ToF ranger sensors with i2c interface.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

