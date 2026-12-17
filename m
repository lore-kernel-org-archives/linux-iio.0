Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546858;
	b=geMVBuFjXI/iKF/ceDRl+BLUNdCDtqnABwOSJyGwD9DI0fyMC7j4VG6vvJhC4NxTQkeW
	 wrwcor/TuuK2VnnSde636mC98tkThbt11XbjlrYI3Y9uY/77ANc44aAVmjX31wLkDblLG
	 p5Nt6v/8oAc+nxhymr7fy3hvGJ8yL72xyB2vxzUpWTOiOfmQgoE2djnvFXW1Nt8vTtFK7
	 DTib0M5jENfiuCNvt8E2GKRO8VvA2OrfTWnYC2OPeEKoNJvcEhbDie3nW92RDn6ulpRz0
	 bvvs2Adf8cyM5ERbcIWiued7WaRxBnKcDGuk9mzTHtbEylkFjiJ46S+PPGl2AGCh7ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=DuR2SN4GA403HbaecG7KBwGmHc2neEUhlWzltPcrbMM=;
	b=ZraImhJZ4tw3RFRePb06teJ03vFZQ8UphrMR8YqoVODd6FO4QCx2+5i0fRSVZsEcqcVH
	 KE7JDP++qRbmLgc95xU4Ariprq2Mtbv8skhTRsIWGSKyxI14msBwByCaAI0bYagfLLic/
	 g4qmU6+rjpFnNKuL3NiZpUOTVtBG9ajyclc4V6ku839RfECkvOnwCiTBxxes+lxeRgxre
	 toKMferoJApqTF/31uC6dkES+pyiMIsqBAL9X8KuZ0fYdWZSlXXqeCDnrA7ZnE6Tk2jv3
	 CQ6tdR7hHugGOrkSqNFeyOXJa8EvJE7iOVw6fEcxGRYmzerAkRZp+dCEw3IHgb213pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R++Tlucy;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7680606A6B9
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 22:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7680606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R++Tlucy
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c567956a12fso237894566b.2
        for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 14:34:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546856; x=1798151656; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DuR2SN4GA403HbaecG7KBwGmHc2neEUhlWzltPcrbMM=;
        b=R++Tlucyw7+j1WJPPETifIGbqAnq7ZhBj4WVOK7I0hLNaehm6vQ9x472jtjxDj1+A0
         PscdCiZpZmtygEYayvwWSnbO+pOoffL2f4uhbpAyZwQy9lF2YKS6P1GaeyjVWZhXGpYw
         NjfsfmmJF1NlxpGc1JM81XEQIbGmeciFf7DOUmn7gRbs4L/YJOTS1lIYcYWhBuJhVB54
         duWhfgNvXRtLFgOk1ogN6k12B1Qdnwx5RPSII0IVdu29lRLUfLI9OQCAGZNfLLn4ZJ+S
         6o30J/JrjJYvK4+mbBqBSbnq8+O/T0nYweK/a+vj8efiER0wIDePo84ty1/92SUb8OtY
         9rbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546856; x=1798151656;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DuR2SN4GA403HbaecG7KBwGmHc2neEUhlWzltPcrbMM=;
        b=oRozI8umZXCYp++8hq56wRMTJ66fpbmh9SiW4Vdy3ELe84tPXpqEw8ES0rkb/bmLNI
         z3nSQ3VoXU1RAg/i+MRJnGGPA/ND8TyBAAG+f78WDW/MALNB5qjWeJ8tisl3UCElGec4
         NpII0dfFetza5sAtZKOwZz1xfF4C9BX+92jkniHuergWXlPA9tb7F+DfDvfFVUqhl4w6
         w21a+RCMUzUgQ/X/hLRNHbW+qlYFR+sRLwKdDn4ZPil3JnYBXaesvmoTlFPM80SO6yhF
         LmGdf1diDKkqaFpm0Q6oifxsmTggpKP/nQz6KYuqQIUfAH/MYdcYjOmNOGuGWP+m+TGF
         MaBQ==
X-Forwarded-Encrypted: i=1; AL+hErGF/ZMDbBV7x6+asISIpFW6XZ9AWseS90u27WbmukyYUauiWRMtHke/EW1zLZbaw87IedqTl5Y7yGY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqhzEWj9Qbk0GcCo7Oohi0TBh4e0hayK52TObdoqDErcvEoj1I
	JoeyCbQBzgDs8zyj5u1e38GTXd7Cr9BfsbzZdyfGcqxtpgHvRllJVstTIwQa8Cta5x0=
