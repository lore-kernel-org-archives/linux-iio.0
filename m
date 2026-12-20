Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797724877;
	b=PBjVichNU/sod8vR19PMHzaPaFPU82MBpqr4SK1YW+cVLFb2mD+OVaX49QDBefoEGSQn
	 fYjkS8TbJ84lyP4HD0Xfo/zuDju4pZyg7NJQPM2CuNRE6IV8Sp+Ml7LztWSquOhZeLqKx
	 qrivYivxm2XphNBHGNApvTTwm6uiXcLhCiariI0IvdVkGzGhWlxR+qdayntDQQceZYxrV
	 w4GFHf8vwGySoScQrr2EttqXCp8kgW4Uz7qAnFe1GjQ/vtMFDYpZE8+edCpKW9jPHmHwo
	 X92rDUN5iYDN3F43lI37q9J9T+66SO4r1iQtKTdrQNoTNUwJlJ3AKTCwPwX/G1ocjlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MnB2a+VsQ+CHDUEHY3wbVTscjLsxJ1pSI0BVWAZYC2o=;
	b=TgRbhluKuKF+7PHb2y5c+bFrkCx0fmsSoRnCLQs/+8u8JydjbI3WOxaTTMfM5qTw3kd8
	 y7zkKSlTvvtRj3n39qSv/eWM/eRWYcRWx5Kr4e6mK63OLLx6MANAh2p3+MfqTtwufH2nz
	 fKYXImZBkefGjZhCG4JQGbsR6H6ccuBALWuIvEXxjKmI91oBBkKRf7zNAvqtsA+2TJ4ET
	 IpepaMRVySk64I+7NST4CXxpDqTArjgrDrSd3OX+qvYgJKPULEapIxrswTrse3YWvoT3w
	 OUhZfD9xkGvMgUj+NCVDOFMkx8vSJtUEkze0XwsjFFsw5Oi3jf1MujgenyNYeYBTk/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=siOgzbhK;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 342B1606A32F
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 00:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 342B1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=siOgzbhK
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c39c3bb0d3so1873887e87.2
        for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 16:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797724875; x=1798329675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MnB2a+VsQ+CHDUEHY3wbVTscjLsxJ1pSI0BVWAZYC2o=;
        b=siOgzbhKHx98FfofePc17Ms3YdZL8AE7qEs6oqmS1PS0SreJ3+WveeSrgrArXJzY89
         ltvmIver4CbzQbdM7CaU74KTbh88l3/uIr0H21qWybdtNseAVCw4acUJ5eXWPiu0e9Vk
         ob2eHDsF0yZ+M2dNySlTBGrPOOwHcCtV5uc44bLi3VDoGzTpHuVfXdT/S8rFGtgUHB4m
         JgkT50eYOEe/sYZnZHD2Yx/bolyK1AMPBk/HyShP7OsoQZD49xRP3yQmmSDRyqUuJ2OC
         QSyaZxerjnVic3FebfnPcRJkwOPnHHgPJwrSY+Hf3JxiurGMSSFGcwcBDxfRl2kcUsaD
         szqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797724875; x=1798329675;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MnB2a+VsQ+CHDUEHY3wbVTscjLsxJ1pSI0BVWAZYC2o=;
        b=pPAVVlERRl//k5hjloOksyCfq6LpUM02AoJr0zQGsiY9ISkAYN4nw7nW9MrX0R0Fym
         N/PLeH8WKsulRc6XDtgohCHbfOy0x39VOGtDJwmIubuip7UFfS8w33/90Utk1B12OAz5
         zUwW9HofCHsrbceYnR1nleRNOxwhcyBjg0AO9+tEbh6/mIyZXP+KnBFXYE7YZH1FXwnW
         4p13N/tAIzPlDIIJhcjD7Kyjswryq6IExZESjUacZivRPovhn5AhY92uH0J0pKJnbXYQ
         d9hBREiijNFrPhhcYvtHLXzAk1UjsC8TdtJR+4F49yZPWPlLh+Th+jjOJFvWhDIrFTJF
         BxWg==
X-Forwarded-Encrypted: i=1; AL+hErGKck3Rv40q6NfdcG64BCGZ0lsbKNZGVka0C67eRXKqz+xo2x9VaF6cJyJJYrbVeKtq5lnEDmjE+DA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbM4e3eOSyrbYbw/5KNBa+UNk6JNvTeKYA+5l+x6OxBvtRZQ2/
	vGFaswV68wFRCpcIrnCzHLmeFdVCEJbhsK0SjqlRh+4XJP1h+/yIZrbL
