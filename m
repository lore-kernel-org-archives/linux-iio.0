Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798728358;
	b=KXGadH6cfwhgihQWMlLfw+dWyRZM2WOHhuzAlsW+BFDvvKeTy09N8wi8S2TgotrODtNX
	 BDOkjYYnZasD/WqxMIsEU1r2XHKE56B5/OmwshIfXo7zt5z+Lv9WMNlqSphHavv6Fti2q
	 dZpJAowcVYrDIPcu70ctNf3YoSdmV/o0bDxi4kThEjdEq1ljxUhneRq4G70Yu0BK4QHYa
	 e9LP0mVEQPjwswNYMCO9+MRiR8Xeg47cr8cRc3wbocTsX6+lquHdeQaIqdS8SXXSDtquG
	 P7MJxWjcrA4ipWeg65Yf89Z5tREeVWcIiafc51Aw4NDMZsyt8i5K7d5kqHcg4zel+OQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728358;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lMiFh8O5vQcso37nkyBDlcEAG91u3DpdJWYGKHtHGAE=;
	b=vV+6RK7X5h/mPdPYHbAF1cP2Ahj/F67Po/03lfqil4jC4Gp2BNpErx5oVI+r65rxr0f6
	 ULUxxgZXfJCEXTRcuH8tK9x8OhlDI7VnAfT1jP1kYUCa3qLzdJHWDBuuPGwOI/C38lOmY
	 m6icJJiDoy6XUGJz49MFuFBdKsfh2P9/kdDAvGIryOBzV9Ud25FfeoxLGc1Kfe7cXF80b
	 b196NQ1lv5kg1i3HDKFy2sM/6W8a4TShirJFOO4+6rdbcShnfNKe4l07+p4vMQxEo5Z50
	 pjdh5JUoTlrfzHgZs/HK3vtQNSQ4qw5KmCmPm/gFjW1faEeiRoqiG5luyajupLU4TWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYB0GhuI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FCEC606A6BA;
	Thu, 31 Dec 2026 14:45:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYB0GhuI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798728358;
	b=NRbbuMQD63rW7Mq+tF64+YaKs/PHkrvol+WW8CyziaxSdC3cJKtIojEvA7lFNWz6mOGU
	 nnuD3Amb1R95+Lr6AhzVG35Wh+O1E1cVMj+n0Sqgn0mv7ni1RMnClp60LwVfi/5DVVcAM
	 dX271rK0QDjxHD9fFNbEX8KTr3uXsswNOZ92kHZts1lGbMYMaQXasOMVtkewFrE44Q722
	 A+MaLzO0Phtv305TWqgEDBoOHbDUt2PCS99LpHrHrLjHs8xEOJffGZZpNUiydIVddsLGg
	 0SVsCAzZt6Jaog4HpC056ufVRK3T5hhcPWSjSPnKuzoGjfMB3jw6KfckBnQU64+VPNg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798728358;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lMiFh8O5vQcso37nkyBDlcEAG91u3DpdJWYGKHtHGAE=;
	b=UL8txvbDbxeCud5G2pK5yz5YU9caQxYPxQrLfNEJkHSeFz9MPfqBcp8h2DYYYk/UTz+p
	 LbRg03mpq0RdD3sHv/p1J3uzPuwR48VK2q/0y8ph8eMTTEUmo5b1psmJvSyt/bAkxxlUI
	 YC5e+PTdXo+xyPbffgOEHbD5KJSetol3ZKrXaR3RfYDTQ6fYMU6F98D4M8acimw/NehWO
	 Wo2rNMThf4IoiZOuWGjtrfCIqlz3oKMpyJB3s+HQZDdPXHoFfYXmigxsjAW60FNg4Llzl
	 7PtHdrLJDoL3SI397W/Lh7cd9O5OLwPDCypMiLNuCQipvPDKQaYtTHtMANI4aqvZnUA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DDA5B1F00ACA;
	Thu, 31 Dec 2026 14:45:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798728358;
	bh=lMiFh8O5vQcso37nkyBDlcEAG91u3DpdJWYGKHtHGAE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JYB0GhuIu//AxJ3aRdti1WE7sGe7mTUNDQbyod0Ek4pxmkpZ9ijZso6QOhAmG5hR1
	 SQeVlbKICLghpjNbIEOUgKQl/vXBC0rSt6AvcKC8kGl7oC27uoZfkq1nNOxIE/IYiY
	 0A2UvTB0k12F/LV/aKnNTUokU1c0UH6GoOmCXMetMGtOyc8L7YtZIXrPayixaplKcG
	 EWjrT4e8d9HarBpxb0Pkz/mu9t0SjQF6jYSALUE8zXldeWnxlNhqroyt1qW5otV0Vd
	 bbbgDu3HTzGA/Fog3nBHwmfKQ3FAhwCMko62Wfp3ScX1U0b7OBr0mYNjN+zbVvOY3d
	 q8GPRlp7a5tSQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 63FE858EE6;
	Thu, 31 Dec 2026 14:45:56 +0000 (UTC)