X-Gm-Gg: AZFdTZeVmdAEzpVNpKWAdV/96qrWCpoyu67vyJTmtQU3EktyXmZbDWkAphNo6LCxxAL
	A1KFSI4+1Pv+WyVpYGMHoB8AtS+OTiKBVVBnNz9R+5lZHUv9espVTYHgmEwL0RFI8lGw/x1QDh7
	ehyQXoPrNcfD23R3SXulxWdmplnCLWI956SeJw0OXzBIEOzsUAuUx3WGkLmSKXeixbx7D/gbTXS
	E4gMJ1h6rADLWBwlzalQ8ef8z8hp4UfFUnhu6Sdr/Qk1KSCwcPfGK1rDCEWa8G7+N1Gf9/WLL5z
	njs0AeBKXAv5OJlqPAss7g5q9EBvj4VdC9TjzeD/tBul3ZLbP4D1+rHP2HlOGYgg2Zuj7qQE8LZ
	DC5rXWULlPjI0lV98rcdJ7jkvRtDtGlAQNK16fFgBMrb0PAsrATNPYNT3g5iAz7reRKlZYxiAKl
	vIrUREn9TeodqvJpFZb8IR14L83SCF5JdlX8zUwKQsRyQeBvQ3IgsTyuTHJ5jaVNiaEGjTvUZ+v
	2JTUljS3kLhWd8XOurKWqhyz5DgahnBt/9oxWhG8Vka21u/GQEtgQ0HY2THA+nQ2HwxWHP4D4PU
	S+tDgEdops+21drPijTfYGimBvPTqj4SUJ0zOc826LVGgCN9h1uIUiXI3x193dTbQ7jIQHjgp0z
	6j/QCSeHJGC/0cdULL6MTJHopfC4KZwMjiTnedi0=
X-Received: by 2002:a17:907:9626:b0:c55:7292:d6e5 with SMTP id a640c23a62f3a-c56a379bd26mr228553466b.46.1797546856185;
        Thu, 17 Dec 2026 14:34:16 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:15 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:12 +0000
Subject: [PATCH v2 11/18] iio: adc: s2mpg10-meter: add accumulated energy
 channels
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
Message-Id: <20261217-s2mpg1x-odpm-v2-11-662d53412758@linaro.org>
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

Expose the PMIC's hardware power accumulators as buffered-only
IIO_ENERGY scan elements, accumulated from the time the buffer is
enabled.

A delayed work latches the accumulators halfway through the 20-bit
sample counter to prevent overflow. Because the PMIC sample clock can
be several percent off nominal (-5.9 % to +7.7 % measured across six
PMICs on Pixel 6/6 Pro), derive the sample period from the sample
counter and elapsed monotonic time between snapshots instead of the
nominal sampling frequency.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/iio/adc/Kconfig         |   4 +-
 drivers/iio/adc/s2mpg10-meter.c | 304 ++++++++++++++++++++++++++++++++++++----
 2 files changed, 281 insertions(+), 27 deletions(-)

diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
index 704b5b892736..3741b05d001a 100644
--- a/drivers/iio/adc/Kconfig
+++ b/drivers/iio/adc/Kconfig
@@ -1675,8 +1675,8 @@ config S2MPG10_METER
 	select IIO_TRIGGERED_BUFFER
 	help
 	  Say yes here to build support for the power meter of the Samsung
-	  S2MPG10 PMIC. It measures the current and power of the PMIC's
-	  regulator outputs and of external rails.
+	  S2MPG10 PMIC. It measures the current, power and energy of the
+	  PMIC's regulator outputs and of external rails.
 
 	  To compile this driver as a module, choose M here: the module will
 	  be called s2mpg10-meter.
diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-meter.c
index eb75d273d805..0c4624e4f1cc 100644
--- a/drivers/iio/adc/s2mpg10-meter.c
+++ b/drivers/iio/adc/s2mpg10-meter.c
@@ -8,6 +8,7 @@
  * Samsung S2MPG10 PMIC power meter driver
  */
 
+#include <linux/align.h>
 #include <linux/array_size.h>
 #include <linux/bitfield.h>
 #include <linux/bitops.h>
