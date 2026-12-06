Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551544;
	b=ttAans5gBmIZmGt+yTvHMTNxk4b9CGhn5QK1rjUUcH93Pb+zsyZJUhmhz6vGCtrmcKOF
	 S6c0DlzJJbF9Y2ZLov3Cczsae+dKtrSm3tDSnnWBX3rQ655kiMAC41PXpUolQdffEQf2Q
	 jVpeByOstu8bM9YQ0J1zMU5ueo/l7zhjdlzETsdJB2SXBX759/dGE6ZN6XChxBoJD+nAQ
	 DEjQg0FjGWpHFsvteMBCX3K+YALabExPOzYcbLgEzyOR7+rj1KjoEXfWRhsgAucXgwq2n
	 /sevTM0bkKnigrzxNJ3cGPhy7cyc7fuxn4F4mWVRV+Nk0oaMVS8nUewNvCWIeDYgCTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2k7iWPyPRrheqdxd6JeJQqaUUlXWHZVJFFiD9oIGCmQ=;
	b=Ib7XKYuwSrDgDh9avZrzkmzi7pZO1dyEBG6Fqs2MKX9Ea39bXXtGMa0eDxVw7un4wTFz
	 UE8s0VwmpMsHsPOEJm7ks8//CAQFGFh3frmj1gg3PF6KFPaMtKKhImjWO98TB6bIqvHD2
	 LDcnN8g1knJcUYIh00oEe5i+JujLtOXWHJT+3osZapbgAm/J1ho89OM9zl5qsynkzNhJz
	 CHZoRtsv8h8KEpC43tel9YGA9OTC1+cHecjSidDeN615R59OKtYqaoeCZSNzjMMJSlb1G
	 T38hdB3jAxQDCARHwVD2sRkex31byeRmYHXpco+mjsH6TY4X9hk62BvMbIVtzDzuukA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KeoI6qy9;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C38606A321
	for <linux-iio@vger.kernel.org>; Sun,  6 Dec 2026 10:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63C38606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KeoI6qy9
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ccca948203aso1226665a12.3
        for <linux-iio@vger.kernel.org>; Sun, 06 Dec 2026 02:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551544; x=1797156344; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2k7iWPyPRrheqdxd6JeJQqaUUlXWHZVJFFiD9oIGCmQ=;
        b=KeoI6qy9DYOtqDvHU28gTfgcMx0wr2UtPWlhYepZDDPU9PeMrTpwuis1wHNkxHy4vN
         DR8/idyKU0wnKq4PsEjTpsjnJ0oySHAjlRQhpzcdfhSlifktlts7aM9XdZiHJbpRPm7X
         tzRnE56YunAsOwiuqzh1nqBOe+y+FFp+6dB+jfTARC65eGG3X06dUW44iRZipvqai6C9
         nvgYtDypD7JuYAlquRx3M7kggIFZan2yVKnzHCqqYuYeZzRpdh/NHMrr5XkeLnI/vRgS
         Lvbai2wuaOTZeh6G5yMSYmSiEPH4nXA9P5yd4Aly1KhyvdBbo2RZgXK4s/T2Qu1muQCL
         LHUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551544; x=1797156344;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2k7iWPyPRrheqdxd6JeJQqaUUlXWHZVJFFiD9oIGCmQ=;
        b=Dg7WHq39wOUgLT04A+NADuD6CjBLCcSWmoKJJrQNrinysOQ6xKw5Z29gFqL6v0a7bs
         ySZrmuNOCOROHN70sd2ufQ0FInPnk1Ax7eCD8zROXfqfNnToFgeAFUoh7g4SvuE1g/Kg
         OAQKo5x3FEsPMtdJGa/3K6P58Mvkn9NN8kSdY8kDpAHvOLdJBuAovuaLVzqdTExxgA+l
         4zWUUXzvgv/l75EcVERd4fnre6k+HCORSmKdmL001ChslZ6zt4uqU7Qp6NScoXQyLXMW
         e7S7ed3BVHFjECTdhaslFfoI6cadDYgn3HN9fAyU06RS+o0aC7oUfLYkewq5ff3eFU6v
         MJFg==