From: Bruce Tsao via B4 Relay <devnull+bruce.tsao.analog.com@kernel.org>
Date: Thu, 31 Dec 2026 22:45:43 +0800
Subject: [PATCH v3 7/9] iio: dac: ad5758: add CRC support for the SPI
 frames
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
Message-Id: <20261231-ad5413-upstream-v3-7-cdb880ce3280@analog.com>
References: <20261231-ad5413-upstream-v3-0-cdb880ce3280@analog.com>
In-Reply-To: <20261231-ad5413-upstream-v3-0-cdb880ce3280@analog.com>
To: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux@analog.com, linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Bruce Tsao <bruce.tsao@analog.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798728353; l=4025;
 i=bruce.tsao@analog.com; s=20261017; h=from:subject:message-id;
 bh=sUbhc7WNMnU3PC4CknaBoUVFd0NKFrE2j4Kfnqhs2gA=;
 b=mccSQFO5bcT5aVskU8xWTu/ns7pzNzqR4SxexlXve4JtMpHyiMhe/vzb3sD5rvV3OvNI3uNx6
 O1DB1u5pHqGAU08R5HXZ70qMFqAcKOBBtEqB3ZFEJ8X3ZFZn76iw1Jg
X-Developer-Key: i=bruce.tsao@analog.com; a=ed25519;
 pk=dT7qI1i91oYvnYmY2ljmdZ0ZQoCZIzrQ8hnsyjuBedg=
X-Endpoint-Received: by B4 Relay for bruce.tsao@analog.com/20261017 with
 auth_id=1215
X-Original-From: Bruce Tsao <bruce.tsao@analog.com>
Reply-To: bruce.tsao@analog.com
Content-Transfer-Encoding: 7bit

From: Bruce Tsao <bruce.tsao@analog.com>

A device that keeps the SPI CRC enabled needs a CRC-8 over the first
three bytes of each frame, in the last byte. Compute it in
ad5758_spi_fill_frame() when the chip_info says that the device uses
the CRC. The AD5758 keeps the CRC disabled, so nothing changes for it.

The CRC of a readback frame is not checked, because it covers the live
status of the FAULT pin.

The CRC table is shared by all instances of the driver. Populate it
only once.

Signed-off-by: Bruce Tsao <bruce.tsao@analog.com>
---
 drivers/iio/dac/Kconfig  |  1 +
 drivers/iio/dac/ad5758.c | 24 +++++++++++++++++-------
 2 files changed, 18 insertions(+), 7 deletions(-)

diff --git a/drivers/iio/dac/Kconfig b/drivers/iio/dac/Kconfig
index e373885e7c7a..6352300db71f 100644
--- a/drivers/iio/dac/Kconfig
+++ b/drivers/iio/dac/Kconfig
@@ -320,6 +320,7 @@ config AD5755
 config AD5758
 	tristate "Analog Devices AD5758 DAC driver"
 	depends on SPI_MASTER
+	select CRC8
 	help
 	  Say yes here to build support for Analog Devices AD5758 single channel
 	  Digital to Analog Converter.
