Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573536;
	b=4OofwSiPlLNnHFwsSMM2fonehdtT05nQ2Snx5lBZZ5ir08g+fEkvo/Cbn3UXYk0qBCgn
	 W+MuijqVtbNYAN9Jz7+Rtc0i9MjFt4ZpWj7UUkWfPw+L3KcpKeikSfsd/d0fW2lVMDSvo
	 GYJYDzFNFAyqrz4VCLjakwXoDF0vrC8d4dv9MpwLw5iCzmbDjWFxaQ/xMojDaMs59KSYV
	 N5/IDh8Rixk5SGJUM1qbditUujk0anMroEjAfFfZ6IgzpIzjaaiBZxJEPwdlNy4o7cFHR
	 t56plIFWdZx2iNhNhuNmQwZ+Mps9niuZHII17DtU7i4sLhcBX8FMuhxVFDOS9PuuNRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573536;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-ADIRuleOP-NewSCL:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZSmMwlmYokwgb7CRnmjuF/tfqdLUmby90ZDai0XZfF8=;
	b=JQCTlX2WvaO/pbOe/NohAKL7AmqJ1v8NfUHMx5NAgtFVQxHAGN3ADcAoDlekyQe8ip49
	 zyP65pIXE7AeUG79Gqf1EKcnYKP/zxP7bejDj35w/ObGIzZDWCuptqygBP0/aFa32F/89
	 gmzkgUXKGsDWc/GHD41ff2JloOZ67gV9C4AvLPr+W/hGCrz4J7JpaU7uyQEpcgybnTkcV
	 up86LfO7xNKWIGvHCPsFzpat67pYgkSKB0qG2+oHKp7B9mTm3QEQQDn3W7YWlgDY4+wcH
	 kzxQweUnH4CjspLEQP0/bWPGYESQT29NGpsEdtuY+ZmE3K9fB67LhpV7pY0OrE5Lbmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b="h+Zqi/4x";
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=m1h1AzM4;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E254606A31F;
	Tue, 29 Dec 2026 19:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E254606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=h+Zqi/4x;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=m1h1AzM4
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTJavDB3485817;
	Tue, 29 Dec 2026 14:45:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=ZSmMwlmYokwgb7CRnmjuF/tfqdLUmby90ZDai0XZfF8=; b=h+Zqi/4
	x37h5oh3a0ikWH+S11yyFrA0HhMlRMMz3etfXpc05mhPk4Sn7KnjOseJe81Iif0H
	e/OWTCAuu710+aJZIV7nTY+lfor9fm8S8vby/FrP4oaPEvEEGaU/oKCt4q8ut+48
	XC1qxmb1M26nNza7nYo2pJpA+t0eih0ZykD3dIPYBv/MZbT92tnGFq1scLkqdRi7
	BlsCiw6LZN02d39r3L6TtO9+eHs508F43o/3rCLoWoWi/Wg0EdOvVkiqbbHkmLhR
	X3Dv0s8P4Lf+Jn3PrFEcyczQS3hFAW7zVQyYARPaz6uojRCzwReQNEYemNU8BTSc
	wvCKSzD+QEgrwJA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=ZSmMw
	lmYokwgb7CRnmjuF/tfqdLUmby90ZDai0XZfF8=; b=m1h1AzM4Mf01NpPddheyc
	pGNlLYZAg4xVZlUWISX9i3QSBpSCE+DcUMymO3L8i5B7Hp6EeGODSOBuzfQpjjkQ
	kNDp8KE99s7cxNOCCH1sib0fYwIJM92JddbGPvzaPXa/WPhvSct/FzKNKAZa9Oh4
	vIMUAhXGS9KjKgm+VEAPNK77fqM0kG7nqGRRW7qhqAVH0NGYem7zHYTGkp1XtoTP
	AOMtuHDKm8zsuO+MKc96Dolhj2Bx+fQb1hGuXBZR1p3/aEzm6FjmbE/nHvC4hJFa
	ZF+Ogcz9NwKndbfzNF23lFYxNMmKhu8RGS5iHHV4lOghFpCCqCb0RAg/3TD42dE9
	Q==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jv8dntmku-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 29 Dec 2026 14:45:28 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6BTJjRrZ047915
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 29 Dec 2026 14:45:27 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by ASHBMBX8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 29 Dec
 2026 14:45:27 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 29 Dec 2026 14:45:27 -0500
Received: from work.maxim-ic.internal ([10.66.6.192])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BTJjDcJ001936;
	Tue, 29 Dec 2026 14:45:15 -0500
From: Marcelo Schmitt <marcelo.schmitt@analog.com>
To: <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <devicetree@vger.kernel.org>, <linux@analog.com>
CC: <jic23@kernel.org>, <Michael.Hennerich@analog.com>, <nuno.sa@analog.com>,
        <eblanc@baylibre.com>, <dlechner@baylibre.com>, <andy@kernel.org>,
        <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
        <olivier.moysan@foss.st.com>, <marcelo.schmitt1@gmail.com>
