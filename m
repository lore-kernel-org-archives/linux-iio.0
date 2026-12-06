Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796560092;
	b=ANmPXu6TJzePVGJ38Ri5jm0xYkBvBer66YRWGwAN3ArM3iJ0Q3qhrd+vwSjoqQ7bcwYp
	 fB9+w1U6RMeONSKkxPIPWY10PNdu2B88qAXZn7HtBPjQchtnouR/BZOdUgLOa9VtX5CEh
	 TCr+FSoBFl/Sp8L0i+53M+b7kRWJyPTCk+33+YcaSXIo/9PuXmNJBuiToKWe4MQhG3tif
	 axMzEiSD5Bnrk0dI0A1IMybB96h7ntyf0B19IWsQkqfV5eaAsjcwv19ih/2wIeDUZWvSP
	 KZlhnVX1xaxEfPjXTiUqMgvFMJmWFpN7BSrs7KoD4JgrLkfmVEFcDlRiax+OMf4jytg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796560092;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zezRZFuiF2+/n+QMLuuxlTGaMZwhNUMPXJuYQ6qLIFU=;
	b=B6nEOLJrXa9rSbrVDnqnt/w+zf4Ya6JvKaHx4pyuiQA/5qvCVbNrQ/W9mq0CY23mSeEk
	 Rk4ZNqYavZ9wi97dvfPTE0OEAr4iPikdrxpqVPceAAGT8Q5n+sVy3UzpaeR/SEuT7T2ug
	 swko3/Mb+kLGKfOBvahibjECS4no6gWxHSdplB+PeBOFqV2k6MG2bTsiUM8AspNmDCwAG
	 z9gGd1wPTtlLKSFS2VZHSlMuJtSkflQLi9blRbEg2oCk1fnOiKwrRcLWth/AOKvyuwtYP
	 C4wZQC36/ufZtD9btaYPATu9I1wLGvVEbAv0UmllF/BdHvLuSmouh6gXJ3OBjaf2uKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gRPFsmIQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45B09606A688;
	Sun,  6 Dec 2026 12:28:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gRPFsmIQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796560091;
	b=N2QTCnbiO9uwBjorZiSaCiRal9feTBZ8HWHmSDj5yLtQq0w6KvESYcdBzGFD3zZwm9me
	 gQAdlKgEitp//eA0CX0tGvrBPavqIBFnJggqdmDPDXFXsx60KmPPgOSOQCBAbtYO+0yce
	 wkpqCFTWqpWvjBzigswEilfkRawxJQV6gyYDp3WGkBWQnzQMnxE1QyyWXRqDdjFrDNNxV
	 8C/AG+IqpCJifcON6FK9ERgpn//qhXfdYp7iog4+1PHK4DViwlNeRdr3FfEyzD2r6R5q+
	 zgBWha+Z0eSxWqnluHBm76QJHaZ3N67kuWYBS2oQ/UFM3OMWSlYgrPIENjq3etTzH4A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796560091;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zezRZFuiF2+/n+QMLuuxlTGaMZwhNUMPXJuYQ6qLIFU=;
	b=hNYk2IufffTKvTZLXlMSguO7l/7islJJ4SsdcTuborxmi9Wop+yi3KLFzAOVOWNSSfOv
	 oiz+VYRbqGgZ8Bhv+LsSRNSN50Mqg4C4OEKIevRhvUWvw7z9HylPKXK3TzKCekF9K/Qhz
	 +T6stB40zYVGXE1RcabJ5A6/BXtjVrIoZzn5vRzLmNy/5zgX/0iDPUR5LdVBS1nLfGXR2
	 /nsAFCDEdwpL6yoS9ayTT1Y7kgR8/PQWugunPm1QttrE0rw7uHv3djJHgULFtT6coxAMq
	 2T8pn0wNYXvGBsaM8djuMO79MBZzhkVxwWP6jc6v9TNtrZhVtv0PK4n1I5zHmBQPJfQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 305251F00A10;
	Sun,  6 Dec 2026 12:28:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796560091;
	bh=zezRZFuiF2+/n+QMLuuxlTGaMZwhNUMPXJuYQ6qLIFU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gRPFsmIQMNpxZUKo2opNEeyLxH58oD2j8XHFDPwBVd45qcr5npymupWEEDwENGZMU
	 x6bwv0h1JRXehyjgxnwYWtVCM5Sp8JpF+w5rMR8wWqxA/lxl3dDGwhaCAsqSkvaTxB
	 JKcGNAidEqrm32sbNgV7g3/3euc2Tk+hTqgqFDsIflrFT2qXTsr7f4haW+dqoW/1ZN
	 RFOWShg7U9rK8th0uhVt3ej7vBj+5CYZ8zHX/6WnBW3gTSAGl1qJoFWtf7SfyKPo0W
	 BnJBP8wKVU3DfLwTgS16N4pKdStziOteW8uQK9OFXd5zfbm1vLAVMJ0+ekd5Qr0CQn
	 SPLS35PUIn8hg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B640B50770;
	Sun,  6 Dec 2026 12:28:10 +0000 (UTC)
