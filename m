Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797743168;
	b=A26nnDKLY6vXYUgYDEt1FpZyOhJGWYAXwoynGI4/5dNM2GAg16+XI21gGIb21n+nJeks
	 zAYEERbUFNNeTktqynRcCjwGN/H0msZDgIPlRfreg0LXPMH8iHkRobkq8I2O1GnbVdubm
	 GfZpWoVprzd1Czq0tM5Mj7NbjtuBHJrTbZr1lFjIWyRWowT2Ljn05qdANLuQrBKSEcmnC
	 luadf+ECMjSbZZEl4MkIeXw0RCtTCCmCiAjYbSfLYyUqHUmSfLBdclW/kr4iOR0PF4Vbt
	 Snq/eslJ9MTMxtdNB/OfjxgsLr2przEhy6Qevv1bgnajlflaF5g3iuRIwQF5Kb8CNEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797743168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=v4KKwNIuET+D5JDwKgN7ERE1Y6SpH4pQV8b0DUq8s48=;
	b=YS6kDuC17QYFW1VrIYVOAVzf8fH284dy31NiXLSl+mRsLV/wn25gu7Q3nxsTh20FY8Xz
	 znhhTkVqZ0OCYBArMBmg6d6NwXaT5BUqOpIxLzHTnzM5CMQ/PPo8F9eztO/NMtcF+OGSG
	 H/4WDQCu6BV8EALGQd34ar4iTuCHNRFVFYCRcH+X+Jc7e+erblcD5bBxa/w+haWuGGALs
	 uAfQUrFpHPwtkZ+ox2igcYLibxanqvLd3yhrVjMxUg5ruBBqr5cxLqFwat92kd370Bsjc
	 OKAaIdKUQzTHfGgb67HDzxecusYrRKHdWxhKg3FzPW0GakPC+JyYw4zokuuEF53pLVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnLI0e6Y;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF9ED606A325
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 05:06:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF9ED606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnLI0e6Y
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f5298ef30cso28872955ad.1
        for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 21:06:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797743167; x=1798347967; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v4KKwNIuET+D5JDwKgN7ERE1Y6SpH4pQV8b0DUq8s48=;
        b=BnLI0e6YuybCNA9EkrLZyxtO9UzCUyp00rA87Sc3h6trRwcrxGpAqDJh2ZHpTtu/xS
         5ywzmopkOj5r1Y9niqegS3ZIMXtZIPo6wtED7ZE2fDrUIWlSfu5HNw/6eNNfcBFn+DP1
         aioSydEaeiE3nMFM8uNhyoSwZVN7U1ixBoeNjbr68Mz5PGgxkkq/wSuRLLL1kGm1+lqC
         OYLQ7a9zTjl4mKb1IuhhUePjpWanijDw1PSWLPjP7mmCCQ7UIv1xMLxqnPkt9KEf2V77
         1/K6Vmp4UeY/ItfwXWKGby9gGXHHgkMH19LyJuqetSPYfksJ9zgIJMhFjG4NF2qjq8pV
         EQgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797743167; x=1798347967;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v4KKwNIuET+D5JDwKgN7ERE1Y6SpH4pQV8b0DUq8s48=;
        b=HsnpQdcrFqk3zpoJmf8io4GG5lJcJm+QBP6ZNrZvTnrV1DT/SHxJr/6/sttvrITMcd
         iBMEDmdeSuJhJI9VzXBTDGNPBZmtbr2r4hQuz1nq1MJB2bv49g4gMJj2A6Zaaaez4krM
         2npKubw+zpvAuayg9mmyWEQoFlQ/Cxcvb2YQTHs+52tXLb7fqh+tXIJwIhc0K3WhGiPy
         4sWe/vMGtnpfPzEJqVWM5SebOfodwd4LUxmUDgOfjX5IfpL2IqUWb/bNSg/SOe3/c0rI
         WMPC03ATJ7p3PCefPmQOPjnndauKRHjjwenFR+fOdXgoyQ67DfmSr1dGTlInVgAu5csH
         QNqA==
X-Forwarded-Encrypted: i=1; AL+hErHNTCxCWiHJdix28Dn+Yr0BI86vGJqPKz5IhvhfLAwKoToAGGo3V7sNykQtI9z+xGUuy1ZbCZ0nb8Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFImgzGfj9ndtzI5ftcnmnmaLyySeTATFEcEyJiZvHdyrVw6hIp
	8E0fXp2P1pRMElLJoTiHw4Vd4YXRfAempTT4RnrwCbKkwOL4IKRW6SVM
