Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797765362;
	b=vWCGzyLpfdZX6BoAJT4bYaZvVjMlrqA9zh0kB0Botlzye+kJi8k9PvZbKX/R2jGFiiAj
	 L6C8Sest6Jp7D/x42l+FpRnLp6n8tgHdRyA5BrOBgcchqRpeZ6eT6KPYk/svT2awCSz7j
	 yDmeg/k2AZCp3uORixCWBb73nCyDg+OAXBQb28MQdhH9khSgV5Ig+V8qI2O15gNkYO3sW
	 0JekgoAXp7pBw8IMw8/yNo3vAApbgkcR8y9XAI3HixjRMLgb22qkajiUS1MNQ+MA3AScp
	 /BceX1L6zUyr16toO3qGXF/BZ1YZ7atEpRGl1zAnpQ2NeVvX08YOORve2kS97vU9KGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797765362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/q+bqGwbCTwLahFzM+vdhFz1Q+VTwm7c1a+bKL802jw=;
	b=U88tyP+LkO2nM6um4FJyWyuW4KX8JiyqCLJ0mXqUFKP2+eqxC62pAGN7SACGsjxsfc8A
	 x4ELLOTSooYihyZHJXJAEVvlkhZVdiZ1L5knum5kF4KJ+Q1CQ5C6k6dQnHEjz8B8ar75R
	 LUQW8kZKWu6pgIad4twVGSC/y8AexZgGBU3waG+6Vx+MT6pbKxgW+Hr0oQ9p8MF+DchUe
	 EpYuj+31aprMCT5RE1hmRq2i8rLGZdJeyntuNWPF/hCYnjeUkYRbqCFFOWpVWmJ/EyTXJ
	 0GPpuaZ224EKB4FmlzLlHhfrwaJIvrf3hMYJbH0aHFmmm6Gew07dN8OvXE3c+xKDpYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CTh7Zf2D;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FAED606A31A
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 11:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FAED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CTh7Zf2D
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso659447f8f.1
        for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 03:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797765360; x=1798370160; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/q+bqGwbCTwLahFzM+vdhFz1Q+VTwm7c1a+bKL802jw=;
        b=CTh7Zf2DcYZeuUSBRBBlUxZGrNCGW6fXRkJuPjMRp0dVGk2Sq6pEThhBuqvlBJATm4
         20wSgblAV/EZSBwn5c4E/lSLuMeBmc3bV5UpiGi4MDsbbX1n+DVngE3T4eaOJCkIjgvV
         mbJHqRh4SisIlLCnGytdbqM+081TFhtlc1TD0tpXvP8BCslUs0JbV/lBWeLOtdYWQWkl
         glNGIC6lwazJlQkl9vT0hOkYWI5Amlah1zyrJBtXPJ6DyvBHBOMtApkwOe69NhXFhOqK
         lKrp6mqmUR4luAWSH/c8KGDKYRORe7jL7bePMmsM9rKnM9qtGPJWjW3iwt7ahuMBEYXf
         jObg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797765360; x=1798370160;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/q+bqGwbCTwLahFzM+vdhFz1Q+VTwm7c1a+bKL802jw=;
        b=R/gAbN4g+xtphztRKqelmYFsjf1yv54+Epa/IIJmidcBGnn+hjD7LTTtbBZfcH/G/G
         X38cXmyguuPRKtyDCRCuE+/oe/T1p3Z261iBkwF9L3/GDL8r3HarNJ6df80Ebd8KmcjE
         +7C/GNeO4g8NbI/4O/mYXIGlSEvJLC/pEPxEjYDGqiY53SrpkpVUBVgayjOcBi8y5i4i
         k7M8bvif9ZJ/gi/rB3Y55K9Hzg8lNlVk3rQPrMq4UXye+WtN/FY2ciorMRz7hFfmJjnX
         GB1hl0l2HdQoYByyXBvStrMHTPG/50k05CdgRGuTOSmGUgQ1ZN62aohboGLRZmeZdlsf
         RHxg==
X-Gm-Message-State: AB4q+uG44p4PZfjkbuCNYNZpfl90ydYzZxIbu4Z6BebEUAppUGAtWGWD
	Y3dEVcuGSmWh2iIppivAMJKiH3/j07Xgft/mhHLcinOT3s98DWDBRecA
X-Gm-Gg: AZFdTZezkiNm+dObUSvc5JkMUX68AX5FPphgZ+JjraI5ATU9Xn0gs08gOQ1keYe+AD+
	7i0G2SHEGsvnFCczDTAGrD47D9uMtBtgEDuPde9ixj056Vlaa6f2T4kwvXAoKBXX6jHiQsCpwJJ
	JM2mag4/DPXW1qK69Szg/6C+xyhqk2IRT9/Lb/0mVc9W76OUpBjB5cWh6DmgPRKbzqyi336D9oJ
	IB91CC9Hg4SQ8OoeL+vwO5OHBd81JJDaPDtb19vDzXlbZagEA/gImUqzLZdYbm+9ccfes0ih4qt
	EahL+Nn/5TPqKvWyEo8+cLGpBo5e/CRrQ5QUwYJxuRBgcxHuX+iibTiLvz/ywQkSQMINywzRucG
	QB8zNbl9gvqElsL3NJeAksDkd7WqjEShg6AoBuOMbext4+47b6fJYgPiA1OHpf/+uiuc7dyaBtl
	9xEyNVecn5Xpw8UtwMJTJZtn3SLQk2uBrn90g/LjMNvOEniuL/L1WeSYA3MI2aJkV8eJgJyTMot
	gztMBVqQ6IF2J761yfdmFiSFgtDZ9ExmkSm2njE4qWfFVCqKo5zNSmEoRwsy/nzE51m/zPq8RbO
	R0kL4QicBgdciBTntj3+m2sCJZNgqm4DSG7DY25FY/+DFCchGpI12n72rCRqM5EN/Pymxw/hh12
	2g8vtH22Htb01emGDGOYxne/L/l6YZHnZxf4nsW4GeziiLmFBhxI15W3CGofcnD1ARlCQDu75aa
	xFNzEyXSkwH+BsKYXc90M7xBguh4TuhV6oi1ZUqVaIqrAckCaqU1ujv0qPdzbO
