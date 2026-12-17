Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546857;
	b=WnfQ42o4gcSO4k4jpSWcIau0dWstVzMgtBLErvTXMmwPcsaRE7A1aW+FPSYf6ObKtOs0
	 UIj18hwJKsD7emgIz6TORAoHl6Gxz89gSCYM5UrYa2ueQnly2Hh8oCpaBjxXF3DwTaXZm
	 ANnyePaMX5awZR1OlRkeddMqYjLUwm2bQPskSTvaakeyrG5zVEXRvZt1py+RzDDaEaQD+
	 DU0+xEkMW4n77geVF1r3mp4X4nLxf2H8Ho0+C2rcCV7h3cDP3c7XurTq1MVFDM685ZqEo
	 l4d0k5/Sy//tfyECiTBw/Rufam9uijnAzt0ulXZgVcu2ibqaz1TOFjO4yiWXXIivPNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=XAaysNUJAWh7uS5JS6ZGtOCKDi+8IowTruVYUjIY0KA=;
	b=WXoDJlqXBxuo+ogx9QfDf7fTPFfSMD+VEbsxeR2RvtwvMImsTw7qubLkGOBHEV2ySefI
	 ag77MtlNxVv6A5lxGZatgeEXBnS8B+pS0JaVerNrtGQE3jkvHK9+IDvvI12G9Ef0GbVWl
	 iuFSgh3ZcWC18cwf+LzH5y4wgvan1oviQdgSc30Sj07ITKd1Ocrj0rEqGHyRnYc+JR1q8
	 4PBGQqW2t0dHJm/oFIQkx6netpNesq6z7GZBP7YuZn2zyOcprMuoV+Ks+zUJ0SZgsIS/9
	 tmhjrwxHlM+5zlG2sBsFMps7JF3F9Y4bUEdyYvhA+y6G9W+3jo7ReACg5J+uijhLgSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="qqPW/6Oa";
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E42606A6B5
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 22:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77E42606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qqPW/6Oa
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so235254066b.1
        for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 14:34:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546855; x=1798151655; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XAaysNUJAWh7uS5JS6ZGtOCKDi+8IowTruVYUjIY0KA=;
        b=qqPW/6Oa3xLi8OTf3YvRypTc74H/O7+l1AUdOWlAIBP9KXrRu5x+lkqctpmBAX0Sqo
         gquY4IP5GxhI8MdOzY7PXU0D9jHlUF6OxYJFhxDnSs+z3Y6XW8BcnSBWg5JbH2LUeI70
         T4dfpvQimtOdoFJP9aF/dBMA59jZq/2Sk9AaU5gcZhxYYVZmCKDePlZLqLzFOvYYbocz
         NikghBoKZYW5nyN+HN+nm0cXpWy7igC5A27W3JcRyprtXKGkQG+dzTqAxR1bHsunIuAH
         l/QHaDD4NHzbnDYTpyaOFA7HAoSryvGdTN5GoNbQUAOl4vrRapSQh9wm7+JGnNFoAMCz
         htAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546855; x=1798151655;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XAaysNUJAWh7uS5JS6ZGtOCKDi+8IowTruVYUjIY0KA=;
        b=mMl6zTZeb64gS+9Pq8NAcJ7040ueYJFsqxqQMAffdQLvr7vluREeQlp/Tc8UO6DO4w
         hKE8Rze4aWSDll908IGnf+qujU5BoSNj/2rvDWWTKVSkOKAcsogF7V7kVUTUcvNxw4nq
         DBck67ehdZTN9AhIB1JdVCKCXHUKogqwCElL8NtkxbtXTQI+PGxhU5KmB8EDoodoQH8U
         o7MHCN8fC30sBuLHDPs6AlUsfUogb2ea+5lDIFBrtTAVep4yEfMZu0kwEBAnJU5LgXVz
         Tv/w2aGl4nY5KhzPN5/60iCuktompu4cATuj74TH9JsxffrE7mH2BTB2Bw+/tZfWxN6A
         051Q==