X-Gm-Gg: AZFdTZcY0H1uQso+4M7UT+YHspLr8bJ9TDfrHJt27YPCSg4P+Dvh5/pXDD52aOu7dfN
	VnaxiYpvLy+pkkVA4kbBwmuxK1dKy7Z15L7JWFJgoJFmopJPZzqmM/A8fdi/A/tfF7oDEBwIyDn
	PAgjaD0CFyRxoXFkEEtdgPVEYPSab67Nr/ASlohzYro36iMxBBvRLYkrhnTQu5neb2mHTX9Q5Ao
	aE8jcftOIDv0riVasMYhd+UpW9V3v3nTm6sm1OQ0ZD87FIRlsJfGutBxIZmXHMAH8IxQ+bKuQmK
	Bn2oqu5BJ2n4LIsk5ugsTpauxgwIrWa1UCVFtyPZbtD8Z/yOowwM1aqeYhNO7NPEDkULVVYtNPA
	shYhvshDhcCDLA5Yio0xEpHl74tgzaj25KZSi1Hkm0CoAzsMqg8ynxVKPtfo+KiuzDzQggb3JRR
	IkZ2gTjcyMuzSxBflXadYWBM5f2UbloiotaDjNZPgXIXqueUDOYjoJUnfM3+BPH6svl9EMltm8G
	k7rDTJSh9OWWcoKzP9NzVEs15GPnSJ7ow7YbzIPbRgTpDPfBo7SKU5btfaswicNYxhpMwzl33/S
	RmBkx43Dq1/2MBmDRQyghsBYcI7jE/a9yuvglhmsl4qen/roa7YKLLIvzwVSBgvQxU1K/+bL4Qs
	GOpYL7p3tn/dpZg==
X-Received: by 2002:a17:902:db09:b0:2f5:59dc:2441 with SMTP id d9443c01a7336-2f58cfebc96mr29934455ad.33.1797743167038;
        Sat, 19 Dec 2026 21:06:07 -0800 (PST)
Received: from [127.0.1.1] ([2405:201:201e:8863:97bb:12c1:1453:27a7])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f720de1eb5sm1635655ad.40.2026.12.19.21.06.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 21:06:06 -0800 (PST)
From: Viral Patel <viral8854@gmail.com>
Date: Sun, 20 Dec 2026 10:35:40 +0530
Subject: [PATCH v4 2/2] iio: magnetometer: add Infineon TLE493D-W2B6 driver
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-tle493d-v4-2-c46c96b0d14d@gmail.com>
References: <20261220-tle493d-v4-0-c46c96b0d14d@gmail.com>
In-Reply-To: <20261220-tle493d-v4-0-c46c96b0d14d@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Dixit Parmar <dixitparmar19@gmail.com>
Cc: Victor Chernyakin <chernyakin.victor.j@outlook.com>, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Viral Patel <viral8854@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@intel.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797743149; l=20331;
 i=viral8854@gmail.com; s=20261014; h=from:subject:message-id;
 bh=c7OfqDQzA7yolSPk7GjuqzAYRqP2g5GF3tmPKNgZ3Kg=;
 b=AjPqRV2T9UJPHyIalvmXVYHhkiH+x8fIj1vGgFMaVxagrwFF3PFfzBzK6OwrUmyFZsHlIptWq
 cPFWI4GaaCOD7a5griwoiiQyN/kEf+VroBczIRjcQ0qaJDoJd79RZDB
X-Developer-Key: i=viral8854@gmail.com; a=ed25519;
 pk=UC+UDB53t70pTK4wncXf3tfh0hsYMCqpxYnTaKX3MYA=

Add a driver for a 3-axis Hall effect magnetometer with 12-bit
resolution and a built-in temperature sensor. Communication is via I2C.

The driver runs the sensor in master-controlled mode. As /INT is
combined with the SCL pin, the interrupt and clock stretching are
turned off.

Communication uses raw I2C transfers rather than regmap. Once the PR
bit has been set, a plain read always begins at register 0x00, and the
register address byte of a write also carries trigger bits.

Channel data can be read through sysfs and through a triggered buffer.

