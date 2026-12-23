Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043364;
	b=nj44OjEzACpsprd2TJvNhwIrGSR5VeanEezrZaTwvLQZTgmXmb2ObuDxLqYpxwOtGyFC
	 pVxm/61f/6h0G7Wsv3LzobR8+ud7GuFYtkLXvS35DBl2UL0hmfxL5aZtdPfhbCNZ5OjcX
	 AseibuvpPltocilaCJqmUUo4kQxORSW/nRExkedPsNjIu6z1Rvgmk22wPkO1GdeuTMa2O
	 NdJ9KkUQOemzrl9AEuwnC/y9u7GMhM95LfQ25CzcYjXJd1C1lqDq8g5HLkyfv/9NRVA1L
	 DITosltKu1AyTwq9yXsASRo0SuZQCrR2jepe4Hts9nsMWQ4ED2noAL2G3TONYDKZjJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DYq9qumneEywjU8kHhSWAWgP+3LMOowyg5muHN3epL0=;
	b=1ZFxAQcFaoFYVR8hTzSUl9eqjm2MyftyOx388OvAPXI35gjxPLRx5lOu2gGcVch5Tw0b
	 7Q3UuC72R/eM0LECC3rzznsaNA2UTMlIc6F9hVoc/9r8Uoml/iuxdooPmw+UdsfuhNyo3
	 htLydtu52b6h5DLg6zIyajqWW1Ryc8wNCQTHikI5y3dRAgKEz43nNjcg0p04VtHoYCHqY
	 T0EPlm63EJMuS6MmbHNqHqBO49fSv6wkFV/k7+yDUmMmCM8HkdKCoclSZ74uKQZ0FMhXG
	 4EbC6aazseJCrmPFu9NMgkEUdyOcH5oLqOiJypCfLe7FkLXw9FChgiGBsAWoFOcEivQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z4fbfsdH;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D0E606A31F
	for <linux-iio@vger.kernel.org>; Wed, 23 Dec 2026 16:29:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39D0E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z4fbfsdH
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f71bcc2762so11430935ad.3
        for <linux-iio@vger.kernel.org>; Wed, 23 Dec 2026 08:29:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798043363; x=1798648163; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DYq9qumneEywjU8kHhSWAWgP+3LMOowyg5muHN3epL0=;
        b=Z4fbfsdHA4qVdhOUwOeJNLPb1kecuCBoCcw00gjZSd50CWGBHxIRUxg14R0z6uF8EQ
         VU3gId8p+BvKqPRqeP4s0Xq8vcEiKx7RT4cNo8daXFMTvVWoUBuqr38F/jSC4bIq72+0
         j1Caf0gyLcldPxa6Pmwd2GrPZAdrLvggE8oX6IXUy+yyIw+gXBNmZ7526fk0RLT1J4da
         iIas+42/rbw1D9zfAs1Ecs0LmqR2rzLocZiWoYNO4YSrtukgYqKkJKjH+0xgYlQ2vp/s
         49eHeTrBIvLACctnZxZFOoOp36PmKxXj40aP+dzSH9cG6F6K835TddwKyuCcK+R96XHc
         KGQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043363; x=1798648163;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DYq9qumneEywjU8kHhSWAWgP+3LMOowyg5muHN3epL0=;
        b=Vwqd3D4h5yWMpux9K0lAYuvIuos8gKLKcV16sF1S5p+NqEIChr3fY8fUm6C2ytacd8
         +SL6pRiBGVTBwF7mlYNIsdoU7ZcKmdnkZgBrhkgiFIg0POqQBUK1JgmRMbzgjvAxJmrV
         rddqsPKF/wp6LyE2Qj0duHiM/yH+L/dXc8bBbouS6i8yAiqdeu0e9TgZ+j1BpZiFAVN+
         YsAs0KkqGfWG4wIoIF1cnDI6f9TxpO+eeFkFdzYjvm4qD7aYyHAfrBwfxJN0EkC8tvxS
         NkUM8kAfSihfsU/dOl1lgV6k5yGlvm5NU5Z1Z+UNkJCBdjeE/dHMtAROVXkzNGp45aAM
         YyLQ==
X-Forwarded-Encrypted: i=1; AL+hErHNX2Q/hWrstHEVCRxRV1+yTYajV61YnBrSoM10hCTZolkYsuj5KWRZEqoQXY1en0nWtBtRsukbmCA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3rIzrRIKpGjO65L7SpIn98na1FxfTaw64I1ZLL/LxcKpQ7xcU
	A6UGFLVFj6bmVjDIl7+l0F6AD0LL7QMpR/u0YFXDt4DNHx98uVY/if+5