@@ -15,11 +16,14 @@
 #include <linux/build_bug.h>
 #include <linux/cleanup.h>
 #include <linux/compiler.h>
+#include <linux/container_of.h>
 #include <linux/delay.h>
 #include <linux/device.h>
 #include <linux/device-id/of.h>
+#include <linux/devm-helpers.h>
 #include <linux/errno.h>
 #include <linux/irqreturn.h>
+#include <linux/jiffies.h>
 #include <linux/limits.h>
 #include <linux/lockdep.h>
 #include <linux/math64.h>
@@ -33,9 +37,11 @@
 #include <linux/string.h>
 #include <linux/sysfs.h>
 #include <linux/time64.h>
+#include <linux/timekeeping.h>
 #include <linux/types.h>
 #include <linux/unaligned.h>
 #include <linux/units.h>
+#include <linux/workqueue.h>
 
 #include <asm/byteorder.h>
 
@@ -52,12 +58,17 @@
 #define S2MPG10_METER_CTRL1_METER_EN		BIT(0)
 
 /* METER_CTRL2 */
+#define S2MPG10_METER_CTRL2_ASYNC_RD		BIT(7)
 #define S2MPG10_METER_CTRL2_EXT_CH_EN		GENMASK(5, 3)
 #define S2MPG10_METER_CTRL2_EXT_SAMP_RATE	GENMASK(2, 0)
 
 #define S2MPG10_METER_LPF_C0_BYPASS		0x80
 
 #define S2MPG10_METER_NUM_SLOTS			8
+#define S2MPG10_METER_ACC_BYTES			6
+#define S2MPG10_METER_ACC_MASK			GENMASK_ULL(40, 0)
+#define S2MPG10_METER_ACC_COUNT_MASK		GENMASK(19, 0)
+#define S2MPG10_METER_ACC_COUNT_BYTES		3
 #define S2MPG10_METER_LPF_BYTES			3
 #define S2MPG10_METER_LPF_MASK			GENMASK(20, 0)
 /*
@@ -78,8 +89,12 @@
 /* VSEN_P of each external rail, and VBAT */
 #define S2MPG10_METER_MAX_VOLTS			(S2MPG10_METER_NUM_EXT + 1)
 
+#define S2MPG10_METER_ASYNC_RD_US		320
+#define S2MPG10_METER_ASYNC_RD_TIMEOUT_US	(10 * USEC_PER_MSEC)
+
 #define S2MPG10_METER_INT_RATE_DEFAULT		3	/* 62.5 Hz */
 #define S2MPG10_METER_EXT_RATE_DEFAULT		3	/* 61.025 Hz */
+#define S2MPG10_METER_INT_RATE_MAX		7	/* 1000 Hz */
 #define S2MPG10_METER_INT_SETTLE_PERIODS	2UL
 #define S2MPG10_METER_INT_RATE_INC_SETTLE_US	(140UL * USEC_PER_MSEC)
 #define S2MPG10_METER_EXT_SETTLE_BASE_US	(150UL * USEC_PER_MSEC)
@@ -161,13 +176,23 @@ struct s2mpg10_meter {
 	unsigned int num_rails;
 	struct s2mpg10_meter_volt volts[S2MPG10_METER_MAX_VOLTS];
 	unsigned int num_volts;
+	struct delayed_work refresh_work;
 	/*
 	 * Protects the hardware sequences and all members below.
 	 * Lock order vs IIO core: info_exist_lock -> mlock -> st->lock.
 	 */
 	struct mutex lock;
+	/*
+	 * Slots [0, num_energy_slots) accumulate energy, slots
+	 * [first_lpf_slot, num_slots) are sampled.
+	 */
 	struct s2mpg10_meter_slot slots[S2MPG10_METER_NUM_SLOTS];
+	unsigned int num_energy_slots;
+	unsigned int first_lpf_slot;
 	unsigned int num_slots;
+	u64 energy[S2MPG10_METER_NUM_SLOTS];
+	/* Time of the last accumulator snapshot */
+	u64 latch_ns;
 	bool buffered;
 	bool running;	/* Written under @lock; read via READ_ONCE() */
 	bool shutdown;
@@ -176,7 +201,8 @@ struct s2mpg10_meter {
 	u8 int_rate;	/* Written under @lock; read via READ_ONCE() */
 	u8 ext_rate;	/* Written under @lock; read via READ_ONCE() */
 	u8 hw_int_rate;
-	IIO_DECLARE_BUFFER_WITH_TS(u32, scan, S2MPG10_METER_NUM_SLOTS);
+	/* Record layout: see s2mpg10_meter_cur_base() */
+	IIO_DECLARE_BUFFER_WITH_TS(u32, scan, 3 * S2MPG10_METER_NUM_SLOTS);
 };
 
 #define S2MPG10_METER_CMS_BUCK \
@@ -294,6 +320,79 @@ static unsigned int s2mpg10_meter_period_us(const int freq[2])
 	return DIV64_U64_ROUND_UP(PICO, s2mpg10_meter_freq_uhz(freq));
 }
 