Subject: [PATCH v4 5/5] iio: adc: Add support for ADA4355 and similar ADCs
Date: Tue, 29 Dec 2026 16:45:04 -0300
Message-ID: <1090e6ba282b2244e70fdca9cde3493ec0a51e4f.1798572990.git.marcelo.schmitt@analog.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798572990.git.marcelo.schmitt@analog.com>
References: <cover.1798572990.git.marcelo.schmitt@analog.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ADIRuleOP-NewSCL: Rule Triggered
X-Authority-Analysis: v=2.4 cv=CO6/zhrD c=1 sm=1 tr=0 ts=6b340dd8 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=uXIjobp8t2wMuQ0fPvqm:22 a=gAnH3GRIAAAA:8
 a=0HzKWCQb0S-NT8SdjyAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3OCBTYWx0ZWRfX3PKWaKfWfZtS
 Q8YlLudVnJCqLQP7QsxkxhxXCw1PuRfBpOR7+PnE9IhopZTxc+xMrgMrtCdLcqua/U8by8an1ym
 Gt1M8VKquSozR4yEJ9jlMY8/ENadlNIn/oLFF2RA4ohKqxzOAO+c
X-Proofpoint-GUID: K4F0bznYYN3ROn-SAi_H0x4QMQ_VfwSm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3OCBTYWx0ZWRfXyltmSD20+G7K
 EJLybFCKFoQnJRwN3sRVOmfhHlreIqz5b6Mv59frt/51Up0oQVY76P8uUdWbX3pFidnfFOGLWd8
 PWUi74fV1L3kqjmdg7f5gwbKzq54owOLWkrU4xXuUljPzMx4C2flYqls0tWwiJKF0zRQabPPRpI
 NBePjFlRJxrXDSXPwHFi9qgfRtwSkUj7OeN6tluPy4vCvsULRhfySF7Ua+d6Bp1YohkK0Uj+VrZ
 70jltrmp6IOS7QVYH5GijXKkmASqFV73g8gDo3B22iFSSHaj7Alqq0Ajzr+FGFjAUZfTSYnjcoj
 fYExkVX2GuV8z7uqE/wTAh3+atnGLCtIVve7NFHPhtZPJtwSwBVN8I9jjbVM8Wl4KSXWPO48O1s
 +oIoCi+rc7NKj2Q+MWgB9k9sVV4xqfm2d6VJ+GrXY9Mgmlnm759407NMuMwWdXKmLhjJPUsQ+PO
 /kYs4gaExoWlQVX+Kfw==
X-Proofpoint-ORIG-GUID: K4F0bznYYN3ROn-SAi_H0x4QMQ_VfwSm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_05,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 impostorscore=0
 suspectscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290078

The ADA4355 and AD4356 are 14-bit, 125 MSPS, analog-to-digital converters
with integrated analog front-end. These chips can be embedded in different
applications and mainly operate as programmable transimpedance, current to
bits receiver micro modules. Device configuration is made over SPI while
conversion data is streamed over a serial LVDS interface handled by an IIO
backend.

Add an IIO device driver for ADA4355 and similar designs, providing device
configuration, debugfs register access and buffered captures through the
IIO backend framework.

Signed-off-by: Marcelo Schmitt <marcelo.schmitt@analog.com>
---
Change log v3 -> v4:
- Dropped explicit iio mailing list from ADA4355 MAINTAINERS file entry.
- Use correct gpio string for the GPIO connected to FSEL pin.
- Open-coded endian converted MSBybtes and LSBytes that go into device registers.
- Now using regmap reg_sequence instead of bulk_write.
  It's not much more compact compared to v3 or v2. Though, it might help regmap
  know these writes can be run in batch-like mode.
- Dropped spurious includes (debugfs.h, device.h).
- Indented register defines for better readability.
- Revised ADA4355 calibration procedures for error path improvement.
- Allowed recalibration at same clock rate.
  If clock update fails for any reason (clock change fail, device write
  fail, or calibration fail), rolling back to the previous clock rate
  might not put the device back to a proper configuration. So, return the
  error code and let the user retry clock/sample rate update.
- ada4355_state struct fields adjusted to become pahole compliant.
- Codestyle minor adjustments (mostly line length).

 MAINTAINERS               |   1 +
 drivers/iio/adc/Kconfig   |  11 +
 drivers/iio/adc/Makefile  |   1 +
 drivers/iio/adc/ada4355.c | 814 ++++++++++++++++++++++++++++++++++++++
 4 files changed, 827 insertions(+)
 create mode 100644 drivers/iio/adc/ada4355.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 582f84bc6af0..ee4e694e3fe3 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1788,6 +1788,7 @@ M:	Marcelo Schmitt <marcelo.schmitt@analog.com>
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ada4355.yaml
+F:	drivers/iio/adc/ada4355.c
 
 ANALOG DEVICES INC ADE9000 DRIVER
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
index be1a1e10033c..819892485ae4 100644
--- a/drivers/iio/adc/Kconfig
+++ b/drivers/iio/adc/Kconfig
@@ -610,6 +610,17 @@ config AD9467
 	  To compile this driver as a module, choose M here: the module will be
 	  called ad9467.
 
+config ADA4355
+	tristate "Analog Devices ADA4355 uModule Data Acquisition Module"
+	depends on SPI
+	select IIO_BACKEND
+	select REGMAP_SPI
+	help
+	  Say yes here to build support for Analog Devices ADA4355
+	  14-bit, 125MSPS, high-speed dual-channel analog to digital
+	  converters (ADC) that realize a complete current to bits data
+	  acquisition solution.
+
 config ADE9000
 	tristate "Analog Devices Multiphase Energy and Power Quality Monitoring IC Driver"
 	depends on SPI
diff --git a/drivers/iio/adc/Makefile b/drivers/iio/adc/Makefile
index 341b78eff65c..b37ca91153bc 100644
--- a/drivers/iio/adc/Makefile
+++ b/drivers/iio/adc/Makefile
@@ -51,6 +51,7 @@ obj-$(CONFIG_AD7944) += ad7944.o
 obj-$(CONFIG_AD7949) += ad7949.o
 obj-$(CONFIG_AD799X) += ad799x.o
 obj-$(CONFIG_AD9467) += ad9467.o
