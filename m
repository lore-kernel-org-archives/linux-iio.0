Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948376;
	b=aqS3j/QRqjydbUeNATY459MfcXA/Tsh6qDXJQ4qmtVjpsOSKqwjb205+5XceDtmVKBK7
	 EPQR/elbs8swlCe/xiyUrUYz0tHmz7XtHcHa9tqGOrw3oY3xH3fwsVp4/XyC/7Iypg1r3
	 tqialj9FAfHBYPkIfXT2AR9hN9wyy3k28YPUGv/H+TfX8/GXaTQ5i/JpyVRPD2IfOcbrR
	 tsDxMhobAjFIpvLn5khScA39JrfsUtlfwQhS9zGwSevxxTPDgxMTWiHaJjSgbX+a5B1vv
	 ynzXTKkS+/7W3Xr8rhhsQGvSt6ghWZtsg9C4LokTSy0DsUOYbEMUflrzqQcIzYfUuxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948376;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=0EJm+d6qde0OsLzBFR0VK0kn6KNIl+44qw5FgXuJA2k=;
	b=b6O+5Zr1PRmE9o8VRHUz18LpPo2dp3g5zDlgjN2zQQ55RE3MSvMTcDM3mARGyycb5npi
	 41DBIhJ+vVX/cuibmfTldWpWY8Y9mpiIa0GYjYrew2X82Vg9oJUNQea/xotgIydmk43W0
	 Ewus1hENzWWTMU9qe7Zy6jdls/yK5TP0dGQg6jC5txpCcOf77/tb6KIyOdu5cYuWR71tz
	 TDSI6Dngn9+b/CibHynubGCpBQKu5M43HneEzTMZyEXA3YeeQqvDlvT0qkuoEZeKoU5Bh
	 MjuMocxNCWKVAUjdIy5R0fn6kLCQDC+yzWgn1M77KCrH7YI7oTpQj8SxiiW7wtEFobQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b=Pu42VIOp;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=JUFZBaBk;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D3A606A333
	for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 14:06:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84D3A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b=Pu42VIOp;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=JUFZBaBk
DKIM-Signature: a=rsa-sha256; b=Pu42VIOp6QuwuZ16F6R1Le7/MtYv5AR5UY/pw+3ToWNb8qEci1LdtUah/V+8nDeH/ABwmMGSptdz0LXUjRj6PPzccZbh/pU9qr6P3kwQK9PbzKpX0snERWvw7WElu71x7+QFUA8tSKjeE5gXJyxD3iV88YxuxoAvZe+Rh12HDxHTiyoQsz6fKN77LHOZtzhleFpXoaVaaI8zDHq8fQVacmzhdwrZMnLDBCrZ6RfWO7sZJHAcy1YzNWtlRLb0WW+P+J2787ckIyyxguR5jpXcrrCf2Yaflgayd5Crk+OSrHRykR3CMHp/LsvmAXQLUPXu/qPcF5n5Cmy1wQoXJhZZqA==; s=purelymail3; d=jakkapong.dev; v=1; bh=BIKAk98qcGlJM+PcuwVX1NrqQjlQ+2B6qRHgRf1NVB8=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=JUFZBaBkpfMx+FpDj6t1CNXIPaFlWEENCq/OI+vzo+0/YZMFUOhpkPp/ZDbNpv0HKKM6lCenLfjipaRUWD0D2fuQwW78+1tD7wASw8AqoVDuAKa30UlliD4NZH7/cmyaI1J3ESDFjm8CsrG3WuVjeKfFklCQvn5MiVgQdar2WWvSBTRQhIdScOUiPe4kyg6K6fODMmAm88vyw+U326tVi/yX5ea2ZdnE1IOldavrM5uxq9uDUEZjqfywTeRKCauYvjD80J4yIGEsd1siEXA+cpSVdIHpw+rgrhK192afyhKOJlQj3e7rkY51IvcFneKMvfJrCk/qYNHQFVafgTLCRg==; s=purelymail3; d=purelymail.com; v=1; bh=BIKAk98qcGlJM+PcuwVX1NrqQjlQ+2B6qRHgRf1NVB8=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1372837456;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 22 Dec 2026 14:05:53 +0000 (UTC)
From: Jakkapong Saksrisuwan <me@jakkapong.dev>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	Jakkapong Saksrisuwan <me@jakkapong.dev>
Subject: [PATCH 2/2] iio: magnetometer: Add Bosch BMM350 driver
Date: Tue, 22 Dec 2026 21:04:46 +0700
Message-ID: <893553c2247f0de388dc73965b76af5e66c047ee.1797947225.git.me@jakkapong.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1797947225.git.me@jakkapong.dev>
References: <cover.1797947225.git.me@jakkapong.dev>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

Add a driver for the Bosch BMM350 three-axis magnetometer on I2C.

An I2C read of this chip returns two dummy bytes before the data, so the
registers are accessed through regmap with a small custom bus, as the bmi32=
3
driver does. The driver reads the factory calibration from the OTP at probe
and applies the offset, sensitivity, temperature and cross-axis
compensation with the same fixed-point arithmetic as the Bosch SensorAPI
v1.10.0, so the result matches the vendor reference. The OTP layout and the
arithmetic are not in the datasheet, which is why the file is licensed
GPL-2.0-only OR BSD-3-Clause and keeps the Bosch copyright.

This first version supports direct reads of the X, Y and Z axes at a fixed
output data rate of 100 Hz with two-sample averaging. The VDD and VDDIO
supplies are enabled at probe, and the chip is put into suspend on removal
and on system suspend. The interrupt pin, buffered capture, events and a
temperature channel are not supported yet.

Datasheet: https://www.bosch-sensortec.com/media/boschsensortec/downloads/d=
atasheets/bst-bmm350-ds001.pdf
Signed-off-by: Jakkapong Saksrisuwan <me@jakkapong.dev>
---

Notes:
    AI assistance: a local model (nemochonk-nano, run through the pi agent)
    wrote the first draft of the driver. Claude reviewed it, rewrote parts =
of
    it (regmap bus, compensation helpers, init sequence, Kconfig) and draft=
ed
    the commit message. The author tested it on hardware and compared it wi=