X-Forwarded-Encrypted: i=1; AL+hErGbPVLkOuLagexITW+UUfXZfKNar1EFziJmDXKsNUHCwY8baJEx1W27/sTn0lMrpBFOqK5mtIp6I+g=@vger.kernel.org
X-Gm-Message-State: APuU4Z8iQCTl/TM5ulNxr04jyNpO8KpiHQ0zARV24SVFU3ZmJYK/Hnvy
	PMoWexPNUlHP3wEscP+UZFAg58lZbwRcaT+Bd48zDhFc1XYA0w+qA+eb
X-Gm-Gg: AZFdTZecYmJPJ4QXkTifkF1vI+RT7EoEd9ZzuHP3xZMmf/8YNZ3rObZFtQhTO/lS1wY
	y9S6gOAvEJZRUMW15gpJrNt6GUiszn+qj0CWzX8Boh9z98Jt+yBqgyMfyTjhsyhg3xlclVMaWJi
	DhyfHGJJocPtGyI34iWwGBph+c+LjetcXcRZBsocoLBYUHtRyKZAs6jP1tE/eXQ1IEBUQA8MZ4c
	T1F8D7hyAotMHCcVFu/zVcKlaZVFI2EcQc4fmhqojTEhfnyCIfpTPHc+eM4DB6/8XrjNFFVU7z9
	FYLr2xlxHpk71h1OQpKaQuE9KjuEHAth2l3PhJcGpmTxlDzvO7sGK+PxFdHQyqmjZHznd77rwF8
	bWMxmYxTzzTZfA13bAGV/AWLDnA305zmAztHaTcwq1A50ltzjsqBp3eVARKImh4LUfgphxH4FTg
	oqVOcxezMg9kJXAP3NdQZOS7m402Au2J4e8dRLCk4dIxyMtudfUNS4YpiTYb058X5IOOnZ3XRcA
	jregJpSffwag8SyI4EUp2sHR5HpwBiiVod1Of4xX9+oTWPWdm6PybfGHQNABFsLr4FmSctHlxZU
	S/u6X/+j/26GqE3M4VngKtk/Im8Tq9NYyHdsdYBbLFNf098w0WKKUU/XtLSd8y8=
X-Received: by 2002:a05:6a21:6e97:b0:3fa:df2d:d3e2 with SMTP id adf61e73a8af0-4156193a7d7mr7242787637.16.1796551543712;
        Sun, 06 Dec 2026 02:05:43 -0800 (PST)
Received: from localhost.localdomain ([114.84.101.251])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce123809ea1sm3773783a12.30.2026.12.06.02.05.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 02:05:43 -0800 (PST)
From: Wenqiang Zhao <berringtoni36@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>
Cc: David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Lothar Rubusch <l.rubusch@gmail.com>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wenqiang Zhao <berringtoni36@gmail.com>
Subject: [PATCH] iio: accel: adxl345: check ACT_INACT_CTRL for activity axes in IRQ
Date: Sun,  6 Dec 2026 18:05:13 +0800
Message-ID: <20261206100513.89195-1-berringtoni36@gmail.com>
X-Mailer: git-send-email 2.50.1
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

In adxl345_irq_handler(), checking whether to read the volatile
ADXL345_REG_ACT_TAP_STATUS (0x2B) register before ADXL345_REG_INT_SOURCE
clears the interrupt mistakenly tests ADXL345_ACT_XYZ_EN against
axis_ctrl, which was read from ADXL345_REG_TAP_AXIS (0x2A).

