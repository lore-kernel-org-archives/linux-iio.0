Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419515;
	b=2xdNQv5g9S053NP47RWkKLPPRQieJGzDPMitq1rLRrbVhjPsdqpj+V8azf4LbM+zpJFY
	 r8RG7cJHxpsfIP7NV5tjShaK4o27AyfGC+BVqV6+OUmL9PRBCLKgjJhXE1UuzOZc+ZxBl
	 xqdsAy9afdNm7EdLZexZqwtBH8nZWMJ6sL3Ey1wkgpX2sAG/+ycirO/Zf9sZGTMy7TYeJ
	 nx4FPljI5sNdiU88iIGN/UdtV3M/D2x22EJjY8UQlM1JxUWd9R0ncsi6jntp4kq6SatbZ
	 gKo3CgNEUPeTf3U2PwwhD2jGuPjYbu3mpWGUXLYb/xi/a5qFcDxyo7Tc5NHMR35jBIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OevjW7NyAm5IvNYUdG/WSyLBNA30L1Dk6X4ao19uKt0=;
	b=i4p51lcbZr1kgrXjdVeNO6pMHArlBpeas/TLiMt1P4Knvuxk7XI4Jk/ZxZPpHt75elQ1
	 EoC1PCNvkTtjBAfb4haX5g1IoXgZPQk5lCkB5xa1ByX8RY+KDGOxyUuOuELGKMvP8+GgZ
	 cm5RONTS+cO4X6vRwi2wW4dpqg5JvX/xiQss5oSqyGflFcIe0bZK9eOp9v/hJyosrZAUj
	 gMYJAAIHfHzw+OSuDf4YynlArIjmr0zywvJhnhIzBlcrYzDp8OXlfrPAwGvvhkg2dV7iN
	 oQGIY4CZ4renrZ0pL74HQobrSAAmJVCkmJtVLlwFyiQWCbNfm733PgbPPpUAX6wVXjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CLRil28e;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3036B606A322
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 11:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3036B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CLRil28e
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso1004365a12.2
        for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 03:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797419514; x=1798024314; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OevjW7NyAm5IvNYUdG/WSyLBNA30L1Dk6X4ao19uKt0=;
        b=CLRil28eA4TAWlS38FG6KhjP0KVpz5K1QzKbZVEWeIREbKi5P2fw1SVfByhjw+1SN+
         4/v1GEZP5+PJaODK/UZNG+oqRekDk1v6zmGd0czZYUwB3VOFooPW5hPJOWNMbG4eMhez
         biowldXF9VrNER+nCFTXA/TMmRgYZB4FDt9r4iOMfJUDk7WmLeq9XTPAREpTNTW14y8G
         +7VQem2BZY58yxHgxVCF4/GdXKtoL+7i79lcHEdvlLmSrX84UutVCg5UU8UfWTqkSBmJ
         Aez/EZPhejCyW/WMw1dpqTjWeh39E14LSGmrXTJZxHwJyYbzob+NbMq3uytFMA53GxKz
         UTIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419514; x=1798024314;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OevjW7NyAm5IvNYUdG/WSyLBNA30L1Dk6X4ao19uKt0=;
        b=MBAmuHrmGoPnCt56lFNHUWPM9gBOujL8EcFN/KZqYlXQRhtW+1gN6QdDwdwA3NiAzX
         HtjpcCewN2Am4StrW8y8hdfV9ERmzcroZD2ttPC9EmwZZislErYesNftoQPFGzczjcZM
         WrJgDUV6lpWBgYSfQtQyvbLvQqgDRziLJIh4uHOO2kbRHdJDSQNsXlY920D7SZqAy/uW
         +gwTQsny6mEAOofXNHlNFNl5+4ADdegU42jXkwtIZQctTG4MuhJ+aNw6D5xKORClrr4J
         mTSc85cYF3NiL96SRhZGhI+OObs7r6bZg9e0JDFgEDepyhFhoKm9Yi+MMx0FGzc6kqdE
         rvYw==