Datasheet: https://www.infineon.com/assets/row/public/documents/30/49/infineon-tle493d-w2b6-datasheet-en.pdf
Datasheet: https://www.infineon.com/gated/infineon-tle493d-w2b6-usermanual-en_dc6d4e62-cde1-4d4b-87bb-c3368e25e35c
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Viral Patel <viral8854@gmail.com>
---
 MAINTAINERS                        |   6 +
 drivers/iio/magnetometer/Kconfig   |  13 +
 drivers/iio/magnetometer/Makefile  |   1 +
 drivers/iio/magnetometer/tle493d.c | 584 +++++++++++++++++++++++++++++++++++++
 4 files changed, 604 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 857422d8fd65..10f6ba6d1b3a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -13148,6 +13148,12 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/sound/infineon,peb2466.yaml
 F:	sound/soc/codecs/peb2466.c
 
+INFINEON TLE493D-W2B6 DRIVER
+M:	Viral Patel <viral8854@gmail.com>
+L:	linux-iio@vger.kernel.org
+S:	Maintained
+F:	drivers/iio/magnetometer/tle493d.c
+
 INFINEON TLV493D Driver
 M:	Dixit Parmar <dixitparmar19@gmail.com>
 L:	linux-iio@vger.kernel.org
diff --git a/drivers/iio/magnetometer/Kconfig b/drivers/iio/magnetometer/Kconfig
index d359003b248e..bc26fc4d78e2 100644
--- a/drivers/iio/magnetometer/Kconfig
+++ b/drivers/iio/magnetometer/Kconfig
@@ -196,6 +196,19 @@ config IIO_ST_MAGN_SPI_3AXIS
 	  To compile this driver as a module, choose M here. The module
 	  will be called st_magn_spi.
 
+config INFINEON_TLE493D
+	tristate "Infineon TLE493D-W2B6 3D Magnetic Sensor"
+	depends on I2C
+	select IIO_BUFFER
+	select IIO_TRIGGERED_BUFFER
+	help
+	  Say Y here to add support for the Infineon TLE493D-W2B6 3D
+	  magnetic sensor.
+
+	  This driver can also be compiled as a module.
+	  To compile this driver as a module, choose M here: the module
+	  will be called tle493d.
+
 config INFINEON_TLV493D
 	tristate "Infineon TLV493D Low-Power 3D Magnetic Sensor"
 	depends on I2C
diff --git a/drivers/iio/magnetometer/Makefile b/drivers/iio/magnetometer/Makefile
index 8f2205975c1b..31df6a49459c 100644
--- a/drivers/iio/magnetometer/Makefile
+++ b/drivers/iio/magnetometer/Makefile
@@ -25,6 +25,7 @@ st_magn-$(CONFIG_IIO_BUFFER) += st_magn_buffer.o
 obj-$(CONFIG_IIO_ST_MAGN_I2C_3AXIS) += st_magn_i2c.o
 obj-$(CONFIG_IIO_ST_MAGN_SPI_3AXIS) += st_magn_spi.o
 
+obj-$(CONFIG_INFINEON_TLE493D)		+= tle493d.o
 obj-$(CONFIG_INFINEON_TLV493D)		+= tlv493d.o
 
 obj-$(CONFIG_QMC5883L)			+= qmc5883l.o
