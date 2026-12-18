Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584297;
	b=nhmDNSJoM/SUvYrI1//KLRGLxbdia8TiE5R59yj0ONkC3oMS7VrneBq3e+gz+8txgX2u
	 ByRmUmnaaxBQT2qBBvQ2WMy9gz5eUc9YoZh8zJqynvnnvtCJboBazF70vgsjD3knAWr7P
	 obdu4/a5yVpxE5s09dJf37gXrzOKbxUmVa3Jo2cAq2Gn1YaTX+VXIt2NFoHf1BvMBh+9v
	 pMBFn1HjZyh39+LtGzMGEG4UtM4C5H1FBp600DTxjYHl5uQQfird8C3NWyv8VdCl5WKXk
	 /6ECYq9bk91ISdfqKVeQNYoWyT9HUaOaR/5OYvpRL3a+bgJT60K89yBC1T2PynkcbGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=owMDXUwGV8Bbkg8TS/tbQYXdsccLmhm6WQPGTrUjFdw=;
	b=iJnpu1RnvinwW/lfm5eimNryhY2WMHO73pDPDUliCp/774Tjp353Z75uJcDrejrqh3Dn
	 f96aRSIdMalUwBM5OzRmsXQPb5bJpFRCar5OPgQGOOgrcaa1SSC1hC0PpjHO/vTixZHdR
	 biseEOgoSqBjjKu3rTPmY+4uw4rYCySmm5gz1ZVTLtQVZgd17dWn+AwrKUA7hCWAFEex1
	 FbGoAwK036p5qgxGiXSwscpj/1vQvSGGIDa6mHIgBAh+LTxOYrEmnczrqyctstHT0/CoW
	 20OM7Av3Hq/+pIfh8/RXaJzsvPQIzFJfnPimg9cYTI5AIVOCkJNmeFW/wE7wVDWWZAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gyYH2XQY;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8964E606A333
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 08:58:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8964E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gyYH2XQY
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so1152485a91.3
        for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 00:58:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797584297; x=1798189097; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=owMDXUwGV8Bbkg8TS/tbQYXdsccLmhm6WQPGTrUjFdw=;
        b=gyYH2XQYCFdZB3znCGEA//0skWfCgVfQwB1uja2yyouV6PY4h75hAKChEwHddISuDO
         FvX6fUmkLnAWKHG3PPdV4BgZ0GI3R2PvMmKWjvYPgu+MoxGtlItiyPfGeUIAuISNHbaO
         4ruTDZGVMXzUDM0HZcI5XV2y7dXSgc5qlLMC9/VFiG4on36Zu6f43ZdMIhgWX70W4p3/
         DkvxptjynzPoOGDT6uxOg/rHYdx9VL/BqvcFj8tKj9ecRAzP8T7ZP6qUlNcijECWjVFZ
         KZmXPvHorwdYZqxDCDW5mzVwhneWWtxWkba4bpBu6XnxZkWq+bIvq6MSkP6zfYMfFaLR
         rJCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584297; x=1798189097;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=owMDXUwGV8Bbkg8TS/tbQYXdsccLmhm6WQPGTrUjFdw=;
        b=F8FzVOBUS6fIHK5wyr6/e2KkdmhwcISXYRfCnOyNtMxQzQA/iC9JtOndUP/0Dj7x7m
         Vf08KkO2FQfhcqFAesgIfXp+7skAY1EsOWEBQfhuIBMLza4o1JgEZ/C+xkYjTvu6AjPw
         JHVLtWHAtc1uays3hF4NQrJdKZEWe7GAajio8XMYsgAbZepRvrxPs9DecCHrlAMXN862
         81I4LwoyIdC6Td6K1JGHLBKQWB8J1RL+z7K3vZir+ejZRIBQ7k/Fh4ZiA6iB8M5N67f6
         T1XvZKwNlNMrrw3d9CbUnHfzt5fLjpvkIrIpBstiWDv+96WqtZcCJijvSgU2SE91pZeS
         u3SA==
X-Forwarded-Encrypted: i=1; AL+hErFWw0ScFi3QIksKkiIQBojIVFr+K7j5dCwSWLxIe2IkyUsmnxF+CzEQWoNARgE0x3mqdm8s5hyI6Fg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlzpPP+TlLxZm8ly8IqGENnw2AulUJI2KdUoNbX/0x2jUizj/S
	q7acWuhdSVyapiYdEBd8Y1cFirsxr3kNL4hP6Tk0aMLTshwNVY8wkCkX
X-Gm-Gg: AZFdTZcuol+snK7QcViyOrdkiiJJNg8pWwlK3rjsSwNU83xSF/DhLVrSHLYJoBrdhqo
	IVKQwss6cV1Btyy7/uBTg7J3wVD0kw3iEZx7OBL5cboSTsMY0C/Fu6qGPMYpIM/PPQ+mHSh/+bz
	D+hNqczf+wWszDFoIrt+fIJ4fGNghPgyBjFYg/T0wpRQ/FAdAh3ye9lY/DzBudL81Fw7bnq2uTq
	LO/yJAmBeFWzmqxK+1XMMLH92pnZIIgzkOc1ocDoWlqR2xajrIrLXNLRJg9wsWHhvLFH7ZDr64n
	UoCcUgcCTDZbx1/pDKGItId17wraSni2EiUj0zla9IUH5PGqHLTtjmsjl1fMODrwPeURzfKc5ql
	zECyNqmuoa7XJicwwkpjRYIiYaPSwCNa1aMbKs0b/5MwLTOduwBnZAfrpIxAs9HcZso5Pt61ipk
	bit/XrAvssKPbWMy/HV+Unn8aQqEWkbABWEP1EHgP9U9y4YE18rKQgf7uO37ie5LWpW/OTOhORG
	VpWsF9DXHKHYF5/QycIJaM67o12/aKz4hq8oMLVcq5JkbwipM5EEO7RN/eisliwlkCIktN5VbK8
	RmIpj0Ddx2521qExo1G0q5uEQVNw8m3Yo839Lg9HfgXhOQzbQMRn0THb3cgmVlO8qrd6tztFrzb
	zhn/Hig6d71+ZjyRolmElONGl++J+jD16kk5YSoC6XhMcGxJl4t0X6w==