X-Forwarded-Encrypted: i=1; AL+hErH9E6HghrpzvUQuoo3BhhZ/xoTwhHnSdmXnQwpsfJLEywqTND3RMzeDX5c5TpOXcpyRrN4/gDSfcUo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLOEbOs5o7Iuzi3QS5xOZGdri0yicOzhzv1sh3b3qQV7UKBEod
	S5PgvabYoO7brT2hplaF84Wi7pvCPChkh+lbKy+C6cd3LNC6XbSQz/EnXzzsaxJ9pm4=
X-Gm-Gg: AZFdTZftyQ4wgKX4TgrlyahrAly/GSGuHed34Fgv6Bk5gva0mk6W3Zm67a2QrmeuAZq
	10w4gg4orok2bxk6+EN9S4srhIc1r62DR/fF8P0oq62PkNOW/MLDXEC3x8U3eb534TtdE5btcBp
	zRFUuZ7fVynDhTBFrjSvAUZlOn598AbhVFyCs0P9jGrzKr9LbyjqJWyzVg3eNOdTDbOA24pzmp8
	o+90tK0lfBVjYM7IK+rcCvUWgGAR8rLg9UZsYk4H2AvbEU8pI5rjZziBIwRPJBDjbhleSeGKZOB
	x+0zZyrYbVthyjQMb/BlKeWzcvw3faa6I2eTkbax/cT13WnyqyzUseZNMQLO5l8pLcV/Z2mm81Q
	Cuqan+ORSkSyAAO1Y34yxQIfHl59xLx91NjqAVK6NiVuj0TiF4OA6LXSjis+i1dXDPLbzA04xjR
	D1XDrdGudo0LkpaIIHS53jSVU3QS/sLbkTTG3xlXuK1af6/t254GM5ZKLr8pbV3a4cu6Hv+Vu08
	V844J92cna9spNqzUkQ7W8qjAyeayQySVNZYdn7R8TkPGGpqnr4x0C9eQHQipGnewmbFfK25dyT
	WxN5DM3G7MZ1fSRhK7QLUM3hfH/s+yAmK3lPNskG3ZjfZ2X3pl7wlOovZvUfZ6WIjFUxa+IJsXo
	Jzdla+XdGl2A0Du3NmuDi8SNGOM+zuq2TjuG+ABc=
X-Received: by 2002:a17:906:a48f:b0:c51:5f6:cf70 with SMTP id a640c23a62f3a-c56bf446014mr15426666b.1.1797546854980;
        Thu, 17 Dec 2026 14:34:14 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:14 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:11 +0000
Subject: [PATCH v2 10/18] iio: adc: s2mpg10-meter: add triggered buffer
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
Message-Id: <20261217-s2mpg1x-odpm-v2-10-662d53412758@linaro.org>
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

Add triggered buffer capture for up to eight simultaneous power,
current or voltage inputs, using a triggered buffer because the PMIC
has no data-ready interrupt.

Power and current of the same rail are mutually exclusive because one
hardware slot reports only one of the two. Direct reads and sampling
frequency writes are rejected with -EBUSY while the buffer is active.
Timestamps are captured in the trigger handler after acquiring the lock
and checking that the meter is running, right before the LPF bus reads
(a top half such as iio_pollfunc_store_time() does not run for nested
triggers).

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/iio/adc/Kconfig         |   2 +
 drivers/iio/adc/s2mpg10-meter.c | 292 +++++++++++++++++++++++++++++++++++++++-
 2 files changed, 289 insertions(+), 5 deletions(-)

diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
index 3aec7bf9c8e6..704b5b892736 100644
--- a/drivers/iio/adc/Kconfig
+++ b/drivers/iio/adc/Kconfig
@@ -1671,6 +1671,8 @@ config RZT2H_ADC
 config S2MPG10_METER
 	tristate "Samsung S2MPG10 PMIC power meter"
 	depends on MFD_SEC_CORE || COMPILE_TEST
