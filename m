Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938141;
	b=xT6NxVeVyEI0kc3Yo0nQY8RxORwbQQSyoEqRNORAHYnkq+WjdIIlKb8QjZ7RLd1Akzxb
	 cMpYTsQocJbdsZaWijTSolBnxbzVbXLvfHgvXxg7CCB2kGbyreUntW7c5bJ68kk4anHtT
	 P/aJCvldkkVxkxtkBHzJl1YhquCc3fpbMEtMxcV2v9r7y38GlbkUs6EZLJbF39/PBX9Fr
	 36NVYe/tr5YIP/5aP8m80OMTq653CunL5RR9RBTas1ZoS363/DzzBgJRiT7NhZa1tUkS+
	 UcU1MUXy+4JWzhg4bLMXMLMfq0Un12gyRquxh8CXppZrmsT5hN6k0BhFcNxdx9QVkng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=PqOPrEX+/RZT9XNMMubE7ajCltetEWKeLAl5Of10O+k=;
	b=zdjWSvpnOt8ickzqKBtNpLKQG6OLeVCwLGZlBZvVtqXMqiRGW1rR9jWWrRcFVrkFJBYJ
	 dIcB4C4Vnp3fK3IpEfl1YKqdJ0p7rn2kQgO3SE1S3HkH1dV9iNgtfDj21RphfILYDRReE
	 hvyTA5KakMuw40MbMN48dJLyXuajDyB7F/Q9I+9lmstjb4BHFnlBteOeVIenaJL+zZGtz
	 3d4+vyinOUUspwSpJdAyHWKlQ/8XAIN1f0rG4enHS2Yax4mENxZ1m5tjHHOZbBqYMFuqw
	 oj4Db83EqRCIR12NDIN7X+hoGcELNOkeeHmj3m/dvIh18vzvePp1Bzm0fP5oThkgi2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wp+lBZZ1;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F020606A32F
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 21:29:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F020606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wp+lBZZ1
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f07a960666so1591195ad.1
        for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 13:29:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938140; x=1797542940; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PqOPrEX+/RZT9XNMMubE7ajCltetEWKeLAl5Of10O+k=;
        b=Wp+lBZZ1G+/O4T9vIT2GtF65uTUyVplK0n3gfcWE+NWEgkYmzw5VaOg5w+dTPZ0r1M
         fWPVfTZMaxvj94bEct3zKV65i0o7ZZkuCasWNcOAp54/wtP5sJai+1MovZp4qHKVK63A
         32X0OwFtMBON7ItqFVSH7ZrETlr3P/aVu73adQ+ju8PsG3pnYwSpq01CizBzuxUmePdE
         ZAb4l82MeDE0MpDoQ2eeZMx8VH9ifCTsvJ4nPcXkBD5dtNqW1UdnO6yhKI/fe+IFZMCg
         kcL9zi45ND3Ii/xjwY4I5U52D4L20Ruod0Od07YrlDWQueiHUzOYTpHIQJw92IJqzaNZ
         OQBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938140; x=1797542940;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PqOPrEX+/RZT9XNMMubE7ajCltetEWKeLAl5Of10O+k=;
        b=DIk//GtfKlfXb7laf5N4KKczf30Sa+O23Ch8es1RR3KRM+H/isQWZabFCzGoSnU18u
         rx1MD7RpONwaHpVThJBSGURQ0nJlGJ7dS6hTaMhmAg6pspMUB7u0Fwq1+oEmw3dAMtkA
         cqfc+3o+Dj3yFHxdR9jkOZR2GTCtPZjfQFYRqav/f+69x0UWzVLyH3NmLSkw0gxga+BN
         1MQm7biqLPtvZaBQKCVO1o9kg6i0UXC6uLq4FBihCAPgV9iY90yNUlxHO8CABPX1oXdz
         yKhdiyKdTBDh5nvhNdT6Pb7UVbdKzFYWlsYBZYDTE8piyb6kDARJfG/KMIeVnDQA2PjP
         eeYg==
X-Forwarded-Encrypted: i=1; AL+hErEUhuzU5R/g8gUcoGextqJ9Q+Lrhq7tu+/O5Q5NPB6QsdhV4qI0OA5yhQ6dlNnr/CSD7uf2uzNOhys=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXLWQImRTvs6gMrCNk8yizWvtLObdlF94mLFF3FxqqMYADuEDX
	oPUlRsSIve6ibxjRL0iYL4cz0j1Bx9+jXfdUFSmBgUSIHZsTshPDQplh
