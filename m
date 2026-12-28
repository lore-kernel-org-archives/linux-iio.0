Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440215;
	b=rdnzLoR5wJdoFAPDhGWYvSdJf8je+ETeGzg3kwjnv3XERJT0X6oGwZk0l1CymVOqjDd8
	 1y7P1ofSzJ7HjtoqcadlyHWglvwGya0Wz0WkyOp73cuOisr2tvP5Gay17OyPk9+bTU+w8
	 VihS66HoHaaSxzDmyqiEmQJUWhBA/4DsosLUR04ZHsgVL9NpCQQHMcR3OiPZcedUQuufU
	 PYQfyq7ZHtDxaojtfbxHx3jM1Ta4eY7vLbPCfJb1Akx5TPzKcZAN6VFqyLCPpo6F1gzIf
	 xDORa9Dbhc3cKOo4wDB4XGYd/5i5yQx4pTlNRvTktUGb93o14gRPkcpIEjdnDM6Kk5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pPot1cvysRROgvoxvcSbbuedUz9H7lxmeWDbKmJI2ec=;
	b=KNSjpzTq5Gjijm1IUfCGfJXnVWYG43vqkpIZvDhhiqfochKK/O0z4XAg5WgAtBs7zt7x
	 rvT4h2IH5u6YBx4Y60Cg52whDVgOPOyr//5I36H0NWSz9a8cgyfgt+FVnWTKuSE+/k8e0
	 UjbAl2beOuPCtS5Rp6aAYiP6Oa1++uRiG5hzuBaVXLiV69EqjSQfE8ccl8M6C84utwx+c
	 d8iZtOuUDIKR5QD59I3MfPBxtVaL1TrFIbmAx96HTqga0CCWbHDP1o+vYzRrKVsRnwIYE
	 16qahn139+5WzSab3H3wCoFu8Ft+5XC31OwzfPUDyYR26vwFs6tJcMJwyPhs9ROpWpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iR5OAOSn;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEAA4606A686
	for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 06:43:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEAA4606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iR5OAOSn
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f554371927so27740575ad.1
        for <linux-iio@vger.kernel.org>; Sun, 27 Dec 2026 22:43:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440214; x=1799045014; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pPot1cvysRROgvoxvcSbbuedUz9H7lxmeWDbKmJI2ec=;
        b=iR5OAOSnhfypXnba558izFV2Nvuxc7ZD7s+dNzEir+EmY6JIPir2gxnWc6yE2wMJ2D
         JFF10tVkDcKXLuuZc0SoylMSOq3MZ9klbFvCJZTJoP+1KgoeNugb6k7sG7/ANN3vvg9t
         Kn7m3NSe3jjQ11xsUMmlitsDT22//jgSCym1vnxQTRyOFkmD50oGNOoXUvo9LVgzCJXR
         +1m7mg5B40iIfcEzTwwRARHfmPNmWR/T7yv8X3PePzWqViSC3siyog3QIIZRhGCtvRHa
         /AY/G12BHTxwbOfG3Q61mXX3wfqzNWpKvXrDtBo8yX5nfhFvibJV59EQVWtpTNeNy1z9
         lwug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440214; x=1799045014;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pPot1cvysRROgvoxvcSbbuedUz9H7lxmeWDbKmJI2ec=;
        b=RW0DL+mNVCzviQwRZpUzDz0huv2bU1J+I/mFNXwweMvCxsM8vc5xPjOiYpzHs/VYqJ
         YyIL++XEf4eM/gvsYSFtZfYqcad5lPg+wJC+Lgy5n3/4JzW+6XJiaK5fbJTexU5fQ006
         9EkVpCjauZRzw68DxVpXgCFzgpbIvxP2w+vikkBsHhHep1UcZb8Hcyq/VGmr89vKl5oX
         G5r/K+GkdRgLG2O3YnRqXcBYy7D2QU8pjxNY4jZBMmdBQ6/bBRpoLLCIJAkUAwdxG0mg
         KQkwUW4EB60T9CK336sFbetH605Tv3ohwsDWHeSKg9qMDY9aoK3EieKm/u8AK03mdp8R
         a7zg==
X-Forwarded-Encrypted: i=1; AL+hErFr6JvyL05IdOvraBZbWZH5N8D+HaPCxJSN7i0LWCOjpRrkH2bgxhDyAMNMvlqm3IfrdU+/yXaI0nQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKnVa46UIyVGQxhDL7VB9xeEEgtNMOAGh3MbXoWqdQpmU4ykWo
	0M8S0l8UEwZDdckms37djxKPgVHHXfPvdJDpv5xXvDAW4yeucF9BdaQ6
