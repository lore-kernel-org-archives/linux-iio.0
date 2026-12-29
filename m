Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526715;
	b=Z9tkkGNQsbKWtMZunteouDkikmfoi0YGQzx+k8s6AgrNd58QhgJP+heVLX81DiDtsSkK
	 ohgoW34dF6pahg59vfVU1DGskuVOUTZxHBEjSUxWGk7SiNDpoSNz6rtPOEQAdsyICV+JM
	 Woia4HciQgvHGogM+GWoUixHNKGSpeMrjGFY+m+YJDUogKcznm53do2MwrLvBdDUla45I
	 jg4wiWUtycCpkx+s3F7jKciRN9nZr7LTuhivuWo33QoVbIziFIJLxmZI/ZFpapMb4TeUR
	 lfO1/EJDBoBQvOaauqmVl39SlTwRk7tW08Cqk+sgu7NCkHV+ZAPfEWPUfR+WanqxCsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ATCV26Hd3CC+9gYCF8bE1YwkwMR9ie0dPY9pxKnHnRM=;
	b=XT2wJu6nsGNY7h8Rp4+Odv5KqeMZjkZXC7JsDqa2tzFg+xr2eGbM+SgrMxMHI4mSw10i
	 Pmh/UZnodXAy1vaZ2vM6+DGLvwXrRKfUYxUFXQkmLiJsDZhd2LsMpsXpjgv6cfwXIJTDq
	 ko0kbpuyYQF7xqF6XBft/BbnVpZVI23oHAd/tOPhEESyDTsm9mYA96n/XMwLqZpl1dCiW
	 DDU2dThrpNJZTZSf9gwvrgOes4km40ar92sdhbiFWh9819ZTbE0hb1COI7Lk/goRaZxRk
	 Rjmp9J47xL8DNOkglWaH5i4uHdB+/H3CdmllzF/TJMVJHBpMAdNLCM3oaYrnDItQzAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VXe3sV/0";
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 877AD606A31F
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 06:45:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 877AD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VXe3sV/0
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce3cb325425so2351067a12.1
        for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 22:45:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798526715; x=1799131515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ATCV26Hd3CC+9gYCF8bE1YwkwMR9ie0dPY9pxKnHnRM=;
        b=VXe3sV/0enTlZ+l8oozavHt/QmrFbx0m/HdlxqfxZ0OlTO4uv6PO9Vh1PLxn4zWA+K
         hVbQlQqWLGPCmYDG/LwEPNMN4okDKwnbd/x2kp7AiieziW5YfTg4tHIHyu8sgyJHwxwZ
         eM5Aa4+QcDyJSwBoacJ9ELnurdG/yBsEB3bsMyILS+2vyKnuj6FEVg70tarpoLZzt/cy
         WDFpNrIFG/HAfRf5zn/RtnQ+CLbkMt4uHio/UbSLz+l3Fp62vaWmABDomTTu51v2JuWd
         X34Qq9stb1Ejrl5TloHe+9F4Qecsvd4+Y0WDZNsiGXzPpDXZarjf5yGjnLHG06Tx+8Bp
         H16A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798526715; x=1799131515;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ATCV26Hd3CC+9gYCF8bE1YwkwMR9ie0dPY9pxKnHnRM=;
        b=TagGo/JMmbF8ks/QBS7RFf7i/FHFMTwChlEgG4HGHIhzEVFTNYet6qEAkwNlWM+NtR
         uagPD71CMCejixSB7N1hX2wl8s+juBtsIV02s3HwivMrLsWLRn6SLS2GmoNfSlLqFpoX
         7g+rmLjx2oP4ylh5zCMquF/NgdkQTkDMnxVQjdS1qh8qgq3NWZZL0FZo13fz4+I5ccl3
         7ByzbZES4yEpn5AS3zS0TgiDP5/hiSLanI3vDf6emzCNrnpfuPkBPZZzw264E6PXYs9k
         oGbt1tSos9JtZ1eDE+TrHseKQTq0v9sJwyuYoJ4lM/+83EwXjHvhLrfp16ID3YhyPx6a
         cgmw==
X-Forwarded-Encrypted: i=1; AL+hErGb3zTqn92R70+xlvGtvC+zlQPMMKof0tToSwLWGVGBUcmqroffOts87Zia+kIfaghYaz2JXh9KdnQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYKcsyuBEVSTpoHUfovqY0EOcpVzWAfLhT+qAYr6H5PxTp5khe
	/yi4Tl6BBmTZ4AuSm1L+qJQROUS+QLHz7VRhjG7J+7W3oqioHr16YwwM