X-Gm-Gg: AZFdTZfiBWiPDXrNMQ1t1y7apkK5CYZQTnuZ8/PXkkSrxxG2NiMsL+qVGzOAGAAdrGn
	KzyxNRZSVPPNlCi/rbS5ikuYn4ZNyc7+XaMpBcQBKQrTsQdwB1QAljknVjYIleSDQ9rOPHtRiCp
	v9gV8FYsoHyZZiG7DF45zpAA4XsPNWVCcQHT7Cm/wT5MXlWJ2kDjBvE+iBZ0SdUwjg/47eD5D1k
	2IThAi6uYLm8EzVAd8dtS2Z/obvo3aR++DQaQhQWQKb/X+dNziRwA0aKeAK9gTeG6ZHFJoMh10/
	rTTY4//TvVInuaTj4xiiiXfkh5m7ePeKQp9Z/HsYrnrVF1E7Du+vM2RH2+BrvZJZH7nMjees0a2
	Eiw6FXhjlBwW386h94c7f+JAK/QYMJHitMzFMm9n9UV02glBIZjvy9yXIv8Pm9l1pDxb8irBKaz
	neMIOc5wVe25ub1Xwv7ji2KBRNlhXNwtU4Hj9gP2jYd8f8DEWtlfw4B9/6Y/+5nh2MO3M5gIZwx
	ZkWzOv6au7a8iT/8PSCgqfZbha8h57wJY1sEVmuHRrpiFaLmvpxRMeWVeBfZJkK7ZwRomBGfmQ+
	GMivFa42odIU60UIgv1r7sKDQjQKccLFNFmfeMoN7xp8NAnIHx8JP3YnqqAB9BQJSlk1xWYbGJI
	AsyLYijONhUd5/jIw9gR7nABfRYZy5fzj
X-Received: by 2002:a17:903:1905:b0:2f1:4efb:5636 with SMTP id d9443c01a7336-2f47bb229d7mr5919395ad.61.1796938140479;
        Thu, 10 Dec 2026 13:29:00 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org. [2605:bc80:3010:104:21e:67ff:fefd:7034])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a4c51sm1451615ad.54.2026.12.10.13.28.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:29:00 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 10 Dec 2026 21:28:22 +0000
Subject: [PATCH v3 5/6] iio: potentiometer: max5481: Store chip name in
 configuration struct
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
Message-Id: <20261210-b4-max5481-cleanups-v1-5-3a00f695be41@gmail.com>
References: <20261210-b4-max5481-cleanups-v1-0-3a00f695be41@gmail.com>
In-Reply-To: <20261210-b4-max5481-cleanups-v1-0-3a00f695be41@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>, 
 linux-iio@vger.kernel.org
X-Mailer: b4 0.16.0

Add a name field to struct max5481_cfg and use it to populate
indio_dev->name instead of relying on spi_device_id.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 drivers/iio/potentiometer/max5481.c | 26 +++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/drivers/iio/potentiometer/max5481.c b/drivers/iio/potentiometer/max5481.c
index 4b41d677a..b9f62f71a 100644
--- a/drivers/iio/potentiometer/max5481.c
+++ b/drivers/iio/potentiometer/max5481.c
@@ -31,13 +31,29 @@
 #define MAX5481_MAX_POS    1023
 
 struct max5481_cfg {
+	const char *name;
 	int kohms;
 };
 
-static const struct max5481_cfg max5481_cfg = { .kohms = 10 };
-static const struct max5481_cfg max5482_cfg = { .kohms = 50 };
-static const struct max5481_cfg max5483_cfg = { .kohms = 10 };
-static const struct max5481_cfg max5484_cfg = { .kohms = 50 };
+static const struct max5481_cfg max5481_cfg = {
+	.name = "max5481",
+	.kohms = 10,
+};
+
+static const struct max5481_cfg max5482_cfg = {
+	.name = "max5482",
+	.kohms = 50,
+};
+
+static const struct max5481_cfg max5483_cfg = {
+	.name = "max5483",
+	.kohms = 10,
+};
+
+static const struct max5481_cfg max5484_cfg = {
+	.name = "max5484",
+	.kohms = 50,
+};
 
 struct max5481_data {
 	struct spi_device *spi;
@@ -154,7 +170,7 @@ static int max5481_probe(struct spi_device *spi)
 	if (!data->cfg)
 		data->cfg = (const struct max5481_cfg *)id->driver_data;
 
-	indio_dev->name = id->name;
+	indio_dev->name = data->cfg->name;
 	indio_dev->modes = INDIO_DIRECT_MODE;
 
 	/* variant specific configuration */

-- 
2.53.0