diff --git a/drivers/iio/dac/ad5758.c b/drivers/iio/dac/ad5758.c
index 3658552ec800..de74335e6b29 100644
--- a/drivers/iio/dac/ad5758.c
+++ b/drivers/iio/dac/ad5758.c
@@ -4,13 +4,15 @@
  *
  * Copyright 2018 Analog Devices Inc.
  *
- * TODO: Currently CRC is not supported in this driver
+ * TODO: Currently CRC is not supported for the AD5758
  */
 #include <linux/bsearch.h>
+#include <linux/crc8.h>
 #include <linux/delay.h>
 #include <linux/kernel.h>
 #include <linux/math64.h>
 #include <linux/module.h>
+#include <linux/once.h>
 #include <linux/property.h>
 #include <linux/regulator/consumer.h>
 #include <linux/spi/spi.h>
@@ -201,11 +203,15 @@ static const int ad5758_dc_dc_ilim[6] = {
 	150000, 200000, 250000, 300000, 350000, 400000
 };
 
-static void ad5758_spi_fill_frame(u8 *frame, unsigned int addr, u16 val)
+DECLARE_CRC8_TABLE(ad5758_crc8_table);
+
+/* The CRC covers the first three bytes of the 32-bit frame */
+static void ad5758_spi_fill_frame(struct ad5758_state *st, u8 *frame,
+				  unsigned int addr, u16 val)
 {
 	frame[0] = AD5758_WR_FLAG_MSK(addr);
 	put_unaligned_be16(val, &frame[1]);
-	frame[3] = 0;
+	frame[3] = st->chip->has_crc ? crc8(ad5758_crc8_table, frame, 3, 0) : 0;
 }
 
 static int ad5758_spi_reg_read(struct ad5758_state *st, unsigned int addr)
@@ -223,8 +229,8 @@ static int ad5758_spi_reg_read(struct ad5758_state *st, unsigned int addr)
 	};
 	int ret;
 
-	ad5758_spi_fill_frame(st->d8[0], AD5758_TWO_STAGE_READBACK_SELECT, addr);
-	ad5758_spi_fill_frame(st->d8[1], AD5758_NOP, 0);
+	ad5758_spi_fill_frame(st, st->d8[0], AD5758_TWO_STAGE_READBACK_SELECT, addr);
+	ad5758_spi_fill_frame(st, st->d8[1], AD5758_NOP, 0);
 
 	ret = spi_sync_transfer(st->spi, t, ARRAY_SIZE(t));
 	if (ret < 0)
@@ -237,7 +243,7 @@ static int ad5758_spi_reg_write(struct ad5758_state *st,
 				unsigned int addr,
 				unsigned int val)
 {
-	ad5758_spi_fill_frame(st->d8[0], addr, val);
+	ad5758_spi_fill_frame(st, st->d8[0], addr, val);
 
 	return spi_write(st->spi, st->d8[0], sizeof(st->d8[0]));
 }
@@ -690,7 +696,7 @@ static bool ad5758_is_valid_mode(enum ad5758_dc_dc_mode mode)
 static int ad5758_crc_disable(struct ad5758_state *st)
 {
 	/* Clear SPI_CRC_EN; 0x3A is the CRC-8 of the first three bytes */
-	ad5758_spi_fill_frame(st->d8[0], AD5758_DIGITAL_DIAG_CONFIG, 0x005C);
+	ad5758_spi_fill_frame(st, st->d8[0], AD5758_DIGITAL_DIAG_CONFIG, 0x005C);
 	st->d8[0][3] = 0x3A;
 
 	return spi_write(st->spi, st->d8[0], sizeof(st->d8[0]));
@@ -922,6 +928,10 @@ static int ad5758_probe(struct spi_device *spi)
 		return dev_err_probe(&spi->dev, ret,
 				     "Failed to enable the AVSS supply\n");
 
+	/* CRC-8, polynomial x^8 + x^2 + x + 1 */
+	if (st->chip->has_crc)
+		DO_ONCE_SLEEPABLE(crc8_populate_msb, ad5758_crc8_table, 0x07);
+
 	ret = ad5758_init(st);
 	if (ret < 0) {
 		dev_err(&spi->dev, "AD5758 init failed\n");

-- 
2.53.0


