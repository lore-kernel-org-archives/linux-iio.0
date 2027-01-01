Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790517;
	b=ReD35RGtPYtULv9UHysPEApKr1KFNLZzR5XkpAqdPoXCNtCSq2omnXTKrcjEK9cPgiff
	 v3ybC4lSnkU49Ef4UV4V1gk5oqm8GJrlMHAw0SZd2lNouhzpzRbmvQ+duL+z37DaoCxun
	 BHU5Ba69b6hqbHL7kbVBiJmeB6Z4nswHWZwDdFbGGwuKpdMqweWYmF614vanaPd7zhoTo
	 f/aScH42P+2fB+Yr3nZQ9FLMoRCHXdnJVX6ZXY/2kp9NyNzQbMpOzenSJGBCR8XkPs6jk
	 9WH9CFej/qLbjfPIq/psWqqHsChGhscadmDjBDvYjKOhHTIcNUUvnUEQD4GFkDFuVQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nMZCuMJZqiaCJiNFLIL5SNme6s1/CkTWrQK2hCrAI1E=;
	b=4ck+EbNgCVO+246zvDWnwwVOW1p5LcXI2oIqki7fJeZRihk9NPfY2xQScTHQtMGPl8m6
	 u6kCxXSYtS3QJFNgdtJhaMcCWIwxIJXyLJUAvBg+Vz/4uY7y1Gbuw6UUSUBhQkFSYd5V7
	 gkMg6VSu/MtCFteq0hli241I5K4igWTJUJizeCaggt0PRonKlhzwHOxZpGyPhxbqPQGAA
	 OF3oz2ZtY7edYOIc4HxLWesaWS6KJr8L7vrmCOFS/t47zceoVM3hj3cmsX9DSN7eFm9IP
	 669CPWgUNy9YuIasmnI7109DetE44sVpf3+YRYreZEYT/0SabTePX/FiGVaHJnMm5DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FhgVJMuo;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF95606A31F
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 08:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BF95606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FhgVJMuo
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3cf6c1f7a67so5542801fa.3
        for <linux-iio@vger.kernel.org>; Fri, 01 Jan 2027 00:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790515; x=1799395315; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nMZCuMJZqiaCJiNFLIL5SNme6s1/CkTWrQK2hCrAI1E=;
        b=FhgVJMuoqgJakK4eE+eTnSj0WiDk7rjiq4ih6zRFuSh9rrY3K/VXISJfjHpNqpCQ7n
         e1JzfvinTwRg2S0AZcxJh13UVg2xwXR0WKqTDn+u7lKSXjPb/cx7Kzu6UjGQ4omay8zT
         3Itp2Bpr+OMVW/o07Q7Y7CT2knWQkrFgJBXDQLFmko75APp+UtjrjPAnbpBujVdDiGhh
         TZRSQY4emi25EqB6cM658ZtDnSBTSa9vqLfGqRhEqGmq3LW0gwTFLd6NwunBZFLWSjth
         3VRjRcwJewkFEJuWAxhhBqcuwO2yP14gj44SWorcyWYQhVY4ZIc5tRsdJ5KGLCrbYDW/
         NzoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790515; x=1799395315;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nMZCuMJZqiaCJiNFLIL5SNme6s1/CkTWrQK2hCrAI1E=;
        b=z61qLz3LuR0DTlw7Wd7wXdCCPhzuYcBhLjp9wUsG1cW7MYwHSfb9W7doRS5/Ovk60g
         wjoesNpQQH/JA4EZahQxWfTlN550rIdQ4Y4sSD10Mm5c83Tw4kQaL5POTwDVd3k5rmg6
         HqahC5m7yePU/UXxxPLoe+So9AKqrWKRKZzoM9XqEoyb74DUBIa6h8LZa0BkDcsYzRd0
         heF/xSP9NCzNEbijauptqow6AAFllG+7OjX62sVacMJ9dvFfkLuj1MnMD7HgJynDtD9E
         /g2WkVgGgN7EqbsRiQFBq6Nmx9Y2me1eS4R70groZp98aMyAfU1pBUK/eiIFvU40vjqt
         ff+Q==
