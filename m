Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531731;
	b=ydZI2xz4okoWihlup7NOEyvX22e15rXKhelSWXDCRGf+eEf8lPiQoE/o5vAupkfCckBx
	 M0nFw/31CI9OoPRsa1Ldbh9b4FZ6qFHxjiIfk9fv1g/5e/Czfd6I3bAgqUV3LRsFZWvek
	 1W5OlHAGt6lvdJjoHgeZLoc0qgP/L2Wb8My3lXXaWG6XWRapKE+NQTkZlnFABNuI9mvYQ
	 +EG+DkW93OaUspTgbny95pEWHZq+j9UyTrOkiFfBe/wdeEjAb6JUtoeapf0osfnuqzyAS
	 Dww4mYS3pkjfsJHVux0lTQFORePuK+nRYfwuuL0GtiLjw+/UuoFX0BjKpMEuxQSwHdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=DrxmtzM5rf5TvEq7UumHsfJ5VXOHv1oSQcNo+U5iB6M=;
	b=aNdwlE8VcEP0WvFZ124GPHuF6zCx4rEFc3hIPzSbf/4mUTYfu7bR9aelNUygSeawP6wp
	 RdxyvqCKI925jRfBzHAFdbHnelqFi7ax+/Q/f5UgyY4H5r49fVriDy35lDuNn2LKnnEZp
	 U0sJC5uS9T/jOhY+IZxa4SuKjNhg4mvWA1gwUynj0YS8gwPl5W37GvbZUa+wDAB/SQl8T
	 /i8MyJqQUw/LyvWTKk8LGbevK05Ps/D3xQbEBY/TMtM3qyHGjqh2GKujgcjoWoWvYzcck
	 lllM5FygMeGkzOuoI8rj3zeuUqWaQHFAyaXgKUAMgpO+7cyET5B84Ww6kdLcUnn5Xxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ue14WVCt;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD96606A32C
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 18:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BD96606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ue14WVCt
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so747394b3a.1
        for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 10:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531730; x=1798136530; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DrxmtzM5rf5TvEq7UumHsfJ5VXOHv1oSQcNo+U5iB6M=;
        b=Ue14WVCt7NT20GgSsVtlpJFHHagCXPBZ4S+khdTmO+oFmvDLXErO2Mj5U+7BIorIHd
         pay9ehu4XIGcnPOYEaI/zvPRV2jalM7YS3cx6bHUG/AaV1DD28y92mGaA1JwP2nMZS6X
         c+HfSsC92uvxgfDUcYta/2OBEMZlAC6+1js1SYMejLiLCasstkxCfTpHUikc7AP7GFBJ
         6koq4uF5Oip3k2PC1wkrZgM1jHo470VK/TWbk8Ae/pdVQ1avI0n664PfzqMqnhNss5h2
         ONDspSlyX8eAUi/7pseKszxvwlxOfUlZZyITdPr3/T2RqHOxPKav+Ixt3o022dJk4w9x
         UW9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531730; x=1798136530;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=DrxmtzM5rf5TvEq7UumHsfJ5VXOHv1oSQcNo+U5iB6M=;
        b=AYwhZyPz4BXbsBJNTfBlu6zOkGcSCyjcNa5f13HmFoZrOhFMAirb12fU8Z5Q+T63H1
         IvhyHJDYuk8C3LOxdYJN2Yi1OCrpimfLm5qO36p2dPK8r9NKj1kQ6ShtTuV/WL63DpXB
         GnHdZxZsan38xDYFVK+6xf9IMi62aEYfO6UDVRAj9d6/N7qpDZjYowp87cKLHTHjAE0n
         UEDrIuJXNZoiWdhZPiLzs2r/I2FsYGM0VPxtxMTvAoyth4Vu9TqRSBCUrUrBECgF0EKy
         Hw7iz6u1YJg5RJM+WcgxKgnTHHBX8RhQ+lqyy8/p4QT08zfSC545czyp6eB7wrcP1I55
         mrWw==
X-Gm-Message-State: AB4q+uH/pHpwoANzKpjSMzGMqqtrrRrlX80tkP/Nyh9nxPG6ljQ0zhKH
	SuIh6XJx7vC65eE5rMGWRqwwRWkN+JoFh160swQnVF1DIMEePWWhPa4h