X-Received: by 2002:a5d:5c05:0:b0:4ef:aef4:1092 with SMTP id ffacd0b85a97d-4efaef411dfmr1671575f8f.48.1797765359667;
        Sun, 20 Dec 2026 03:15:59 -0800 (PST)
Received: from istiaq-Laptop-13-AMD-Ryzen-7040Series.. (p200300f0172027008408a655c3b60b94.dip0.t-ipconnect.de. [2003:f0:1720:2700:8408:a655:c3b6:b94])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c5dsm10425805f8f.26.2026.12.20.03.15.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 03:15:59 -0800 (PST)
From: "Md. Istiaq" <istiaqmahbub84@gmail.com>
To: Javier Carrasco <javier.carrasco.cruz@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rishi Gupta <gupt21@gmail.com>
Subject: [PATCH v2] iio: light: veml6030: Mark ALS_INT volatile and precious
Date: Sun, 20 Dec 2026 12:15:42 +0100
Message-ID: <20261220111542.13918-1-istiaqmahbub84@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The driver reads VEML6030_REG_ALS_INT during initialization. Since the
volatile range ends at VEML6030_REG_WH_DATA, regmap caches that first
read. The interrupt handler then sees the same flags on every interrupt
and can miss threshold crossings or report stale events.

Extend the volatile range through VEML6030_REG_ALS_INT so the handler
reads the current flags from the device. Reading this register clears
the flags, so mark it precious as well to keep a regmap debugfs dump
from consuming a pending event before the handler runs.

Fixes: 46e288675404 ("iio: light: veml6030: extend regmap to support caching")
Cc: stable@vger.kernel.org
Signed-off-by: Md. Istiaq <istiaqmahbub84@gmail.com>
---
Changes in v2:
- Also mark ALS_INT precious, as requested by Javier Carrasco.
  Thanks for confirming that reading the register clears the flags.
- Tested pending events across a debugfs register dump in QEMU.

v1: https://lore.kernel.org/linux-iio/20261219124125.40401-1-istiaqmahbub84@gmail.com/

Built the driver for arm64 with W=1 and tested it in QEMU using a mock
I2C adapter and software-generated interrupts. With clear-on-read
enabled, a regmap debugfs dump between setting a threshold flag and
triggering the interrupt consumed the flag in v1. With v2, the dump
skipped ALS_INT and userspace received the expected rising or falling
event on both simulated VEML6030 and VEML6035 devices.

No physical hardware was tested.

 drivers/iio/light/veml6030.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/light/veml6030.c b/drivers/iio/light/veml6030.c
index ec9c127e7..87396ad1a 100644
--- a/drivers/iio/light/veml6030.c
+++ b/drivers/iio/light/veml6030.c
@@ -370,7 +370,7 @@ static const struct regmap_access_table veml6030_writable_table = {
 };
 
 static const struct regmap_range veml6030_volatile_ranges[] = {
-	regmap_reg_range(VEML6030_REG_ALS_DATA, VEML6030_REG_WH_DATA),
+	regmap_reg_range(VEML6030_REG_ALS_DATA, VEML6030_REG_ALS_INT),
 };
 
 static const struct regmap_access_table veml6030_volatile_table = {
@@ -378,6 +378,15 @@ static const struct regmap_access_table veml6030_volatile_table = {
 	.n_yes_ranges = ARRAY_SIZE(veml6030_volatile_ranges),
 };
 
+static const struct regmap_range veml6030_precious_ranges[] = {
+	regmap_reg_range(VEML6030_REG_ALS_INT, VEML6030_REG_ALS_INT),
+};
+
+static const struct regmap_access_table veml6030_precious_table = {
+	.yes_ranges = veml6030_precious_ranges,
+	.n_yes_ranges = ARRAY_SIZE(veml6030_precious_ranges),
+};
+
 static const struct regmap_config veml6030_regmap_config = {
 	.name = "veml6030_regmap",
 	.reg_bits = 8,
@@ -387,6 +396,7 @@ static const struct regmap_config veml6030_regmap_config = {
 	.rd_table = &veml6030_readable_table,
 	.wr_table = &veml6030_writable_table,
 	.volatile_table = &veml6030_volatile_table,
+	.precious_table = &veml6030_precious_table,
 	.cache_type = REGCACHE_RBTREE,
 };
 

base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