+	select IIO_BUFFER
+	select IIO_TRIGGERED_BUFFER
 	help
 	  Say yes here to build support for the power meter of the Samsung
 	  S2MPG10 PMIC. It measures the current and power of the PMIC's
diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-meter.c
index 1bed1bf27f90..eb75d273d805 100644
--- a/drivers/iio/adc/s2mpg10-meter.c
+++ b/drivers/iio/adc/s2mpg10-meter.c
@@ -10,6 +10,7 @@
 
 #include <linux/array_size.h>
 #include <linux/bitfield.h>
+#include <linux/bitops.h>
 #include <linux/bits.h>
 #include <linux/build_bug.h>
 #include <linux/cleanup.h>
@@ -18,6 +19,7 @@
 #include <linux/device.h>
 #include <linux/device-id/of.h>
 #include <linux/errno.h>
+#include <linux/irqreturn.h>
 #include <linux/limits.h>
 #include <linux/lockdep.h>
 #include <linux/math64.h>
@@ -37,7 +39,10 @@
 
 #include <asm/byteorder.h>
 
+#include <linux/iio/buffer.h>
 #include <linux/iio/iio.h>
+#include <linux/iio/trigger_consumer.h>
+#include <linux/iio/triggered_buffer.h>
 
 #include <dt-bindings/iio/adc/samsung,s2mpg10-meter.h>
 
@@ -55,6 +60,11 @@
 #define S2MPG10_METER_NUM_SLOTS			8
 #define S2MPG10_METER_LPF_BYTES			3
 #define S2MPG10_METER_LPF_MASK			GENMASK(20, 0)
+/*
+ * The LPF registers are not latched, and the regmap bus transfers at most 8
+ * bytes at a time. Read whole samples per transfer, so that none is split.
+ */
+#define S2MPG10_METER_LPF_SLOTS_PER_READ	2
 
 /* Hardware MUXSEL register values */
 #define S2MPG10_METER_MUXSEL_BUCK_FIRST		0x01
@@ -126,16 +136,21 @@ struct s2mpg10_meter_rail {
 	u64 power_lsb_pw;
 	u8 id;
 	u8 muxsel;
+	s8 slot;
 };
 
 struct s2mpg10_meter_volt {
 	const char *label;
 	u8 muxsel;
 	u8 channel;
+	s8 slot;
 };
 
 struct s2mpg10_meter_slot {
 	u8 muxsel;
+	/* Index into s2mpg10_meter::volts if @volt, else into ::rails */
+	u8 idx;
+	bool volt;
 	bool lpf_current;
 };
 
@@ -146,14 +161,22 @@ struct s2mpg10_meter {
 	unsigned int num_rails;
 	struct s2mpg10_meter_volt volts[S2MPG10_METER_MAX_VOLTS];
 	unsigned int num_volts;
-	/* Protects hardware register sequences and state below */
+	/*
+	 * Protects the hardware sequences and all members below.
+	 * Lock order vs IIO core: info_exist_lock -> mlock -> st->lock.
+	 */
 	struct mutex lock;
+	struct s2mpg10_meter_slot slots[S2MPG10_METER_NUM_SLOTS];
+	unsigned int num_slots;
+	bool buffered;
+	bool running;	/* Written under @lock; read via READ_ONCE() */
 	bool shutdown;
 	bool dsm_trim_applied;
 	u8 dsm_trim_orig;
 	u8 int_rate;	/* Written under @lock; read via READ_ONCE() */
 	u8 ext_rate;	/* Written under @lock; read via READ_ONCE() */
 	u8 hw_int_rate;
+	IIO_DECLARE_BUFFER_WITH_TS(u32, scan, S2MPG10_METER_NUM_SLOTS);
 };
 
 #define S2MPG10_METER_CMS_BUCK \