X-Forwarded-Encrypted: i=1; AL+hErFnWbllEl17WF3HOWpgfHmUFLVa/3LZ7djG9ONrgD00NWSHOjiG6h7LyRwjEf/8fl6SmRsom3zB3WI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeGHQyrzrAq3IBG2msJSQFg6zPfof4oJSOqUl1hsQsVlO1dYmE
	aKKRpdK6WQm1JOQbWzRj/Yuk7xEKITQ0ZajidEXhdPpdZ+4y3J/8TqGy
X-Gm-Gg: AZFdTZfX4ZDM7K4616O5BTGYKbc0BJZbdO3+VICOCeEcMsEqDILG71EOlV9jf7bC8vK
	RhrO0NwHj/mapnhYdUWK06LAj57nBMBFntTFubz9A8YA0imE1Mn97aWVY7q98Nv5NUwqFN1Qqfa
	iVRgFdWckl9COwunUImRuq3ZuIr5xgVjuNfSOFh7WSecsLOngUD3BorIbUTzgQvBeP//tFMF4+u
	BEYmhQvPlU9QXJ6OIt8yWyJztVIzeyI/EnljHQJdeJVIvp1oRkw64cnwJMrYo9ZuliwECE4oUsH
	lVlHRHO+T278Ts54v2/zYVWq48cdAC/XWOHA/xTdA8muoZrhYcGE49E1e1eIe1NX6OpE5humB9C
	xq/8u7bXfSsqJF2MQQtwW+C1JNzZWQ8MTFG2p7SyGnq0k00k9kNp+GTX1u/7doPejFPL6CbZp3e
	D2MumJ+qnW7o0TdDpvwcIbmZ3t3q/87LPm9ArofdZ7LntBg3hXfpHgP8IP2/9H1kTarDaDGHvA+
	Xq897CSzd2xorMz8EhSpo2S4vScH7fWXW8xAOVyH5EKH5EEEMEKKQg6XkpDgYxH0AIpmZzWpPH3
	eF9LeCJSkPQ2H6Mad4nZBkHZt0nGqPMlmdwxrvpSdEiqLhFqrTys8p2JrWRykzqQLp2uFj4uNW9
	UuovnwOSKwuWaswdpN4Rk7vh33V+w9SKYUkWxY10G
X-Received: by 2002:a05:6a20:3d05:b0:427:132a:5d38 with SMTP id adf61e73a8af0-428313cbac5mr2048661637.65.1797419514555;
        Wed, 16 Dec 2026 03:11:54 -0800 (PST)
Received: from fedora (ec2-13-214-30-162.ap-southeast-1.compute.amazonaws.com. [13.214.30.162])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8b2f9sm2441963a12.23.2026.12.16.03.11.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:11:54 -0800 (PST)
From: nihil-sum <pxyforeverlove1314@gmail.com>
X-Google-Original-From: nihil-sum <dylanliu050903@protonmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>
Cc: David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Mike Frysinger <vapier@gentoo.org>,
	Sonic Zhang <sonic.zhang@analog.com>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev,
	nihil-sum <dylanliu050903@protonmail.com>
Subject: [PATCH v1 1/2] staging: iio: adt7316: fix adt7316_set_int_mask() mask and error handling
Date: Wed, 16 Dec 2026 19:11:21 +0800
Message-ID: <20261216111122.166865-2-dylanliu050903@protonmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216111122.166865-1-dylanliu050903@protonmail.com>
References: <20261216111122.166865-1-dylanliu050903@protonmail.com>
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

Fix four bugs in adt7316_set_int_mask():

1. Define ADT7316_TEMP_AIN_INT_MASK as ADT7316_TEMP_INT_MASK |
   ADT7516_AIN_INT_MASK so AIN2-AIN4 bits (0xE0) on ADT75xx are not
   stripped when computing INT_MASK1 or ignored in the mask check.
2. Allow valid combined masks up to (ADT7316_TEMP_AIN_INT_MASK |
   ADT7316_VDD_INT_MASK) instead of rejecting any value above
   ADT7316_VDD_INT_MASK (0x100), so VDD and temp/AIN interrupts can be
   enabled together as initialized in adt7316_probe().
3. Always compute and write the inverted INT_MASK1 register value even
   when (data & ADT7316_TEMP_AIN_INT_MASK) is zero, avoiding writing the
   stale INT_MASK2 value into INT_MASK1.