From: Raffaele Tranfaglia via B4 Relay <devnull+raffaele.tranfaglia.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 12:28:08 +0000
Subject: [PATCH v4 2/3] regmap: mask values to val_bits on write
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
Message-Id: <20261206-regmap-kunit-val-bits-v4-2-b8b9bac69d9a@gmail.com>
References: <20261206-regmap-kunit-val-bits-v4-0-b8b9bac69d9a@gmail.com>
In-Reply-To: <20261206-regmap-kunit-val-bits-v4-0-b8b9bac69d9a@gmail.com>
To: Mark Brown <broonie@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
 linux-sound@vger.kernel.org, Neo Chang <YLCHANG2@nuvoton.com>, 
 Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796560089; l=3894;
 i=raffaele.tranfaglia@gmail.com; s=20261011; h=from:subject:message-id;
 bh=alulXe9pGoj8pBvNSwi5DEnluhVbJwauzkwSbt8AVkw=;
 b=JDKSpkKvxaRGERM71xFu9xCz27Y6/f2or44A0qYWRUWvbiyPElqaqXrjCODh+wolmPK4wu8zq
 bcdLEk0DBoNBOCRrpKxDCQfb4s/2Lh/iokuX2q1uDV+KddE7LysQW1A
X-Developer-Key: i=raffaele.tranfaglia@gmail.com; a=ed25519;
 pk=mweuSGNM6vguCTdqa+aiHwMXdgk70suj2wolzCp6XGM=
X-Endpoint-Received: by B4 Relay for raffaele.tranfaglia@gmail.com/20261011
 with auth_id=1160
X-Original-From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
Reply-To: raffaele.tranfaglia@gmail.com
Content-Transfer-Encoding: 7bit

From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>

regmap_write() takes an unsigned int, also for regmaps with val_bits
smaller than 32. What happens to the bits above val_bits depends on the
bus and on the cache type:

- buses with a raw write() go through the value formatters, which drop
  the bits that do not fit in the formatted value;
- buses and users with only reg_write() get the value unmodified. Some
  of them, like the SMBus backends of regmap-i2c, then return -EINVAL;
- the cache may store a value that differs from the one written to the
  device.

For example the adux1020 driver writes ~u16, which is promoted to int,
to a 16-bit register. This works on I2C adapters and fails with -EINVAL
on SMBus-only ones.

Mask the value to val_bits in _regmap_write(), before updating the
cache, so that all buses and cache types behave the same. Do the same
for the values cached by _regmap_multi_reg_write(), which does not use
_regmap_write() on devices supporting multi register writes.

val_bits is documented as mandatory, but some users providing their own
reg_read() and reg_write() leave it at 0, for example because their
registers have different sizes. Do not mask values for these.

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
---
 drivers/base/regmap/internal.h |  1 +
 drivers/base/regmap/regmap.c   | 15 +++++++++++++++
 2 files changed, 16 insertions(+)

diff --git a/drivers/base/regmap/internal.h b/drivers/base/regmap/internal.h
index ea375cc8ae87..6a7efb10127b 100644
--- a/drivers/base/regmap/internal.h
+++ b/drivers/base/regmap/internal.h
@@ -33,6 +33,7 @@ struct regmap_format {
 	size_t reg_bytes;
 	size_t pad_bytes;
 	size_t val_bytes;
+	unsigned int val_mask;
 	s8 reg_shift;
 	void (*format_write)(struct regmap *map,
 			     unsigned int reg, unsigned int val);
diff --git a/drivers/base/regmap/regmap.c b/drivers/base/regmap/regmap.c
index 46527d9c2827..cf03e70e1308 100644
--- a/drivers/base/regmap/regmap.c
+++ b/drivers/base/regmap/regmap.c
@@ -6,6 +6,7 @@
 //
 // Author: Mark Brown <broonie@opensource.wolfsonmicro.com>
 
+#include <linux/bits.h>
 #include <linux/device.h>
 #include <linux/slab.h>
 #include <linux/export.h>
@@ -1107,6 +1108,11 @@ struct regmap *__regmap_init(struct device *dev,
 	map->format.reg_shift = config->reg_shift;
 	map->format.reg_bytes = BITS_TO_BYTES(config->reg_bits);
 	map->format.val_bytes = BITS_TO_BYTES(config->val_bits);
+	/* Some users with their own register accessors don't set val_bits */
+	if (config->val_bits)
+		map->format.val_mask = GENMASK(config->val_bits - 1, 0);
+	else
+		map->format.val_mask = UINT_MAX;
 	map->format.buf_size = BITS_TO_BYTES(config->reg_bits + config->val_bits + config->pad_bits);
 	if (config->reg_stride)
 		map->reg_stride = config->reg_stride;
@@ -2001,6 +2007,9 @@ int _regmap_write(struct regmap *map, unsigned int reg,
 	if (!regmap_writeable(map, reg))
 		return -EIO;
 
+	/* Make sure that the cache and the device see the same value */
+	val &= map->format.val_mask;
+
 	if (!map->cache_bypass && !map->defer_caching) {
 		ret = regcache_write(map, reg, val);
 		if (ret != 0)
@@ -2029,6 +2038,9 @@ int _regmap_write(struct regmap *map, unsigned int reg,
  * @reg: Register to write to
  * @val: Value to be written
  *
+ * If the regmap_config sets val_bits, any bits of @val above it will be
+ * ignored.
+ *
  * A value of zero will be returned on success, a negative errno will
  * be returned in error cases.
  */
@@ -2628,6 +2640,9 @@ static int _regmap_multi_reg_write(struct regmap *map,
 		for (i = 0; i < num_regs; i++) {
 			unsigned int val = regs[i].def;
 			unsigned int reg = regs[i].reg;
+
+			val &= map->format.val_mask;
+
 			ret = regcache_write(map, reg, val);
 			if (ret) {
 				dev_err(map->dev,

-- 
2.56.0


