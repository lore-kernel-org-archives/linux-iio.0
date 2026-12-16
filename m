Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419495;
	b=zXWD4Ejzmu5Z+kucN2dQuotkCahisog97OTIYSTysVoxe6nNSu2dSICer4HRLdEF2Y3q
	 q9CjTxbZghnc7EOFc9IVk2UYGULQJQvJfKef2vbhrhHE0rBhaLC6cdJ6YnvgO/ovckK04
	 6neIriKdOrDawrvYFaw9SNIrYNY9owmsoKNoi+Z4WXZ/LFQXFZELZxJSXQ4doaGhn6VEf
	 JJNXsvQhJrsCV1cOjK35/uY+38zToWBU+auoaWBSxvWUl4nSTKnV8R5xIoUHXHbNsUpBm
	 U+CLbcksPP0fkOUgzGnjJthoOGNeLyKrvghiiWBX+lnlNu0RAprDn6MrTIC3URWBKgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/PnmHsDB73VSzaLWWS31B74x4qc1cp06h5FVLcLKRpw=;
	b=HGhptp0jlmZPopPR3IQB84xQbt5+wQqIj85yEoHy2kFkViASAc1diO11F8GfcSS16aWr
	 yw6wZJpwHlYt1d8AUXhm1RaOfapiL81/jVzH0E5Ty0UqAS3m7FKyQ65YAhaFcg5AVdDyH
	 YckoJVa47y7zx9czYuP9gcEooGN0kp0wfQmJiKvAqai4TuOqjARorGtb7ioxaxpvNqxvn
	 kqcsQwU53w/KnhU/qDI52tVYlDShrw9wGnKPV/VpwLzXQuICAUpbfxHD2YY4K9pkcOFz2
	 EJ1POzNJfgmE1KaR2Nkev9jxyIn1jhrxKq8f19cWpjIfm6WumdP74xEW+pBBM4CFKwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J5B3cRyz;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 580C5606A31D
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 11:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 580C5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J5B3cRyz
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so1149398b3a.1
        for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 03:11:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797419495; x=1798024295; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/PnmHsDB73VSzaLWWS31B74x4qc1cp06h5FVLcLKRpw=;
        b=J5B3cRyzizwBmJkp+vEvYD/jNJ9Iaj4fNRqGDqdJ/re+UXXTo9RP9rDJ+yO9/1+Y1e
         iJardPZsVO3/bjkVyAr1GSCor5yZElNzJxXjt0F7dPkHWZcPPBHIlcUppabFaVPaA3d1
         6WNSm0C6l7o+NqhVsq4xWqPhuPIvLaahnAVCM5TLqVYW0QwzL9/h45eX9wQmuI9V+0bV
         lsjwwYnR6ohAumVgYT6zVrVPlQXghkrxYNi0XWMaNFND67rKk3EkEmeFLmgfZcm6A1Du
         ZG9yHU/Ye+1xPHWQ5YKXMlDbtQdsO8kFaZf1+H4QJ6HV9YNMFUiEGrXNZmd6VtY83ZMN
         J2UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419495; x=1798024295;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/PnmHsDB73VSzaLWWS31B74x4qc1cp06h5FVLcLKRpw=;
        b=HbCQLSJRhENEx6oi2AjTlhHnBZyDsh6o0iJz4wUqL57umimIsgG1krHCY4J8yLV4Ag
         ymorv8q79KF13+lAK6114sWevGMenDQed32qd5sZb2ZESZFcgwtk/5O/gJN39kraHLRv
         fKftc9DCtNUCEDY7wRbif7M2+X2QbvuIkL6vf2zm75vWJvGlfvKZBrul+EJxKut9cT/M
         fDcZDTNBf8M+j8SnbDTRzt2DdgbiSIka0gOyBydNHtgMjpP0o3w0WWOd/5S8XO+UtWJZ
         ww96FOnJF834DG6OqhOV0tQUCbyVG1rOeXIxsCUX7w/2BKZ5AHosyCJceFS+M5pJEvlL
         IU5w==
X-Forwarded-Encrypted: i=1; AL+hErFvJjBqIRKWEkg8N92Y0SSV6i8N84ExcvxlvgKM7Gxgun/x1AVLryH0IU8Z33Sb/aSb+di4hK16w20=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGVN4SeStn8exHtCbuSUIf7+h1vUIvClzvWD13WdA7xZhKipk6
	1coM5dFcEThAlTCk0jeUiKHJ9Jkc9FeDLeer/Cw53xvfdR94UMnrzEpG