X-Gm-Gg: AZFdTZfw9asVhndIr3Zq7ncqbtA6mQ1EgAF9B7V8MClHZm26ZwsrHMG0cOA0H5zXYZ+
	c6StWrtsdBOqg+yiqWUUzi9Whdszlxw6Tn0u4Jdfz6zdzPPhvp3jJe1bhiiseYhwE54DI9x1Qg2
	cdirH/XCxY46KFoF6AoxqXm/FdQP5IgvR4McOL0t7rTAJ0CdodZJy3tVGDy5WOIczRBK2ep5yFI
	p09yEA/V3uckS2cZU7OXFFUfr8wSEME+vkoNySmL15AUiPXZqU8YDtpeepLIXiLap14gNWIwrEb
	iJdSHpLt6I8Md/0c6Y+O8x3hhenyCOUhO8W2vQzRUAiPuCjvYbADLPjhtkQ241/oF1LYWJDIsmd
	EHrI1xEn01a3SGiY0AVNXH8qgRmc6mmvr+wDzf3QRO3AHAu+pT/xWHyWc3ftOPy82BayCmq5mtZ
	VU/ELurmMaEKjA17ORgwalKDIZqiSaVSACL37LDAK2nPdIOQW4f5uis5p131+cPic7xJOQTmMv7
	xVMSFI/SHGaXPZIAXjgLcpvBH8A+myluKMFoNF/gTxqLYm5g876JWOOip2/CUZOrnDKyLetjFXN
	YF8WlQsuabNiuTuIzkL3D8dJ6M2PbgIOA+v+lwlUUEBwMzYkCgjCvX32Kj+DMXEUGkolVwjuMl8
	h06emG08kCKxMPk14pKgaoQxoL5TIJvaKjSHFRYBlezik61g+YOAmzMZiEw6g
X-Received: by 2002:a05:6512:3e29:b0:5c5:4ed4:20c4 with SMTP id 2adb3069b0e04-5c5808bafabmr470941e87.8.1797724875303;
        Sat, 19 Dec 2026 16:01:15 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a27asm594242e87.69.2026.12.19.16.01.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 16:01:14 -0800 (PST)
From: Rupesh Majhi <zoone.rupert@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Eddie James <eajames@linux.ibm.com>,
	Joel Stanley <joel@jms.id.au>,
	Jonathan Cameron <jic23@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Lucas Stankus <lucas.p.stankus@gmail.com>,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Petre Rodan <petre.rodan@subdimension.ro>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>
Cc: linux@analog.com,
	linux-doc@vger.kernel.org,
	linux-iio@vger.kernel.org,
	Rupesh Majhi <zoone.rupert@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v6 7/8] iio: pressure: dps310: mark FIFO_STS and RESET volatile
Date: Sun, 20 Dec 2026 02:00:54 +0200
Message-ID: <20261220000055.301209-8-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220000055.301209-1-zoone.rupert@gmail.com>
References: <20261220000055.301209-1-zoone.rupert@gmail.com>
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

FIFO_STS follows the FIFO fill level and RESET is write-only, but
neither is in the volatile list, so regmap answers reads of them from
its cache: FIFO_STS with the first value read, RESET with the last
value written.

The driver reads neither register, so this only shows in debugfs. Mark
both volatile.

Fixes: ba6ec48e76bc ("iio: Add driver for Infineon DPS310")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261206100326.45569-1-zoone.rupert%40gmail.com
Signed-off-by: Rupesh Majhi <zoone.rupert@gmail.com>
---
v6:
- add Fixes tag (Jonathan)

readable_reg would not help with RESET: regmap answers a read from the
cache before it checks readable_reg, and the driver's writes put RESET
in the cache.

Tested on a BeagleBone Black with patch 8, direct_reg_access against
i2cget during a FIFO capture at 1 Hz. Before: FIFO_STS read 0x0 in all
40 reads while the bus showed 0x01 in 17, RESET read 0x9 or 0x80.
After: FIFO_STS matched the bus in 39 of 40, RESET read 0x00 as on the
bus.

 drivers/iio/pressure/dps310.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/iio/pressure/dps310.c b/drivers/iio/pressure/dps310.c
index 74d4111b5e29..52d26413b3f3 100644
--- a/drivers/iio/pressure/dps310.c
+++ b/drivers/iio/pressure/dps310.c
@@ -90,6 +90,7 @@
 #define DPS310_INT_STS		0x0a
 #define  DPS310_INT_STS_TMP	BIT(1)
 #define  DPS310_INT_STS_PRS	BIT(0)
+#define DPS310_FIFO_STS		0x0b
 #define DPS310_RESET		0x0c
 #define  DPS310_FIFO_FLUSH	BIT(7)
 #define  DPS310_RESET_MAGIC	0x09
@@ -734,6 +735,8 @@ static bool dps310_is_volatile_reg(struct device *dev, unsigned int reg)
 	case DPS310_TMP_B2:
 	case DPS310_MEAS_CFG:
 	case DPS310_INT_STS:
+	case DPS310_FIFO_STS:
+	case DPS310_RESET:
 	case 0x32:	/* No documentation available on this register */
 		return true;
 	default:
-- 
2.43.0