th
    Bosch reference and review logics and readability.

 drivers/iio/magnetometer/Kconfig  |  11 +
 drivers/iio/magnetometer/Makefile |   1 +
 drivers/iio/magnetometer/bmm350.c | 899 ++++++++++++++++++++++++++++++
 3 files changed, 911 insertions(+)
 create mode 100644 drivers/iio/magnetometer/bmm350.c

diff --git a/drivers/iio/magnetometer/Kconfig b/drivers/iio/magnetometer/Kc=
onfig
index bc26fc4d78e27..84847b98ca8ad 100644
--- a/drivers/iio/magnetometer/Kconfig
+++ b/drivers/iio/magnetometer/Kconfig
@@ -106,6 +106,17 @@ config BMC150_MAGN_SPI
 =09  To compile this driver as a module, choose M here: the module will be
 =09  called bmc150_magn_spi.
=20
+config BMM350
+=09tristate "Bosch BMM350 magnetometer"
+=09depends on I2C
+=09select REGMAP
+=09help
+=09  Say yes here to build support for the Bosch BMM350 three-axis
+=09  magnetometer with an I2C interface.
+
+=09  To compile this driver as a module, choose M here: the module will be
+=09  called bmm350.
+
 config MAG3110
 =09tristate "Freescale MAG3110 3-Axis Magnetometer"
 =09depends on I2C
diff --git a/drivers/iio/magnetometer/Makefile b/drivers/iio/magnetometer/M=
akefile
index 31df6a49459c6..4bfc57ef87042 100644
--- a/drivers/iio/magnetometer/Makefile
+++ b/drivers/iio/magnetometer/Makefile
@@ -11,6 +11,7 @@ obj-$(CONFIG_ALS31300)=09+=3D als31300.o
 obj-$(CONFIG_BMC150_MAGN) +=3D bmc150_magn.o
 obj-$(CONFIG_BMC150_MAGN_I2C) +=3D bmc150_magn_i2c.o
 obj-$(CONFIG_BMC150_MAGN_SPI) +=3D bmc150_magn_spi.o
+obj-$(CONFIG_BMM350) +=3D bmm350.o
=20
 obj-$(CONFIG_MAG3110)=09+=3D mag3110.o
 obj-$(CONFIG_HID_SENSOR_MAGNETOMETER_3D) +=3D hid-sensor-magn-3d.o
diff --git a/drivers/iio/magnetometer/bmm350.c b/drivers/iio/magnetometer/b=
mm350.c
new file mode 100644
index 0000000000000..d83e9d08c8130
--- /dev/null
+++ b/drivers/iio/magnetometer/bmm350.c
@@ -0,0 +1,899 @@
+// SPDX-License-Identifier: GPL-2.0-only OR BSD-3-Clause
+/*
+ * Bosch BMM350 three-axis magnetometer driver
+ *
+ * Copyright (c) 2025 Bosch Sensortec GmbH. All rights reserved.
+ *
+ * Redistribution and use in source and binary forms, with or without
+ * modification, are permitted provided that the following conditions are =
met:
+ *
+ * 1. Redistributions of source code must retain the above copyright
+ *    notice, this list of conditions and the following disclaimer.
+ * 2. Redistributions in binary form must reproduce the above copyright
+ *    notice, this list of conditions and the following disclaimer in the
+ *    documentation and/or other materials provided with the distribution.
+ * 3. Neither the name of the copyright holder nor the names of its
+ *    contributors may be used to endorse or promote products derived from
+ *    this software without specific prior written permission.
+ *
+ * THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS
+ * "AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT
+ * LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS
+ * FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE
+ * COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT,
+ * INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES
+ * (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
+ * SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION)
+ * HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT,
+ * STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING
+ * IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE
+ * POSSIBILITY OF SUCH DAMAGE.
+ *
+ * The initialization and compensation algorithms are based on Bosch
+ * BMM350 SensorAPI v1.10.0.
+ */
+
+/*
+ * Limitations of this version:
+ * - Direct mode only. This driver does not use the data-ready interrupt;
+ *   there is no triggered buffer and no event support.
+ * - Without data-ready, a read cannot tell whether the chip has converted=
 a
+ *   new sample since the previous read; it returns the most recent result=
.
+ * - Each of the X, Y and Z attributes triggers its own burst read.
+ * - Output data rate and averaging are fixed at probe time (100 Hz, 2 sam=
ples).
+ */
+
+#include <linux/array_size.h>
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/cleanup.h>
+#include <linux/delay.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/errno.h>
+#include <linux/i2c.h>
+#include <linux/iio/iio.h>
+#include <linux/limits.h>
+#include <linux/math64.h>
+#include <linux/mod_devicetable.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/pm.h>
+#include <linux/regmap.h>
+#include <linux/regulator/consumer.h>
+#include <linux/string.h>
+#include <linux/types.h>
+#include <linux/unaligned.h>
+
+#define BMM350_REG_CHIP_ID=09=090x00
+#define BMM350_REG_PMU_CMD_AGGR_SET=090x04
+#define BMM350_REG_PMU_CMD_AXIS_EN=090x05
+#define BMM350_REG_PMU_CMD=09=090x06
+#define BMM350_REG_PMU_CMD_STATUS_0=090x07
+#define BMM350_REG_MAG_X_XLSB=09=090x31
+#define BMM350_REG_OTP_CMD_REG=09=090x50
+#define BMM350_REG_OTP_DATA_MSB_REG=090x52
+#define BMM350_REG_OTP_DATA_LSB_REG=090x53
+#define BMM350_REG_OTP_STATUS_REG=090x55
+#define BMM350_REG_CMD=09=09=090x7e
+
+#define BMM350_CHIP_ID=09=09=090x33
+#define BMM350_DUMMY_BYTES=09=092
+#define BMM350_MAX_DATA_LEN=09=0912
+
+#define BMM350_PMU_CMD_SUS=09=090x00
+#define BMM350_PMU_CMD_NM=09=090x01
+#define BMM350_PMU_CMD_FGR=09=090x05
+#define BMM350_PMU_CMD_BR=09=090x07
+#define BMM350_PMU_STATUS_NORMAL=09BIT(3)
+/* Bits 7:5 report the last PMU command (pmu_cmd_val in the register map).=
 */
