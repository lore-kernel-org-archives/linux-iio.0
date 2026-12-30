Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619117;
	b=aCSYEmIAT5TewfY2ZKs+DcOTusc+8Q9voJMbmdF2sssUUSiLfr+A4aOQbARBqfq7T+67
	 +mdDZw4jOsMTvocv+P1Qsld0qSMb0315ZYYefkg9K+vtjBB41vzVlWZxEnYK35pptdaJ/
	 P5//sbO2GjxvUbGmPWH2fpNY3SSw38sjm/EUX9bA1OdUwEcwXEhorISqog9+73wodBqiS
	 KxX3Xe3p+VvFoLVMnn4ZLwESjILGFR9b+ebROq/P6wxcz8FpMS4nb68dLwncOpO1an9wO
	 i2W/tvJt6q3tlhtYgwFaTGgj48J/+uf4SUMqtIB4UFYCa3FXDorZr8t9EkHdnp30N0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Tn+nW7yr6FiA8Wu5KbPM94Mw+wEevrUEAk7sYH/1qlI=;
	b=Xqmoay9OGtvHG00Jv9rBo7oShAyf73ukbsLR54zeBSRqDsFQKjLU7RQP9ysIjNqKfiRC
	 TzWo6lfh786icrLX2/OPrhbZ1xO+bBsLYqvwYafrgZv8PjQj4aLnC7craOB8GXpAtWkOg
	 D5GyVdl2XdKMFG+QfS/vAAIugxN6/PWAKGdF1Qyp+wP1BIJhz9P1489RqUVyjI7JbWNpY
	 84r5hoOSskr6cYD42h3X+fyGbmi4yfSAN6DEDjte1CYu95BKJhoo9e6bNtbMS1pEfxG/z
	 lYnWjudEwPIVvxjrbfbClDTzbp8G0l/zDjv84RF85+3M6AqSWrSoPJXxs05Y6u4LJKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XMpYBh8u;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A3B606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 08:25:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9A3B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XMpYBh8u
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f71330bc20so60115725ad.0
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 00:25:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619116; x=1799223916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tn+nW7yr6FiA8Wu5KbPM94Mw+wEevrUEAk7sYH/1qlI=;
        b=XMpYBh8u5SHHjDzoe1D2KxSSWtvOz5H0JbpZR9cSIII7wfHCI8pfQIRQK6SnidcbWO
         h2ynFHYue9Vf8XZOcocU38U3axu/pUXdDUa3KOCDmf/sag5+JTJQWZR0ntfR1FpMYbtj
         veB/zdFZoA9m4vWLk4zJzTPhJtwiUBi+6u0ttzMaQclDGfR32a3DCImqnIL8yXD/NLVy
         P3Icei5DuphoXRf74lSAHumFybYrqJRDQBAKJXYkNfoy2RKC3u7cIiOovccTShm/FWxS
         Uvb/8N2TpnXNrnP1S/mfgKtZnb3u93wgVQE83Z4hHIp0BKeDMmVO3mZpeWWi6Rbn8R3/
         xPyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619116; x=1799223916;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tn+nW7yr6FiA8Wu5KbPM94Mw+wEevrUEAk7sYH/1qlI=;
        b=nK9onJzkniE9gxGZ28QP3YLE8YlyQaqK/gBPjq9vIIaoj6qwObbT93e+jKInvJh/cg
         OxUlLec6mNbYiavbctVc+KZNjGUuQFmRysUgOjCIe+5yaCtmBYMvboaTNzq59DcdMAUL
         Ez+4euSmzMzNctQeAH7xt4bozKrdtSsAeEnOWs9EcjzNtEu/AWSEg7pInHsJ3bWmsxJa
         Js1qso/lFtJmWFzdPEWtHjkreWn1VW9AYlQDC8lx7L+MxK7Fi7EAAlPc/p4rL8lVNTBs
         Yt5+EotgdvVlRP8qeoft9yomszz24VvrZTTb9CfZVzB7RyEm7QEeo739FTROv/7WOx8Y
         Timw==
X-Gm-Message-State: AB4q+uGlUih+zuQY7v0rW/vVJUHQwgz8UNPbGMMlJb39uxAkF0gv/7ei
	U81B+MkGw1Kudl3xu5MFAVtDkcIdrh1SQ3ZWYpPzhArOkMObchStjgVW