+obj-$(CONFIG_ADA4355) += ada4355.o
 obj-$(CONFIG_ADE9000) += ade9000.o
 obj-$(CONFIG_ADI_AXI_ADC) += adi-axi-adc.o
 obj-$(CONFIG_ASPEED_ADC) += aspeed_adc.o
diff --git a/drivers/iio/adc/ada4355.c b/drivers/iio/adc/ada4355.c
new file mode 100644
index 000000000000..b2eba000f6a2
--- /dev/null
+++ b/drivers/iio/adc/ada4355.c
@@ -0,0 +1,814 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Analog Devices ADA4355 device driver
+ *
+ * Copyright (C) 2026 Analog Devices, Inc.
+ * Author: Marcelo Schmitt <marcelo.schmitt@analog.com>
+ *
+ * Expanded and improved version made on top of preliminary code from:
+ *	Antoniu Miclaus <antoniu.miclaus@analog.com>
+ *	Pop Ioan Daniel <pop.ioan-daniel@analog.com>
+ */
+
+#include <linux/bitfield.h>
+#include <linux/bitmap.h>
+#include <linux/bitops.h>
+#include <linux/cleanup.h>
+#include <linux/clk.h>
+#include <linux/delay.h>
+#include <linux/err.h>
+#include <linux/gpio/consumer.h>
+#include <linux/mutex.h>
+#include <linux/regmap.h>
+#include <linux/regulator/consumer.h>
+#include <linux/spi/spi.h>
+#include <linux/units.h>
+
+#include <linux/iio/backend.h>
+#include <linux/iio/iio.h>
+
+#define ADA4355_CHIP_CONFIG_REG			0x00
+#define ADA4355_CHIP_ID_REG			0x01
+#define   ADA4355_CHIP_ID			0x8B
+
+#define ADA4355_DEVICE_INDEX_REG		0x05
+#define ADA4355_TRANSFER_REG			0xFF
+#define   ADA4355_TRANSFER_OVERRIDE		BIT(0)
+
+#define ADA4355_POWER_MODES_REG			0x08
+#define   ADA4355_PW_MODE_DIGITAL_RESET		GENMASK(1, 0)
+
+#define ADA4355_TEST_MODE_REG			0x0D
+#define   ADA4355_TEST_MODE_MASK		GENMASK(3, 0)
+/* Reset the pattern generator whenever a test mode is selected. */
+#define   ADA4355_TEST_MODE_RESET_PN		BIT(6)
+#define   ADA4355_TEST_MODE_OFF			0x0
+#define   ADA4355_TEST_MODE_ALT_CHECKERBOARD	0x4
+#define   ADA4355_TEST_MODE_USER		0x8
+
+#define ADA4355_OUTPUT_MODE_REG			0x14
+#define ADA4355_OUTPUT_MODE_TWOSCOMP		BIT(0)
+
+#define ADA4355_USER_PATT1_LSB_REG		0x19
+#define ADA4355_USER_PATT1_MSB_REG		0x1A
+#define ADA4355_USER_PATT2_LSB_REG		0x1B
+#define ADA4355_USER_PATT2_MSB_REG		0x1C
+#define ADA4355_SERIAL_OUT_DATA_CNTRL_REG	0x21
+#define ADA4355_SERIAL_OUT_LANE_MODE_MASK	GENMASK(6, 4)
+#define ADA4355_DDR_ONE_LANE_WORDWISE		0x4
+#define ADA4355_DDR_TWO_LANE_BITWISE		0x2
+
+#define ADA4355_SERIAL_CHANNEL_STATUS_REG	0x22
+#define ADA4355_RESOLUTION_SAMPLE_RATE_REG	0x100
+#define   ADA4355_125MSPS			0x06
+
+/*
+ * Pattern the digital interface is calibrated against. The pattern match
+ * block of the HDL core expects this exact value.
+ */
+#define ADA4355_CALIB_PATTERN			0xFFFC
+
+#define ADA4355_MAX_TEST_POINTS			32
+/*
+ * Number of data lanes of the LVDS interface. The frame signal gets its own
+ * I/O delay line, right after the data ones.
+ */
+#define ADA4355_MAX_DATA_LANES			2
+#define ADA4355_FRAME_LANE			ADA4355_MAX_DATA_LANES
+/* One set of test points per data lane, plus one for the frame signal. */
+#define ADA4355_MAX_CALIB_MAP_SIZE \
+	(ADA4355_MAX_TEST_POINTS * (ADA4355_MAX_DATA_LANES + 1))
+
+#define ADA4355_SYNC_TIMEOUT_US			1000
+/* Time the duty cycle stabilizer loop needs to relock after a rate change. */
+#define ADA4355_DCS_RELOCK_US			5
+
+#define ADA4355_MAX_SAMP_RATE_SPS		(125 * MEGA)
+
+/* ADC differential input span, ±1 V with the 1 V internal reference. */
+#define ADA4355_ADC_SPAN_mV			2000
+/* ADC differential input with no input current flowing. */
+#define ADA4355_ADC_BIAS_mV			825
+
+#define ADA4355_NUM_GSEL_GPIOS			2
+
+/* Transimpedance (Tz) gain options */
+enum ada4355_tz_options {
+	ADA4355_TZ0,
+	ADA4355_TZ1,
+	ADA4355_TZ2,
+};
+
+static const unsigned int ada4355_tz_options_ohms[] = {
+	[ADA4355_TZ1] = 2000, /* -80 to +800 uA input range */
+	[ADA4355_TZ2] = 20000, /* -8.0 to +80 uA input range */
+	[ADA4355_TZ0] = 200000, /* -0.8 to +8.0 uA input range */
+};
+
+static const unsigned int ada4356_tz_options_ohms[] = {
+	[ADA4355_TZ1] = 4540, /* 3 to 300 uA input range */
+	[ADA4355_TZ2] = 11000, /* 1 to 100 uA input range */
+	[ADA4355_TZ0] = 133000, /* 0.1 to 10 uA input range */
+};
+
+struct ada4355_chip_info {
+	const char *name;
+	unsigned int id;
+	const unsigned int *gain_options;
+	int gain_options_size;
+};
+
+struct ada4355_state {
+	struct iio_backend *back;
+	struct spi_device *spi;
+	struct regmap *regmap;
+	struct clk *clk;
+	/* Protect against concurrent accesses to the device and data content */
+	struct mutex lock;
+	/* GSEL0 and GSEL1, in that order. */
+	struct gpio_descs *gsel;
+	/* Precomputed scale for each gain option, as {integer, nano} pairs. */
+	int scale_tb[ARRAY_SIZE(ada4355_tz_options_ohms)][2];
+	unsigned int scale_tb_size;
+	unsigned int scale_idx;
+	DECLARE_BITMAP(calib_map, ADA4355_MAX_CALIB_MAP_SIZE);
+	unsigned int calib_map_size;
+};
+
+static const struct regmap_config ada4355_regmap_config = {
+	.reg_bits = 16,
+	.val_bits = 8,
+	.read_flag_mask = BIT(7),
+};
+
+static int ada4355_debugfs_reg_access(struct iio_dev *indio_dev, unsigned int reg,
+				      unsigned int writeval, unsigned int *readval)
+{
+	struct ada4355_state *st = iio_priv(indio_dev);
+
+	if (readval)
+		return regmap_read(st->regmap, reg, readval);
+
+	return regmap_write(st->regmap, reg, writeval);
+}
+
+/*
+ * The ADC output code decreases as the input current increases so the scale to
+ * milliamps is sign reversed.
+ */
+static void ada4355_fill_scale_tb(struct ada4355_state *st,
+				  struct ada4355_chip_info const *chip_info,
+				  const struct iio_chan_spec *chan)
+{
+	u64 numerator, denominator;
+	u32 rem;
+
+	st->scale_tb_size = chip_info->gain_options_size;
+	for (unsigned int i = 0; i < st->scale_tb_size; i++) {
+		numerator = (u64)ADA4355_ADC_SPAN_mV * NANO;
+		denominator = BIT_ULL(chan->scan_type.realbits) * chip_info->gain_options[i];
+		numerator = div64_u64(numerator, denominator);
+		st->scale_tb[i][0] = div_u64_rem(numerator, NANO, &rem);
+		st->scale_tb[i][1] = -(int)rem;
+	}
+}
+
+static int ada4355_get_scale(struct ada4355_state *st, int *val, int *val2)
+{
+	guard(mutex)(&st->lock);
+
+	*val = st->scale_tb[st->scale_idx][0];
+	*val2 = st->scale_tb[st->scale_idx][1];
+
+	return IIO_VAL_INT_PLUS_NANO;
+}
+
+static int ada4355_set_scale(struct ada4355_state *st, int val, int val2)
+{
+	int ret;
+
+	guard(mutex)(&st->lock);
+
+	for (unsigned long gsel = 0; gsel < st->scale_tb_size; gsel++) {
+		if (st->scale_tb[gsel][0] != val || st->scale_tb[gsel][1] != val2)
+			continue;
+
+		ret = gpiod_multi_set_value_cansleep(st->gsel, &gsel);
+		if (ret)
+			return ret;
+
+		st->scale_idx = gsel;
+		return 0;
+	}
+
+	return -EINVAL;
+}
+
+/*
+ * The ADC input is biased at ADA4355_ADC_BIAS_mV with no input current, so that
+ * is the code that has to read as zero milliamps.
+ */
+static int ada4355_get_offset(struct iio_chan_spec const *chan, int *val, int *val2)
+{
+	s64 tmp;
+
+	tmp = div_s64(((s64)ADA4355_ADC_BIAS_mV * MICRO) << chan->scan_type.realbits,
+		      ADA4355_ADC_SPAN_mV);
+	*val = div_s64_rem(-tmp, MICRO, val2);
+
+	return IIO_VAL_INT_PLUS_MICRO;
+}
+
+static int ada4355_read_raw(struct iio_dev *indio_dev,
+			    struct iio_chan_spec const *chan,
+			    int *val, int *val2, long m)
+{
+	struct ada4355_state *st = iio_priv(indio_dev);
+
+	switch (m) {
+	case IIO_CHAN_INFO_SCALE:
+		return ada4355_get_scale(st, val, val2);
+	case IIO_CHAN_INFO_OFFSET:
+		return ada4355_get_offset(chan, val, val2);
+	case IIO_CHAN_INFO_SAMP_FREQ:
+		*val = clk_get_rate(st->clk);
+		return IIO_VAL_INT;
+	default:
+		return -EINVAL;
+	}
+}
+
+static int ada4355_read_avail(struct iio_dev *indio_dev,
+			      struct iio_chan_spec const *chan,
+			      const int **vals, int *type, int *length, long mask)
+{
+	struct ada4355_state *st = iio_priv(indio_dev);
+
+	switch (mask) {
+	case IIO_CHAN_INFO_SCALE:
+		*vals = (const int *)st->scale_tb;
+		*type = IIO_VAL_INT_PLUS_NANO;
+		*length = st->scale_tb_size * 2;
+		return IIO_AVAIL_LIST;
+	default:
+		return -EINVAL;
+	}
+}
+
+static const struct iio_chan_spec ada4355_channel = {
+	.type = IIO_CURRENT,
+	.info_mask_separate = BIT(IIO_CHAN_INFO_SCALE) |
+			      BIT(IIO_CHAN_INFO_OFFSET) |
+			      BIT(IIO_CHAN_INFO_SAMP_FREQ),
+	.info_mask_separate_available = BIT(IIO_CHAN_INFO_SCALE),
+	.scan_type = {
+		.format = IIO_SCAN_FORMAT_SIGNED_INT,
+		.realbits = 14,
+		.storagebits = 16,
+		.shift = 2,
+	},
+};
+
+static const struct ada4355_chip_info ada4355_chip_info = {
+	.name = "ada4355",
+	.id = ADA4355_CHIP_ID,
+	.gain_options = ada4355_tz_options_ohms,
+	.gain_options_size = ARRAY_SIZE(ada4355_tz_options_ohms),
+};
+
+static const struct ada4355_chip_info ada4356_chip_info = {
+	.name = "ada4356",
+	.id = ADA4355_CHIP_ID,
+	.gain_options = ada4356_tz_options_ohms,
+	.gain_options_size = ARRAY_SIZE(ada4356_tz_options_ohms),
+};
+
+static int ada4355_testmode_set(struct ada4355_state *st, unsigned int test_mode)
+{
+	unsigned int val = 0;
+
+	if (test_mode != ADA4355_TEST_MODE_OFF)
+		val = ADA4355_TEST_MODE_RESET_PN |
+			FIELD_PREP(ADA4355_TEST_MODE_MASK, test_mode);
+
+	return regmap_write(st->regmap, ADA4355_TEST_MODE_REG, val);
+}
+
+/*
+ * Find the maximum number of successful points in a row and get the one in the
+ * middle.
+ */
+static unsigned int ada4355_find_optimal_point(const unsigned long *calib_map,
+					       unsigned int start,
+					       unsigned int nbits,
+					       unsigned int *val)
+{
+	unsigned int end, start_cnt;
+	unsigned int bit = start;
+	unsigned int cnt = 0;
+
+	for_each_clear_bitrange_from(bit, end, calib_map, nbits + start) {
+		if (end - bit > cnt) {
+			cnt = end - bit;
+			start_cnt = bit;
+		}
+	}
+
+	if (cnt)
+		*val = start_cnt + cnt / 2;
+
+	return cnt;
+}
+
+static int ada4355_calibrate_prepare(struct ada4355_state *st)
+{
+	int ret;
+	const struct reg_sequence calib_seq[] = {
+		REG_SEQ0(ADA4355_USER_PATT1_MSB_REG, ADA4355_CALIB_PATTERN >> 8),
+		REG_SEQ0(ADA4355_USER_PATT1_LSB_REG, ADA4355_CALIB_PATTERN & 0xFF),
+		REG_SEQ0(ADA4355_USER_PATT2_MSB_REG, ADA4355_CALIB_PATTERN >> 8),
+		REG_SEQ0(ADA4355_USER_PATT2_LSB_REG, ADA4355_CALIB_PATTERN & 0xFF),
+	};
+
+	ret = regmap_multi_reg_write(st->regmap, calib_seq, ARRAY_SIZE(calib_seq));
+	if (ret)
+		return ret;
+
+	return ada4355_testmode_set(st, ADA4355_TEST_MODE_USER);
+}
+
+static int ada4355_calibrate_unprepare(struct ada4355_state *st)
+{
+	return ada4355_testmode_set(st, ADA4355_TEST_MODE_OFF);
+}
+
+static int ada4355_calibrate_stop_unprepare(struct ada4355_state *st)
+{
+	int ret;
+
+	/*
+	 * Proceed even on error, so backend channel disable is not skkiped and
+	 * device output is not left on test mode.
+	 */
+	ret = iio_backend_calibration_source_set(st->back, IIO_BACKEND_CALIB_SOURCE_NONE, 0);
+	if (ret)
+		dev_err(&st->spi->dev, "calib source set error: %d\n", ret);
+
+	ret = iio_backend_chan_disable(st->back, 0);
+	if (ret)
+		dev_err(&st->spi->dev, "backend chan disable error: %d\n", ret);
+
+	return ada4355_calibrate_unprepare(st);
+}
+
+/*
+ * Sweep the I/O delay of one delay line while only the error source fed by
+ * that line is reported, and apply the delay in the middle of the widest run
+ * of valid test points. @offset is where this line's test points start in
+ * @st->calib_map.
+ */
+static int ada4355_calibrate_lane(struct ada4355_state *st,
+				  enum iio_backend_calib_source source,
+				  unsigned int lane, unsigned int offset)
+{
+	struct device *dev = &st->spi->dev;
+	unsigned int val, cnt;
+	bool stat;
+	int ret;
+
+	ret = iio_backend_calibration_source_set(st->back, source, lane);
+	if (ret)
+		return ret;
+
+	for (unsigned int point = 0; point < ADA4355_MAX_TEST_POINTS; point++) {
+		ret = iio_backend_iodelay_set(st->back, lane, point);
+		if (ret)
+			return ret;
+
+		ret = iio_backend_chan_status(st->back, 0, &stat);
+		if (ret)
+			return ret;
+
+		if (stat) {
+			dev_dbg(dev, "Invalid point(%u) for lane %u\n", point, lane);
+			continue;
+		}
+
+		__clear_bit(offset + point, st->calib_map);
+	}
+
+	cnt = ada4355_find_optimal_point(st->calib_map, offset, ADA4355_MAX_TEST_POINTS, &val);
+	if (!cnt) {
+		dev_err(dev, "No valid delay found for lane %u\n", lane);
+		return -EIO;
+	}
+
+	/* "normalize" the selected value */
+	val -= offset;
+	dev_dbg(dev, "lane %u: selected delay: %u\n", lane, val);
+
+	return iio_backend_iodelay_set(st->back, lane, val);
+}
+
+static int ada4355_calibrate(struct ada4355_state *st)
+{
+	int ret, ret2;
+
+	/* all points invalid */
+	bitmap_fill(st->calib_map, st->calib_map_size);
+
+	ret = ada4355_calibrate_prepare(st);
+	if (ret)
+		return ret;
+
+	ret = iio_backend_chan_enable(st->back, 0);
+	if (ret) {
+		ret2 = ada4355_calibrate_unprepare(st);
+		if (ret2)
+			dev_err(&st->spi->dev, "calib unprep error: %d\n", ret2);
+
+		return ret;
+	}
+
+	/*
+	 * The frame signal has to be aligned first: the pattern match block
+	 * only reports meaningful per-lane errors once the word boundary is
+	 * known.
+	 */
+	ret = ada4355_calibrate_lane(st, IIO_BACKEND_CALIB_SOURCE_FRAME, ADA4355_FRAME_LANE,
+				     ADA4355_MAX_DATA_LANES * ADA4355_MAX_TEST_POINTS);
+	if (ret) {
+		ret2 = ada4355_calibrate_stop_unprepare(st);
+		if (ret2)
+			dev_err(&st->spi->dev, "calib stop error: %d\n", ret2);
+
+		return ret;
+	}
+
+	for (unsigned int lane = 0; lane < ADA4355_MAX_DATA_LANES; lane++) {
+		ret = ada4355_calibrate_lane(st, IIO_BACKEND_CALIB_SOURCE_DATA_LANE,
+					     lane, lane * ADA4355_MAX_TEST_POINTS);
+		if (ret) {
+			ret2 = ada4355_calibrate_stop_unprepare(st);
+			if (ret2)
+				dev_err(&st->spi->dev, "calib stop error: %d\n", ret2);
+
+			return ret;
+		}
+	}
+
+	return ada4355_calibrate_stop_unprepare(st);
+}
+
+/*
+ * The internal state machine needs a stable clock to bring the ADC up. If the
+ * clock was absent or unstable by then, the ADC starts in an unknown state and
+ * only a digital reset recovers it. The same holds for clock instability during
+ * normal operation, a rate change included. Unlike the soft reset of
+ * ADA4355_CHIP_CONFIG_REG, this one leaves the user registers untouched.
+ */
+static int ada4355_digital_reset(struct ada4355_state *st)
+{
+	unsigned int reg;
+	int ret;
+
+	ret = regmap_write(st->regmap, ADA4355_POWER_MODES_REG,
+			   ADA4355_PW_MODE_DIGITAL_RESET);
+	if (ret)
+		return ret;
+
+	ret = regmap_read(st->regmap, ADA4355_POWER_MODES_REG, &reg);
+	if (ret)
+		return ret;
+
+	return regmap_clear_bits(st->regmap, ADA4355_POWER_MODES_REG,
+				 ADA4355_PW_MODE_DIGITAL_RESET);
+}
+
+static int ada4355_update_clock(struct ada4355_state *st, long r_clk)
+{
+	int ret;
+
+	guard(mutex)(&st->lock);
+
+	ret = clk_set_rate(st->clk, r_clk);
+	if (ret)
+		return ret;
+
+	fsleep(ADA4355_DCS_RELOCK_US);
+
+	/*
+	 * Changing the rate under the running state machine counts as clock
+	 * instability, so put the digital side back into a known state.
+	 */
+	ret = ada4355_digital_reset(st);
+	if (ret)
+		return ret;
+
+	if (iio_backend_has_caps(st->back, IIO_BACKEND_CAP_CALIBRATION))
+		return ada4355_calibrate(st);
+
+	return 0;
+}
+
+static int ada4355_write_raw(struct iio_dev *indio_dev,
+			     struct iio_chan_spec const *chan,
+			     int val, int val2, long mask)
+{
+	struct ada4355_state *st = iio_priv(indio_dev);
+	long r_clk;
+
+	IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
+	if (IIO_DEV_ACQUIRE_FAILED(claim))
+		return -EBUSY;
+
+	switch (mask) {
+	case IIO_CHAN_INFO_SAMP_FREQ:
+		if (val <= 0)
+			return -EINVAL;
+
+		r_clk = clk_round_rate(st->clk, val);
+		if (r_clk < 1 || r_clk > ADA4355_MAX_SAMP_RATE_SPS)
+			return -ERANGE;
+
+		return ada4355_update_clock(st, r_clk);
+	case IIO_CHAN_INFO_SCALE:
+		return ada4355_set_scale(st, val, val2);
+	default:
+		return -EINVAL;
+	}
+}
+
+static int ada4355_write_raw_get_fmt(struct iio_dev *indio_dev,
+				     struct iio_chan_spec const *chan, long mask)
+{
+	switch (mask) {
+	case IIO_CHAN_INFO_SCALE:
+		return IIO_VAL_INT_PLUS_NANO;
+	case IIO_CHAN_INFO_SAMP_FREQ:
+		return IIO_VAL_INT;
+	default:
+		return -EINVAL;
+	}
+}
+
+static const struct iio_info ada4355_iio_info = {
+	.read_raw = ada4355_read_raw,
+	.read_avail = ada4355_read_avail,
+	.write_raw = ada4355_write_raw,
+	.write_raw_get_fmt = ada4355_write_raw_get_fmt,
+	.debugfs_reg_access = ada4355_debugfs_reg_access,
+};
+
+static int ada4355_buffer_preenable(struct iio_dev *indio_dev)
+{
+	struct ada4355_state *st = iio_priv(indio_dev);
+
+	return iio_backend_chan_enable(st->back, 0);
+}
+
+static int ada4355_buffer_postdisable(struct iio_dev *indio_dev)
+{
+	struct ada4355_state *st = iio_priv(indio_dev);
+
+	return iio_backend_chan_disable(st->back, 0);
+}
+
+static const struct iio_buffer_setup_ops ada4355_backend_buffer_ops = {
+	.preenable = &ada4355_buffer_preenable,
+	.postdisable = &ada4355_buffer_postdisable,
+};
+
+static int ada4355_setup(struct ada4355_state *st,
+			 struct ada4355_chip_info const *chip_info)
+{
+	struct device *dev = &st->spi->dev;
+	struct gpio_desc *gpio_vld_en;
+	struct gpio_desc *gpio_fsel;
+	unsigned int id;
+	int ret;
+
+	gpio_vld_en = devm_gpiod_get(dev, "adi,vld-en", GPIOD_OUT_LOW);
+	if (IS_ERR(gpio_vld_en))
+		return dev_err_probe(dev, PTR_ERR(gpio_vld_en),
+				     "Failed to find adi,vld-en-gpios\n");
+
+	if (gpio_vld_en) {
+		gpiod_set_value_cansleep(gpio_vld_en, 1);
+		fsleep(1000);
+	}
+
+	gpio_fsel = devm_gpiod_get(dev, "adi,fsel", GPIOD_OUT_LOW);
+	if (IS_ERR(gpio_fsel))
+		return dev_err_probe(dev, PTR_ERR(gpio_fsel),
+				     "Failed to find adi,fsel-gpios\n");
+
+	ret = ada4355_digital_reset(st);
+	if (ret)
+		return ret;
+
+	/* See ADC SPI START-UP SEQUENCE */
+	const struct reg_sequence spi_startup[] = {
+		REG_SEQ0(ADA4355_CHIP_CONFIG_REG, 0x00),
+		REG_SEQ0(ADA4355_DEVICE_INDEX_REG, 0x02),
+		REG_SEQ0(ADA4355_SERIAL_CHANNEL_STATUS_REG, 0x03),
+		REG_SEQ0(ADA4355_DEVICE_INDEX_REG, 0x31),
+	};
+
+	ret = regmap_multi_reg_write(st->regmap, spi_startup, ARRAY_SIZE(spi_startup));
+	if (ret)
+		return ret;
+
+	ret = regmap_read(st->regmap, ADA4355_CHIP_ID_REG, &id);
+	if (ret)
+		return ret;
+
+	if (id != chip_info->id)
+		dev_info(dev, "unknown chip ID, got 0x%X, expected 0x%X\n",
+			 id, chip_info->id);
+
+	ret = regmap_update_bits(st->regmap, ADA4355_SERIAL_OUT_DATA_CNTRL_REG,
+				 ADA4355_SERIAL_OUT_LANE_MODE_MASK,
+				 FIELD_PREP(ADA4355_SERIAL_OUT_LANE_MODE_MASK,
+					    ADA4355_DDR_TWO_LANE_BITWISE));
+	if (ret)
+		return ret;
+
+	ret = regmap_set_bits(st->regmap, ADA4355_TRANSFER_REG,
+			      ADA4355_TRANSFER_OVERRIDE);
+	if (ret)
+		return ret;
+
+	ret = regmap_write(st->regmap, ADA4355_OUTPUT_MODE_REG,
+			   ADA4355_OUTPUT_MODE_TWOSCOMP);
+	if (ret)
+		return ret;
+
+	return regmap_write(st->regmap, ADA4355_RESOLUTION_SAMPLE_RATE_REG,
+			    ADA4355_125MSPS);
+}
+
+static int ada4355_gain_setup(struct ada4355_state *st)
+{
+	struct device *dev = &st->spi->dev;
+	unsigned long gsel;
+
+	st->gsel = devm_gpiod_get_array(dev, "adi,gsel", GPIOD_OUT_LOW);
+	if (IS_ERR(st->gsel))
+		return dev_err_probe(dev, PTR_ERR(st->gsel),
+				     "Failed to get adi,gsel-gpios\n");
+
+	if (st->gsel->ndescs != ADA4355_NUM_GSEL_GPIOS)
+		return dev_err_probe(dev, -EINVAL,
+				     "Expected %u adi,gsel-gpios, got %u\n",
+				     ADA4355_NUM_GSEL_GPIOS, st->gsel->ndescs);
+
+	/* Start with the widest input current range configuration. */
+	st->scale_idx = ADA4355_TZ1;
+	gsel = ADA4355_TZ1;
+
+	return gpiod_multi_set_value_cansleep(st->gsel, &gsel);
+}
+
+static int ada4355_interface_setup(struct ada4355_state *st)
+{
+	int ret;
+
+	ret = iio_backend_num_lanes_set(st->back, ADA4355_MAX_DATA_LANES);
+	if (ret)
+		return ret;
+
+	return iio_backend_interface_data_align(st->back, ADA4355_SYNC_TIMEOUT_US);
+}
+
+static int ada4355_probe(struct spi_device *spi)
+{
+	const struct ada4355_chip_info *chip_info;
+	struct device *dev = &spi->dev;
+	struct iio_dev *indio_dev;
+	struct ada4355_state *st;
+	int ret;
+
+	indio_dev = devm_iio_device_alloc(dev, sizeof(*st));
+	if (!indio_dev)
+		return -ENOMEM;
+
+	st = iio_priv(indio_dev);
+	st->spi = spi;
+
+	chip_info = spi_get_device_match_data(spi);
+	if (!chip_info)
+		return -ENODATA;
+
+	st->regmap = devm_regmap_init_spi(spi, &ada4355_regmap_config);
+	if (IS_ERR(st->regmap))
+		return PTR_ERR(st->regmap);
+
+	ret = devm_mutex_init(dev, &st->lock);
+	if (ret)
+		return ret;
+
+	st->calib_map_size = ADA4355_MAX_CALIB_MAP_SIZE;
+
+	st->clk = devm_clk_get_enabled(dev, NULL);
+	if (IS_ERR(st->clk))
+		return PTR_ERR(st->clk);
+
+	indio_dev->name = chip_info->name;
+	indio_dev->channels = &ada4355_channel;
+	indio_dev->num_channels = 1;
+	indio_dev->info = &ada4355_iio_info;
+
+	ret = devm_regulator_get_enable(dev, "vcc");
+	if (ret < 0)
+		return dev_err_probe(dev, ret, "failed to get vcc supply\n");
+
+	ret = devm_regulator_get_enable_optional(dev, "vea");
+	if (ret < 0 && ret != -ENODEV)
+		return dev_err_probe(dev, ret, "failed to enable vea supply\n");
+
+	ret = devm_regulator_get_enable_optional(dev, "ved");
+	if (ret < 0 && ret != -ENODEV)
+		return dev_err_probe(dev, ret, "failed to enable ved supply\n");
+
+	ret = ada4355_setup(st, chip_info);
+	if (ret)
+		return ret;
+
+	ada4355_fill_scale_tb(st, chip_info, &ada4355_channel);
+
+	ret = ada4355_gain_setup(st);
+	if (ret)
+		return ret;
+
+	st->back = devm_iio_backend_get(dev, NULL);
+	if (IS_ERR(st->back))
+		return dev_err_probe(dev, PTR_ERR(st->back), "failed to get IIO backend\n");
+
+	if (iio_backend_has_caps(st->back, IIO_BACKEND_CAP_BUFFER)) {
+		indio_dev->setup_ops = &ada4355_backend_buffer_ops;
+		ret = devm_iio_backend_request_buffer(dev, st->back, indio_dev);
+		if (ret)
+			return ret;
+	}
+
+	if (iio_backend_has_caps(st->back, IIO_BACKEND_CAP_ENABLE)) {
+		ret = devm_iio_backend_enable(dev, st->back);
+		if (ret)
+			return ret;
+	}
+
+	ret = ada4355_interface_setup(st);
+	if (ret)
+		return dev_err_probe(dev, ret, "digital interface setup failed\n");
+
+	if (iio_backend_has_caps(st->back, IIO_BACKEND_CAP_CALIBRATION)) {
+		struct iio_backend_data_fmt data = {
+			.enable = false,
+		};
+
+		/*
+		 * The channel spec already accounts for the 14-bit sample being
+		 * left aligned in a 16-bit word, so the backend format
+		 * conversion stays off both during and after the calibration.
+		 */
+		ret = iio_backend_data_format_set(st->back, 0, &data);
+		if (ret)
+			return ret;
+
+		ret = ada4355_calibrate(st);
+		if (ret)
+			return ret;
+	}
+
+	return devm_iio_device_register(dev, indio_dev);
+}
+
+static const struct spi_device_id ada4355_id[] = {
+	{ .name = "ada4355", .driver_data = (kernel_ulong_t)&ada4355_chip_info },
+	{ .name = "ada4356", .driver_data = (kernel_ulong_t)&ada4356_chip_info },
+	{ }
+};
+MODULE_DEVICE_TABLE(spi, ada4355_id);
+
+static const struct of_device_id ada4355_of_match[] = {
+	{ .compatible = "adi,ada4355", .data = &ada4355_chip_info },
+	{ .compatible = "adi,ada4356", .data = &ada4356_chip_info },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, ada4355_of_match);
+
+static struct spi_driver ada4355_driver = {
+	.driver = {
+		.name = "ada4355",
+		.of_match_table = ada4355_of_match,
+	},
+	.probe = ada4355_probe,
+	.id_table = ada4355_id,
+};
+module_spi_driver(ada4355_driver);
+
+MODULE_AUTHOR("Marcelo Schmitt <marcelo.schmitt@analog.com>");
+MODULE_DESCRIPTION("Analog Devices ADA4355 device driver");
+MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("IIO_BACKEND");
-- 
2.47.3