+#define BMM350_PMU_STATUS_CMD_MASK=09GENMASK(7, 5)
+
+#define BMM350_CMD_SOFTRESET=09=090xb6
+#define BMM350_OTP_CMD_DIR_READ=09=090x20
+#define BMM350_OTP_CMD_PWR_OFF_OTP=090x80
+#define BMM350_OTP_WORD_ADDR_MASK=09GENMASK(4, 0)
+#define BMM350_OTP_STATUS_ERROR_MASK=09GENMASK(7, 5)
+#define BMM350_OTP_STATUS_CMD_DONE=09BIT(0)
+#define BMM350_OTP_DATA_LENGTH=09=0932
+
+/* OTP field masks used by bmm350_update_comp(). */
+#define BMM350_OTP_LOW_BYTE_MASK=09GENMASK(7, 0)
+#define BMM350_OTP_HIGH_BYTE_MASK=09GENMASK(15, 8)
+#define BMM350_OTP_OFFSET_X_LOW_MASK=09GENMASK(11, 0)
+#define BMM350_OTP_OFFSET_X_HIGH_MASK=09GENMASK(15, 12)
+#define BMM350_OTP_OFFSET_Y_HIGH_MASK=09GENMASK(11, 8)
+
+#define BMM350_AVG_MASK=09=09=09GENMASK(5, 4)
+#define BMM350_ODR_MASK=09=09=09GENMASK(3, 0)
+#define BMM350_AVG_2=09=09=090x01
+#define BMM350_ODR_400HZ=09=090x02
+#define BMM350_ODR_100HZ=09=090x04
+#define BMM350_ODR_1_5625HZ=09=090x0a
+#define BMM350_AXIS_EN_ALL=09=09GENMASK(2, 0)
+
+#define BMM350_Q16_ONE=09=09=09((s64)BIT_ULL(16))
+
+/*
+ * Raw sample to Q16 factors. They are stored x4, as in the Bosch fixed-po=
int
+ * API, so the product is shifted right by 2 afterwards.
+ */
+#define BMM350_Q16_XY_X4=09=090x073d
+#define BMM350_Q16_Z_X4=09=09=090x0759
+#define BMM350_Q16_TEMP_X4=09=090x0101
+
+/* OTP coefficient scales, as Q16 reciprocals (1/n). */
+#define BMM350_Q16_RECIP_5=09=090x3333
+#define BMM350_Q16_RECIP_32=09=090x0800
+#define BMM350_Q16_RECIP_256=09=090x0100
+#define BMM350_Q16_RECIP_512=09=090x0080
+#define BMM350_Q16_RECIP_800=09=090x0052
+#define BMM350_Q16_RECIP_16384=09=090x0004
+
+/* 25.49 degrees C, subtracted from the converted temperature. */
+#define BMM350_Q16_TEMP_BIAS=09=090x197d70
+/* Base of the reference temperature T0, in degrees C. */
+#define BMM350_T0_BASE=09=09=0923
+#define BMM350_UT_TO_NT=09=09=091000
+
+/*
+ * OTP layout, from the Bosch SensorAPI v1.10.0 (the datasheet does not
+ * document it). Most 16-bit words hold two 8-bit coefficients, picked wit=
h
+ * BMM350_OTP_LOW_BYTE_MASK and BMM350_OTP_HIGH_BYTE_MASK.
+ */
+#define BMM350_OTP_WORD_TEMP=09=090x0d=09/* low: T offset, high: T sens */
+#define BMM350_OTP_WORD_OFFSET_X=090x0e=09/* 11:0 offset X, 15:12 offset Y=
 [11:8] */