X-Gm-Gg: AZFdTZeBMuhc7SMp0nsZFKe+oHhi4giXAN3Y9PDzuKmxEThCPIC9qtZodob/EhBK1Ps
	W/h5b8utx1byXPjsj0xapE/vQzLMzeEHgGLnSWsMDbKSHJSQf597o2+M2AviHS90kV2aNv2fO9o
	pjWZ/IgK/8JGoksqc5KsOSLWBj91187s2wA4VAMdkByHMJ+aIWDgam+66KiNdsnmGfiBePBlTHf
	sE4Xxj3mbBWQRtCgLmCzorAhkQFHgyyUudhccEhFI5QHFADn/Jd5RkpTho3Q0wg0IDfCLXbPXdn
	p7LclIpCQBnZnIOoFrqF6sCEk9Snr8Xt/vy9GK5UzyT13DqUgGQrrjWBENeW5A1UQebew0K0n65
	GL6GKxktba1rM3PKHCtFbimRt7yofr+VPViheN7IB8w1HbUbbvJjY0lH1Rggc9X0j1UPHVo+Ctm
	Tp5L8+pQqt1CoQZ5RGjBVjG8rBqeVqWZ/UqCQRHQCcfUjLUxOjyWCwTlx5154U2u0veedwo4biO
	LRG0CkJX8wCjo+HzHHyvbUjolo2+OnuIX4Y26d98HSZpOHg9DPeTqsSszMFbpQO3GNmly9yya37
	Hd0KzzhOcaKp/j1DNjRzsQtVT9LxFzRIH3CckR9wBl7WxR4gJ/xHh46BZmosZbgpqLPZSwtxbQ5
	y38owRqRuXdX7JxCADTl6bg==
X-Received: by 2002:a17:903:46cf:b0:2ed:8bce:aa38 with SMTP id d9443c01a7336-2f77210dd4emr219653085ad.3.1798619116003;
        Wed, 30 Dec 2026 00:25:16 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.25.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:25:15 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 12/12] iio: gyro: bmg160: support interrupt trigger type and open-drain
Date: Wed, 30 Dec 2026 16:23:33 +0800
Message-ID: <20261230082334.1664618-13-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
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

The BMG160 interrupt pins support active high or active low polarity and
push-pull or open-drain drive, but the driver ignored the DT trigger type
and always requested a rising edge while leaving the LVL bit at its reset
value.  Boards using active-low or open-drain interrupt lines could
therefore fail to deliver interrupts.

Parse the DT trigger type and drive-open-drain property to configure the
pin and request the matching IRQ flags.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/iio/gyro/bmg160_core.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/gyro/bmg160_core.c b/drivers/iio/gyro/bmg160_core.c
index 8686d748b1e4..ccddd7a29191 100644
--- a/drivers/iio/gyro/bmg160_core.c
+++ b/drivers/iio/gyro/bmg160_core.c
@@ -1058,7 +1058,6 @@ static irqreturn_t bmg160_data_rdy_trig_poll(int irq, void *private)
 		return IRQ_WAKE_THREAD;
 	else
 		return IRQ_HANDLED;
-
 }
 
 static int bmg160_buffer_preenable(struct iio_dev *indio_dev)
@@ -1141,20 +1140,35 @@ static int bmg160_trigger_probe(struct bmg160_data *data, int irq)
 {
 	struct device *dev = regmap_get_device(data->regmap);
 	struct iio_dev *indio_dev = dev_get_drvdata(dev);
+	bool irq_active_high, irq_open_drain;
+	unsigned int irq_type;
 	int ret;
 
 	irq = bmg160_get_irq(dev, irq, &data->int_pin);
 	if (irq < 0)
 		return irq;
 
-	ret = bmg160_config_int_pin(data, true, false);
+	irq_open_drain = device_property_read_bool(dev, "drive-open-drain");
+
+	irq_type = irq_get_trigger_type(irq);
+	if (irq_type == IRQF_TRIGGER_FALLING) {
+		irq_active_high = false;
+	} else if (irq_type == IRQF_TRIGGER_RISING) {
+		irq_active_high = true;
+	} else {
+		dev_err(dev, "Invalid interrupt type 0x%x specified\n",
+			irq_type);
+		return -EINVAL;
+	}
+
+	ret = bmg160_config_int_pin(data, irq_active_high, irq_open_drain);
 	if (ret < 0)
 		return ret;
 
 	ret = devm_request_threaded_irq(dev, irq,
 					bmg160_data_rdy_trig_poll,
 					bmg160_event_handler,
-					IRQF_TRIGGER_RISING,
+					irq_type,
 					"bmg160_event",
 					indio_dev);
 	if (ret)
-- 
2.56.1