X-Received: by 2002:a17:90b:1e41:b0:3b9:91be:463 with SMTP id 98e67ed59e1d1-3b991be052fmr1166404a91.65.1797584296899;
        Fri, 18 Dec 2026 00:58:16 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org. [2605:bc80:3010:104:21e:67ff:fefd:7034])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbd9bsm20363684a91.17.2026.12.18.00.58.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:58:16 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 18 Dec 2026 08:57:54 +0000
Subject: [PATCH v4 4/6] iio: potentiometer: max5481: Drop variant enum and
 use individual config structs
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-b4-max5481-cleanups-v4-4-ec082fa009c0@gmail.com>
References: <20261218-b4-max5481-cleanups-v4-0-ec082fa009c0@gmail.com>
In-Reply-To: <20261218-b4-max5481-cleanups-v4-0-ec082fa009c0@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>, 
 linux-iio@vger.kernel.org, Joshua Crofts <crofts@kernel.org>
X-Mailer: b4 0.16.0

Replace the max5481_variant enum and indexed configuration array with
named per-device configuration structures, passing their pointers
directly in the OF and SPI device ID tables.

Reviewed-by: Joshua Crofts <crofts@kernel.org>
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 drivers/iio/potentiometer/max5481.c | 44 +++++++++++++++++++------------------
 1 file changed, 23 insertions(+), 21 deletions(-)

diff --git a/drivers/iio/potentiometer/max5481.c b/drivers/iio/potentiometer/max5481.c
index af4297574..044fe4621 100644
--- a/drivers/iio/potentiometer/max5481.c
+++ b/drivers/iio/potentiometer/max5481.c
@@ -30,22 +30,24 @@
 
 #define MAX5481_MAX_POS    1023
 
-enum max5481_variant {
-	max5481,
-	max5482,
-	max5483,
-	max5484,
-};
-
 struct max5481_cfg {
 	int kohms;
 };
 
-static const struct max5481_cfg max5481_cfg[] = {
-	[max5481] = { .kohms =  10, },
-	[max5482] = { .kohms =  50, },
-	[max5483] = { .kohms =  10, },
-	[max5484] = { .kohms =  50, },
+static const struct max5481_cfg max5481_cfg = {
+	.kohms = 10,
+};
+
+static const struct max5481_cfg max5482_cfg = {
+	.kohms = 50,
+};
+
+static const struct max5481_cfg max5483_cfg = {
+	.kohms = 10,
+};
+
+static const struct max5481_cfg max5484_cfg = {
+	.kohms = 50,
 };
 
 struct max5481_data {
@@ -127,10 +129,10 @@ static const struct iio_info max5481_info = {
 };
 
 static const struct of_device_id max5481_match[] = {
-	{ .compatible = "maxim,max5481", .data = &max5481_cfg[max5481] },
-	{ .compatible = "maxim,max5482", .data = &max5481_cfg[max5482] },
-	{ .compatible = "maxim,max5483", .data = &max5481_cfg[max5483] },
-	{ .compatible = "maxim,max5484", .data = &max5481_cfg[max5484] },
+	{ .compatible = "maxim,max5481", .data = &max5481_cfg },
+	{ .compatible = "maxim,max5482", .data = &max5482_cfg },
+	{ .compatible = "maxim,max5483", .data = &max5483_cfg },
+	{ .compatible = "maxim,max5484", .data = &max5484_cfg },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, max5481_match);
@@ -161,7 +163,7 @@ static int max5481_probe(struct spi_device *spi)
 
 	data->cfg = device_get_match_data(&spi->dev);
 	if (!data->cfg)
-		data->cfg = &max5481_cfg[id->driver_data];
+		data->cfg = (const struct max5481_cfg *)id->driver_data;
 
 	indio_dev->name = id->name;
 	indio_dev->modes = INDIO_DIRECT_MODE;
@@ -184,10 +186,10 @@ static int max5481_probe(struct spi_device *spi)
 }
 
 static const struct spi_device_id max5481_id_table[] = {
-	{ .name = "max5481", .driver_data = max5481 },
-	{ .name = "max5482", .driver_data = max5482 },
-	{ .name = "max5483", .driver_data = max5483 },
-	{ .name = "max5484", .driver_data = max5484 },
+	{ .name = "max5481", .driver_data = (kernel_ulong_t)&max5481_cfg },
+	{ .name = "max5482", .driver_data = (kernel_ulong_t)&max5482_cfg },
+	{ .name = "max5483", .driver_data = (kernel_ulong_t)&max5483_cfg },
+	{ .name = "max5484", .driver_data = (kernel_ulong_t)&max5484_cfg },
 	{ }
 };
 MODULE_DEVICE_TABLE(spi, max5481_id_table);

-- 
2.53.0