X-Gm-Gg: AZFdTZd1LOPeMTaIWjnrkxdXObHD2/Ld7rVvDIzHJBkby66jIBjumRBuOc3Uniu0wpu
	R6Q32rWOlRv8R3kQMhhdbSuVAs1QVzAoAvjIm1ET5aIkDP/aS5H5j79ULIHAJrtDSFyld3ioE8C
	u4AH6wI5o7vDwDrDOycwnOjxdko/TR9UyS+RJTxRpoIFSBnFBU9JF4VouAaJRaU0UXnnIEVyH9n
	p3QaGV9v8vxsPFdzd8oYRo1pOu+tF/e0lIeNRAGr3mYChYpOsfB9IFbsXB/XCyNriAOJHHGiajL
	VDSXGT3VsS8rxhDYlgaOgWfJfMtEDIIy3OFmTWkFGBloyKHjbP9PqNHhaNmNvBvZtekDojDZp5s
	BcV1gvbWh3zY7yawvSbGGnuKGvPu0J4Z4bmc2a4Mrv37lCHFoeKNU29lMipXBJGP/jv3i6vbwGv
	KFK6zkbODPCWKJ298vCCBSjUovhj87yz9imQ43plXSqAkqJ+UMp3PE8CgMRLzQYhoLDbtl2gLtn
	xTPexi6doxJPgtUXyaBnKt1Ctwhij/afaT+OR2PyKk9Jsrnz/6lHu2RLFXoykQpHK0hYpR+ieVX
	ZR8jGlKrjfw+p6wnnOzx3ESTiujnxAdd/NpqSprmv2AYUfoR42744g==
X-Received: by 2002:a17:90b:1e4f:b0:3b8:ba8a:f10b with SMTP id 98e67ed59e1d1-3b94c772ee7mr1760064a91.1.1797419494576;
        Wed, 16 Dec 2026 03:11:34 -0800 (PST)
Received: from omarchy ([122.186.156.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc2f8sm9766363a91.11.2026.12.16.03.11.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:11:34 -0800 (PST)
From: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
To: Marius Cristea <marius.cristea@microchip.com>,
	Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	Vaibhav Chahar <vaibhav.chahar26@gmail.com>
Subject: [PATCH] iio: adc: mcp3564: Fix command byte corruption in mcp3564_write_24bits()
Date: Wed, 16 Dec 2026 16:41:02 +0530
Message-ID: <20261216111102.116085-1-vaibhav.chahar26@gmail.com>
X-Mailer: git-send-email 2.56.1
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

In mcp3564_write_24bits(), the 8 bit SPI command byte is placed into
bits [31:24].

As negative calibration bias in IIO_CHAN_INFO_CALIBBIAS valid range
is -8388608 to 8388607 the signed int value is converted to u32 with
bits [31:24], sign extended to 0xff. Because of this extension in val,
ORing the command byte into bits [31:24] leaves them set to 0xff,
corrupting the command byte.

mcp3564_cmd_write() returns u8, which is converted to signed int before
bitwise left shifting by 24. Due to this if dev_addr is 2 or 3 the bit 7
gets shifted into bit 31 which is sign bit causing undefined behaviour.

Mask val with GENMASK(23, 0) to clear [31:24] bits before ORing
preventing command byte corruption and use
FIELD_PREP(GENMASK(31, 24), ...) so that the command byte is shifted as
an unsigned value preventing undefined behaviour.

Fixes: 33ec3e5fc1ea ("iio: adc: adding support for MCP3564 ADC")
Signed-off-by: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
---
Note: Not hardware tested

 drivers/iio/adc/mcp3564.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/mcp3564.c b/drivers/iio/adc/mcp3564.c
index 494b5d1c13..3bedd38345 100644
--- a/drivers/iio/adc/mcp3564.c
+++ b/drivers/iio/adc/mcp3564.c
@@ -456,7 +456,8 @@ static int mcp3564_write_24bits(struct mcp3564_state *adc, u8 reg, u32 val)
 {
 	__be32 val_be;
 
-	val |= (mcp3564_cmd_write(adc->dev_addr, reg) << 24);
+	val = FIELD_PREP(GENMASK(31, 24), mcp3564_cmd_write(adc->dev_addr, reg)) |
+			(val & GENMASK(23, 0));
 	val_be = cpu_to_be32(val);
 
 	return spi_write_then_read(adc->spi, &val_be, sizeof(val_be), NULL, 0);
-- 
2.56.1

