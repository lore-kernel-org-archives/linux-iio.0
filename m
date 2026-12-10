Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938140;
	b=hJ/ubc23Mx71Y7MaPCAUDsZyXJWsMhLc3L1VvpAOWksamtWqWW2LJBtzPXNGloS7bKBp
	 +rSaDnp5xUacPZKUo7sIps219508/edSRPWrLI8qO4wjuNPWz3z4yj+dP5dMJr4M8g+8e
	 hf/bukRz2yYW4rr4EPqQo2zjm4fmDK++yPuuDoweLf6E5+1B4CkEAnL4ARF5mn9xpVcit
	 9aQlq8EHB9Hkr0ktSQ9RF9xV7Ido14Tsu2zjBU8qhHwlKHs4VIaCqGl1ebcOJc+uwziM9
	 oefZtL32pLcZ3lNXXVUAOfqjEV/XPs20yioPrrQ5cDvLwsTVuyDjtn/bcpkX8/zgsqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=nKkJl2LQUqEW7qqptXOuZz8N6X+eQwDriG+RJPhltlM=;
	b=rSLJ0ZOrO7KEU1nGQ+Uk6X03Xr4exL0bO+qq/87pZjAyNHzgpRslwwg8YhSn2CA2V2YZ
	 w5idyOoWekQnRnUmcIXvKoUzM31GyV59u5ufdKq7W80LeiNWTBzoMnHBVRoiSWPhZnb4n
	 P2crTLYh6rYZSuxfYYnNJA7DBZhlGsPCXB0MLaAHD0yrsqsuTQ9UYU6UH5eciEwA4rw7l
	 42s9ukOS/z8FtsPonMkCnxJSg0v0aD8iFn676RAHa396Ft6ub4/mHWleHYEJLiINDnH1w
	 dC8f9x2stiC41iUAwWoHKJ2id9jrSNcxk1hTLzk9dJ0QjXPlSPHju0Ob1StTa5z55QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hC/4rySE";
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48D2D606A330
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 21:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48D2D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hC/4rySE
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so221773a91.1
        for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 13:29:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938140; x=1797542940; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nKkJl2LQUqEW7qqptXOuZz8N6X+eQwDriG+RJPhltlM=;
        b=hC/4rySEOg9cni4mPlbXbK6zNTiSFGnGMLQKJI8cftACU5fV6bYvqh9rf51HA+QtnP
         2hwLCRmvqPInUMzraWw/79d6reE/DDWPFsd0wOXCbtqQOgSuVVroEcrDwRzMjq+RNZML
         yL9PfZdRNDXZjRAxj8ukJFrDHxc4FSd9emr+YwnSjXHS+WzMnfZLsKHaBL7H9Ws0F2yw
         ywc2POUvXhsjJQaAIvYv4owqGpG/lZkWAtMRYsC5+rfDpCEkvNG6G2JHd/WmxpSPEQ7e
         p5y8VrXo6iOeeRqwLKQB/8PTvsC8WJBxwVVj2ISixxvINlghVpJlEkyjTUgtck6zx5Dg
         qWxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938140; x=1797542940;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nKkJl2LQUqEW7qqptXOuZz8N6X+eQwDriG+RJPhltlM=;
        b=HHGPEDKQX8BlbuHQP6rgXNadMPu3AA6j6IggmBi4c2q9xy9+ZDaQ1M3QXRWSOTXpHg
         2/BPxKi6J9AQ+dEQtJQjlMjAU+cMpcNki6MmJzdpvASohXdqrcZwulZf6oNT49x04tg1
         /ujxE01iL3I29fO3tud9P4NZmNsbzHYkw/MJrDMILIrv6fA7EPiLm5OQ/3iyPqsFHsOq
         hTdXHJwrlpC2/pyrf7KTN4a73DElB25HLjZU+izpvI85WTLsVIfQ4Bk0LFhbfHOTqTrY
         ayDp9639c6jE6Pq7kZqvJyOKDiTNecnD39CFXaVjxMyMf/NwrVbkMnI1AV/iJ4S8Pw7/
         2ZVw==
X-Forwarded-Encrypted: i=1; AL+hErGd4xVssHQThaokhMd3Ra+Ixr7fFl+mF29gI9H0qqmJbRrDBhd4NZlkvAEkHkOwDAbNVuT4CzsAxVQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uELYngRUuGuY4lMxHiu6CdAi4JZmVjyGOFixw0DcCl6PH/NGc7S
	zBNIXQeJpmlLQb9+Z4ZHAS87nZEpnAAp6Ul5GiVLraxac7k6acgwbgfA
