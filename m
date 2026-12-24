Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133145;
	b=opxvjpQU4c+Ts+AB9/4sZnTw0yQHdKK0KwFf03+K/He95UuQWXO8ksI8awaus+eOZDN5
	 XWpwAYDF2HGcPVPzjUvK+bkxuwdO5RRMEadBTqi4B0mJmAhhtb1yy8KF6cJ/ETZ1m48V5
	 OniK07yFO85/WZedPn7rweGrQ3xAx4gen/o6CdU99+wiG7Hj2Mojdl3gTxBsx/iAjWiRj
	 9AjWfPpsnruUQQ1Cn/gAcvcT/TfPtHKV80dnx5LlCBxMsNbtf6S6W7mYgKRw7YXW24gGc
	 mlmPJN2kI0NXBemUSiPi4iWXkvSjgTfx2cZ9ISIKNrbYCf7jYMT5W+gGlXkaBvR6mow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iqNbPLjSzOEhU5QQNDGn30SoCkA2Lk4Z9G9ywF2BSw0=;
	b=Er07STBY6r1W3soLgvT/H6aEOWhmRyEdyo9uRYxGUlsYI1tSi1VEgsLyZzwTjD4I3HC2
	 oltRGeKyMIl1HqlAsxbhbdzDM5zWoq4e60tD6wILdlvP+hSRTTA142oudko9mfyL3mHX1
	 B1OEcxPrRjRwOPr+fGuaSZLJwMYMQpi+AidhaWXAsZtHFdaLttnpyMHPB78txcbjb3qEX
	 Dh0blzpWPkWoPLlC7vi5A3I+l/9PjIQ0tLdr1RkPYYLAoBu9Gzxq9lsDSXLc0h0kJzpJG
	 PR/ML7+CvpCBcOLps6L2nw0et/TeGBpNtmM9akeUeubchX3tOmFY+mUBUZrTadwdrOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bi1QVRvO;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85435606A31A
	for <linux-iio@vger.kernel.org>; Thu, 24 Dec 2026 17:25:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85435606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bi1QVRvO
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a2a394335so4105393eec.1
        for <linux-iio@vger.kernel.org>; Thu, 24 Dec 2026 09:25:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133144; x=1798737944; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iqNbPLjSzOEhU5QQNDGn30SoCkA2Lk4Z9G9ywF2BSw0=;
        b=Bi1QVRvOCo2BfGXAl3Ns9YHmFp3AKQWBy8VlT9ChfAY2Ar5+7zl5t69Kt32qq28kmU
         Bft6ub6Usqg+cR2gONy7n6FG/vk++GzxUQRwKu+cWZJWaQ8gLB8xOQIAskaVNt2V4xLL
         2Nf2yi2LlbHLGhAeDz/PDRsVGDt4fnOLe2/R8gzrwvIXL+atQ1Gsyr0ImfD5zp1D+N+j
         KQhM7yu9Y3p5oZ68vjv9PS977wJYLNMw+X0gTwejZ66OZZE+Jh3y4nPXU66wdUA/1ppQ
         nH/ao/bCo5nEa1q+sqGLtsKtNbx2KiPNjzT6HNyrAsBIsYNU5OzlAnHOLHuZgEccFNRA
         meCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133144; x=1798737944;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iqNbPLjSzOEhU5QQNDGn30SoCkA2Lk4Z9G9ywF2BSw0=;
        b=P0BvGAx+pM3/Cj7OOm3PYOF6lEHAiwkpFRvptXNnPljELI6sBQAbVB2+IM9V5rt/nk
         DfssVoFR7jXY8KU09syTPSZpB0Pp7FsfeavIHkF++mljahcwzRO8zzMBPL9B07OHcS/8
         jz90iu6sip/JcwY6ySv/Pe2cYA0ckISuQ8UbuHPTDzeNsfnhGVTfIghAKaMaSdWQXhTN
         BHv4ofQzF6Jw8klTER2h741PE3MXco1JoY/EKhJmH03/sfn8zgwmaG1pOM8Ek82g9c6O
         66Ed7+mTU+3exnE/LE2ApmZiRhQ4SeEeXYRPI1TbszUTLt1fcP5elHMydIZ4AxyheV/6
         iK4w==
X-Forwarded-Encrypted: i=1; AL+hErH9ULT6CZ+q7U76sZRNCOUHFmlWRA5OcrdlOcUYYJor5SlvQSxZJkfgLm7Z7dkmghz2eNJnPZJbUrg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHA+XoPUGXIAO3FDySoxs5qifw54x22w9yyukb6Nd/RJUg6rHL8
	4vRx9Je6UZCKpD5LB9e46zscWGERjMUsJLLHmZwquU5DfWgOvjV3iAQU
X-Gm-Gg: AZFdTZdCZGkPXHKayXT5N43jXJxqthbSRSVMRvceEdWwkL9RHjaZhduRxinzWOZlw87
	7FkgY4czqPAhK/Hun5UOkzcc9Si/ZkqSy5kbkkgd8XiyWEhaxag9boJ3DF0g4cC3dze5Te1F159
	08SFwbWdQ4sVTqPnBgdCUHaPHWJsZ3749fWuiTXADtgOLF+WK+jOrR3czRncoA0Ilk9yNKbHUUi
	cWQvJFRvMmUQzCBjf4DpPlZHfxSI1bhRAN/GZCuT1LOVA/WY7jyOf+bum9PIzad3PAuAqGAQZF2
	xI+BvY9BwFBIbWlac7YHC7HSj71QgcWLW48mlnXoxGDcfK+Sn0GkN5GFU4osCWFqIoMeJidafMF
	eYVPUfvoqqnO8y3gYba+a/Ya7bGcfdDZLvoHmkLj00lD0X8Q1REmvAi0tJp3zBiKwhje/rpUpHE
	tFvuiowp5BHGgEOBpgxFKJljMcGDyFxzq8V5jrDS2PiCcxzk0J2EiRtx9GG2MqDgsack/kIW8k7
	LrIiHOuRB/EW2cAxPPWJbPQFmdZI/bSVCEWZNAPv1L2uvs/wsIWYgWBQ5qZ4dNXHShiIFGTOe0k
	4OM8elbES8Mhu9noaz1LS3U5sDFnPmvNpmE0AnpRRoiuKQ==
X-Received: by 2002:a05:7300:434b:b0:383:1bfc:f1c0 with SMTP id 5a478bee46e88-38b277f529amr12913190eec.32.1798133144297;
        Thu, 24 Dec 2026 09:25:44 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm54839438eec.19.2026.12.24.09.25.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:25:44 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] iio: accel: mma8452: fix unbalanced regulator disable in remove()
Date: Fri, 25 Dec 2026 00:25:38 +0700
Message-Id: <20261224172538.1920205-1-congnt264@gmail.com>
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

Fixes: 96c0cb2bbfe0 ("iio: mma8452: add support for runtime power management")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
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