X-Gm-Gg: AZFdTZevNdoqT1RM7uzZ65ig+9EGY0INeRSHffqo0D5RMhW9smAQc3Y86D0T+z567cR
	3SnI6yr59VBcVfsHdGKn+gDCxbYVxCCTPoXCYnJKB7bSUzZwIBlh/7oskz3df6cyicwADf7EtLs
	O5mzcLPNmdzxtp8jsTAWisKWjVrad3gOSOoMKjmDt3u5ZqXNrH8qZonx43x4S0/71QowlNlky7a
	ntQabHS++FjkTkJssGa0rss/SeJenNBsbCJLDMh4e9sB182Pq6GwAjw0cKJ2uadYHgHJMbVRTXp
	6gvguMZojfRRTa/zuAOC9wawzSLkBLMhtSJ8E4cLTYAOt4BBGoAn3v1xG2MZYoS3022+v9GOTM+
	aLqA85Ix3Vo0UQLB07gNpVrJx01MjYWNXQW3S+CqUFq2tthJXkZI0j2fhgTjGkx07w0pNesxK1K
	s4FfseWVpuc6bnwuYs9vZ6Q/ZLooNOsomK+0+fRIwJ7HbLCWBwr8f9x4ydNMPqBYDLO2xAgCIC0
	J0OqOUXvnR1u1R+rKD877X6O9IbTmuM/WsbDKiNWjG2kf47R7Pw7Ui6pONcPIPpUDDUPeT+fC5z
	wW3pnxwmXNHjK9ZhqohnPU2rskuS7Zd2wjKzrhXUIyVOyViHuZIJOx3Vc99WiA==
X-Received: by 2002:aa7:88c2:0:b0:8e1:21a1:75a2 with SMTP id d2e1a72fcca58-8f213084fdemr1970610b3a.45.1797531730486;
        Thu, 17 Dec 2026 10:22:10 -0800 (PST)
Received: from omarchy.local ([122.186.156.30])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c94sm8940051b3a.15.2026.12.17.10.22.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:22:10 -0800 (PST)
From: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
Date: Thu, 17 Dec 2026 23:50:32 +0530
Subject: [PATCH v2] iio: adc: mcp3564: Fix command byte corruption in
 mcp3564_write_24bits()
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-mcp3564-fixes-v2-1-aba03dd9fb43@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyjHQUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nz3dzkAmNTMxPdtMyK1GJdczNjA0tDs2SLZCMzJaCegqJUsARQS3Q
 shF9cmpSVmlwCMkSpthYA/nvMw3EAAAA=
X-Change-ID: 20261217-mcp3564-fixes-7630916c8c26
To: Marius Cristea <marius.cristea@microchip.com>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, Vaibhav Chahar <vaibhav.chahar26@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797531727; l=1891;
 i=vaibhav.chahar26@gmail.com; s=20261130; h=from:subject:message-id;
 bh=+sUUkP1LZaGLfyGxXFaKwjt4Q9hTPpEC4Cxv2S0AFGc=;
 b=T/ShUHJx3IrJHzF3aypQbRbpe08A54mKMS7R4STU4pRod1ubCW8TvGbv5jY7l8iXFB2QxmO+I
 URLnLniGuo9Al+JLu39Vwi8FH8PlzaRsfMe73Rtd0BwNyINtjqe4WuB
X-Developer-Key: i=vaibhav.chahar26@gmail.com; a=ed25519;
 pk=46RnObmnPXqC7Gk+vqKgF6SXCr97IKJAgo1wLxQtosk=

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

Use FIELD_MODIFY(GENMASK(31,24), ...) to clear bits [31:24] of val and
insert the command byte as an unsigned value, preventing both command
byte corruption and undefined behaviour.

Fixes: 33ec3e5fc1ea ("iio: adc: adding support for MCP3564 ADC")
Signed-off-by: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
---
Changes in v2:
Use FIELD_MODIFY(GENMASK(31, 24), ...) instead of FIELD_PREP() and
manual masking. (Andy Shevchenko)

Note: Not hardware tested.
---
 drivers/iio/adc/mcp3564.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/adc/mcp3564.c b/drivers/iio/adc/mcp3564.c
index 494b5d1c13..3f6bdf94ef 100644
--- a/drivers/iio/adc/mcp3564.c
+++ b/drivers/iio/adc/mcp3564.c
@@ -456,7 +456,7 @@ static int mcp3564_write_24bits(struct mcp3564_state *adc, u8 reg, u32 val)
 {
 	__be32 val_be;
 
-	val |= (mcp3564_cmd_write(adc->dev_addr, reg) << 24);
+	FIELD_MODIFY(GENMASK(31, 24), &val, mcp3564_cmd_write(adc->dev_addr, reg));
 	val_be = cpu_to_be32(val);
 
 	return spi_write_then_read(adc->spi, &val_be, sizeof(val_be), NULL, 0);

---
base-commit: 440601bacbd62b066707d2ed517be311be9874d0
change-id: 20261217-mcp3564-fixes-7630916c8c26

Best regards,
--  
Vaibhav Chahar <vaibhav.chahar26@gmail.com>

