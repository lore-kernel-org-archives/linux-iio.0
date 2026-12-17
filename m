Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546860;
	b=Sro/oXNR4mX8gIuvyDxHom6drK0To43O5+l9wtgSz9rsNXsQ5EmuUPTsaE+voieBVs15
	 EcZQynoVwMKMiTQcFRm/nkdMrV744JYKLBRvI4CAhz2kT6Dt4PnRc+95F2iVMSMkLliFP
	 ALFbhdH1uD2VaMIQRSW3wD7kwbN0kFTlUvoQWCVWt1D68KvomHrYu5UqPK1w/zR3q5qa9
	 2Tz3m5FpCEsWTOMQqftoNSyKuxZQLYDjon6QZKUzCnD3qkpxz/MViNDhMgbwM3rwJvP5d
	 CnsJbi0ZIkWzlmgPwX4ZFCDW8yF1+9fbTDmqoZPvq6zyzD/UYh3ZVh0NkKcLygS9Lmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=dv/TP/a/ZJIcEw6V+qLXvtsEAxobntDhRSYt4OnG5kU=;
	b=3EZAOsQV32en5DkJ3ugYmZahdZYO39RV88w1MPRyjaDWzBSq82URRnJaE0GmdjOPQVxo
	 tDdcDhiyRiKJeUsTAXha2Om1flEWWeplB9X79sVKc2l6ahkyK1gIlGn2vWqEBGxQURUnI
	 eRP7qawJ1bwu6lDhZKdKlb9U0E+k+r0hDSLrk3Zqw1b4GB84Tbwh6PZ/heJF7YrOj2lRP
	 TsXe3Vh8GnGneBQ1hPT2MOyPSWmt3ULkGr3r9HcQUDKJGXiRqurproE8DV+jjXbe8l7hh
	 mVtSowc/6zJyRiN0aI6cMI/fmOle3jFyEW9vXNQwK7+0OGA9vYDROsDu56bbCVyJU0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yDON9+sG;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E79A1606A6AF
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 22:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E79A1606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yDON9+sG
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5198302d38so222961466b.0
        for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 14:34:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546857; x=1798151657; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dv/TP/a/ZJIcEw6V+qLXvtsEAxobntDhRSYt4OnG5kU=;
        b=yDON9+sG+PT6DQXBQCPrhoHQ/OCJ2UMMTJ84bD++PWq198m+S7wx2V4YChajJCrm//
         E9RPSOLgN0RB89JdMGKeDv84fCFe067vZHJljtjfIvgCUvo6J3/gKO2US0uEoJdm5LKo
         xMxTSrSX+mI09P01rLuK9W65iP2GiO3edBagaNRGYUExQm5aimKW2elN+upG4Fzi9F8C
         zIKtEFPjTt31idc4wArn8JIhhadp2mXca8hjk+5j7zdeM+h4FwQmCNHqqUkszfqGZQN8
         OukYFzzFflEu2CDJI65w1k7gx7D283nWSApLvUQs1FbOHo8oUldj31lIy30z69gKSrvk
         T5Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546857; x=1798151657;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dv/TP/a/ZJIcEw6V+qLXvtsEAxobntDhRSYt4OnG5kU=;
        b=A/kUtO1WlnaN+nD8ic1lGbgWdBXG6Tj9Hs6jBEgEbxuQhNo2wsLn3T6aS23ZbqvNCg
         2UKPocaGTYi9FRiAVvFTtEIAHtobWjSqF+ySv+bzlC3h1ecJh0vq/GWD4/N84HlTNPAe
         EV9dWwAHttF7bBPQCNesFd5A6haAO8sXkEkboUQIOS0oIby1nwt4Hf31dxDxL7H7ddVU
         RSqlk9X4YBXD5+J+OL9b/8xf6jsg1pq/uC44Jasqg42rh7GCw6MP84rIH9yxt0kqj//Z
         6bTWVkHx2+15VW/kxYeaNvAr0pYZUzATINK0Sof07vnqPmDB1cLpLfbHU3hiRIej8UC6
         Eadg==
X-Forwarded-Encrypted: i=1; AL+hErEm0TpE4atIPEZvyXEyj1mqZ3cpYbUG8G7rKu3SoZP2FxgD9GdEsx/o25DvJF14WFODmVOIJ0zRyTs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvOSwHDQOIrpplCSGhLbV8f4cCeKLUknaILxfC2p5uB+MVkW3L
	4etWU9U6VaeuW8bxwWVnxyUU/Q41dq8f9VZEyaip/kNdmWsMt/BhzZgR2nNglUd0Zmw=