4. Check and return -EIO if either INT_MASK2 or INT_MASK1 bus write
   fails, and update chip->int_mask per register with the active-high
   logical mask instead of overwriting it with the inverted INT_MASK1
   register value.

Compile-tested only with make W=1 C=1 drivers/staging/iio/addac/adt7316.o.

Fixes: 35f6b6b86ede ("staging: iio: new ADT7316/7/8 and ADT7516/7/9 driver")
Signed-off-by: nihil-sum <dylanliu050903@protonmail.com>
---
 drivers/staging/iio/addac/adt7316.c | 36 ++++++++++++++++-------------
 1 file changed, 20 insertions(+), 16 deletions(-)

diff --git a/drivers/staging/iio/addac/adt7316.c b/drivers/staging/iio/addac/adt7316.c
index 20f6052cc7fb..86aeae66f5af 100644
--- a/drivers/staging/iio/addac/adt7316.c
+++ b/drivers/staging/iio/addac/adt7316.c
@@ -207,7 +207,7 @@ struct adt7316_chip_info {
 #define ADT7316_TEMP_INT_MASK		0x1F
 #define ADT7516_AIN_INT_MASK		0xE0
 #define ADT7316_TEMP_AIN_INT_MASK	\
-	(ADT7316_TEMP_INT_MASK)
+	(ADT7316_TEMP_INT_MASK | ADT7516_AIN_INT_MASK)
 
 static ssize_t adt7316_show_enabled(struct device *dev,
 				    struct device_attribute *attr,
@@ -1846,12 +1846,12 @@ static ssize_t adt7316_set_int_mask(struct device *dev,
 {
 	struct iio_dev *dev_info = dev_to_iio_dev(dev);
 	struct adt7316_chip_info *chip = iio_priv(dev_info);
-	u16 data;
+	u16 data, mask1_bits;
 	int ret;
 	u8 mask;
 
 	ret = kstrtou16(buf, 16, &data);
-	if (ret || data >= ADT7316_VDD_INT_MASK + 1)
+	if (ret || data > (ADT7316_TEMP_AIN_INT_MASK | ADT7316_VDD_INT_MASK))
 		return -EINVAL;
 
 	if (data & ADT7316_VDD_INT_MASK)
@@ -1860,22 +1860,26 @@ static ssize_t adt7316_set_int_mask(struct device *dev,
 		mask = ADT7316_INT_MASK2_VDD;	/* disable vdd int */
 
 	ret = chip->bus.write(chip->bus.client, ADT7316_INT_MASK2, mask);
-	if (!ret) {
-		chip->int_mask &= ~ADT7316_VDD_INT_MASK;
-		chip->int_mask |= data & ADT7316_VDD_INT_MASK;
-	}
+	if (ret)
+		return -EIO;
+
+	chip->int_mask &= ~ADT7316_VDD_INT_MASK;
+	chip->int_mask |= data & ADT7316_VDD_INT_MASK;
+
+	if ((chip->id & ID_FAMILY_MASK) == ID_ADT73XX)
+		mask1_bits = ADT7316_TEMP_INT_MASK;
+	else
+		mask1_bits = ADT7316_TEMP_AIN_INT_MASK;
+
+	/* mask in reg is opposite, set 1 to disable */
+	mask = (~data) & mask1_bits;
 
-	if (data & ADT7316_TEMP_AIN_INT_MASK) {
-		if ((chip->id & ID_FAMILY_MASK) == ID_ADT73XX)
-			/* mask in reg is opposite, set 1 to disable */
-			mask = (~data) & ADT7316_TEMP_INT_MASK;
-		else
-			/* mask in reg is opposite, set 1 to disable */
-			mask = (~data) & ADT7316_TEMP_AIN_INT_MASK;
-	}
 	ret = chip->bus.write(chip->bus.client, ADT7316_INT_MASK1, mask);
+	if (ret)
+		return -EIO;
 
-	chip->int_mask = mask;
+	chip->int_mask &= ~mask1_bits;
+	chip->int_mask |= data & mask1_bits;
 
 	return len;
 }
-- 
2.56.1