+static unsigned long s2mpg10_meter_refresh_delay(const struct s2mpg10_meter *st)
+{
+	unsigned int shift = S2MPG10_METER_INT_RATE_MAX - READ_ONCE(st->int_rate);
+
+	/* Latch halfway through the 20-bit sample counter to prevent overflow */
+	return msecs_to_jiffies(((S2MPG10_METER_ACC_COUNT_MASK + 1UL) / 2) << shift);
+}
+
+static int s2mpg10_meter_latch(struct s2mpg10_meter *st, bool discard)
+{
+	u8 acc_buf[S2MPG10_METER_NUM_SLOTS * S2MPG10_METER_ACC_BYTES];
+	u8 cnt[S2MPG10_METER_ACC_COUNT_BYTES];
+	u64 elapsed_ns, now;
+	unsigned int val;
+	u32 count;
+	int ret;
+
+	lockdep_assert_held(&st->lock);
+
+	ret = regmap_set_bits(st->regmap, S2MPG10_METER_CTRL2,
+			      S2MPG10_METER_CTRL2_ASYNC_RD);
+	if (ret)
+		return ret;
+
+	now = ktime_get_ns();
+	fsleep(S2MPG10_METER_ASYNC_RD_US);
+
+	ret = regmap_read_poll_timeout(st->regmap, S2MPG10_METER_CTRL2, val,
+				       !(val & S2MPG10_METER_CTRL2_ASYNC_RD),
+				       100, S2MPG10_METER_ASYNC_RD_TIMEOUT_US);
+	if (!ret && !discard)
+		ret = regmap_bulk_read(st->regmap, S2MPG10_METER_ACC_COUNT_1,
+				       cnt, sizeof(cnt));
+	if (ret || discard) {
+		/* ASYNC_RD has already cleared the hardware accumulators */
+		st->latch_ns = now;
+		return ret;
+	}
+
+	/*
+	 * The PMIC sample clock can be several percent off the nominal
+	 * sampling frequency, so take the sample period from the elapsed time
+	 * and sample count since the previous non-zero snapshot. After a
+	 * closely spaced snapshot the count can be 0; leave latch_ns unchanged
+	 * so that interval is included in the next snapshot.
+	 */
+	count = get_unaligned_le24(cnt) & S2MPG10_METER_ACC_COUNT_MASK;
+	if (!count)
+		return 0;
+
+	elapsed_ns = now - st->latch_ns;
+	st->latch_ns = now;
+
+	ret = regmap_bulk_read(st->regmap, S2MPG10_METER_ACC_DATA_CH0_1, acc_buf,
+			       st->num_energy_slots * S2MPG10_METER_ACC_BYTES);
+	if (ret)
+		return ret;
+
+	for (unsigned int i = 0; i < st->num_energy_slots; i++) {
+		const u8 *p = &acc_buf[i * S2MPG10_METER_ACC_BYTES];
+		u64 acc = (get_unaligned_le32(p) |
+			   (u64)get_unaligned_le16(p + 4) << 32) &
+			  S2MPG10_METER_ACC_MASK;
+
+		/* Energy in units of the power LSB times 1 ms */
+		st->energy[i] += mul_u64_u64_div_u64(acc, elapsed_ns,
+						     (u64)count *
+						     NSEC_PER_MSEC);
+	}
+
+	return 0;
+}
+
 static int s2mpg10_meter_stop(struct s2mpg10_meter *st)
 {
 	static const u8 zero[2];
@@ -306,6 +405,7 @@ static int s2mpg10_meter_stop(struct s2mpg10_meter *st)
 				S2MPG10_METER_CTRL1_EXT_METER_EN);
 
 	r = regmap_clear_bits(st->regmap, S2MPG10_METER_CTRL2,
+			      S2MPG10_METER_CTRL2_ASYNC_RD |
 			      S2MPG10_METER_CTRL2_EXT_CH_EN);
 	if (!ret)
 		ret = r;