X-Forwarded-Encrypted: i=1; AL+hErFPekGhVHqHXkZWjhJige/Hxg5h8zYTnvdeopYa+IEGg8WkKVb/GNKEm8G/NB27Vi2CPlw4xfI5hHg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZm1eM9136lMwVSDw53EC5nKX4p1SBX9hw08QiUi5BEsl4G3Ua
	G9MAOsKkcfFuJ59lpZ29Hea9fApveqpHt4FJMbbX5MD/f8Ea/5aMLvrq
X-Gm-Gg: AZFdTZcQqnmcXe/Awcw6lnbS3815ip0sVTH9FXDKCzH+JlJAPIGK9yj27+P/hQuO6rm
	ABB3D+MQI42AK07MxtPbKGeHw4V9OD8kJ1elhDI5i9u26QvEGLQyXy8nDNbZgFjtmPaffvDBrj2
	IHS1Y6WJK2UDO+RNbmvXw4CEChfG46FAjUW1qWaQf+sZwxDq8TO5GAwwLW61a2Lxmi9uofUsqAY
	nh/LiNPLPR3Xda3bUgUIVplymRdbCgGdxv0LyJkVcFh3OsyczTirxQHDeZaR++y+63nfb1dXnOU
	/i5BRFA44TjMdorYdOTjXfiq+Fq2i0g6Gcuq6Vi3z6CGrDcXhm90AI9NwY2n42cGDGL2hxsWzx8
	XhdrBf2NpD6r0nGfik5WGBbJj6QI+OEP3tezWhdKaySH0jSeFiU/1ffMjUQraNMrHiFISugeR4z
	We+Lag3TolN2hAHsbXFkeszkImtHqiVEj1QCV2/cC8b4APTP/OCOoLFHCPXt1eXyXh3N3sc4QgJ
	e659HXT1/f7ZY8pKZ8J6DqBFqxa2+LGv7wWTtNsnIZmSzABPLHftn4id/K3Ue3p5PZQemYkfMr9
	lshgWLX7L9sBIQd6QhHbEEDbkGd8HIn8EVzyXoPIQUQ4HGw2svyPjRTCgi9m2XBmyqGogvEV
X-Received: by 2002:a05:651c:1992:b0:3c6:88fb:7d81 with SMTP id 38308e7fff4ca-3c688fb7f0amr42132331fa.12.1798790515066;
        Fri, 01 Jan 2027 00:01:55 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2027.01.01.00.01.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:01:54 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Gregor Boirie <gregor.boirie@parrot.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org
Subject: [PATCH] iio: pressure: zpa2326: Propagate enable errors from resume
Date: Fri,  1 Jan 2027 11:45:57 +0400
Message-Id: <20270101074557.492-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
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

zpa2326_resume() ignores an error while taking an already
powered device out of low power mode. The !CONFIG_PM branch ignores
the same write error. Direct and buffered reads can then continue
while the device may still be asleep.

Return the write error. In the runtime PM branch, release the
reference acquired by pm_runtime_get_sync() on failure because the
callers skip zpa2326_suspend() in that case.

AI helped review and draft the changes. QEMU injected the enable write
error without a barometer.

Fixes: 03b262f2bbf4 ("iio:pressure: initial zpa2326 barometer support")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---

diff --git a/drivers/iio/pressure/zpa2326.c b/drivers/iio/pressure/zpa2326.c
index b38493ff3b8b..b0014cfb4372 100644
--- a/drivers/iio/pressure/zpa2326.c
+++ b/drivers/iio/pressure/zpa2326.c
@@ -675,7 +675,11 @@ static int zpa2326_resume(const struct iio_dev *indio_dev)
 		 * Device was already power supplied: get it out of low power
 		 * mode and inform caller.
 		 */
-		zpa2326_enable_device(indio_dev);
+		err = zpa2326_enable_device(indio_dev);
+		if (err) {
+			pm_runtime_put(indio_dev->dev.parent);
+			return err;
+		}
 		return 1;
 	}
 
@@ -718,9 +722,7 @@ static void zpa2326_fini_runtime(struct device *parent)
 #else /* !CONFIG_PM */
 static int zpa2326_resume(const struct iio_dev *indio_dev)
 {
-	zpa2326_enable_device(indio_dev);
-
-	return 0;
+	return zpa2326_enable_device(indio_dev);
 }
 
 static void zpa2326_suspend(struct iio_dev *indio_dev)
-- 
2.34.1

