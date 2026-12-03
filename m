Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796259074;
	b=Il89pWY/p49dfOo3EyGH+E9Qh1xSdZtFdCJYk3uJN0DS2HwnX83CFQV61T5SbnDsOdzY
	 ZYbIBE7LD+yVdfdG3a/xYMWe0VP7877SuGLLiqFV7arcLWvtf296Lx+j0tUuXv3wv5LhP
	 D8RWvtJTLMb8G4cAAuxJxa2eC55hH+jqkmAWlBc5t5CPuOpO0cMIvPaIldzw7UxA1YK9b
	 CAZikMTniO12NP5vgbQWNjDZZV4PEySKyeb4hqDWi2R0UsIdk6dLg4pRtZmEg4uGsucZY
	 tfCVjMmjqE8GcZhVfR+7bhZ76LrrMUeigX+6po0Rm8LZBrYeH6JYuP/KQVEMkMSaVRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HD2ynaf3T+aoq/NKZeqtf4kY3J6ZJe128UbCr3MiShs=;
	b=2CC4JFYcheTFUdP6NwicKVYzDFDQjjNzJOKAssTAlNc5bNAi6FrD8ngy1ujhWpj1Yct2
	 8oa//KmJ/x/XzGhkCpQEJ7YNS0/l+ATDmLJ4kwgND1Ld1SuvQWXyapttP6gSTJ5HVwbfP
	 IZW8TO9eSrnHyBpYkLuOqxG/Oh4dH8CmdoXzaseebvbdPt2io3aA7bUo8lJGXoTJEMrWS
	 8yUgRLWmFAc8OlnrPZh7CyOEiM+MpXQzHd3v/3oQXxEL7QzMmQ6OsEFe0NahiBHirlXlh
	 FM4+8G8gVMHuiYCJjQ9RVeGDTVUBbNaBMl1tEwxXvjQhHXR2hFIuO+yswN9SgpG+PEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tAJLHJZc;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B93606A333
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 00:51:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36B93606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tAJLHJZc
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-15dd124bbe7so4347352c88.1
        for <linux-iio@vger.kernel.org>; Wed, 02 Dec 2026 16:51:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796259073; x=1796863873; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HD2ynaf3T+aoq/NKZeqtf4kY3J6ZJe128UbCr3MiShs=;
        b=tAJLHJZcP9Y6YyiYtiBsd4fwlrLowEJ0SlcyTq7vY9r6rgVs6hU8QjRS1/FsLNGEEK
         T+DEqKRqL3tHsXx86MQ5a05dabucZm4bXMrmfnF0pMwlazbZaQLDFp0Wfm2sh/1lZNEl
         bOAuNEVkIttTs40+fkQB/lph0mYdL4mSIf2yEbB2GodvKaUtFE0Shxm+pbNE6eaiBdA4
         p4sw8Gcg7KXNT498sLQqr9XfVeYObrLmzWhA7OXxB0sHI9fHv8wJVl6H3TGJ6bFisq6/
         db8mMfNNC156b5QXOKzMloA6puwe51gKrdhZ4+/zBu4aZAxh+o7tNIPU9wBYx/tC4WAB
         dC5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796259073; x=1796863873;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HD2ynaf3T+aoq/NKZeqtf4kY3J6ZJe128UbCr3MiShs=;
        b=vidzEYpuL9L8zEXWwS3NdKtyvUaiz/glc0LJo6PDhC3W8rou7dGABy56DV+5Yz9DuX
         0Qt1qXNfZ+4fzdfMxX319ZA+e3JW9PV/v5IQ60MGB6SaA1wvLWT6ezu5kMXxPOpgjni6
         JVVr7GlTSESsSR2J3BxBCDy2jSmxyv9ckJOafohMXir1NYdSL/lxwkGo7qEKMuDONLRR
         f/bILrdrca6la+cJoOX0VUAXwWWb5w1QqqDK8arC/+HXcrlLb8hED19RKOmcFTSdxuAn
         JCBq71kLMvVop6bBSYc9PIZ2qXZwsuw3U4InBsnhFByZ3RiYZaB0eDpw1xAsEUH0rZbr
         420A==