X-Gm-Gg: AZFdTZd3fDt+ccmRaR9BxVAnNZFQAqvA2CuZtl9DWEDM4KVDQg+WgRppTS0FrW4om7k
	T4vjJze8Vob8ggyd5m+xlnjcAZha9cnfwuZwnFKl4iJIiNyu4UUobR0shkUw3e8EwineGSjuKHs
	dsJHftO5OnGr12pgSNju5taS9eSe1N8r6kR44Bm63MZu6kiyAu/K0ksJ+Ju13DvXcHU9H8tSZZC
	YeN8SKtiGCLDTHC1pUbbdQEonJ5exFjdcbeaBegQJ2Wzunwa9vQZGscP7KYIqAyoKUdNQy5ZeBa
	Xq3RHrQ94JJmmqoH8F6fJ6xCBbsoZ/mCM/mgMg3YuvvIy/dToapGF1bdq0BPlE7huvoGkyxq7N4
	ScLKZ5ac98pzM+A50gA8AKCwgiMpUrgEnLA3T56c3U8nqYNISIVX2lBZgsM59jjX0src26PvXFw
	1iiz1x+2sC4PVd73uaQaIuJn7ugyitx843adAqgyTBFQbQ+EGC0hBIQe1AeKCd4RmfmyNl3CBAh
	uKuwOiBpCXMx5xKdEMFoUaJkzxPPfFcA6H2bWVetXQKJXNq013XyLf944W54pO5FmDXOUD8+6UE
	jssKEIk5Mpmv7Qhsy4AT2FIhqFXpuDuZOdIB69A29zB+h2hukFl9R2/KDwAHxSGXlgTeD6kN
X-Received: by 2002:a17:902:d4c7:b0:2f7:15a1:50c9 with SMTP id d9443c01a7336-2f77215237cmr127023955ad.23.1798440213931;
        Sun, 27 Dec 2026 22:43:33 -0800 (PST)
Received: from localhost.localdomain ([140.112.16.130])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7d62760dasm53968875ad.45.2026.12.27.22.43.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 22:43:33 -0800 (PST)
From: Wei-Chia Hsieh <jia930222@gmail.com>
To: jic23@kernel.org
Cc: Michael.Hennerich@analog.com,
	nuno.sa@analog.com,
	dlechner@baylibre.com,
	andy@kernel.org,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	l.rubusch@gmail.com,
	Wei-Chia Hsieh <jia930222@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] iio: accel: adxl345: Fix volatile register list for axis data
Date: Mon, 28 Dec 2026 14:43:26 +0800
Message-Id: <20261228064326.88032-1-jia930222@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

ADXL345_REG_DATA_AXIS() advances two registers per index, so listing
indexes 0 to 5 as volatile misses the high byte of each axis (0x33, 0x35
and 0x37). regmap then keeps returning the first value it read for those
bytes, so readings are off by multiples of 256 counts (about 1 g) once a
high byte changes.

List registers 0x32 to 0x37 instead. This also drops FIFO_CTL (0x38),
which was listed by mistake.

Tested with an ADXL345 over SPI on a Raspberry Pi 3 Model B+.

Changelog drafted with Claude Opus 5.6.

Fixes: f184a095c855 ("iio: accel: adxl345: use regmap cache for INT mapping")
Cc: stable@vger.kernel.org
Signed-off-by: Wei-Chia Hsieh <jia930222@gmail.com>
---
 drivers/iio/accel/adxl345_core.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/accel/adxl345_core.c b/drivers/iio/accel/adxl345_core.c
index 6c9080d88c..89dff80274 100644
--- a/drivers/iio/accel/adxl345_core.c
+++ b/drivers/iio/accel/adxl345_core.c
@@ -319,12 +319,13 @@ static const unsigned long adxl345_scan_masks[] = {
 bool adxl345_is_volatile_reg(struct device *dev, unsigned int reg)
 {
 	switch (reg) {
+	/* DATA_AXIS() indexes axes. Each axis spans two registers, 0x32 to 0x37. */
 	case ADXL345_REG_DATA_AXIS(0):
+	case ADXL345_REG_DATA_AXIS(0) + 1:
 	case ADXL345_REG_DATA_AXIS(1):
+	case ADXL345_REG_DATA_AXIS(1) + 1:
 	case ADXL345_REG_DATA_AXIS(2):
-	case ADXL345_REG_DATA_AXIS(3):
-	case ADXL345_REG_DATA_AXIS(4):
-	case ADXL345_REG_DATA_AXIS(5):
+	case ADXL345_REG_DATA_AXIS(2) + 1:
 	case ADXL345_REG_ACT_TAP_STATUS:
 	case ADXL345_REG_FIFO_STATUS:
 	case ADXL345_REG_INT_SOURCE:

base-commit: 440601bacbd62b066707d2ed517be311be9874d0
-- 
2.39.5 (Apple Git-154)