X-Gm-Gg: AZFdTZdxCDWzJ5XrUUu/5Vm+l5Z1YsVQer5Q+0jni3+Lf27KJXSChJdHN02iC38Tyox
	xV7gmCzk7aMJR4oRNxNxRqdr8wFlOcUnIVfeWpixhVAPANHJYORhZxCAIagpcaWbOvzWuUXw3dB
	Gby/m3RlY9yuKGauvJwqQXDHMLlfG2DyjCDy68o4ATi0xRKOKegVOrwvK/bdLhF96hwLiHua9mT
	wJ6n2py2dqHjmoKYt04TsOxorY9aNnEVWLptSchWkHscSOcD/gaDNO68f3Z82WNLJeIgb6V9N/w
	//2m7/IdQznh0ncqwk0xwRqqwgtAm6rk+0rG2ankF7A1LZ3ZhQ1YV7EUCXbLejp6RT6jvEDnNtX
	QHDz1nIweRaq6Dxehgax4RkmJjNRGXWp9yGZAksNvXxcAkKngJdux4hOZTK1RXNyEINhDGKNcjM
	rZ3IVG9CA3qyuFe1fwaDaFPzuJ8+N0xzXpqyz0FsKkDAJR0D8xMNZ7kmjLrktE1BHknhySvFjoR
	wUh1ioLCKaH0KzcQvHo5CvbA68lSSy+6ymqI388A903vnWVzNMlwCyh0bNhapYLvFCCRsGkpUuO
	Pq0aAH2w0+3jXbQy3qXoJ6Y4RVue5OE9PGv2swEYNHnl1lm+VXU2b8YnFpSzTHb2UWI=
X-Received: by 2002:a17:90b:1847:b0:3bb:9ff5:b5ec with SMTP id 98e67ed59e1d1-3bbbb453858mr18196078a91.23.1798526714829;
        Mon, 28 Dec 2026 22:45:14 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcaa9cb2bfsm4662209a91.3.2026.12.28.22.45.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:45:14 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] iio: accel: mma8452: fix unbalanced regulator disable in remove()
Date: Tue, 29 Dec 2026 13:45:08 +0700
Message-Id: <20261229064508.430672-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

mma8452_runtime_suspend() puts the device in standby and disables the
regulators. mma8452_remove() calls mma8452_standby() and
regulator_bulk_disable() unconditionally, which causes unbalanced
regulator disables and I2C access to an unpowered device when the
device is already runtime suspended.

Check pm_runtime_status_suspended() after pm_runtime_disable() and
only put the device in standby and disable the regulators if it was
still powered. With CONFIG_PM disabled, pm_runtime_status_suspended()
returns false so teardown remains unconditional.

Fixes: f6ff49b8a3b6 ("iio: accel: mma8452: add vdd/vddio regulator operation support")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
Changes in v2:
- Update Fixes tag to f6ff49b8a3b6 ("iio: accel: mma8452: add vdd/vddio
  regulator operation support") (Sashiko / Jonathan Cameron).
---
 drivers/iio/accel/mma8452.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/accel/mma8452.c b/drivers/iio/accel/mma8452.c
index fe62a903f0e2..2653b97e9f00 100644
--- a/drivers/iio/accel/mma8452.c
+++ b/drivers/iio/accel/mma8452.c
@@ -1717,16 +1717,18 @@ static void mma8452_remove(struct i2c_client *client)
 	iio_device_unregister(indio_dev);
 
 	pm_runtime_disable(dev);
-	pm_runtime_set_suspended(dev);
 
 	if (client->irq)
 		free_irq(client->irq, indio_dev);
 
 	iio_triggered_buffer_cleanup(indio_dev);
 	mma8452_trigger_cleanup(indio_dev);
-	mma8452_standby(iio_priv(indio_dev));
 
-	regulator_bulk_disable(ARRAY_SIZE(data->regs), data->regs);
+	if (!pm_runtime_status_suspended(dev)) {
+		mma8452_standby(iio_priv(indio_dev));
+		regulator_bulk_disable(ARRAY_SIZE(data->regs), data->regs);
+		pm_runtime_set_suspended(dev);
+	}
 }
 
 #ifdef CONFIG_PM
-- 
2.25.1