@@ -371,6 +471,7 @@ static int s2mpg10_meter_start(struct s2mpg10_meter *st,
 
 	/* Never write CTRL1/CTRL2 whole: preserve NTC_SAMP_RATE / trigger bits */
 	ret = regmap_update_bits(st->regmap, S2MPG10_METER_CTRL2,
+				 S2MPG10_METER_CTRL2_ASYNC_RD |
 				 S2MPG10_METER_CTRL2_EXT_CH_EN |
 				 S2MPG10_METER_CTRL2_EXT_SAMP_RATE,
 				 FIELD_PREP(S2MPG10_METER_CTRL2_EXT_CH_EN,
@@ -516,6 +617,31 @@ static int s2mpg10_meter_hw_init(struct s2mpg10_meter *st)
 	return s2mpg10_meter_dsm_trim_init(st);
 }
 
+static void s2mpg10_meter_refresh_work(struct work_struct *work)
+{
+	struct s2mpg10_meter *st = container_of(work, struct s2mpg10_meter,
+						refresh_work.work);
+	unsigned long delay;
+	int ret;
+
+	guard(mutex)(&st->lock);
+
+	if (!st->running || !st->num_energy_slots)
+		return;
+
+	ret = s2mpg10_meter_latch(st, false);
+	if (ret) {
+		dev_err_ratelimited(st->dev,
+				    "failed to latch accumulators: %d\n", ret);
+		/* Retry quickly before the 20-bit sample counter can wrap */
+		delay = HZ;
+	} else {
+		delay = s2mpg10_meter_refresh_delay(st);
+	}
+
+	schedule_delayed_work(&st->refresh_work, delay);
+}
+
 static int s2mpg10_meter_read_single(struct s2mpg10_meter *st,
 				     struct iio_chan_spec const *chan, int *val)
 {
@@ -558,6 +684,9 @@ static int s2mpg10_meter_read_raw(struct iio_dev *indio_dev,
 
 	switch (mask) {
 	case IIO_CHAN_INFO_RAW: {
+		if (chan->type == IIO_ENERGY)
+			return -EINVAL;
+
 		IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
 		if (IIO_DEV_ACQUIRE_FAILED(claim))
 			return -EBUSY;
@@ -581,12 +710,19 @@ static int s2mpg10_meter_read_raw(struct iio_dev *indio_dev,
 			*val = div_u64_rem(r->current_lsb_pa, NANO, &rem);
 			*val2 = rem;
 			return IIO_VAL_INT_PLUS_NANO;
+		case IIO_ENERGY:
+			r = &st->rails[chan->address];
+			iio_val_s64_decompose(r->power_lsb_pw, val, val2);
+			return IIO_VAL_DECIMAL64_FEMTO;
 		default:
 			return -EINVAL;
 		}
 	case IIO_CHAN_INFO_SAMP_FREQ: {
 		const int *freq;
 
+		if (chan->type == IIO_ENERGY)
+			return -EINVAL;
+
 		if (s2mpg10_meter_is_ext_power(chan)) {
 			const int *int_freq =
 				s2mpg10_meter_int_freqs[READ_ONCE(st->int_rate)];
@@ -630,7 +766,8 @@ static int s2mpg10_meter_write_raw(struct iio_dev *indio_dev,
 	bool ext = s2mpg10_meter_is_ext_current(chan);
 	int idx;
 
-	if (mask != IIO_CHAN_INFO_SAMP_FREQ || s2mpg10_meter_is_ext_power(chan))
+	if (mask != IIO_CHAN_INFO_SAMP_FREQ || chan->type == IIO_ENERGY ||
+	    s2mpg10_meter_is_ext_power(chan))
 		return -EINVAL;
 
 	if (ext)
@@ -673,7 +810,8 @@ static int s2mpg10_meter_read_avail(struct iio_dev *indio_dev,
 				    const int **vals, int *type, int *length,
 				    long mask)
 {
-	if (mask != IIO_CHAN_INFO_SAMP_FREQ || s2mpg10_meter_is_ext_power(chan))
+	if (mask != IIO_CHAN_INFO_SAMP_FREQ || chan->type == IIO_ENERGY ||
+	    s2mpg10_meter_is_ext_power(chan))
 		return -EINVAL;
 
 	if (s2mpg10_meter_is_ext_current(chan)) {
@@ -703,7 +841,11 @@ static int s2mpg10_meter_read_label(struct iio_dev *indio_dev,
 
 /*
  * Scan layout, scan_index == channel array index: power of all rails, current
- * of all rails, all voltages, timestamp.
+ * of all rails, all voltages, energy of all rails, timestamp. Each element of
+ * a buffer record is aligned to its own size. With all 32-bit elements before
+ * the 64-bit energy elements, a record has at most one 4-byte gap, before the
+ * first energy, and up to eight 32-bit values and eight energies fit into
+ * s2mpg10_meter::scan.
  */
 static unsigned int s2mpg10_meter_cur_base(const struct s2mpg10_meter *st)
 {
@@ -715,20 +857,31 @@ static unsigned int s2mpg10_meter_volt_base(const struct s2mpg10_meter *st)
 	return 2 * st->num_rails;
 }
 
-/* Returns the number of slots needed, or -EINVAL. @slots may be NULL. */
-static int s2mpg10_meter_assign_slots(const struct s2mpg10_meter *st,
-				      const unsigned long *mask,
-				      struct s2mpg10_meter_slot *slots)
+static unsigned int s2mpg10_meter_energy_base(const struct s2mpg10_meter *st)
 {
-	unsigned int vbase = s2mpg10_meter_volt_base(st);
+	return 2 * st->num_rails + st->num_volts;
+}
+
+/*
+ * Adds a slot for each rail in @mask that has energy selected or not
+ * (@energy), and power or current selected or not (@sampled). Returns the new
+ * number of slots, or -EINVAL.
+ */
+static int s2mpg10_meter_assign_rails(const struct s2mpg10_meter *st,
+				      const unsigned long *mask, bool energy,
+				      bool sampled,
+				      struct s2mpg10_meter_slot *slots,
+				      unsigned int num)
+{
+	unsigned int ebase = s2mpg10_meter_energy_base(st);
 	unsigned int cbase = s2mpg10_meter_cur_base(st);
-	unsigned int num = 0;
 
 	for (unsigned int rail = 0; rail < st->num_rails; rail++) {
 		bool cur = test_bit(cbase + rail, mask);
 		bool power = test_bit(rail, mask);
 
-		if (!power && !cur)
+		if (test_bit(ebase + rail, mask) != energy ||
+		    (power || cur) != sampled)
 			continue;
 
 		/* One slot reports either the power or the current of a rail */
@@ -747,6 +900,43 @@ static int s2mpg10_meter_assign_slots(const struct s2mpg10_meter *st,
 		num++;
 	}
 
+	return num;
+}
+
+/*
+ * Returns the number of slots needed, or -EINVAL. @slots, @first_lpf and
+ * @num_energy may be NULL. Slot order: rails with energy only, rails with
+ * energy and power or current, rails with power or current only, voltages.
+ * The accumulators to read are then in slots [0, *num_energy), and the
+ * samples in slots [*first_lpf, number of slots).
+ */
+static int s2mpg10_meter_assign_slots(const struct s2mpg10_meter *st,
+				      const unsigned long *mask,
+				      struct s2mpg10_meter_slot *slots,
+				      unsigned int *first_lpf,
+				      unsigned int *num_energy)
+{
+	unsigned int vbase = s2mpg10_meter_volt_base(st);
+	int num;
+
+	num = s2mpg10_meter_assign_rails(st, mask, true, false, slots, 0);
+	if (num < 0)
+		return num;
+
+	if (first_lpf)
+		*first_lpf = num;
+
+	num = s2mpg10_meter_assign_rails(st, mask, true, true, slots, num);
+	if (num < 0)
+		return num;
+
+	if (num_energy)
+		*num_energy = num;
+
+	num = s2mpg10_meter_assign_rails(st, mask, false, true, slots, num);
+	if (num < 0)
+		return num;
+
 	for (unsigned int v = 0; v < st->num_volts; v++) {
 		if (!test_bit(vbase + v, mask))
 			continue;
@@ -772,7 +962,7 @@ static bool s2mpg10_meter_validate_scan_mask(struct iio_dev *indio_dev,
 {
 	struct s2mpg10_meter *st = iio_priv(indio_dev);
 
-	return s2mpg10_meter_assign_slots(st, mask, NULL) >= 0;
+	return s2mpg10_meter_assign_slots(st, mask, NULL, NULL, NULL) >= 0;
 }
 
 static int s2mpg10_meter_update_scan_mode(struct iio_dev *indio_dev,
@@ -780,16 +970,20 @@ static int s2mpg10_meter_update_scan_mode(struct iio_dev *indio_dev,
 {
 	struct s2mpg10_meter_slot slots[S2MPG10_METER_NUM_SLOTS];
 	struct s2mpg10_meter *st = iio_priv(indio_dev);
+	unsigned int first_lpf, num_energy;
 	int num;
 
 	/* The IIO core does not call validate_scan_mask on compound masks */
-	num = s2mpg10_meter_assign_slots(st, scan_mask, slots);
+	num = s2mpg10_meter_assign_slots(st, scan_mask, slots, &first_lpf,
+					 &num_energy);
 	if (num < 0)
 		return num;
 
 	guard(mutex)(&st->lock);
 
 	memcpy(st->slots, slots, num * sizeof(*slots));
+	st->num_energy_slots = num_energy;
+	st->first_lpf_slot = first_lpf;
 	st->num_slots = num;
 
 	for (unsigned int i = 0; i < st->num_rails; i++)
@@ -825,6 +1019,9 @@ static int s2mpg10_meter_fwnode_xlate(struct iio_dev *indio_dev,
 	case S2MPG10_METER_CURRENT:
 		type = IIO_CURRENT;
 		break;
+	case S2MPG10_METER_ENERGY:
+		type = IIO_ENERGY;
+		break;
 	case S2MPG10_METER_VOLTAGE:
 		type = IIO_VOLTAGE;
 		break;
@@ -867,8 +1064,22 @@ static int s2mpg10_meter_postenable(struct iio_dev *indio_dev)
 	if (ret)
 		return ret;
 
+	if (st->num_energy_slots) {
+		ret = s2mpg10_meter_latch(st, true);
+		if (ret) {
+			s2mpg10_meter_stop(st);
+			return ret;
+		}
+
+		memset(st->energy, 0, sizeof(st->energy));
+	}
+
 	st->buffered = true;
 	WRITE_ONCE(st->running, true);
+
+	if (st->num_energy_slots)
+		schedule_delayed_work(&st->refresh_work,
+				      s2mpg10_meter_refresh_delay(st));
 	return 0;
 }
 
@@ -876,6 +1087,8 @@ static int s2mpg10_meter_predisable(struct iio_dev *indio_dev)
 {
 	struct s2mpg10_meter *st = iio_priv(indio_dev);
 
+	cancel_delayed_work_sync(&st->refresh_work);
+
 	guard(mutex)(&st->lock);
 
 	if (st->shutdown)
@@ -906,12 +1119,22 @@ static void s2mpg10_meter_capture_sample(struct s2mpg10_meter *st,
 		return;
 
 	/*
-	 * Capture right before the LPF reads so the timestamp aligns with the
-	 * bus read without lock-wait or transfer jitter.
+	 * Capture right before ASYNC_RD/LPF reads so the timestamp aligns
+	 * with the accumulator latch without fsleep/bus-read jitter.
 	 */
 	ts = iio_get_time_ns(indio_dev);
 
-	for (unsigned int slot = 0; slot < st->num_slots;
+	if (st->num_energy_slots) {
+		ret = s2mpg10_meter_latch(st, false);
+		if (ret) {
+			dev_err_ratelimited(st->dev,
+					    "failed to latch accumulators: %d\n",
+					    ret);
+			return;
+		}
+	}
+
+	for (unsigned int slot = st->first_lpf_slot; slot < st->num_slots;
 	     slot += S2MPG10_METER_LPF_SLOTS_PER_READ) {
 		unsigned int n = min(st->num_slots - slot,
 				     S2MPG10_METER_LPF_SLOTS_PER_READ);
@@ -936,9 +1159,17 @@ static void s2mpg10_meter_capture_sample(struct s2mpg10_meter *st,
 		unsigned int slot = chan->type == IIO_VOLTAGE ?
 				    st->volts[chan->address].slot :
 				    st->rails[chan->address].slot;
-		const u8 *p = &lpf[slot * S2MPG10_METER_LPF_BYTES];
 
-		st->scan[w++] = get_unaligned_le24(p) & S2MPG10_METER_LPF_MASK;
+		if (chan->type == IIO_ENERGY) {
+			w = ALIGN(w, sizeof(u64) / sizeof(u32));
+			memcpy(&st->scan[w], &st->energy[slot], sizeof(u64));
+			w += sizeof(u64) / sizeof(u32);
+		} else {
+			const u8 *p = &lpf[slot * S2MPG10_METER_LPF_BYTES];
+
+			st->scan[w++] = get_unaligned_le24(p) &
+					S2MPG10_METER_LPF_MASK;
+		}
 	}
 
 	iio_push_to_buffers_with_ts(indio_dev, st->scan, sizeof(st->scan), ts);
@@ -1103,13 +1334,14 @@ static int s2mpg10_meter_build_channels(struct s2mpg10_meter *st,
 {
 	long lpf_sep = BIT(IIO_CHAN_INFO_RAW) | BIT(IIO_CHAN_INFO_SCALE) |
 		       BIT(IIO_CHAN_INFO_SAMP_FREQ);
+	unsigned int ebase = s2mpg10_meter_energy_base(st);
 	unsigned int vbase = s2mpg10_meter_volt_base(st);
 	unsigned int cbase = s2mpg10_meter_cur_base(st);
 	long freq_avail = BIT(IIO_CHAN_INFO_SAMP_FREQ);
 	struct iio_chan_spec *chans;
 	unsigned int num_chans;
 
-	num_chans = vbase + st->num_volts + 1;
+	num_chans = ebase + st->num_rails + 1;
 	chans = devm_kzalloc_objs(st->dev, *chans, num_chans);
 	if (!chans)
 		return -ENOMEM;
@@ -1150,6 +1382,21 @@ static int s2mpg10_meter_build_channels(struct s2mpg10_meter *st,
 			.info_mask_separate = lpf_sep,
 			.info_mask_separate_available = freq_avail,
 		};
+
+		chans[ebase + i] = (struct iio_chan_spec) {
+			.type = IIO_ENERGY,
+			.indexed = 1,
+			.channel = r->id,
+			.address = i,
+			.scan_index = ebase + i,
+			.scan_type = {
+				.sign = 'u',
+				.realbits = 64,
+				.storagebits = 64,
+				.endianness = IIO_CPU,
+			},
+			.info_mask_separate = BIT(IIO_CHAN_INFO_SCALE),
+		};
 	}
 
 	for (unsigned int v = 0; v < st->num_volts; v++) {
@@ -1220,6 +1467,11 @@ static int s2mpg10_meter_probe(struct platform_device *pdev)
 					     "failed to initialize meter\n");
 	}
 
+	ret = devm_delayed_work_autocancel(dev, &st->refresh_work,
+					   s2mpg10_meter_refresh_work);
+	if (ret)
+		return ret;
+
 	ret = s2mpg10_meter_build_channels(st, indio_dev);
 	if (ret)
 		return ret;
@@ -1243,13 +1495,15 @@ static void s2mpg10_meter_shutdown(struct platform_device *pdev)
 {
 	struct s2mpg10_meter *st = platform_get_drvdata(pdev);
 
-	guard(mutex)(&st->lock);
+	scoped_guard(mutex, &st->lock) {
+		st->shutdown = true;
+		st->buffered = false;
+		WRITE_ONCE(st->running, false);
+		s2mpg10_meter_stop(st);
+		s2mpg10_meter_dsm_trim_restore(st);
+	}
 
-	st->shutdown = true;
-	st->buffered = false;
-	WRITE_ONCE(st->running, false);
-	s2mpg10_meter_stop(st);
-	s2mpg10_meter_dsm_trim_restore(st);
+	disable_delayed_work_sync(&st->refresh_work);
 }
 
 static const struct of_device_id s2mpg10_meter_of_match[] = {

-- 
2.98.0.rc1.299.g237ac43ce3-goog