X-Gm-Gg: AZFdTZefq5cpn0Pb4KCeJAxaqjVE4zrX8sVdKcGnNlxyuCw+wZvkZ9yUelFKIxeR/z3
	2D3KdhjH2VUpcWTq9+vivKq0Sadt9bqBvuc4SdVbVMNBQ8l0nqFtClx0UC4c36WgL7kFHr5dRFz
	s9oqiZHpJzRbQH/dDxE3lKj2L7auWLqQB8fsV3mjS5qyPz4SHMNM3TnuzuSKpnvl+vKyXMPvLjz
	LgfQVMv3oYO2LKqVcGUJ/eY3N6FQPUdNkk1cLsirPivV2Hr5jZMKmMWiA5drWRhtyUzMFPjgRem
	620jmS0aXI6IKLfafx+SKM9Curjh777KS8S4ZS0sEreirKzTFVrArsYgLEPzlVZC8Xd/HapQc45
	XnAH9Vt5J0OkYniAjUbzKPm9mrrTfpoRuGnMmXGnoIe01I4YdmN5pqNyxCbBcgMp9nluoMgKxG5
	gDO39JTXYq99V+UKIi1TRYJAtQue3i1CnG7sVB7TPMhAs4aZygIL2RlKPeXVNHGXPECFlGSSrSV
	Vow6UqIotFHXOWk0s0kFjxSNbiEkskYOSMTchBHznCCG9VKBjqyuJGpeDun3jKStbqe/dBXAHms
	C6j8f9Eq9CHiqU8zinpnb8h5JUbNrW1gaaPU2uVKfceA6ZriQadPBjXV4qbqWvjKDq6GZSFUcVK
	4sCk04LKMRMG2O7b+fa1muMTEKz0695HC5G8v5zs=
X-Received: by 2002:a17:907:7906:b0:c55:a19e:e2b8 with SMTP id a640c23a62f3a-c56a3762689mr232303166b.40.1797546857438;
        Thu, 17 Dec 2026 14:34:17 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:16 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:13 +0000
Subject: [PATCH v2 12/18] iio: adc: s2mpg10-meter: add suspend and resume
 support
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
Message-Id: <20261217-s2mpg1x-odpm-v2-12-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Stop the power meter during system suspend if a buffer is active,
latching the hardware accumulators first since they cannot be read
while suspended. Energy consumed during suspend is not counted.

On resume, re-enable the meter and wait for settling asynchronously via
a delayed work so system resume is not stalled. Triggers arriving while
settling is in progress are skipped via st->running so shared triggers
and task freezing are not stalled, and the delayed work reschedules
itself on transient initialization, bus, or latch errors so an active
buffer does not stall.

For hibernation, restore the DSM trim offset on freeze and poweroff
(propagating errors) and invalidate the regmap cache before re-running
hardware initialization on thaw and restore so the offset is not applied
twice or lost across power loss.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/iio/adc/s2mpg10-meter.c | 353 ++++++++++++++++++++++++++++++++++++----
 1 file changed, 324 insertions(+), 29 deletions(-)

diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-meter.c
index 0c4624e4f1cc..0a3fc465315f 100644
--- a/drivers/iio/adc/s2mpg10-meter.c
+++ b/drivers/iio/adc/s2mpg10-meter.c
@@ -32,6 +32,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/platform_device.h>
+#include <linux/pm.h>
 #include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/string.h>
@@ -177,6 +178,7 @@ struct s2mpg10_meter {
 	struct s2mpg10_meter_volt volts[S2MPG10_METER_MAX_VOLTS];
 	unsigned int num_volts;
 	struct delayed_work refresh_work;
+	struct delayed_work resume_work;
 	/*
 	 * Protects the hardware sequences and all members below.
 	 * Lock order vs IIO core: info_exist_lock -> mlock -> st->lock.
@@ -195,9 +197,12 @@ struct s2mpg10_meter {
 	u64 latch_ns;
 	bool buffered;
 	bool running;	/* Written under @lock; read via READ_ONCE() */
+	bool hw_enabled;
+	bool needs_hw_init;
 	bool shutdown;
 	bool dsm_trim_applied;
 	u8 dsm_trim_orig;
+	u8 dsm_trim_adjusted;
 	u8 int_rate;	/* Written under @lock; read via READ_ONCE() */
 	u8 ext_rate;	/* Written under @lock; read via READ_ONCE() */
 	u8 hw_int_rate;
@@ -400,6 +405,8 @@ static int s2mpg10_meter_stop(struct s2mpg10_meter *st)
 
 	lockdep_assert_held(&st->lock);
 
+	st->hw_enabled = false;
+
 	ret = regmap_clear_bits(st->regmap, S2MPG10_METER_CTRL1,
 				S2MPG10_METER_CTRL1_METER_EN |
 				S2MPG10_METER_CTRL1_EXT_METER_EN);
@@ -418,14 +425,14 @@ static int s2mpg10_meter_stop(struct s2mpg10_meter *st)
 	return ret;
 }
 