+#define BMM350_OTP_WORD_OFFSET_Y=090x0f=09/* low: offset Y [7:0], 11:8 off=
set Z [11:8] */
+#define BMM350_OTP_WORD_OFFSET_Z_SENS_X=090x10=09/* low: offset Z [7:0], h=
igh: sens X */
+#define BMM350_OTP_WORD_SENS_Y_Z=090x11=09/* low: sens Y, high: sens Z */
+#define BMM350_OTP_WORD_TCO_TCS_X=090x12=09/* low: TCO, high: TCS */
+#define BMM350_OTP_WORD_TCO_TCS_Y=090x13
+#define BMM350_OTP_WORD_TCO_TCS_Z=090x14
+#define BMM350_OTP_WORD_CROSS_XY_YX=090x15=09/* low: X<-Y, high: Y<-X */
+#define BMM350_OTP_WORD_CROSS_ZX_ZY=090x16=09/* low: Z<-X, high: Z<-Y */
+#define BMM350_OTP_WORD_T0=09=090x18
+
+#define BMM350_OTP_POLL_COUNT=09=09100
+#define BMM350_OTP_POLL_US=09=09300
+
+/*
+ * Delays, in microseconds unless noted. The datasheet gives upper bounds
+ * (normal mode: 70 ms, magnetic reset: 8 ms); the others follow the Bosch
+ * SensorAPI.
+ */
+#define BMM350_POR_DELAY_US=09=093000
+#define BMM350_SOFTRESET_DELAY_US=0924000
+#define BMM350_SUSPEND_DELAY_US=09=096000
+#define BMM350_BR_DELAY_US=09=0920000
+#define BMM350_FGR_DELAY_US=09=0925000
+#define BMM350_NORMAL_DELAY_MS=09=09100
+
+struct bmm350_comp {
+=09s64 offset[3];
+=09s64 sens[3];
+=09s64 tco[3];
+=09s64 tcs[3];
+=09s64 cross[4];=09/* X<-Y, Y<-X, Z<-X, Z<-Y */
+=09s64 t_off;
+=09s64 t_sens;
+=09s64 t0;
+};
+
+struct bmm350_data {
+=09struct i2c_client *client;
+=09struct regmap *regmap;
+=09/* Protects chip access and power-mode changes. */
+=09struct mutex lock;
+=09struct bmm350_comp comp;
+=09/* DMA-safe buffer for I2C reads; keep it last. */
+=09u8 rx_buf[BMM350_MAX_DATA_LEN + BMM350_DUMMY_BYTES] __aligned(IIO_DMA_M=
INALIGN);
+};
+
+static const char * const bmm350_supplies[] =3D { "vdd", "vddio" };
+
+struct bmm350_odr {
+=09int val;
+=09int val2;
+=09u8 reg;
+};
+
+static const struct bmm350_odr bmm350_odrs[] =3D {
+=09{ 400, 0, 0x02 },
+=09{ 200, 0, 0x03 },
+=09{ 100, 0, 0x04 },
+=09{ 50, 0, 0x05 },
+=09{ 25, 0, 0x06 },
+=09{ 12, 500000, 0x07 },
+=09{ 6, 250000, 0x08 },
+=09{ 3, 125000, 0x09 },
+=09{ 1, 562500, 0x0a },
+};
+
+/* Each I2C read returns two dummy bytes before the payload. */
+static int bmm350_regmap_i2c_read(void *context, const void *reg_buf,
+=09=09=09=09  size_t reg_size, void *val_buf, size_t val_size)
+{
+=09struct bmm350_data *data =3D context;
+=09struct i2c_client *client =3D data->client;
+=09struct i2c_msg msgs[2];
+=09int ret;
+
+=09msgs[0].addr =3D client->addr;
+=09msgs[0].flags =3D 0;
+=09msgs[0].len =3D reg_size;
+=09msgs[0].buf =3D (u8 *)reg_buf;
+=09msgs[1].addr =3D client->addr;
+=09msgs[1].flags =3D I2C_M_RD;
+=09msgs[1].len =3D val_size + BMM350_DUMMY_BYTES;
+=09msgs[1].buf =3D data->rx_buf;
+
+=09ret =3D i2c_transfer(client->adapter, msgs, ARRAY_SIZE(msgs));
+=09if (ret < 0)
+=09=09return ret;
+=09if (ret !=3D ARRAY_SIZE(msgs))
+=09=09return -EIO;
+
+=09memcpy(val_buf, data->rx_buf + BMM350_DUMMY_BYTES, val_size);
+=09return 0;
+}
+
+static int bmm350_regmap_i2c_write(void *context, const void *buf, size_t =
count)
+{
+=09struct bmm350_data *data =3D context;
+=09int ret;
+
+=09ret =3D i2c_master_send(data->client, buf, count);
+=09if (ret < 0)
+=09=09return ret;
+=09if ((size_t)ret !=3D count)
+=09=09return -EIO;
+
+=09return 0;
+}
+
+static const struct regmap_bus bmm350_regmap_bus =3D {
+=09.read =3D bmm350_regmap_i2c_read,
+=09.write =3D bmm350_regmap_i2c_write,
+};
+
+static const struct regmap_config bmm350_regmap_config =3D {
+=09.reg_bits =3D 8,
+=09.val_bits =3D 8,
+=09.max_register =3D BMM350_REG_CMD,
+=09.max_raw_read =3D BMM350_MAX_DATA_LEN,
+};
+
+static s64 bmm350_q16_from_int(s64 value)
+{
+=09return value * BMM350_Q16_ONE;
+}
+
+/* Signed Q16.16 multiplication using the kernel's 64x64 helper. */
+static s64 bmm350_q16_mul(s64 a, s64 b)
+{
+=09u64 b_abs =3D b < 0 ? -(u64)b : (u64)b;
+=09s64 result =3D mul_s64_u64_shr(a, b_abs, 16);
+
+=09return b < 0 ? -result : result;
+}
+
+static s64 bmm350_q16_scale(s64 value, s64 scale)
+{
+=09return bmm350_q16_mul(bmm350_q16_from_int(value), scale);
+}
+
+static int bmm350_q16_div(s64 numerator, s64 denominator, s64 *result)
+{
+=09if (!denominator)
+=09=09return -ERANGE;
+
+=09*result =3D div64_s64(numerator * BMM350_Q16_ONE, denominator);
+=09return 0;
+}
+
+static int bmm350_read_otp_word(struct bmm350_data *data, u8 word_addr, u1=
6 *word)
+{
+=09struct regmap *regmap =3D data->regmap;
+=09u8 command =3D BMM350_OTP_CMD_DIR_READ |
+=09=09(word_addr & BMM350_OTP_WORD_ADDR_MASK);
+=09unsigned int status =3D 0, msb, lsb;
+=09int i, ret;
+
+=09ret =3D regmap_write(regmap, BMM350_REG_OTP_CMD_REG, command);
+=09if (ret)
+=09=09return ret;
+
+=09for (i =3D 0; i < BMM350_OTP_POLL_COUNT; i++) {
+=09=09usleep_range(BMM350_OTP_POLL_US, BMM350_OTP_POLL_US + 100);
+=09=09ret =3D regmap_read(regmap, BMM350_REG_OTP_STATUS_REG, &status);
+=09=09if (ret)
+=09=09=09return ret;
+=09=09if (status & BMM350_OTP_STATUS_ERROR_MASK)
+=09=09=09return -EIO;
+=09=09if (status & BMM350_OTP_STATUS_CMD_DONE)
+=09=09=09break;
+=09}
+
+=09if (!(status & BMM350_OTP_STATUS_CMD_DONE))
+=09=09return -ETIMEDOUT;
+
+=09ret =3D regmap_read(regmap, BMM350_REG_OTP_DATA_MSB_REG, &msb);
+=09if (ret)
+=09=09return ret;
+=09ret =3D regmap_read(regmap, BMM350_REG_OTP_DATA_LSB_REG, &lsb);
+=09if (ret)
+=09=09return ret;
+
+=09*word =3D ((u16)msb << 8) | lsb;
+=09return 0;
+}
+
+/* Low or high byte of an OTP word: sign-extend it and scale it to Q16. */
+static s64 bmm350_otp_low(u16 word, s64 scale)
+{
+=09return bmm350_q16_scale(sign_extend32(FIELD_GET(BMM350_OTP_LOW_BYTE_MAS=
K, word), 7),
+=09=09=09=09scale);
+}
+
+static s64 bmm350_otp_high(u16 word, s64 scale)
+{
+=09return bmm350_q16_scale(sign_extend32(FIELD_GET(BMM350_OTP_HIGH_BYTE_MA=
SK, word), 7),
+=09=09=09=09scale);
+}
+
+/* The three 12-bit magnetic offsets are split over three OTP words. */
+static void bmm350_update_offsets(struct bmm350_comp *comp, const u16 *otp=
)
+{
+=09u16 x, y, z;
+
+=09x =3D FIELD_GET(BMM350_OTP_OFFSET_X_LOW_MASK, otp[BMM350_OTP_WORD_OFFSE=
T_X]);
+=09y =3D (FIELD_GET(BMM350_OTP_OFFSET_X_HIGH_MASK,
+=09=09       otp[BMM350_OTP_WORD_OFFSET_X]) << 8) +
+=09    FIELD_GET(BMM350_OTP_LOW_BYTE_MASK, otp[BMM350_OTP_WORD_OFFSET_Y]);
+=09z =3D (FIELD_GET(BMM350_OTP_OFFSET_Y_HIGH_MASK,
+=09=09       otp[BMM350_OTP_WORD_OFFSET_Y]) << 8) +
+=09    FIELD_GET(BMM350_OTP_LOW_BYTE_MASK,
+=09=09      otp[BMM350_OTP_WORD_OFFSET_Z_SENS_X]);
+
+=09comp->offset[0] =3D bmm350_q16_from_int(sign_extend32(x, 11));
+=09comp->offset[1] =3D bmm350_q16_from_int(sign_extend32(y, 11));
+=09comp->offset[2] =3D bmm350_q16_from_int(sign_extend32(z, 11));
+}
+
+static void bmm350_update_comp(struct bmm350_data *data, const u16 *otp)
+{
+=09static const u8 tc_words[3] =3D {
+=09=09BMM350_OTP_WORD_TCO_TCS_X,
+=09=09BMM350_OTP_WORD_TCO_TCS_Y,
+=09=09BMM350_OTP_WORD_TCO_TCS_Z,
+=09};
+=09struct bmm350_comp *comp =3D &data->comp;
+=09int i;
+
+=09bmm350_update_offsets(comp, otp);
+
+=09comp->t_off =3D bmm350_otp_low(otp[BMM350_OTP_WORD_TEMP], BMM350_Q16_RE=
CIP_5);
+=09comp->t_sens =3D bmm350_otp_high(otp[BMM350_OTP_WORD_TEMP], BMM350_Q16_=
RECIP_512);
+=09comp->t0 =3D bmm350_q16_scale(sign_extend32(otp[BMM350_OTP_WORD_T0], 15=
),
+=09=09=09=09    BMM350_Q16_RECIP_512) +
+=09=09   bmm350_q16_from_int(BMM350_T0_BASE);
+
+=09comp->sens[0] =3D bmm350_otp_high(otp[BMM350_OTP_WORD_OFFSET_Z_SENS_X],
+=09=09=09=09=09BMM350_Q16_RECIP_256);
+=09comp->sens[1] =3D bmm350_otp_low(otp[BMM350_OTP_WORD_SENS_Y_Z],
+=09=09=09=09       BMM350_Q16_RECIP_256);
+=09comp->sens[2] =3D bmm350_otp_high(otp[BMM350_OTP_WORD_SENS_Y_Z],
+=09=09=09=09=09BMM350_Q16_RECIP_256);
+
+=09for (i =3D 0; i < 3; i++) {
+=09=09comp->tco[i] =3D bmm350_otp_low(otp[tc_words[i]], BMM350_Q16_RECIP_3=
2);
+=09=09comp->tcs[i] =3D bmm350_otp_high(otp[tc_words[i]], BMM350_Q16_RECIP_=
16384);
+=09}
+
+=09comp->cross[0] =3D bmm350_otp_low(otp[BMM350_OTP_WORD_CROSS_XY_YX],
+=09=09=09=09=09BMM350_Q16_RECIP_800);
+=09comp->cross[1] =3D bmm350_otp_high(otp[BMM350_OTP_WORD_CROSS_XY_YX],
+=09=09=09=09=09 BMM350_Q16_RECIP_800);
+=09comp->cross[2] =3D bmm350_otp_low(otp[BMM350_OTP_WORD_CROSS_ZX_ZY],
+=09=09=09=09=09BMM350_Q16_RECIP_800);
+=09comp->cross[3] =3D bmm350_otp_high(otp[BMM350_OTP_WORD_CROSS_ZX_ZY],
+=09=09=09=09=09 BMM350_Q16_RECIP_800);
+}
+
+static int bmm350_load_otp(struct bmm350_data *data)
+{
+=09u16 otp[BMM350_OTP_DATA_LENGTH];
+=09int i, ret;
+
+=09for (i =3D 0; i < BMM350_OTP_DATA_LENGTH; i++) {
+=09=09ret =3D bmm350_read_otp_word(data, i, &otp[i]);
+=09=09if (ret)
+=09=09=09return ret;
+=09}
+
+=09bmm350_update_comp(data, otp);
+
+=09/* The boot phase ends by writing PWR_OFF_OTP (datasheet, OTP chapter).=
 */
+=09return regmap_write(data->regmap, BMM350_REG_OTP_CMD_REG,
+=09=09=09    BMM350_OTP_CMD_PWR_OFF_OTP);
+}
+
+/* Send a PMU command, wait, and check that the chip reports it back. */
+static int bmm350_pmu_cmd(struct bmm350_data *data, unsigned int cmd,
+=09=09=09  unsigned int delay_us)
+{
+=09unsigned int status;
+=09int ret;
+
+=09ret =3D regmap_write(data->regmap, BMM350_REG_PMU_CMD, cmd);
+=09if (ret)
+=09=09return ret;
+
+=09fsleep(delay_us);
+=09ret =3D regmap_read(data->regmap, BMM350_REG_PMU_CMD_STATUS_0, &status)=
;
+=09if (ret)
+=09=09return ret;
+
+=09return FIELD_GET(BMM350_PMU_STATUS_CMD_MASK, status) =3D=3D cmd ? 0 : -=
EIO;
+}
+
+static int bmm350_set_suspend(struct bmm350_data *data)
+{
+=09int ret;
+
+=09ret =3D regmap_write(data->regmap, BMM350_REG_PMU_CMD, BMM350_PMU_CMD_S=
US);
+=09if (ret)
+=09=09return ret;
+
+=09fsleep(BMM350_SUSPEND_DELAY_US);
+=09return 0;
+}
+
+static int bmm350_set_normal(struct bmm350_data *data)
+{
+=09unsigned int status;
+=09int ret;
+
+=09ret =3D regmap_write(data->regmap, BMM350_REG_PMU_CMD, BMM350_PMU_CMD_N=
M);
+=09if (ret)
+=09=09return ret;
+
+=09msleep(BMM350_NORMAL_DELAY_MS);
+=09ret =3D regmap_read(data->regmap, BMM350_REG_PMU_CMD_STATUS_0, &status)=
;
+=09if (ret)
+=09=09return ret;
+
+=09return status & BMM350_PMU_STATUS_NORMAL ? 0 : -EIO;
+}
+
+/* Bit reset, then flux-guide reset, from suspend mode. */
+static int bmm350_magnetic_reset(struct bmm350_data *data)
+{
+=09unsigned int status;
+=09int ret;
+
+=09ret =3D regmap_read(data->regmap, BMM350_REG_PMU_CMD_STATUS_0, &status)=
;
+=09if (ret)
+=09=09return ret;
+
+=09if (status & BMM350_PMU_STATUS_NORMAL) {
+=09=09ret =3D bmm350_set_suspend(data);
+=09=09if (ret)
+=09=09=09return ret;
+=09}
+
+=09ret =3D bmm350_pmu_cmd(data, BMM350_PMU_CMD_BR, BMM350_BR_DELAY_US);
+=09if (ret)
+=09=09return ret;
+
+=09return bmm350_pmu_cmd(data, BMM350_PMU_CMD_FGR, BMM350_FGR_DELAY_US);
+}
+
+static int bmm350_soft_reset(struct bmm350_data *data)
+{
+=09unsigned int chip_id;
+=09int ret;
+
+=09/* The vendor API waits 3 ms after POR before soft resetting. */
+=09fsleep(BMM350_POR_DELAY_US);
+
+=09/* A soft reset makes OTP accessible again after a previous probe. */
+=09ret =3D regmap_write(data->regmap, BMM350_REG_CMD, BMM350_CMD_SOFTRESET=
);
+=09if (ret)
+=09=09return ret;
+
+=09fsleep(BMM350_SOFTRESET_DELAY_US);
+=09ret =3D regmap_read(data->regmap, BMM350_REG_CHIP_ID, &chip_id);
+=09if (ret)
+=09=09return ret;
+
+=09return chip_id =3D=3D BMM350_CHIP_ID ? 0 : -ENODEV;
+}
+
+/* 100 Hz, two-sample averaging, and all three axes. */
+static int bmm350_configure(struct bmm350_data *data)
+{
+=09int ret;
+
+=09ret =3D regmap_write(data->regmap, BMM350_REG_PMU_CMD_AGGR_SET,
+=09=09=09   FIELD_PREP(BMM350_AVG_MASK, BMM350_AVG_2) |
+=09=09=09   FIELD_PREP(BMM350_ODR_MASK, BMM350_ODR_100HZ));
+=09if (ret)
+=09=09return ret;
+
+=09return regmap_write(data->regmap, BMM350_REG_PMU_CMD_AXIS_EN,
+=09=09=09    BMM350_AXIS_EN_ALL);
+}
+
+static int bmm350_init(struct bmm350_data *data)
+{
+=09int ret;
+
+=09ret =3D bmm350_soft_reset(data);
+=09if (ret)
+=09=09return ret;
+
+=09ret =3D bmm350_load_otp(data);
+=09if (ret)
+=09=09return ret;
+
+=09ret =3D bmm350_magnetic_reset(data);
+=09if (ret)
+=09=09return ret;
+
+=09ret =3D bmm350_configure(data);
+=09if (ret)
+=09=09return ret;
+
+=09return bmm350_set_normal(data);
+}
+
+/* Raw sample to Q16 (uT or degrees C); the factors are stored x4. */
+static s64 bmm350_raw_to_q16(s32 raw, s64 factor)
+{
+=09return bmm350_q16_mul(bmm350_q16_from_int(raw), factor) >> 2;
+}
+
+/* Temperature in degrees C, Q16. */
+static s64 bmm350_comp_temp(const struct bmm350_comp *comp, s32 raw)
+{
+=09s64 temp =3D bmm350_raw_to_q16(raw, BMM350_Q16_TEMP_X4) - BMM350_Q16_TE=
MP_BIAS;
+
+=09return bmm350_q16_mul(BMM350_Q16_ONE + comp->t_sens, temp) + comp->t_of=
f;
+}
+
+/*
+ * Sensitivity, offset and temperature compensation of one axis:
+ *   out =3D (in * (1 + sens) + offset + tco * dT) / (1 + tcs * dT)
+ * where dT is the temperature minus T0. All values are Q16 uT.
+ */
+static int bmm350_comp_axis(const struct bmm350_comp *comp, int axis,
+=09=09=09    s64 in, s64 temp, s64 *out)
+{
+=09s64 delta_t =3D temp - comp->t0;
+=09s64 val, denominator;
+
+=09val =3D bmm350_q16_mul(in, BMM350_Q16_ONE + comp->sens[axis]) +
+=09      comp->offset[axis];
+=09val +=3D bmm350_q16_mul(comp->tco[axis], delta_t);
+=09denominator =3D BMM350_Q16_ONE + bmm350_q16_mul(comp->tcs[axis], delta_=
t);
+
+=09return bmm350_q16_div(val, denominator, out);
+}
+
+/*
+ * Remove the coupling between the axes (c =3D comp->cross, in the order X=
<-Y,
+ * Y<-X, Z<-X, Z<-Y), with d =3D 1 - c[1] * c[0]:
+ *   x =3D (in[0] - c[0] * in[1]) / d
+ *   y =3D (in[1] - c[1] * in[0]) / d
+ *   z =3D (in[0] * (c[1] * c[3] - c[2]) - in[1] * (c[3] - c[0] * c[2])) /=
 d + in[2]
+ */
+static int bmm350_comp_cross(const struct bmm350_comp *comp, const s64 in[=
3],
+=09=09=09     s64 out[3])
+{
+=09const s64 *c =3D comp->cross;
+=09s64 denominator, numerator;
+=09int ret;
+
+=09denominator =3D BMM350_Q16_ONE - bmm350_q16_mul(c[1], c[0]);
+
+=09ret =3D bmm350_q16_div(in[0] - bmm350_q16_mul(c[0], in[1]),
+=09=09=09     denominator, &out[0]);
+=09if (ret)
+=09=09return ret;
+=09ret =3D bmm350_q16_div(in[1] - bmm350_q16_mul(c[1], in[0]),
+=09=09=09     denominator, &out[1]);
+=09if (ret)
+=09=09return ret;
+
+=09numerator =3D bmm350_q16_mul(in[0], bmm350_q16_mul(c[1], c[3]) - c[2]) =
-
+=09=09    bmm350_q16_mul(in[1], c[3] - bmm350_q16_mul(c[0], c[2]));
+=09ret =3D bmm350_q16_div(numerator, denominator, &out[2]);
+=09if (ret)
+=09=09return ret;
+=09out[2] +=3D in[2];
+
+=09return 0;
+}
+
+/* Three little-endian signed 24-bit values each for X, Y, Z and temperatu=
re. */
+static void bmm350_decode_raw(const u8 *buf, s32 raw[4])
+{
+=09int i;
+
+=09for (i =3D 0; i < 4; i++)
+=09=09raw[i] =3D sign_extend32(get_unaligned_le24(&buf[i * 3]), 23);
+}
+
+/* Q16 uT to integer nT. */
+static int bmm350_to_nanotesla(const s64 xyz[3], s32 values[3])
+{
+=09int i;
+
+=09for (i =3D 0; i < 3; i++) {
+=09=09s64 nanotesla =3D div64_s64(xyz[i] * BMM350_UT_TO_NT, BMM350_Q16_ONE=
);
+
+=09=09if (nanotesla > S32_MAX || nanotesla < S32_MIN)
+=09=09=09return -ERANGE;
+=09=09values[i] =3D nanotesla;
+=09}
+
+=09return 0;
+}
+
+/* Read one compensated X, Y, Z sample in nT. */
+static int bmm350_read_xyz(struct bmm350_data *data, s32 values[3])
+{
+=09static const s64 factor[3] =3D {
+=09=09BMM350_Q16_XY_X4, BMM350_Q16_XY_X4, BMM350_Q16_Z_X4,
+=09};
+=09const struct bmm350_comp *comp =3D &data->comp;
+=09u8 buf[BMM350_MAX_DATA_LEN];
+=09s64 axis[3], xyz[3], temp;
+=09s32 raw[4];
+=09int i, ret;
+
+=09ret =3D regmap_bulk_read(data->regmap, BMM350_REG_MAG_X_XLSB, buf, size=
of(buf));
+=09if (ret)
+=09=09return ret;
+
+=09bmm350_decode_raw(buf, raw);
+=09temp =3D bmm350_comp_temp(comp, raw[3]);
+=09for (i =3D 0; i < 3; i++) {
+=09=09ret =3D bmm350_comp_axis(comp, i,
+=09=09=09=09       bmm350_raw_to_q16(raw[i], factor[i]),
+=09=09=09=09       temp, &axis[i]);
+=09=09if (ret)
+=09=09=09return ret;
+=09}
+
+=09ret =3D bmm350_comp_cross(comp, axis, xyz);
+=09if (ret)
+=09=09return ret;
+
+=09return bmm350_to_nanotesla(xyz, values);
+}
+
+static int bmm350_read_config(struct bmm350_data *data, u8 *odr, u8 *avg)
+{
+=09unsigned int reg;
+=09int ret;
+
+=09ret =3D regmap_read(data->regmap, BMM350_REG_PMU_CMD_AGGR_SET, &reg);
+=09if (ret)
+=09=09return ret;
+
+=09*odr =3D FIELD_GET(BMM350_ODR_MASK, reg);
+=09*avg =3D FIELD_GET(BMM350_AVG_MASK, reg);
+=09if (*odr < BMM350_ODR_400HZ || *odr > BMM350_ODR_1_5625HZ)
+=09=09return -EIO;
+
+=09return 0;
+}
+
+static int bmm350_read_odr(struct bmm350_data *data, int *val, int *val2)
+{
+=09u8 odr, avg;
+=09int i, ret;
+
+=09guard(mutex)(&data->lock);
+=09ret =3D bmm350_read_config(data, &odr, &avg);
+=09if (ret)
+=09=09return ret;
+
+=09for (i =3D 0; i < ARRAY_SIZE(bmm350_odrs); i++) {
+=09=09if (bmm350_odrs[i].reg =3D=3D odr) {
+=09=09=09*val =3D bmm350_odrs[i].val;
+=09=09=09*val2 =3D bmm350_odrs[i].val2;
+=09=09=09return 0;
+=09=09}
+=09}
+
+=09return -EIO;
+}
+
+static int bmm350_read_oversampling(struct bmm350_data *data, int *val)
+{
+=09u8 odr, avg;
+=09int ret;
+
+=09guard(mutex)(&data->lock);
+=09ret =3D bmm350_read_config(data, &odr, &avg);
+=09if (ret)
+=09=09return ret;
+
+=09*val =3D 1 << avg;
+=09return 0;
+}
+
+static int bmm350_read_axis(struct bmm350_data *data, int axis, int *val)
+{
+=09s32 values[3];
+=09int ret;
+
+=09guard(mutex)(&data->lock);
+=09ret =3D bmm350_read_xyz(data, values);
+=09if (ret)
+=09=09return ret;
+
+=09*val =3D values[axis];
+=09return 0;
+}
+
+static int bmm350_read_raw(struct iio_dev *indio_dev,
+=09=09=09   const struct iio_chan_spec *chan, int *val,
+=09=09=09   int *val2, long mask)
+{
+=09struct bmm350_data *data =3D iio_priv(indio_dev);
+=09int ret;
+
+=09switch (mask) {
+=09case IIO_CHAN_INFO_RAW:
+=09=09ret =3D bmm350_read_axis(data, chan->address, val);
+=09=09return ret ? ret : IIO_VAL_INT;
+=09case IIO_CHAN_INFO_SCALE:
+=09=09/* Raw values are nT; the IIO ABI scales them to gauss. */
+=09=09*val =3D 0;
+=09=09*val2 =3D 10;
+=09=09return IIO_VAL_INT_PLUS_MICRO;
+=09case IIO_CHAN_INFO_SAMP_FREQ:
+=09=09ret =3D bmm350_read_odr(data, val, val2);
+=09=09return ret ? ret : IIO_VAL_INT_PLUS_MICRO;
+=09case IIO_CHAN_INFO_OVERSAMPLING_RATIO:
+=09=09ret =3D bmm350_read_oversampling(data, val);
+=09=09return ret ? ret : IIO_VAL_INT;
+=09default:
+=09=09return -EINVAL;
+=09}
+}
+
+#define BMM350_CHANNEL(_axis) { \
+=09.type =3D IIO_MAGN, \
+=09.modified =3D 1, \
+=09.channel2 =3D IIO_MOD_##_axis, \
+=09.address =3D BMM350_AXIS_##_axis, \
+=09.info_mask_separate =3D BIT(IIO_CHAN_INFO_RAW), \
+=09.info_mask_shared_by_type =3D BIT(IIO_CHAN_INFO_SAMP_FREQ) | \
+=09=09=09=09    BIT(IIO_CHAN_INFO_SCALE) | \
+=09=09=09=09    BIT(IIO_CHAN_INFO_OVERSAMPLING_RATIO), \
+}
+
+enum bmm350_axis {
+=09BMM350_AXIS_X,
+=09BMM350_AXIS_Y,
+=09BMM350_AXIS_Z,
+};
+
+static const struct iio_chan_spec bmm350_channels[] =3D {
+=09BMM350_CHANNEL(X),
+=09BMM350_CHANNEL(Y),
+=09BMM350_CHANNEL(Z),
+};
+
+static const struct iio_info bmm350_info =3D {
+=09.read_raw =3D bmm350_read_raw,
+};
+
+static void bmm350_suspend_action(void *data)
+{
+=09struct bmm350_data *d =3D data;
+
+=09guard(mutex)(&d->lock);
+=09bmm350_set_suspend(d);
+}
+
+static int bmm350_probe(struct i2c_client *client)
+{
+=09struct device *dev =3D &client->dev;
+=09struct bmm350_data *data;
+=09struct iio_dev *indio_dev;
+=09int ret;
+
+=09indio_dev =3D devm_iio_device_alloc(dev, sizeof(*data));
+=09if (!indio_dev)
+=09=09return -ENOMEM;
+
+=09data =3D iio_priv(indio_dev);
+=09data->client =3D client;
+=09ret =3D devm_mutex_init(dev, &data->lock);
+=09if (ret)
+=09=09return ret;
+
+=09data->regmap =3D devm_regmap_init(dev, &bmm350_regmap_bus, data,
+=09=09=09=09=09&bmm350_regmap_config);
+=09if (IS_ERR(data->regmap))
+=09=09return dev_err_probe(dev, PTR_ERR(data->regmap),
+=09=09=09=09     "Failed to initialize regmap\n");
+
+=09ret =3D devm_regulator_bulk_get_enable(dev, ARRAY_SIZE(bmm350_supplies)=
,
+=09=09=09=09=09     bmm350_supplies);
+=09if (ret)
+=09=09return dev_err_probe(dev, ret, "Failed to enable supplies\n");
+
+=09ret =3D bmm350_init(data);
+=09if (ret)
+=09=09return dev_err_probe(dev, ret, "Failed to initialize device\n");
+
+=09ret =3D devm_add_action_or_reset(dev, bmm350_suspend_action, data);
+=09if (ret)
+=09=09return ret;
+
+=09i2c_set_clientdata(client, indio_dev);
+
+=09indio_dev->info =3D &bmm350_info;
+=09indio_dev->name =3D "bmm350";
+=09indio_dev->modes =3D INDIO_DIRECT_MODE;
+=09indio_dev->channels =3D bmm350_channels;
+=09indio_dev->num_channels =3D ARRAY_SIZE(bmm350_channels);
+
+=09return devm_iio_device_register(dev, indio_dev);
+}
+
+static int bmm350_suspend(struct device *dev)
+{
+=09struct iio_dev *indio_dev =3D i2c_get_clientdata(to_i2c_client(dev));
+=09struct bmm350_data *data =3D iio_priv(indio_dev);
+
+=09guard(mutex)(&data->lock);
+
+=09return bmm350_set_suspend(data);
+}
+
+static int bmm350_resume(struct device *dev)
+{
+=09struct iio_dev *indio_dev =3D i2c_get_clientdata(to_i2c_client(dev));
+=09struct bmm350_data *data =3D iio_priv(indio_dev);
+
+=09guard(mutex)(&data->lock);
+
+=09return bmm350_set_normal(data);
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(bmm350_pm_ops, bmm350_suspend, bmm350_resu=
me);
+
+static const struct i2c_device_id bmm350_id[] =3D {
+=09{ .name =3D "bmm350" },
+=09{ }
+};
+MODULE_DEVICE_TABLE(i2c, bmm350_id);
+
+static const struct of_device_id bmm350_of_match[] =3D {
+=09{ .compatible =3D "bosch,bmm350" },
+=09{ }
+};
+MODULE_DEVICE_TABLE(of, bmm350_of_match);
+
+static struct i2c_driver bmm350_driver =3D {
+=09.driver =3D {
+=09=09.name =3D "bmm350",
+=09=09.of_match_table =3D bmm350_of_match,
+=09=09.pm =3D &bmm350_pm_ops,
+=09},
+=09.probe =3D bmm350_probe,
+=09.id_table =3D bmm350_id,
+};
+module_i2c_driver(bmm350_driver);
+
+MODULE_AUTHOR("Jakkapong Saksrisuwan <me@jakkapong.dev>");
+MODULE_DESCRIPTION("Bosch BMM350 magnetometer driver");
+MODULE_LICENSE("Dual BSD/GPL");
--=20
2.47.3