In the ADXL345 register map, ADXL345_REG_TAP_AXIS only contains tap axis
enable bits in bits 2:0 and TAP_SUPPRESS in bit 3, while bits 7:4 are
reserved and read as 0. The activity axis enable bits
(ADXL345_ACT_XYZ_EN, bits 6:4) reside in ADXL345_REG_ACT_INACT_CTRL
(0x27). As a result, FIELD_GET(ADXL345_ACT_XYZ_EN, axis_ctrl) always
evaluates to 0, so whenever activity detection is enabled without tap
detection, ADXL345_REG_ACT_TAP_STATUS is never read and pushed activity
events always carry IIO_NO_MOD instead of the triggering X/Y/Z axis.

Read ADXL345_REG_ACT_INACT_CTRL into a separate variable and check
ADXL345_ACT_XYZ_EN against it. ADXL345_REG_ACT_INACT_CTRL is non-volatile
and initialized during adxl345_core_probe(), so reading it in the IRQ
handler is served from regcache without extra bus transactions.

Fixes: 66a1af6d8a63 ("iio: accel: adxl345: add activity event feature")
Signed-off-by: Wenqiang Zhao <berringtoni36@gmail.com>
---
Testing and limitations:
- Linux kernel Kbuild compile-tested on x86_64 (Linux v7.4-rc5, GCC 11.4.0,
  CONFIG_ADXL345=m, CONFIG_ADXL345_I2C=m, CONFIG_ADXL345_SPI=m) with
  `make W=1` and objtool:
  * drivers/iio/accel/adxl345_core.o, adxl345_i2c.o, adxl345_spi.o built
    with 0 warnings and 0 errors.
- Host reproducer extracting production adxl345_push_event() and
  adxl345_irq_handler() compiled with clang -std=gnu11 -Wall -Wextra
  -Wno-unused-parameter -Werror -fsanitize=undefined:
  * Unpatched fixes-togreg (23c47e17ad8c): 6/14 passed, 8/14 failed (all
    6 DC/AC activity-only X/Y/Z cases lost axis modifier, reserved
    TAP_AXIS upper bits triggered spurious status read, and
    ACT_INACT_CTRL read error was not checked).
  * Patched: 14/14 passed with no UBSan diagnostics.
- Verified clean apply on jic23/iio.git fixes-togreg (23c47e17ad8c),
  testing (27bae9cc834c), and Linux v7.4-rc5 (fe6ff8d5d675); full-tree
  checkpatch.pl --strict reported 0 errors, 0 warnings, 0 checks.
- Not tested on physical ADXL345 hardware.

 drivers/iio/accel/adxl345_core.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/accel/adxl345_core.c b/drivers/iio/accel/adxl345_core.c
index 6c9080d88..66d96c230 100644
--- a/drivers/iio/accel/adxl345_core.c
+++ b/drivers/iio/accel/adxl345_core.c
@@ -1789,6 +1789,7 @@ static irqreturn_t adxl345_irq_handler(int irq, void *p)
 {
 	struct iio_dev *indio_dev = p;
 	struct adxl345_state *st = iio_priv(indio_dev);
+	unsigned int act_ctrl;
 	unsigned int regval;
 	enum iio_modifier tap_dir = IIO_NO_MOD;
 	enum iio_modifier act_dir = IIO_NO_MOD;
@@ -1800,8 +1801,12 @@ static irqreturn_t adxl345_irq_handler(int irq, void *p)
 	if (ret)
 		return IRQ_NONE;
 
+	ret = regmap_read(st->regmap, ADXL345_REG_ACT_INACT_CTRL, &act_ctrl);
+	if (ret)
+		return IRQ_NONE;
+
 	if (FIELD_GET(ADXL345_REG_TAP_AXIS_MSK, axis_ctrl) ||
-	    FIELD_GET(ADXL345_ACT_XYZ_EN, axis_ctrl)) {
+	    FIELD_GET(ADXL345_ACT_XYZ_EN, act_ctrl)) {
 		ret = regmap_read(st->regmap, ADXL345_REG_ACT_TAP_STATUS, &regval);
 		if (ret)
 			return IRQ_NONE;
-- 
2.50.1 (Apple Git-155)