X-Gm-Gg: AZFdTZeYoCJWeWZ+wu5UcV7qA7ILMYwDZAJPtWLyOWxruIvFFzopHyQbUcAGvQQbbZT
	umrrCuELf5IhWzfFCt5kLNXOTgDItY3ONpaCzz/dV2Ni6Yfr+tQ6lQZ7WYFEINxjz4B7xUMADvW
	jPkLmZurT0dR1+Tcrfin973bkKw9w5Csq7FI99ZEAni2OJDxHhm6+o68jHafZIP2fjLQmL8ddFe
	pr9I8tGms69IiymZS4nFGDHwckgo7TqoY1c+bM9BvZ+5PLEEC5S9wEPPNtcQF7T74LSfh+yfULi
	RUKf2R4LAlICzQxne0wDqavStooUvSH614A2/jhH8y3eVz0pyAsVMsmwwm4n2J2FO0EpU9/DvZi
	mHzsXVNEHdMYbtHsLnuJJbd8CY4hRrgEM0piL6MvdhK/6yJnE25UmCmp3jqb46ACC1hKZ0EziL4
	6O1FhXDd+3SZSpA1v08Ow1s9ZY6mMlx3je6uUwyhuMDJGzILwpuBAt6a7qSsv8lxAzeC1SswseR
	qK3R9JahY4eoE+pizn/LbBqli3BiHWYkbdHoM83QFkN7EpUHizFIEC9ZqubzKoPZkTit49dbAKh
	vRJC0CtHmCpFm2ASE0KiAC7SeOo6XO/UaBIPk6aRftpodvQH+AOXHhNLOQz8tVeaIfKQb3hg3ER
	R6hxakh0n/U+UMaZnP66aZeDCD05qHedPv9kdKXV3aqIlIDFQNx7x1tts6g==
X-Received: by 2002:a17:903:9cc:b0:2f0:56b8:e75f with SMTP id d9443c01a7336-2f7723206c3mr63503185ad.29.1798043363475;
        Wed, 23 Dec 2026 08:29:23 -0800 (PST)
Received: from localhost.localdomain ([103.133.159.188])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f746e666d6sm66686965ad.56.2026.12.23.08.29.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:29:23 -0800 (PST)
From: Varun Singh <varun.singh10011@gmail.com>
To: jic23@kernel.org
Cc: akhilesh.patil@linux.dev,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Varun Singh <varun.singh10011@gmail.com>
Subject: [PATCH] iio: pressure: adp810: Fix sign of pressure and temperature readings
Date: Wed, 23 Dec 2026 21:59:08 +0530
Message-Id: <20261223162908.5716-1-varun.singh10011@gmail.com>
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

The ADP810 is a differential pressure sensor that returns pressure and
temperature readings as signed 16-bit 2's complement values. But,
the driver reads them as unsigned values, causing negative readings to
appear as large positive numbers. For example, -10 Pa (raw -600) is
reported as 64936.

Sign-extend both readings to handle negative values correctly.

Tested using an emulated ADP810 on User-Mode Linux, not on real
hardware.

Fixes: bb578dd7a01e ("iio: pressure: adp810: Add driver for adp810 sensor")
Signed-off-by: Varun Singh <varun.singh10011@gmail.com>
---
 drivers/iio/pressure/adp810.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/pressure/adp810.c b/drivers/iio/pressure/adp810.c
index 82aa433548d2..46eb215b74c2 100644
--- a/drivers/iio/pressure/adp810.c
+++ b/drivers/iio/pressure/adp810.c
@@ -8,6 +8,7 @@
  */
 
 #include <linux/array_size.h>
+#include <linux/bitops.h>
 #include <linux/cleanup.h>
 #include <linux/crc8.h>
 #include <linux/delay.h>
@@ -125,10 +126,10 @@ static int adp810_read_raw(struct iio_dev *indio_dev,
 	case IIO_CHAN_INFO_RAW:
 		switch (chan->type) {
 		case IIO_PRESSURE:
-			*val = get_unaligned_be16(&buf.dp);
+			*val = sign_extend32(get_unaligned_be16(&buf.dp), 15);
 			return IIO_VAL_INT;
 		case IIO_TEMP:
-			*val = get_unaligned_be16(&buf.tmp);
+			*val = sign_extend32(get_unaligned_be16(&buf.tmp), 15);
 			return IIO_VAL_INT;
 		default:
 			return -EINVAL;
-- 
2.34.1