diff --git a/drivers/iio/magnetometer/tle493d.c b/drivers/iio/magnetometer/tle493d.c
new file mode 100644
index 000000000000..6d9765ec0559
--- /dev/null
+++ b/drivers/iio/magnetometer/tle493d.c
@@ -0,0 +1,584 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Driver for the Infineon TLE493D-W2B6 3D Magnetic Sensor
+ *
+ * Copyright (C) 2026 Viral Patel <viral8854@gmail.com>
+ */
+
+#include <linux/array_size.h>
+#include <linux/bitfield.h>
+#include <linux/bitops.h>
+#include <linux/cleanup.h>
+#include <linux/delay.h>
+#include <linux/dev_printk.h>
+#include <linux/errno.h>
+#include <linux/i2c.h>
+#include <linux/iopoll.h>
+#include <linux/irqreturn.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/regulator/consumer.h>
+#include <linux/time.h>
+#include <linux/types.h>
+
+#include <linux/iio/buffer.h>
+#include <linux/iio/iio.h>
+#include <linux/iio/trigger_consumer.h>
+#include <linux/iio/triggered_buffer.h>
+
+/*
+ * The sensor is accessed with raw I2C transfers instead of regmap: once PR
+ * is set, a plain read always starts at register 0x00, and the register
+ * address byte of a write also carries trigger bits that start an ADC
+ * conversion. Neither fits the regmap I2C model.
+ */
+
+#define TLE493D_REG_BX		0x00
+#define TLE493D_REG_BY		0x01
+#define TLE493D_REG_BZ		0x02
+#define TLE493D_REG_TEMP	0x03
+#define TLE493D_REG_BX2		0x04
+#define TLE493D_REG_TEMP2	0x05
+#define TLE493D_REG_DIAG	0x06
+#define TLE493D_REG_XL		0x07
+#define TLE493D_REG_WU		0x0d
+#define TLE493D_REG_TMODE	0x0e
+#define TLE493D_REG_TPHASE	0x0f
+#define TLE493D_REG_CONFIG	0x10
+#define TLE493D_REG_MOD1	0x11
+#define TLE493D_REG_MOD2	0x13
+#define TLE493D_REG_VER		0x16
+#define TLE493D_NUM_REGS	0x17
+
+/* Measurement result and Diag, registers 0x00 to 0x06 */
+#define TLE493D_DATA_LEN	7
+
+#define TLE493D_BX2_X_LSB	GENMASK(7, 4)
+#define TLE493D_BX2_Y_LSB	GENMASK(3, 0)
+#define TLE493D_TEMP2_TEMP_LSB	GENMASK(7, 6)
+#define TLE493D_TEMP2_ID	GENMASK(5, 4)
+#define TLE493D_TEMP2_Z_LSB	GENMASK(3, 0)
+
+#define TLE493D_DIAG_P		BIT(7)
+#define TLE493D_DIAG_FF		BIT(6)
+#define TLE493D_DIAG_T		BIT(4)
+#define TLE493D_DIAG_PD3	BIT(3)
+#define TLE493D_DIAG_PD0	BIT(2)
+#define TLE493D_DIAG_FRM	GENMASK(1, 0)
+
+#define TLE493D_WU_WA		BIT(7)
+#define TLE493D_TMODE_TST	GENMASK(7, 6)
+#define TLE493D_TPHASE_PH	GENMASK(7, 6)
+
+#define TLE493D_CONFIG_CP	BIT(0)
+
+#define TLE493D_MOD1_FP		BIT(7)
+#define TLE493D_MOD1_IICADR	GENMASK(6, 5)
+#define TLE493D_MOD1_PR		BIT(4)
+#define TLE493D_MOD1_CA		BIT(3)
+#define TLE493D_MOD1_INT	BIT(2)
+#define TLE493D_MOD1_MODE	GENMASK(1, 0)
+#define TLE493D_MOD1_MODE_MASTER	1
+
+#define TLE493D_MOD2_PRD	GENMASK(7, 5)
+
+#define TLE493D_VER_HWV		GENMASK(3, 0)
+#define TLE493D_VER_HWV_B21	9
+
+/* Register address byte of a write frame */
+#define TLE493D_ADDR_TRIG	GENMASK(7, 5)
+#define TLE493D_ADDR_TRIG_WRITE	1
+#define TLE493D_ADDR_REG	GENMASK(4, 0)
+
+#define TLE493D_RESET_DELAY_US	30
+/* A full range conversion takes about 175 us */
+#define TLE493D_CONV_US		175
+#define TLE493D_POLL_US		50
+#define TLE493D_TIMEOUT_US	(1 * USEC_PER_MSEC)
+
+enum tle493d_channels {
+	TLE493D_AXIS_X,
+	TLE493D_AXIS_Y,
+	TLE493D_AXIS_Z,
+	TLE493D_TEMPERATURE,
+};
+
+/*
+ * I2C addresses selected by IICadr = 0 to 3, i.e. the defaults of variants
+ * A0 to A3. These are 7-bit addresses; the user manual lists them in 8-bit
+ * form as 0x6A, 0x44, 0xF0 and 0x88.
+ */
+static const u8 tle493d_i2c_addrs[] = { 0x35, 0x22, 0x78, 0x44 };
+
+struct tle493d_data {
+	struct i2c_client *client;
+	/* Serialises measurements and protects the register cache */
+	struct mutex lock;
+	u8 regs[TLE493D_NUM_REGS];
+};
+
+/* FP makes MOD1 together with MOD2.PRD odd parity */
+static u8 tle493d_mod1_fp(u8 mod1, u8 mod2)
+{
+	mod1 &= ~TLE493D_MOD1_FP;
+	if (!parity8(mod1 ^ (mod2 & TLE493D_MOD2_PRD)))
+		mod1 |= TLE493D_MOD1_FP;
+
+	return mod1;
+}
+
+/* CP makes registers 0x07 to 0x10 odd parity, ignoring WA, TST and PH */
+static u8 tle493d_config_cp(const u8 *regs, u8 config)
+{
+	u8 bits = 0;
+
+	for (unsigned int i = TLE493D_REG_XL; i < TLE493D_REG_WU; i++)
+		bits ^= regs[i];
+	bits ^= regs[TLE493D_REG_WU] & ~TLE493D_WU_WA;
+	bits ^= regs[TLE493D_REG_TMODE] & ~TLE493D_TMODE_TST;
+	bits ^= regs[TLE493D_REG_TPHASE] & ~TLE493D_TPHASE_PH;
+
+	config &= ~TLE493D_CONFIG_CP;
+	if (!parity8(bits ^ config))
+		config |= TLE493D_CONFIG_CP;
+
+	return config;
+}
+
+/* Registers 0x00 to 0x05 together with the P bit have odd parity */
+static bool tle493d_data_parity_ok(const u8 *buf)
+{
+	u8 bits = buf[TLE493D_REG_DIAG] & TLE493D_DIAG_P;
+
+	for (unsigned int i = TLE493D_REG_BX; i < TLE493D_REG_DIAG; i++)
+		bits ^= buf[i];
+
+	return parity8(bits);
+}
+
+static int tle493d_read(struct tle493d_data *data, u8 *buf, int len)
+{
+	int ret;
+
+	ret = i2c_master_recv(data->client, buf, len);
+	if (ret < 0)
+		return ret;
+	if (ret != len)
+		return -EIO;
+
+	return 0;
+}
+
+/*
+ * Write one register, updating its parity bit first. Only MOD1 and Config
+ * are written by this driver. The sensor drops off the bus until reset if
+ * MOD1 is written with a wrong FP.
+ */
+static int tle493d_write(struct tle493d_data *data, u8 reg, u8 val, u8 trig)
+{
+	u8 buf[2];
+	int ret;
+
+	buf[0] = FIELD_PREP(TLE493D_ADDR_TRIG, trig) |
+		 FIELD_PREP(TLE493D_ADDR_REG, reg);
+
+	switch (reg) {
+	case TLE493D_REG_MOD1:
+		buf[1] = tle493d_mod1_fp(val, data->regs[TLE493D_REG_MOD2]);
+		break;
+	case TLE493D_REG_CONFIG:
+		buf[1] = tle493d_config_cp(data->regs, val);
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	ret = i2c_master_send(data->client, buf, sizeof(buf));
+	if (ret < 0)
+		return ret;
+	if (ret != sizeof(buf))
+		return -EIO;
+
+	data->regs[reg] = buf[1];
+
+	return 0;
+}
+
+static u8 tle493d_diag_frm(u8 diag)
+{
+	return FIELD_GET(TLE493D_DIAG_FRM, diag);
+}
+
+static bool tle493d_conversion_done(const u8 *buf, u8 last_frm)
+{
+	u8 diag = buf[TLE493D_REG_DIAG];
+
+	return FIELD_GET(TLE493D_DIAG_PD0, diag) &&
+	       FIELD_GET(TLE493D_DIAG_PD3, diag) &&
+	       tle493d_diag_frm(diag) != last_frm;
+}
+
+static int tle493d_measure(struct tle493d_data *data, u8 *buf)
+{
+	u8 last_frm = tle493d_diag_frm(data->regs[TLE493D_REG_DIAG]);
+	u8 diag;
+	int ret, err;
+
+	/* Rewriting Config with the write trigger starts a single conversion */
+	ret = tle493d_write(data, TLE493D_REG_CONFIG,
+			    data->regs[TLE493D_REG_CONFIG], TLE493D_ADDR_TRIG_WRITE);
+	if (ret)
+		return ret;
+
+	/* The result cannot be ready before the conversion time has passed */
+	fsleep(TLE493D_CONV_US);
+
+	ret = read_poll_timeout(tle493d_read, err,
+				err || tle493d_conversion_done(buf, last_frm),
+				TLE493D_POLL_US, TLE493D_TIMEOUT_US, false,
+				data, buf, TLE493D_DATA_LEN);
+	if (ret)
+		return ret;
+	if (err)
+		return err;
+
+	/*
+	 * Cache Diag before checking for errors: its frame counter is what the
+	 * next measurement compares against, so a rejected frame must not be
+	 * seen as new again.
+	 */
+	diag = buf[TLE493D_REG_DIAG];
+	data->regs[TLE493D_REG_DIAG] = diag;
+
+	if (!FIELD_GET(TLE493D_DIAG_FF, diag) || FIELD_GET(TLE493D_DIAG_T, diag) ||
+	    !tle493d_data_parity_ok(buf))
+		return -EIO;
+
+	return 0;
+}
+
+static int tle493d_measure_locked(struct tle493d_data *data, u8 *buf)
+{
+	guard(mutex)(&data->lock);
+
+	return tle493d_measure(data, buf);
+}
+
+static int tle493d_get_channel_data(const u8 *buf, unsigned int ch)
+{
+	u32 val;
+
+	switch (ch) {
+	case TLE493D_AXIS_X:
+		val = buf[TLE493D_REG_BX] << 4 |
+		      FIELD_GET(TLE493D_BX2_X_LSB, buf[TLE493D_REG_BX2]);
+		return sign_extend32(val, 11);
+	case TLE493D_AXIS_Y:
+		val = buf[TLE493D_REG_BY] << 4 |
+		      FIELD_GET(TLE493D_BX2_Y_LSB, buf[TLE493D_REG_BX2]);
+		return sign_extend32(val, 11);
+	case TLE493D_AXIS_Z:
+		val = buf[TLE493D_REG_BZ] << 4 |
+		      FIELD_GET(TLE493D_TEMP2_Z_LSB, buf[TLE493D_REG_TEMP2]);
+		return sign_extend32(val, 11);
+	case TLE493D_TEMPERATURE:
+		/* 12-bit value whose two LSBs are always zero */
+		return buf[TLE493D_REG_TEMP] << 4 |
+		       FIELD_GET(TLE493D_TEMP2_TEMP_LSB, buf[TLE493D_REG_TEMP2]) << 2;
+	default:
+		return 0;
+	}
+}
+
+static int tle493d_read_raw(struct iio_dev *indio_dev,
+			    const struct iio_chan_spec *chan,
+			    int *val, int *val2, long mask)
+{
+	struct tle493d_data *data = iio_priv(indio_dev);
+	u8 buf[TLE493D_DATA_LEN];
+	int ret;
+
+	switch (mask) {
+	case IIO_CHAN_INFO_RAW:
+		ret = tle493d_measure_locked(data, buf);
+		if (ret)
+			return ret;
+
+		*val = tle493d_get_channel_data(buf, chan->address);
+		return IIO_VAL_INT;
+	case IIO_CHAN_INFO_SCALE:
+		switch (chan->type) {
+		case IIO_MAGN:
+			/* 7.7 LSB/mT in full range, i.e. 10 / 7.7 Gauss per LSB */
+			*val = 100;
+			*val2 = 77;
+			return IIO_VAL_FRACTIONAL;
+		case IIO_TEMP:
+			/* 0.24 K per LSB of the 12-bit value */
+			*val = 240;
+			return IIO_VAL_INT;
+		default:
+			return -EINVAL;
+		}
+	case IIO_CHAN_INFO_OFFSET:
+		switch (chan->type) {
+		case IIO_TEMP:
+			/*
+			 * The 12-bit value is 1180 at 25 degC:
+			 * offset = -1180 + 25000 / 240 = -6455 / 6
+			 */
+			*val = -6455;
+			*val2 = 6;
+			return IIO_VAL_FRACTIONAL;
+		default:
+			return -EINVAL;
+		}
+	default:
+		return -EINVAL;
+	}
+}
+
+static irqreturn_t tle493d_trigger_handler(int irq, void *p)
+{
+	struct iio_poll_func *pf = p;
+	struct iio_dev *indio_dev = pf->indio_dev;
+	struct tle493d_data *data = iio_priv(indio_dev);
+	u8 buf[TLE493D_DATA_LEN];
+	struct {
+		s16 magn[3];
+		u16 temp;
+		aligned_s64 timestamp;
+	} scan = { };
+	int ret;
+
+	ret = tle493d_measure_locked(data, buf);
+	if (ret)
+		goto out;
+
+	scan.magn[0] = tle493d_get_channel_data(buf, TLE493D_AXIS_X);
+	scan.magn[1] = tle493d_get_channel_data(buf, TLE493D_AXIS_Y);
+	scan.magn[2] = tle493d_get_channel_data(buf, TLE493D_AXIS_Z);
+	scan.temp = tle493d_get_channel_data(buf, TLE493D_TEMPERATURE);
+
+	iio_push_to_buffers_with_ts(indio_dev, &scan, sizeof(scan), pf->timestamp);
+
+out:
+	iio_trigger_notify_done(indio_dev->trig);
+
+	return IRQ_HANDLED;
+}
+
+#define TLE493D_AXIS_CHANNEL(axis)					\
+	{								\
+		.type = IIO_MAGN,					\
+		.modified = 1,						\
+		.channel2 = IIO_MOD_##axis,				\
+		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),		\
+		.info_mask_shared_by_type = BIT(IIO_CHAN_INFO_SCALE),	\
+		.address = TLE493D_AXIS_##axis,				\
+		.scan_index = TLE493D_AXIS_##axis,			\
+		.scan_type = {						\
+			.sign = 's',					\
+			.realbits = 12,					\
+			.storagebits = 16,				\
+			.endianness = IIO_CPU,				\
+		},							\
+	}
+
+static const struct iio_chan_spec tle493d_channels[] = {
+	TLE493D_AXIS_CHANNEL(X),
+	TLE493D_AXIS_CHANNEL(Y),
+	TLE493D_AXIS_CHANNEL(Z),
+	{
+		.type = IIO_TEMP,
+		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW) |
+				      BIT(IIO_CHAN_INFO_SCALE) |
+				      BIT(IIO_CHAN_INFO_OFFSET),
+		.address = TLE493D_TEMPERATURE,
+		.scan_index = TLE493D_TEMPERATURE,
+		.scan_type = {
+			.sign = 'u',
+			.realbits = 12,
+			.storagebits = 16,
+			.endianness = IIO_CPU,
+		},
+	},
+	IIO_CHAN_SOFT_TIMESTAMP(4),
+};
+
+static const unsigned long tle493d_scan_masks[] = {
+	BIT(TLE493D_AXIS_X) | BIT(TLE493D_AXIS_Y) | BIT(TLE493D_AXIS_Z) |
+	BIT(TLE493D_TEMPERATURE),
+	0
+};
+
+static const struct iio_info tle493d_info = {
+	.read_raw = tle493d_read_raw,
+};
+
+/*
+ * The reset sequence is four separate frames whose first bytes are 0xff,
+ * 0xff, 0x00 and 0x00, i.e. SMBus Quick reads from address 0x7f followed by
+ * Quick writes to address 0x00, the general call address. Each byte is sent
+ * twice so that the reset still works if an unexpected /INT pulse occurs
+ * during the sequence. It also frees SDA if the sensor was stopped in the
+ * middle of a transfer.
+ *
+ * Adapters without Quick support cannot send the sequence, so the reset is
+ * skipped on those. The bus is locked so that no other transfer can come
+ * between the frames.
+ */
+static void tle493d_reset(struct tle493d_data *data)
+{
+	struct i2c_adapter *adap = data->client->adapter;
+
+	if (!i2c_check_functionality(adap, I2C_FUNC_SMBUS_QUICK)) {
+		dev_dbg(&data->client->dev, "adapter cannot send the reset sequence\n");
+		return;
+	}
+
+	i2c_lock_bus(adap, I2C_LOCK_SEGMENT);
+
+	/* The reset frames are not acknowledged, so ignore the return values */
+	for (unsigned int i = 0; i < 2; i++)
+		__i2c_smbus_xfer(adap, 0x7f, 0, I2C_SMBUS_READ, 0,
+				 I2C_SMBUS_QUICK, NULL);
+	for (unsigned int i = 0; i < 2; i++)
+		__i2c_smbus_xfer(adap, 0x00, 0, I2C_SMBUS_WRITE, 0,
+				 I2C_SMBUS_QUICK, NULL);
+
+	i2c_unlock_bus(adap, I2C_LOCK_SEGMENT);
+
+	fsleep(TLE493D_RESET_DELAY_US);
+}
+
+static int tle493d_init(struct tle493d_data *data, unsigned int iicadr)
+{
+	struct device *dev = &data->client->dev;
+	unsigned int hwv, id;
+	u8 mod1;
+	int ret;
+
+	/*
+	 * After reset the sensor uses a 2-byte read protocol which plain I2C
+	 * reads cannot handle, so MOD1 has to be written before any read. MOD2
+	 * is not known yet and FP is computed with its reset value, PRD = 0.
+	 * Clock stretching and the interrupt are disabled because /INT shares
+	 * the SCL pin.
+	 *
+	 * Every MOD1 write also sets IICadr, which selects the address the
+	 * sensor responds on, so it must match the address the device is
+	 * already on or the sensor moves to another address.
+	 */
+	mod1 = FIELD_PREP(TLE493D_MOD1_MODE, TLE493D_MOD1_MODE_MASTER) |
+	       FIELD_PREP(TLE493D_MOD1_IICADR, iicadr) |
+	       TLE493D_MOD1_PR | TLE493D_MOD1_CA | TLE493D_MOD1_INT;
+	ret = tle493d_write(data, TLE493D_REG_MOD1, mod1, 0);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to write MOD1\n");
+
+	ret = tle493d_read(data, data->regs, TLE493D_NUM_REGS);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to read registers\n");
+
+	hwv = FIELD_GET(TLE493D_VER_HWV, data->regs[TLE493D_REG_VER]);
+	if (hwv != TLE493D_VER_HWV_B21)
+		dev_info(dev, "unknown hardware version %u\n", hwv);
+
+	id = FIELD_GET(TLE493D_TEMP2_ID, data->regs[TLE493D_REG_TEMP2]);
+	if (id != iicadr)
+		dev_info(dev, "unexpected ID %u, expected %u\n", id, iicadr);
+
+	/*
+	 * Full range, temperature and Bz enabled, no trigger via Config. This
+	 * also sets a valid CP, which is not the case after reset.
+	 */
+	ret = tle493d_write(data, TLE493D_REG_CONFIG, 0, 0);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to write Config\n");
+
+	return 0;
+}
+
+static int tle493d_probe(struct i2c_client *client)
+{
+	struct device *dev = &client->dev;
+	struct tle493d_data *data;
+	struct iio_dev *indio_dev;
+	unsigned int iicadr;
+	int ret;
+
+	if (!i2c_check_functionality(client->adapter, I2C_FUNC_I2C))
+		return dev_err_probe(dev, -EOPNOTSUPP, "plain I2C transfers not supported\n");
+
+	/* Unable to support other addresses, see tle493d_init() */
+	for (iicadr = 0; iicadr < ARRAY_SIZE(tle493d_i2c_addrs); iicadr++) {
+		if (client->addr == tle493d_i2c_addrs[iicadr])
+			break;
+	}
+	if (iicadr == ARRAY_SIZE(tle493d_i2c_addrs))
+		return dev_err_probe(dev, -EINVAL, "unsupported I2C address 0x%02x\n",
+				     client->addr);
+
+	indio_dev = devm_iio_device_alloc(dev, sizeof(*data));
+	if (!indio_dev)
+		return -ENOMEM;
+
+	data = iio_priv(indio_dev);
+	data->client = client;
+
+	ret = devm_mutex_init(dev, &data->lock);
+	if (ret)
+		return ret;
+
+	ret = devm_regulator_get_enable(dev, "vdd");
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to enable vdd regulator\n");
+
+	tle493d_reset(data);
+
+	ret = tle493d_init(data, iicadr);
+	if (ret)
+		return ret;
+
+	indio_dev->name = "tle493d";
+	indio_dev->info = &tle493d_info;
+	indio_dev->modes = INDIO_DIRECT_MODE;
+	indio_dev->channels = tle493d_channels;
+	indio_dev->num_channels = ARRAY_SIZE(tle493d_channels);
+	indio_dev->available_scan_masks = tle493d_scan_masks;
+
+	ret = devm_iio_triggered_buffer_setup(dev, indio_dev,
+					      iio_pollfunc_store_time,
+					      tle493d_trigger_handler, NULL);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to set up triggered buffer\n");
+
+	return devm_iio_device_register(dev, indio_dev);
+}
+
+static const struct i2c_device_id tle493d_id[] = {
+	{ .name = "tle493d-w2b6" },
+	{ }
+};
+MODULE_DEVICE_TABLE(i2c, tle493d_id);
+
+static const struct of_device_id tle493d_of_match[] = {
+	{ .compatible = "infineon,tle493d-w2b6" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, tle493d_of_match);
+
+static struct i2c_driver tle493d_driver = {
+	.driver = {
+		.name = "tle493d",
+		.of_match_table = tle493d_of_match,
+	},
+	.probe = tle493d_probe,
+	.id_table = tle493d_id,
+};
+module_i2c_driver(tle493d_driver);
+
+MODULE_LICENSE("GPL");
+MODULE_DESCRIPTION("Infineon TLE493D-W2B6 3D Magnetic Sensor driver");
+MODULE_AUTHOR("Viral Patel <viral8854@gmail.com>");

-- 
2.43.0