@@ -534,9 +557,14 @@ static int s2mpg10_meter_read_raw(struct iio_dev *indio_dev,
 	int ret;
 
 	switch (mask) {
-	case IIO_CHAN_INFO_RAW:
+	case IIO_CHAN_INFO_RAW: {
+		IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
+		if (IIO_DEV_ACQUIRE_FAILED(claim))
+			return -EBUSY;
+
 		ret = s2mpg10_meter_read_single(st, chan, val);
 		return ret ?: IIO_VAL_INT;
+	}
 	case IIO_CHAN_INFO_SCALE:
 		switch (chan->type) {
 		case IIO_VOLTAGE:
@@ -616,6 +644,10 @@ static int s2mpg10_meter_write_raw(struct iio_dev *indio_dev,
 	if (idx < 0)
 		return idx;
 
+	IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
+	if (IIO_DEV_ACQUIRE_FAILED(claim))
+		return -EBUSY;
+
 	guard(mutex)(&st->lock);
 
 	if (ext)
@@ -669,6 +701,115 @@ static int s2mpg10_meter_read_label(struct iio_dev *indio_dev,
 	return sysfs_emit(label, "%s\n", st->rails[chan->address].label);
 }
 
+/*
+ * Scan layout, scan_index == channel array index: power of all rails, current
+ * of all rails, all voltages, timestamp.
+ */
+static unsigned int s2mpg10_meter_cur_base(const struct s2mpg10_meter *st)
+{
+	return st->num_rails;
+}
+
+static unsigned int s2mpg10_meter_volt_base(const struct s2mpg10_meter *st)
+{
+	return 2 * st->num_rails;
+}
+
+/* Returns the number of slots needed, or -EINVAL. @slots may be NULL. */
+static int s2mpg10_meter_assign_slots(const struct s2mpg10_meter *st,
+				      const unsigned long *mask,
+				      struct s2mpg10_meter_slot *slots)
+{
+	unsigned int vbase = s2mpg10_meter_volt_base(st);
+	unsigned int cbase = s2mpg10_meter_cur_base(st);
+	unsigned int num = 0;
+
+	for (unsigned int rail = 0; rail < st->num_rails; rail++) {
+		bool cur = test_bit(cbase + rail, mask);
+		bool power = test_bit(rail, mask);
+
+		if (!power && !cur)
+			continue;
+
+		/* One slot reports either the power or the current of a rail */
+		if (power && cur)
+			return -EINVAL;
+
+		if (num == S2MPG10_METER_NUM_SLOTS)
+			return -EINVAL;
+
+		if (slots)
+			slots[num] = (struct s2mpg10_meter_slot) {
+				.muxsel = st->rails[rail].muxsel,
+				.idx = rail,
+				.lpf_current = cur,
+			};
+		num++;
+	}
+
+	for (unsigned int v = 0; v < st->num_volts; v++) {
+		if (!test_bit(vbase + v, mask))
+			continue;
+
+		if (num == S2MPG10_METER_NUM_SLOTS)
+			return -EINVAL;
+
+		if (slots)
+			slots[num] = (struct s2mpg10_meter_slot) {
+				.muxsel = st->volts[v].muxsel,
+				.idx = v,
+				.volt = true,
+				.lpf_current = true,
+			};
+		num++;
+	}
+
+	return num;
+}
+
+static bool s2mpg10_meter_validate_scan_mask(struct iio_dev *indio_dev,
+					     const unsigned long *mask)
+{
+	struct s2mpg10_meter *st = iio_priv(indio_dev);
+
+	return s2mpg10_meter_assign_slots(st, mask, NULL) >= 0;
+}
+
+static int s2mpg10_meter_update_scan_mode(struct iio_dev *indio_dev,
+					  const unsigned long *scan_mask)
+{
+	struct s2mpg10_meter_slot slots[S2MPG10_METER_NUM_SLOTS];
+	struct s2mpg10_meter *st = iio_priv(indio_dev);
+	int num;
+
+	/* The IIO core does not call validate_scan_mask on compound masks */
+	num = s2mpg10_meter_assign_slots(st, scan_mask, slots);
+	if (num < 0)
+		return num;
+
+	guard(mutex)(&st->lock);
+
+	memcpy(st->slots, slots, num * sizeof(*slots));
+	st->num_slots = num;
+
+	for (unsigned int i = 0; i < st->num_rails; i++)
+		st->rails[i].slot = -1;
+
+	for (unsigned int v = 0; v < st->num_volts; v++)
+		st->volts[v].slot = -1;
+
+	for (unsigned int s = 0; s < st->num_slots; s++) {
+		const struct s2mpg10_meter_slot *slot = &st->slots[s];
+
+		if (slot->volt)
+			st->volts[slot->idx].slot = s;
+		else
+			st->rails[slot->idx].slot = s;
+	}
+
+	return 0;
+}
+
 static int s2mpg10_meter_fwnode_xlate(struct iio_dev *indio_dev,
 				      const struct fwnode_reference_args *iiospec)
 {
@@ -708,9 +849,114 @@ static const struct iio_info s2mpg10_meter_iio_info = {
 	.write_raw_get_fmt = s2mpg10_meter_write_raw_get_fmt,
 	.read_avail = s2mpg10_meter_read_avail,
 	.read_label = s2mpg10_meter_read_label,
+	.update_scan_mode = s2mpg10_meter_update_scan_mode,
 	.fwnode_xlate = s2mpg10_meter_fwnode_xlate,
 };
 
+static int s2mpg10_meter_postenable(struct iio_dev *indio_dev)
+{
+	struct s2mpg10_meter *st = iio_priv(indio_dev);
+	int ret;
+
+	guard(mutex)(&st->lock);
+
+	if (st->shutdown)
+		return -ESHUTDOWN;
+
+	ret = s2mpg10_meter_start(st, st->slots, st->num_slots);
+	if (ret)
+		return ret;
+
+	st->buffered = true;
+	WRITE_ONCE(st->running, true);
+	return 0;
+}
+
+static int s2mpg10_meter_predisable(struct iio_dev *indio_dev)
+{
+	struct s2mpg10_meter *st = iio_priv(indio_dev);
+
+	guard(mutex)(&st->lock);
+
+	if (st->shutdown)
+		return 0;
+
+	st->buffered = false;
+	WRITE_ONCE(st->running, false);
+	return s2mpg10_meter_stop(st);
+}
+
+static const struct iio_buffer_setup_ops s2mpg10_meter_buffer_ops = {
+	.postenable = s2mpg10_meter_postenable,
+	.predisable = s2mpg10_meter_predisable,
+	.validate_scan_mask = s2mpg10_meter_validate_scan_mask,
+};
+
+static void s2mpg10_meter_capture_sample(struct s2mpg10_meter *st,
+					 struct iio_dev *indio_dev)
+{
+	u8 lpf[S2MPG10_METER_NUM_SLOTS * S2MPG10_METER_LPF_BYTES];
+	unsigned int bit, w = 0;
+	int ret;
+	s64 ts;
+
+	guard(mutex)(&st->lock);
+
+	if (!st->running)
+		return;
+
+	/*
+	 * Capture right before the LPF reads so the timestamp aligns with the
+	 * bus read without lock-wait or transfer jitter.
+	 */
+	ts = iio_get_time_ns(indio_dev);
+
+	for (unsigned int slot = 0; slot < st->num_slots;
+	     slot += S2MPG10_METER_LPF_SLOTS_PER_READ) {
+		unsigned int n = min(st->num_slots - slot,
+				     S2MPG10_METER_LPF_SLOTS_PER_READ);
+
+		ret = regmap_bulk_read(st->regmap,
+				       S2MPG10_METER_LPF_DATA_CH0_1 +
+				       slot * S2MPG10_METER_LPF_BYTES,
+				       &lpf[slot * S2MPG10_METER_LPF_BYTES],
+				       n * S2MPG10_METER_LPF_BYTES);
+		if (ret) {
+			dev_err_ratelimited(st->dev,
+					    "failed to read slot %u: %d\n",
+					    slot, ret);
+			return;
+		}
+	}
+
+	memset(st->scan, 0, sizeof(st->scan));
+	iio_for_each_active_channel(indio_dev, bit) {
+		/* Array index == scan_index, see build_channels() */
+		const struct iio_chan_spec *chan = &indio_dev->channels[bit];
+		unsigned int slot = chan->type == IIO_VOLTAGE ?
+				    st->volts[chan->address].slot :
+				    st->rails[chan->address].slot;
+		const u8 *p = &lpf[slot * S2MPG10_METER_LPF_BYTES];
+
+		st->scan[w++] = get_unaligned_le24(p) & S2MPG10_METER_LPF_MASK;
+	}
+
+	iio_push_to_buffers_with_ts(indio_dev, st->scan, sizeof(st->scan), ts);
+}
+
+static irqreturn_t s2mpg10_meter_trigger_handler(int irq, void *p)
+{
+	struct iio_poll_func *pf = p;
+	struct iio_dev *indio_dev = pf->indio_dev;
+	struct s2mpg10_meter *st = iio_priv(indio_dev);
+
+	if (READ_ONCE(st->running))
+		s2mpg10_meter_capture_sample(st, indio_dev);
+
+	iio_trigger_notify_done(indio_dev->trig);
+	return IRQ_HANDLED;
+}
+
 static int s2mpg10_meter_find_input_idx(u32 reg)
 {
 	for (unsigned int i = 0; i < ARRAY_SIZE(s2mpg10_meter_inputs); i++) {
@@ -748,6 +994,7 @@ static int s2mpg10_meter_init_ext_rail(struct s2mpg10_meter *st,
 
 	r->id = reg;
 	r->muxsel = S2MPG10_METER_MUXSEL_EXT_FIRST + idx;
+	r->slot = -1;
 	r->label = s2mpg10_meter_ext_names[idx];
 
 	return 0;
@@ -772,6 +1019,7 @@ static int s2mpg10_meter_parse_dt(struct s2mpg10_meter *st)
 			.power_lsb_pw = s2mpg10_meter_inputs[i].power_lsb_pw,
 			.id = s2mpg10_meter_inputs[i].id,
 			.muxsel = s2mpg10_meter_inputs[i].muxsel,
+			.slot = -1,
 		};
 	}
 	st->num_rails = ARRAY_SIZE(s2mpg10_meter_inputs);
@@ -830,6 +1078,7 @@ static int s2mpg10_meter_parse_dt(struct s2mpg10_meter *st)
 		.label = "vbat",
 		.muxsel = S2MPG10_METER_MUXSEL_VBAT,
 		.channel = S2MPG10_METER_VBAT,
+		.slot = -1,
 	};
 
 	for (unsigned int i = 0; i < S2MPG10_METER_NUM_EXT; i++) {
@@ -841,6 +1090,7 @@ static int s2mpg10_meter_parse_dt(struct s2mpg10_meter *st)
 			.label = ext[i].label,
 			.muxsel = S2MPG10_METER_MUXSEL_VSENP_FIRST + i,
 			.channel = ext[i].id,
+			.slot = -1,
 		};
 		st->rails[st->num_rails++] = ext[i];
 	}
@@ -853,17 +1103,18 @@ static int s2mpg10_meter_build_channels(struct s2mpg10_meter *st,
 {
 	long lpf_sep = BIT(IIO_CHAN_INFO_RAW) | BIT(IIO_CHAN_INFO_SCALE) |
 		       BIT(IIO_CHAN_INFO_SAMP_FREQ);
+	unsigned int vbase = s2mpg10_meter_volt_base(st);
+	unsigned int cbase = s2mpg10_meter_cur_base(st);
 	long freq_avail = BIT(IIO_CHAN_INFO_SAMP_FREQ);
-	unsigned int vbase = 2 * st->num_rails;
-	unsigned int cbase = st->num_rails;
 	struct iio_chan_spec *chans;
 	unsigned int num_chans;
 
-	num_chans = vbase + st->num_volts;
+	num_chans = vbase + st->num_volts + 1;
 	chans = devm_kzalloc_objs(st->dev, *chans, num_chans);
 	if (!chans)
 		return -ENOMEM;
 
+	/* See s2mpg10_meter_cur_base() for the layout */
 	for (unsigned int i = 0; i < st->num_rails; i++) {
 		const struct s2mpg10_meter_rail *r = &st->rails[i];
 		bool ext = r->muxsel >= S2MPG10_METER_MUXSEL_EXT_FIRST;
@@ -873,6 +1124,13 @@ static int s2mpg10_meter_build_channels(struct s2mpg10_meter *st,
 			.indexed = 1,
 			.channel = r->id,
 			.address = i,
+			.scan_index = i,
+			.scan_type = {
+				.sign = 'u',
+				.realbits = 21,
+				.storagebits = 32,
+				.endianness = IIO_CPU,
+			},
 			.info_mask_separate = lpf_sep,
 			.info_mask_separate_available = ext ? 0 : freq_avail,
 		};
@@ -882,6 +1140,13 @@ static int s2mpg10_meter_build_channels(struct s2mpg10_meter *st,
 			.indexed = 1,
 			.channel = r->id,
 			.address = i,
+			.scan_index = cbase + i,
+			.scan_type = {
+				.sign = 'u',
+				.realbits = 12,
+				.storagebits = 32,
+				.endianness = IIO_CPU,
+			},
 			.info_mask_separate = lpf_sep,
 			.info_mask_separate_available = freq_avail,
 		};
@@ -893,11 +1158,20 @@ static int s2mpg10_meter_build_channels(struct s2mpg10_meter *st,
 			.indexed = 1,
 			.channel = st->volts[v].channel,
 			.address = v,
+			.scan_index = vbase + v,
+			.scan_type = {
+				.sign = 'u',
+				.realbits = 12,
+				.storagebits = 32,
+				.endianness = IIO_CPU,
+			},
 			.info_mask_separate = lpf_sep,
 			.info_mask_separate_available = freq_avail,
 		};
 	}
 
+	chans[num_chans - 1] = IIO_CHAN_SOFT_TIMESTAMP(num_chans - 1);
+
 	indio_dev->channels = chans;
 	indio_dev->num_channels = num_chans;
 
@@ -954,6 +1228,12 @@ static int s2mpg10_meter_probe(struct platform_device *pdev)
 	indio_dev->info = &s2mpg10_meter_iio_info;
 	indio_dev->modes = INDIO_DIRECT_MODE;
 
+	ret = devm_iio_triggered_buffer_setup(dev, indio_dev, NULL,
+					      s2mpg10_meter_trigger_handler,
+					      &s2mpg10_meter_buffer_ops);
+	if (ret)
+		return ret;
+
 	platform_set_drvdata(pdev, st);
 
 	return devm_iio_device_register(dev, indio_dev);
@@ -966,6 +1246,8 @@ static void s2mpg10_meter_shutdown(struct platform_device *pdev)
 	guard(mutex)(&st->lock);
 
 	st->shutdown = true;
+	st->buffered = false;
+	WRITE_ONCE(st->running, false);
 	s2mpg10_meter_stop(st);
 	s2mpg10_meter_dsm_trim_restore(st);
 }

-- 
2.98.0.rc1.299.g237ac43ce3-goog