-static int s2mpg10_meter_start(struct s2mpg10_meter *st,
-			       const struct s2mpg10_meter_slot *slots,
-			       unsigned int num_slots)
+static int s2mpg10_meter_enable_hw(struct s2mpg10_meter *st,
+				   const struct s2mpg10_meter_slot *slots,
+				   unsigned int num_slots,
+				   unsigned long *settle_us)
 {
 	const int *int_freq = s2mpg10_meter_int_freqs[st->int_rate];
 	u8 mux[S2MPG10_METER_NUM_SLOTS] = { };
 	u8 lpf_mode = 0, ext_en = 0;
-	unsigned long settle_us;
 	unsigned int ctrl1;
 	__le16 bucken_le;
 	u16 bucken = 0;
@@ -500,21 +507,22 @@ static int s2mpg10_meter_start(struct s2mpg10_meter *st,
 	 * periods, plus 140 ms after a rate increase. For the external rails,
 	 * 150 ms + 6 periods cover startup and rate increases.
 	 */
-	settle_us = S2MPG10_METER_INT_SETTLE_PERIODS *
-		    s2mpg10_meter_period_us(int_freq);
+	*settle_us = S2MPG10_METER_INT_SETTLE_PERIODS *
+		     s2mpg10_meter_period_us(int_freq);
 	if (st->int_rate > st->hw_int_rate)
-		settle_us += S2MPG10_METER_INT_RATE_INC_SETTLE_US;
+		*settle_us += S2MPG10_METER_INT_RATE_INC_SETTLE_US;
 	if (ext_en) {
 		const int *ext_freq = s2mpg10_meter_ext_freqs[st->ext_rate];
 
-		settle_us = max(settle_us,
-				S2MPG10_METER_EXT_SETTLE_BASE_US +
-				S2MPG10_METER_EXT_SETTLE_PERIODS *
-				s2mpg10_meter_period_us(ext_freq));
+		*settle_us = max(*settle_us,
+				 S2MPG10_METER_EXT_SETTLE_BASE_US +
+				 S2MPG10_METER_EXT_SETTLE_PERIODS *
+				 s2mpg10_meter_period_us(ext_freq));
 	}
+	if (st->int_rate < st->hw_int_rate)
+		st->hw_int_rate = st->int_rate;
 
-	fsleep(settle_us);
-	st->hw_int_rate = st->int_rate;
+	st->hw_enabled = true;
 	return 0;
 
 err_stop:
@@ -522,6 +530,45 @@ static int s2mpg10_meter_start(struct s2mpg10_meter *st,
 	return ret;
 }
 
+static int s2mpg10_meter_start(struct s2mpg10_meter *st,
+			       const struct s2mpg10_meter_slot *slots,
+			       unsigned int num_slots)
+{
+	unsigned long settle_us;
+	int ret;
+
+	ret = s2mpg10_meter_enable_hw(st, slots, num_slots, &settle_us);
+	if (ret)
+		return ret;
+
+	fsleep(settle_us);
+	st->hw_int_rate = st->int_rate;
+	return 0;
+}
+
+static int s2mpg10_meter_dsm_trim_write(struct s2mpg10_meter *st, u8 val,
+					u8 rollback)
+{
+	int ret;
+
+	lockdep_assert_held(&st->lock);
+
+	ret = regmap_update_bits(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET,
+				 S2MPG10_METER_DSM_TRIM_LOW, val);
+	if (ret)
+		return ret;
+
+	ret = regmap_update_bits(st->regmap, S2MPG10_METER_BUCK_METER_TRIM3,
+				 S2MPG10_METER_DSM_TRIM_HIGH, val);
+	if (ret) {
+		regmap_update_bits(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET,
+				   S2MPG10_METER_DSM_TRIM_LOW, rollback);
+		return ret;
+	}
+
+	return 0;
+}
+
 static int s2mpg10_meter_dsm_trim_init(struct s2mpg10_meter *st)
 {
 	unsigned int lo, hi;
@@ -531,6 +578,9 @@ static int s2mpg10_meter_dsm_trim_init(struct s2mpg10_meter *st)
 
 	lockdep_assert_held(&st->lock);
 
+	if (st->dsm_trim_applied)
+		return 0;
+
 	ret = regmap_read(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET, &lo);
 	if (ret)
 		return ret;
@@ -544,36 +594,32 @@ static int s2mpg10_meter_dsm_trim_init(struct s2mpg10_meter *st)
 	trim = orig;
 	adjusted = min(trim + S2MPG10_METER_DSM_TRIM_OFFSET_WA, S8_MAX);
 
-	ret = regmap_update_bits(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET,
-				 S2MPG10_METER_DSM_TRIM_LOW, adjusted);
+	ret = s2mpg10_meter_dsm_trim_write(st, adjusted, orig);
 	if (ret)
 		return ret;
 
-	ret = regmap_update_bits(st->regmap, S2MPG10_METER_BUCK_METER_TRIM3,
-				 S2MPG10_METER_DSM_TRIM_HIGH, adjusted);
-	if (ret) {
-		regmap_update_bits(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET,
-				   S2MPG10_METER_DSM_TRIM_LOW, orig);
-		return ret;
-	}
-
 	st->dsm_trim_orig = orig;
+	st->dsm_trim_adjusted = adjusted;
 	st->dsm_trim_applied = true;
 	return 0;
 }
 
-static void s2mpg10_meter_dsm_trim_restore(struct s2mpg10_meter *st)
+static int s2mpg10_meter_dsm_trim_restore(struct s2mpg10_meter *st)
 {
+	int ret;
+
 	lockdep_assert_held(&st->lock);
 
 	if (!st->dsm_trim_applied)
-		return;
+		return 0;
+
+	ret = s2mpg10_meter_dsm_trim_write(st, st->dsm_trim_orig,
+					   st->dsm_trim_adjusted);
+	if (ret)
+		return ret;
 
-	regmap_update_bits(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET,
-			   S2MPG10_METER_DSM_TRIM_LOW, st->dsm_trim_orig);
-	regmap_update_bits(st->regmap, S2MPG10_METER_BUCK_METER_TRIM3,
-			   S2MPG10_METER_DSM_TRIM_HIGH, st->dsm_trim_orig);
 	st->dsm_trim_applied = false;
+	return 0;
 }
 
 static void s2mpg10_meter_stop_action(void *data)
@@ -617,6 +663,30 @@ static int s2mpg10_meter_hw_init(struct s2mpg10_meter *st)
 	return s2mpg10_meter_dsm_trim_init(st);
 }
 
+static int s2mpg10_meter_ensure_hw_init(struct s2mpg10_meter *st)
+{
+	int max_reg, ret;
+
+	lockdep_assert_held(&st->lock);
+
+	if (!st->needs_hw_init)
+		return 0;
+
+	max_reg = regmap_get_max_register(st->regmap);
+	if (max_reg >= 0) {
+		ret = regcache_drop_region(st->regmap, 0, max_reg);
+		if (ret)
+			return ret;
+	}
+
+	ret = s2mpg10_meter_hw_init(st);
+	if (ret)
+		return ret;
+
+	st->needs_hw_init = false;
+	return 0;
+}
+
 static void s2mpg10_meter_refresh_work(struct work_struct *work)
 {
 	struct s2mpg10_meter *st = container_of(work, struct s2mpg10_meter,
@@ -642,6 +712,57 @@ static void s2mpg10_meter_refresh_work(struct work_struct *work)
 	schedule_delayed_work(&st->refresh_work, delay);
 }
 
+static void s2mpg10_meter_resume_work(struct work_struct *work)
+{
+	struct s2mpg10_meter *st = container_of(work, struct s2mpg10_meter,
+						resume_work.work);
+	unsigned long settle_us;
+	int ret;
+
+	guard(mutex)(&st->lock);
+
+	if (!st->buffered || st->shutdown)
+		return;
+
+	if (!st->hw_enabled) {
+		ret = s2mpg10_meter_ensure_hw_init(st);
+		if (!ret)
+			ret = s2mpg10_meter_enable_hw(st, st->slots,
+						      st->num_slots,
+						      &settle_us);
+		if (ret) {
+			dev_err_ratelimited(st->dev,
+					    "failed to restart meter: %d\n",
+					    ret);
+			schedule_delayed_work(&st->resume_work, HZ);
+			return;
+		}
+
+		schedule_delayed_work(&st->resume_work,
+				      usecs_to_jiffies(settle_us) + 1);
+		return;
+	}
+
+	if (st->num_energy_slots) {
+		ret = s2mpg10_meter_latch(st, true);
+		if (ret) {
+			s2mpg10_meter_stop(st);
+			dev_err_ratelimited(st->dev,
+					    "failed to latch meter on resume: %d\n",
+					    ret);
+			schedule_delayed_work(&st->resume_work, HZ);
+			return;
+		}
+	}
+
+	st->hw_int_rate = st->int_rate;
+	WRITE_ONCE(st->running, true);
+
+	if (st->num_energy_slots)
+		schedule_delayed_work(&st->refresh_work,
+				      s2mpg10_meter_refresh_delay(st));
+}
+
 static int s2mpg10_meter_read_single(struct s2mpg10_meter *st,
 				     struct iio_chan_spec const *chan, int *val)
 {
@@ -659,6 +780,10 @@ static int s2mpg10_meter_read_single(struct s2mpg10_meter *st,
 	if (st->shutdown)
 		return -ESHUTDOWN;
 
+	ret = s2mpg10_meter_ensure_hw_init(st);
+	if (ret)
+		return ret;
+
 	ret = s2mpg10_meter_start(st, &slot, 1);
 	if (ret)
 		return ret;
@@ -1060,6 +1185,10 @@ static int s2mpg10_meter_postenable(struct iio_dev *indio_dev)
 	if (st->shutdown)
 		return -ESHUTDOWN;
 
+	ret = s2mpg10_meter_ensure_hw_init(st);
+	if (ret)
+		return ret;
+
 	ret = s2mpg10_meter_start(st, st->slots, st->num_slots);
 	if (ret)
 		return ret;
@@ -1087,6 +1216,7 @@ static int s2mpg10_meter_predisable(struct iio_dev *indio_dev)
 {
 	struct s2mpg10_meter *st = iio_priv(indio_dev);
 
+	cancel_delayed_work_sync(&st->resume_work);
 	cancel_delayed_work_sync(&st->refresh_work);
 
 	guard(mutex)(&st->lock);
@@ -1181,6 +1311,10 @@ static irqreturn_t s2mpg10_meter_trigger_handler(int irq, void *p)
 	struct iio_dev *indio_dev = pf->indio_dev;
 	struct s2mpg10_meter *st = iio_priv(indio_dev);
 
+	/*
+	 * Skip triggers during asynchronous post-resume settling rather than
+	 * blocking here and stalling shared triggers or task freezing.
+	 */
 	if (READ_ONCE(st->running))
 		s2mpg10_meter_capture_sample(st, indio_dev);
 
@@ -1472,6 +1606,11 @@ static int s2mpg10_meter_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	ret = devm_delayed_work_autocancel(dev, &st->resume_work,
+					   s2mpg10_meter_resume_work);
+	if (ret)
+		return ret;
+
 	ret = s2mpg10_meter_build_channels(st, indio_dev);
 	if (ret)
 		return ret;
@@ -1491,6 +1630,151 @@ static int s2mpg10_meter_probe(struct platform_device *pdev)
 	return devm_iio_device_register(dev, indio_dev);
 }
 
+static int s2mpg10_meter_restart_async(struct s2mpg10_meter *st)
+{
+	unsigned long settle_us;
+	int ret;
+
+	lockdep_assert_held(&st->lock);
+
+	ret = s2mpg10_meter_ensure_hw_init(st);
+	if (!ret)
+		ret = s2mpg10_meter_enable_hw(st, st->slots, st->num_slots,
+					      &settle_us);
+	if (ret) {
+		/* Retry until the bus recovers so the buffer does not stall */
+		schedule_delayed_work(&st->resume_work, HZ);
+		return ret;
+	}
+
+	schedule_delayed_work(&st->resume_work,
+			      usecs_to_jiffies(settle_us) + 1);
+	return 0;
+}
+
+static int s2mpg10_meter_suspend(struct device *dev)
+{
+	struct s2mpg10_meter *st = dev_get_drvdata(dev);
+	int ret, restart_ret;
+
+	cancel_delayed_work_sync(&st->resume_work);
+	cancel_delayed_work_sync(&st->refresh_work);
+
+	guard(mutex)(&st->lock);
+
+	if (!st->buffered)
+		return 0;
+
+	if (st->running) {
+		if (st->num_energy_slots) {
+			ret = s2mpg10_meter_latch(st, false);
+			if (ret)
+				dev_warn(dev,
+					 "failed to latch accumulators on suspend: %d\n",
+					 ret);
+		}
+
+		WRITE_ONCE(st->running, false);
+	}
+
+	ret = s2mpg10_meter_stop(st);
+	if (ret) {
+		/*
+		 * s2mpg10_meter_stop() may have cleared METER_EN before
+		 * failing; restart the meter if the bus recovers.
+		 */
+		restart_ret = s2mpg10_meter_restart_async(st);
+		if (restart_ret)
+			dev_err(dev,
+				"failed to restart meter after suspend error: %d\n",
+				restart_ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static int s2mpg10_meter_resume(struct device *dev)
+{
+	struct s2mpg10_meter *st = dev_get_drvdata(dev);
+	int ret;
+
+	guard(mutex)(&st->lock);
+
+	if (!st->buffered)
+		return 0;
+
+	ret = s2mpg10_meter_restart_async(st);
+	if (ret) {
+		dev_err(dev, "failed to restart meter on resume: %d\n", ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static int s2mpg10_meter_poweroff(struct device *dev)
+{
+	struct s2mpg10_meter *st = dev_get_drvdata(dev);
+	int ret, restart_ret;
+
+	ret = s2mpg10_meter_suspend(dev);
+	if (ret)
+		return ret;
+
+	guard(mutex)(&st->lock);
+
+	ret = s2mpg10_meter_dsm_trim_restore(st);
+	if (ret) {
+		dev_err(dev, "failed to restore DSM trim on poweroff: %d\n",
+			ret);
+		if (st->buffered) {
+			restart_ret = s2mpg10_meter_restart_async(st);
+			if (restart_ret)
+				dev_err(dev,
+					"failed to restart meter after poweroff error: %d\n",
+					restart_ret);
+		}
+		return ret;
+	}
+
+	return 0;
+}
+
+static int s2mpg10_meter_restore(struct device *dev)
+{
+	struct s2mpg10_meter *st = dev_get_drvdata(dev);
+	int ret;
+
+	guard(mutex)(&st->lock);
+
+	/*
+	 * The boot kernel or a power-off cycle may have changed or reset the
+	 * PMIC registers; clear dsm_trim_applied so hw_init() reads fresh.
+	 */
+	st->dsm_trim_applied = false;
+	st->needs_hw_init = true;
+	ret = s2mpg10_meter_ensure_hw_init(st);
+	if (ret) {
+		dev_err(dev, "failed to reinitialize meter on restore: %d\n",
+			ret);
+		if (st->buffered)
+			schedule_delayed_work(&st->resume_work, HZ);
+		return ret;
+	}
+
+	if (!st->buffered)
+		return 0;
+
+	ret = s2mpg10_meter_restart_async(st);
+	if (ret) {
+		dev_err(dev, "failed to restart meter on restore: %d\n", ret);
+		return ret;
+	}
+
+	return 0;
+}
+
 static void s2mpg10_meter_shutdown(struct platform_device *pdev)
 {
 	struct s2mpg10_meter *st = platform_get_drvdata(pdev);
@@ -1503,9 +1787,19 @@ static void s2mpg10_meter_shutdown(struct platform_device *pdev)
 		s2mpg10_meter_dsm_trim_restore(st);
 	}
 
+	disable_delayed_work_sync(&st->resume_work);
 	disable_delayed_work_sync(&st->refresh_work);
 }
 
+static const struct dev_pm_ops s2mpg10_meter_pm_ops = {
+	.suspend = s2mpg10_meter_suspend,
+	.resume = s2mpg10_meter_resume,
+	.freeze = s2mpg10_meter_poweroff,
+	.thaw = s2mpg10_meter_restore,
+	.poweroff = s2mpg10_meter_poweroff,
+	.restore = s2mpg10_meter_restore,
+};
+
 static const struct of_device_id s2mpg10_meter_of_match[] = {
 	{ .compatible = "samsung,s2mpg10-meter" },
 	{ }
@@ -1522,6 +1816,7 @@ static struct platform_driver s2mpg10_meter_driver = {
 	.driver = {
 		.name = "s2mpg10-meter",
 		.of_match_table = s2mpg10_meter_of_match,
+		.pm = pm_sleep_ptr(&s2mpg10_meter_pm_ops),
 	},
 	.probe = s2mpg10_meter_probe,
 	.shutdown = s2mpg10_meter_shutdown,

-- 
2.98.0.rc1.299.g237ac43ce3-goog