X-Gm-Gg: AZFdTZeBLbbWWH92L/94MidDYMj8T12Q+ZCM+OrwV/kt1nFvaQ4xXTgS8uMtLue9hWA
	RFdjEJU08ncKJhAz8ogSdf88X1YdVh819kYWNTAgk1cEmgSCBGl4RNHKzg2EX6I8iBHLTvIvmog
	8F/xkUfE0UkWCdB8buviiikk9wYUiyAgHJACQdP0ItOzI1LGciPu8pw5NJbMx7SMfKZI6eaA4+C
	N+f2/hAvITPnb9ylk/9vGd/kN6QL1xzHQ/m7esI/dAj9dp/WmDWtNR9/VYBXzQHnLW0ZQOaar4e
	8jnk/9tkBelY0WQAqVgy0+ZPQ33dgPON0hByTTsw9KEqr1qjZMDKOYO0d+Jnv/wLvgRrDgA5hdN
	ZYjMeKvhhxoD9j82wda0keClIZL+ATOkkCdVkntrpmxDTmDrCWO/LmipIq7MpHwfteH3JK8JUIA
	VvvYVfKTRneqovAm9n8x9r46nConNwdmz32qUX/i3h1B9hN3ztYzGr/j6iSE222RrbCtnsAIOwH
	8yzsFCC0CTtDQNBGCooCadWxLx+JAQs9AMHQZ+siDiL7fBO0JNkG0JTqpajrFbBKH0EbLHysdSG
	CE3YEbpw6hiQ0liPIL9XaSKC6JqBXN63iv+PHreAm4ZRAzYXC+g0xqqPVudWP6laoXVQ++9XTqK
	WxdyH6NEMCgGdJvG+pTVx7kLdl1qLObte
X-Received: by 2002:a17:90b:4b84:b0:3ab:55de:e089 with SMTP id 98e67ed59e1d1-3b8bd6c0d9amr32975a91.40.1796938139670;
        Thu, 10 Dec 2026 13:28:59 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org. [2605:bc80:3010:104:21e:67ff:fefd:7034])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a4c51sm1451615ad.54.2026.12.10.13.28.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:28:59 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 10 Dec 2026 21:28:21 +0000
Subject: [PATCH v3 4/6] iio: potentiometer: max5481: Drop variant enum and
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
Message-Id: <20261210-b4-max5481-cleanups-v1-4-3a00f695be41@gmail.com>
References: <20261210-b4-max5481-cleanups-v1-0-3a00f695be41@gmail.com>
In-Reply-To: <20261210-b4-max5481-cleanups-v1-0-3a00f695be41@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>, 
 linux-iio@vger.kernel.org
X-Mailer: b4 0.16.0

Replace the max5481_variant enum and indexed configuration array with
named per-device configuration structures, passing their pointers
directly in the OF and SPI device ID tables.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 drivers/iio/potentiometer/max5481.c | 35 +++++++++++++----------------------
 1 file changed, 13 insertions(+), 22 deletions(-)

diff --git a/drivers/iio/potentiometer/max5481.c b/drivers/iio/potentiometer/max5481.c
index aa75b4615..4b41d677a 100644
--- a/drivers/iio/potentiometer/max5481.c
+++ b/drivers/iio/potentiometer/max5481.c
@@ -30,23 +30,14 @@
 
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
-};
+static const struct max5481_cfg max5481_cfg = { .kohms = 10 };
+static const struct max5481_cfg max5482_cfg = { .kohms = 50 };
+static const struct max5481_cfg max5483_cfg = { .kohms = 10 };
+static const struct max5481_cfg max5484_cfg = { .kohms = 50 };
 
 struct max5481_data {
 	struct spi_device *spi;
@@ -127,10 +118,10 @@ static const struct iio_info max5481_info = {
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
@@ -161,7 +152,7 @@ static int max5481_probe(struct spi_device *spi)
 
 	data->cfg = device_get_match_data(&spi->dev);
 	if (!data->cfg)
-		data->cfg = &max5481_cfg[id->driver_data];
+		data->cfg = (const struct max5481_cfg *)id->driver_data;
 
 	indio_dev->name = id->name;
 	indio_dev->modes = INDIO_DIRECT_MODE;
@@ -184,10 +175,10 @@ static int max5481_probe(struct spi_device *spi)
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