X-Forwarded-Encrypted: i=1; AL+hErG+wC95B0K5n4o9A+uYS/m/G4q19SpvKI4Fa2vrwKRtE3EXIG7CQLngd5zGN/7LVvzSoc/wGQeR0U0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+po6TLY2YTcwRRdn1U2AE94OuqFdlYjZZz4l0UZ+jzOedOSFQm
	pG2kMe+ypredIxz9R8DmCaNgvv7oYTz+JdFWkkCSJgq5akf0GuvA6VE=
X-Gm-Gg: AZFdTZcRAF7G2jZUxN6t1LqGTZwU5HxFL8DVRsQTnmkId3E7QTa9L+3EJYLHbryR+YI
	qqUkG7LGIgyO3OEEIEtxW/ftiSpmkNhg9jOf5DngCl++mizntw0maho+sVCvAykYJ8p4mzhaxdh
	FHGe/41ZXPzXXx2kslx7nUngl4knioqUTrzanyVH9j48GTxVtSa8CfMUABS0PLX40AkK2Lnv601
	bJKS2sElCylJtZWfGG8nd1bjbORf25kSS86Tu2R4Ypwl0QfiGhxRUFzeVJVfeshkEAQ2IWXw+JY
	QiVZh37c7a5gy65UsZWxqiJKlh/Kw5tUVyTNAA06T0SB7FiOJSTLBuCCQOSSYbJpkWZNdzQzk9U
	yjPwsItDD3MtoczZU3Jj20BadGUw9bCsGC9qr8I8dsCahUMPCGGDtABkiP8hgfhbHmOcUJnmCA4
	DF1eHTU+GoGU2sl8+9tOHKgZpEm7SvrjdJ0f/umdNqnsPM15r2Oa8e6XELtEqfhs7pIvl4arveU
	PI60FMQ7ggsfrKo5OzYM4iqDO1o/Aat0yGJ1xM9VX6InpgHqXbE8z5EXsEhCgO0AXwHPY6L9ZSR
	42jfTUUhjHbCyX1PHdGm09Ua6GoGIO/lwy9Nh3PDRS/WTI90GCCQCNdQq6w=
X-Received: by 2002:a05:7022:283:20b0:1b5:87bb:e4c3 with SMTP id a92af1059eb24-1b587bbe620mr23185355c88.9.1796259073074;
        Wed, 02 Dec 2026 16:51:13 -0800 (PST)
Received: from ydg-Zenbook-14-UM3406GA ([2001:2d8:822f:1401:ab9f:7461:de8f:c16c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm93787266c88.4.2026.12.02.16.51.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:51:12 -0800 (PST)
From: Donggeun Yoo <donggeunyoo.kernel@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Donggeun Yoo <donggeunyoo.kernel@gmail.com>
Subject: [PATCH 2/2] iio: proximity: Add driver for ST STHS34PF80
Date: Thu,  3 Dec 2026 09:50:55 +0900
Message-ID: <20261203005055.26666-3-donggeunyoo.kernel@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203005055.26666-1-donggeunyoo.kernel@gmail.com>
References: <20261203005055.26666-1-donggeunyoo.kernel@gmail.com>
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

Add a driver for the STMicroelectronics STHS34PF80, an infrared sensor
for presence and motion detection, connected over I2C.

Each read triggers a one-shot measurement. The driver exposes the
ambient temperature and the object temperature. The object temperature
is not linear in the raw readings. The driver computes it from the raw
object and ambient readings and the sensitivity stored in the device,
as described in AN5867, and reports it as a processed value.

Presence and motion detection, the interrupt, buffered capture and SPI
are not supported yet.

Datasheet: https://www.st.com/resource/en/datasheet/sths34pf80.pdf
Assisted-by: LLM
Signed-off-by: Donggeun Yoo <donggeunyoo.kernel@gmail.com>
---
 MAINTAINERS                        |   1 +
 drivers/iio/proximity/Kconfig      |  11 +
 drivers/iio/proximity/Makefile     |   1 +
 drivers/iio/proximity/sths34pf80.c | 369 +++++++++++++++++++++++++++++
 4 files changed, 382 insertions(+)
 create mode 100644 drivers/iio/proximity/sths34pf80.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 09318d3f9670e..a40638a609975 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26599,6 +26599,7 @@ M:	Donggeun Yoo <donggeunyoo.kernel@gmail.com>
 L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/proximity/st,sths34pf80.yaml
+F:	drivers/iio/proximity/sths34pf80.c
 
 ST STM32 FIREWALL
 M:	Gatien Chevallier <gatien.chevallier@foss.st.com>
diff --git a/drivers/iio/proximity/Kconfig b/drivers/iio/proximity/Kconfig
index d16458ea4b0fd..5fb7db5d20d52 100644
--- a/drivers/iio/proximity/Kconfig
+++ b/drivers/iio/proximity/Kconfig
@@ -149,6 +149,17 @@ config SRF04
 	  To compile this driver as a module, choose M here: the
 	  module will be called srf04.
 
+config STHS34PF80
+	tristate "STMicroelectronics STHS34PF80 infrared sensor"
+	depends on I2C
+	select REGMAP_I2C
+	help
+	  Say Y here to build a driver for the STMicroelectronics STHS34PF80
+	  infrared presence and motion sensor.
+
+	  To compile this driver as a module, choose M here: the module will be
+	  called sths34pf80.
+
 config SX_COMMON
 	tristate
 	help
diff --git a/drivers/iio/proximity/Makefile b/drivers/iio/proximity/Makefile
index 43741115a9218..a1a5e89f52f50 100644
--- a/drivers/iio/proximity/Makefile
+++ b/drivers/iio/proximity/Makefile
@@ -16,6 +16,7 @@ obj-$(CONFIG_PING)		+= ping.o
 obj-$(CONFIG_RFD77402)		+= rfd77402.o
 obj-$(CONFIG_SRF04)		+= srf04.o
 obj-$(CONFIG_SRF08)		+= srf08.o
+obj-$(CONFIG_STHS34PF80)	+= sths34pf80.o
 obj-$(CONFIG_SX9310)		+= sx9310.o
 obj-$(CONFIG_SX9324)		+= sx9324.o
 obj-$(CONFIG_SX9360)		+= sx9360.o
diff --git a/drivers/iio/proximity/sths34pf80.c b/drivers/iio/proximity/sths34pf80.c
new file mode 100644
index 0000000000000..a32e0c920a0c9
--- /dev/null
+++ b/drivers/iio/proximity/sths34pf80.c
@@ -0,0 +1,369 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * STMicroelectronics STHS34PF80 presence and motion sensor driver
+ *
+ * Copyright (c) 2026 Donggeun Yoo <donggeunyoo.kernel@gmail.com>
+ *
+ * Datasheet: https://www.st.com/resource/en/datasheet/sths34pf80.pdf
+ * Application note: https://www.st.com/resource/en/application_note/an5867-sths34pf80-lowpower-highsensitivity-infrared-ir-sensor-for-presence-and-motion-detection-stmicroelectronics.pdf
+ */
+
+#include <linux/array_size.h>
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/cleanup.h>
+#include <linux/delay.h>
+#include <linux/dev_printk.h>
+#include <linux/err.h>
+#include <linux/i2c.h>
+#include <linux/math.h>
+#include <linux/math64.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/overflow.h>
+#include <linux/regmap.h>
+#include <linux/regulator/consumer.h>
+#include <linux/time.h>
+#include <linux/types.h>
+#include <linux/units.h>
+
+#include <asm/byteorder.h>
+
+#include <linux/iio/iio.h>
+
+#define STHS34PF80_REG_WHO_AM_I		0x0f
+#define STHS34PF80_WHO_AM_I_VAL		0xd3
+
+#define STHS34PF80_REG_SENS_DATA	0x1d
+
+#define STHS34PF80_REG_CTRL1		0x20
+#define STHS34PF80_CTRL1_BDU		BIT(4)
+#define STHS34PF80_CTRL1_ODR		GENMASK(3, 0)
+#define STHS34PF80_CTRL1_ODR_POWER_DOWN	0
+
+#define STHS34PF80_REG_CTRL2		0x21
+#define STHS34PF80_CTRL2_BOOT		BIT(7)
+#define STHS34PF80_CTRL2_ONE_SHOT	BIT(0)
+
+#define STHS34PF80_REG_STATUS		0x23
+#define STHS34PF80_REG_TOBJECT_L	0x26
+#define STHS34PF80_REG_TAMBIENT_L	0x28
+#define STHS34PF80_REG_TAMB_SHOCK_H	0x3f
+
+/* The boot procedure takes 2.5ms (AN5867 section 5) */
+#define STHS34PF80_BOOT_TIME_US		2500
+
+/* One-shot conversion takes 5.5ms to 252ms (AN5867 Table 6) */
+#define STHS34PF80_ONE_SHOT_POLL_US	(2 * USEC_PER_MSEC)
+#define STHS34PF80_ONE_SHOT_TIMEOUT_US	(300 * USEC_PER_MSEC)
+
+/* SENS_DATA to sensitivity in LSB/degC (AN5867 4.5.1) */
+#define STHS34PF80_SENS_STEP		16
+#define STHS34PF80_SENS_BASE		2048
+
+#define STHS34PF80_TAMBIENT_LSB_PER_DEG	100
+
+/* 0 degC and the sensitivity calibration point, 24 degC (AN5867 4.5.1) */
+#define STHS34PF80_ZERO_CELSIUS_CK	(-ABSOLUTE_ZERO_MILLICELSIUS * \
+					 STHS34PF80_TAMBIENT_LSB_PER_DEG / \
+					 MILLIDEGREE_PER_DEGREE)
+#define STHS34PF80_SENS_CAL_TEMP_CK	(STHS34PF80_ZERO_CELSIUS_CK + \
+					 24 * STHS34PF80_TAMBIENT_LSB_PER_DEG)
+
+struct sths34pf80_data {
+	struct regmap *regmap;
+	/* Serializes access to the device */
+	struct mutex lock;
+	unsigned int sensitivity;
+};
+
+static bool sths34pf80_volatile_reg(struct device *dev, unsigned int reg)
+{
+	switch (reg) {
+	case STHS34PF80_REG_CTRL2:
+	case STHS34PF80_REG_STATUS ... STHS34PF80_REG_TAMB_SHOCK_H:
+		return true;
+	default:
+		return false;
+	}
+}
+
+static bool sths34pf80_writeable_reg(struct device *dev, unsigned int reg)
+{
+	switch (reg) {
+	case STHS34PF80_REG_CTRL1:
+	case STHS34PF80_REG_CTRL2:
+		return true;
+	default:
+		return false;
+	}
+}
+
+static const struct regmap_config sths34pf80_regmap_config = {
+	.reg_bits = 8,
+	.val_bits = 8,
+	.max_register = STHS34PF80_REG_TAMB_SHOCK_H,
+	.writeable_reg = sths34pf80_writeable_reg,
+	.volatile_reg = sths34pf80_volatile_reg,
+	.cache_type = REGCACHE_MAPLE,
+};
+
+static const struct iio_chan_spec sths34pf80_channels[] = {
+	{
+		.type = IIO_TEMP,
+		.modified = 1,
+		.channel2 = IIO_MOD_TEMP_AMBIENT,
+		.address = STHS34PF80_REG_TAMBIENT_L,
+		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW) |
+				      BIT(IIO_CHAN_INFO_SCALE),
+	},
+	{
+		.type = IIO_TEMP,
+		.modified = 1,
+		.channel2 = IIO_MOD_TEMP_OBJECT,
+		.info_mask_separate = BIT(IIO_CHAN_INFO_PROCESSED),
+	},
+};
+
+static int sths34pf80_one_shot(struct sths34pf80_data *data)
+{
+	struct regmap *map = data->regmap;
+	unsigned int ctrl2;
+	int ret;
+
+	ret = regmap_set_bits(map, STHS34PF80_REG_CTRL2,
+			      STHS34PF80_CTRL2_ONE_SHOT);
+	if (ret)
+		return ret;
+
+	return regmap_read_poll_timeout(map, STHS34PF80_REG_CTRL2, ctrl2,
+					!(ctrl2 & STHS34PF80_CTRL2_ONE_SHOT),
+					STHS34PF80_ONE_SHOT_POLL_US,
+					STHS34PF80_ONE_SHOT_TIMEOUT_US);
+}
+
+static int sths34pf80_read_s16(struct sths34pf80_data *data, unsigned int reg,
+			       int *val)
+{
+	struct regmap *map = data->regmap;
+	__le16 raw;
+	int ret;
+
+	ret = regmap_bulk_read(map, reg, &raw, sizeof(raw));
+	if (ret)
+		return ret;
+
+	*val = (s16)le16_to_cpu(raw);
+
+	return 0;
+}
+
+static int sths34pf80_read_channel(struct sths34pf80_data *data,
+				   unsigned int reg, int *val)
+{
+	int ret;
+
+	guard(mutex)(&data->lock);
+
+	ret = sths34pf80_one_shot(data);
+	if (ret)
+		return ret;
+
+	return sths34pf80_read_s16(data, reg, val);
+}
+
+/*
+ * TOBJECT = sigma * (T_obj^4 - T_amb^4) and SENS = 4 * sigma * T_cal^3
+ * (AN5867 4.5.1), solved for T_obj in centikelvin.
+ */
+static int sths34pf80_calc_object_temp(struct sths34pf80_data *data,
+				       int tobject, int tambient, int *val)
+{
+	s64 tamb = tambient + STHS34PF80_ZERO_CELSIUS_CK;
+	u64 cal = STHS34PF80_SENS_CAL_TEMP_CK;
+	u64 tamb4, tobj4, scale;
+	s64 delta;
+	int tobj;
+
+	tamb4 = tamb * tamb;
+	tamb4 *= tamb4;
+
+	scale = div_u64(4 * cal * cal * cal * STHS34PF80_TAMBIENT_LSB_PER_DEG,
+			data->sensitivity);
+
+	if (check_mul_overflow(tobject, scale, &delta) ||
+	    check_add_overflow(tamb4, delta, &tobj4))
+		return -ERANGE;
+
+	tobj = int_sqrt64(int_sqrt64(tobj4));
+	*val = (tobj - STHS34PF80_ZERO_CELSIUS_CK) *
+	       (MILLIDEGREE_PER_DEGREE / STHS34PF80_TAMBIENT_LSB_PER_DEG);
+
+	return 0;
+}
+
+static int sths34pf80_read_object(struct sths34pf80_data *data, int *val)
+{
+	struct regmap *map = data->regmap;
+	int tobject, tambient;
+	/* TOBJECT and TAMBIENT are adjacent */
+	__le16 raw[2];
+	int ret;
+
+	guard(mutex)(&data->lock);
+
+	ret = sths34pf80_one_shot(data);
+	if (ret)
+		return ret;
+
+	ret = regmap_bulk_read(map, STHS34PF80_REG_TOBJECT_L, raw, sizeof(raw));
+	if (ret)
+		return ret;
+
+	tobject = (s16)le16_to_cpu(raw[0]);
+	tambient = (s16)le16_to_cpu(raw[1]);
+
+	return sths34pf80_calc_object_temp(data, tobject, tambient, val);
+}
+
+static int sths34pf80_read_raw(struct iio_dev *indio_dev,
+			       struct iio_chan_spec const *chan,
+			       int *val, int *val2, long mask)
+{
+	struct sths34pf80_data *data = iio_priv(indio_dev);
+	int ret;
+
+	switch (mask) {
+	case IIO_CHAN_INFO_RAW: {
+		IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
+		if (IIO_DEV_ACQUIRE_FAILED(claim))
+			return -EBUSY;
+
+		ret = sths34pf80_read_channel(data, chan->address, val);
+		if (ret)
+			return ret;
+
+		return IIO_VAL_INT;
+	}
+	case IIO_CHAN_INFO_PROCESSED: {
+		IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
+		if (IIO_DEV_ACQUIRE_FAILED(claim))
+			return -EBUSY;
+
+		ret = sths34pf80_read_object(data, val);
+		if (ret)
+			return ret;
+
+		return IIO_VAL_INT;
+	}
+	case IIO_CHAN_INFO_SCALE:
+		*val = MILLIDEGREE_PER_DEGREE / STHS34PF80_TAMBIENT_LSB_PER_DEG;
+		return IIO_VAL_INT;
+	default:
+		return -EINVAL;
+	}
+}
+
+static const struct iio_info sths34pf80_info = {
+	.read_raw = sths34pf80_read_raw,
+};
+
+static int sths34pf80_probe(struct i2c_client *client)
+{
+	struct device *dev = &client->dev;
+	struct sths34pf80_data *data;
+	struct iio_dev *indio_dev;
+	unsigned int sens_data;
+	struct regmap *regmap;
+	unsigned int whoami;
+	int ret;
+
+	indio_dev = devm_iio_device_alloc(dev, sizeof(*data));
+	if (!indio_dev)
+		return -ENOMEM;
+
+	data = iio_priv(indio_dev);
+
+	ret = devm_mutex_init(dev, &data->lock);
+	if (ret)
+		return ret;
+
+	ret = devm_regulator_get_enable(dev, "vdd");
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to enable vdd\n");
+
+	fsleep(STHS34PF80_BOOT_TIME_US);
+
+	regmap = devm_regmap_init_i2c(client, &sths34pf80_regmap_config);
+	if (IS_ERR(regmap))
+		return dev_err_probe(dev, PTR_ERR(regmap),
+				     "Failed to init regmap\n");
+
+	data->regmap = regmap;
+
+	ret = regmap_read(regmap, STHS34PF80_REG_WHO_AM_I, &whoami);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to read WHO_AM_I\n");
+
+	if (whoami != STHS34PF80_WHO_AM_I_VAL)
+		dev_info(dev, "Unknown WHO_AM_I: 0x%02x\n", whoami);
+
+	ret = regmap_write(regmap, STHS34PF80_REG_CTRL2, STHS34PF80_CTRL2_BOOT);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to reboot\n");
+
+	fsleep(STHS34PF80_BOOT_TIME_US);
+
+	ret = regmap_update_bits(regmap, STHS34PF80_REG_CTRL1,
+				 STHS34PF80_CTRL1_BDU | STHS34PF80_CTRL1_ODR,
+				 STHS34PF80_CTRL1_BDU |
+				 FIELD_PREP(STHS34PF80_CTRL1_ODR,
+					    STHS34PF80_CTRL1_ODR_POWER_DOWN));
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to set CTRL1\n");
+
+	ret = regmap_read(regmap, STHS34PF80_REG_SENS_DATA, &sens_data);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to read SENS_DATA\n");
+
+	data->sensitivity = (s8)sens_data * STHS34PF80_SENS_STEP +
+			    STHS34PF80_SENS_BASE;
+	if (!data->sensitivity)
+		return dev_err_probe(dev, -EINVAL, "Invalid sensitivity\n");
+
+	dev_dbg(dev, "Sensitivity: %u LSB/degC\n", data->sensitivity);
+
+	indio_dev->name = "sths34pf80";
+	indio_dev->info = &sths34pf80_info;
+	indio_dev->modes = INDIO_DIRECT_MODE;
+	indio_dev->channels = sths34pf80_channels;
+	indio_dev->num_channels = ARRAY_SIZE(sths34pf80_channels);
+
+	return devm_iio_device_register(dev, indio_dev);
+}
+
+static const struct of_device_id sths34pf80_of_match[] = {
+	{ .compatible = "st,sths34pf80" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, sths34pf80_of_match);
+
+static const struct i2c_device_id sths34pf80_id[] = {
+	{ .name = "sths34pf80" },
+	{ }
+};
+MODULE_DEVICE_TABLE(i2c, sths34pf80_id);
+
+static struct i2c_driver sths34pf80_driver = {
+	.driver = {
+		.name = "sths34pf80",
+		.of_match_table = sths34pf80_of_match,
+	},
+	.probe = sths34pf80_probe,
+	.id_table = sths34pf80_id,
+};
+module_i2c_driver(sths34pf80_driver);
+
+MODULE_AUTHOR("Donggeun Yoo <donggeunyoo.kernel@gmail.com>");
+MODULE_DESCRIPTION("STMicroelectronics STHS34PF80 presence and motion sensor driver");
+MODULE_LICENSE("GPL");
-- 
2.53.0

