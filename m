Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798728357;
	b=HQobokK9b6T94PjO6Cmt9pQinQ/KNPuL2DZKB4zbaOBfiMm1m8pSuEpEEP5ebyuO8C8n
	 J6dxaRWgoyH2lBFuaUHyTLSRdlsEjvaZlIzZE8fmfSveFpRXlyk0seQL5gQb5ec8xzCuq
	 YHutkCIVautIOB0GdCpsgaibU6csBkcwx1U+VlrSC2/JQs3utXF9HoYMEOnxeL5nAaqoU
	 D+ikV7bCaXkiL62u5gcko8c9B3wKRZYTPjBGkOhfTuRsGesoRLedp9Bmnj14/V2ePHInb
	 xl7q2rIY8eCy/+atAhqa5jzW/lQ0pyFqWP48O8o4dp3+s8Tv01dxVKvlhvPOr9BEwnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728357;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bMwvSvqcGej5vjRdVOp1yXstOZVDBvdUEVAhqfR7A3Q=;
	b=xPkzr7f1EqPBCd8hgd/MZqm1TVxOUm1FhlrjcNdAZa4WlntqlSDyT3MYjdkGttbfNb01
	 k6BdPJg2bGgB2dXcEvowFSaAcjLfuvK0Bg81BZSKXp8hZ5NeDeClRISm/L/2k+pXPSQBO
	 Fo11Azvawd53o3WOgk0Y9Hka8cU41LB+KPu5wkp5cXlb2KaVvOVlDPSSoOxYY3rmxDGBt
	 VnUEKX5vBtV6s29FvYN6WQsuCjkmcajW1c+jRHfLTjlejPWsYtKOPdEqhzFiTgOHMbEyt
	 3mCiDuNAhAcE9MlYbFYVJZLVOQaJ/U/lWGigX4f1n/bCc9LrS4t9VLMKoYlNAbJeU7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CfVLL6AP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F18E0606A696;
	Thu, 31 Dec 2026 14:45:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CfVLL6AP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798728356;
	b=YjMSzKOndbfw7u+y5u9q+RnBYnAdaNv50Y7BgAXMRZhN1Qg7Hzi79Ty9VIAqXosX4yf8
	 iVCdtytK6M+sTwPAHEBcFuRMZFuAcCDxXEXVZSl5o2FYTu+AxmXXCN4l5UJiP6U97tHBI
	 L2LaJvRjZjyljQZ2Q5Qd5Ov5eYnEI3ZyIl7azWgwulUnRTO9EmR2+ItEOM8pZtC0no9WX
	 juOPauFeSP9v1NDw7yZxyxjvK9JUrKhI1ja7+WsHW3v6iD23tIBT05BOTJ1y58xQD3Xw/
	 aLfLv0TDQ2mKKykh3v40VLuex5tSsuZnqDyXpa6TXyPDlu8u8pms5N3Eq5thbrrLTOQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798728356;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bMwvSvqcGej5vjRdVOp1yXstOZVDBvdUEVAhqfR7A3Q=;
	b=fKSWrrzMdWBmE7uyrSQC8lE5TX2lxtGcY+CScsfUC5ovMa/dgVYPcxSmnNn16EbSppfZ
	 sTgXe4eQ7LJrSZ4d2nkwLxBnsRO5R4FFeg9Mj35iqybBN9KyN0Teoo0utjL5MGsDDQLMb
	 MT/bcmEnUl9HfY7ldtfI/MiL5DwmTkNuMCoGL1ZDEcAxnzUckMWA0iQkV1j+544Aaw+gz
	 JhKeIuop7tQff2/WR3LLKL7qhDiY+uaZFPmdBcrINHRGGJUQyIjPJeJT2vzHwT6M+Gqw+
	 kD4wf8x0/1nTsLMh3NTfUKY/1cnZlRvh9ztAt7UX9dkI2pkxNiqhTFdWZ3TO3t4jXvQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1625B1F000DE;
	Thu, 31 Dec 2026 14:45:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798728356;
	bh=bMwvSvqcGej5vjRdVOp1yXstOZVDBvdUEVAhqfR7A3Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CfVLL6APsYahrNflIu1keoCu6hFuRX9pvidpf6GQVP5d4aNtazUsZ7+R+EdWmtpbk
	 fRKFQyr8Que0vyeYUciTR+F0qXJNa0Sgshy58OdchxwmLyHYSVU0T962AUuiq75evz
	 /GndxJiC+jzFZFFB7afItIfUezrs+x3fzehDOR2FpWTSsuVMqRIW+FI+C3AS+TGKMs
	 qdeVujGlVWo3U6J6YsIUvnKJUnaz5KkMkbrRonTuStz0ISJQyyudgf7NY6IT1IyHoF
	 9LVvy0PUUFO2zIXFe4zXhnL1quWoVzQiW+PJelMmvQi2l6DDuUc974qR8bBUNc8rVm
	 1tKXV+6TRPy0g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8E61458EDB;
	Thu, 31 Dec 2026 14:45:55 +0000 (UTC)
From: Bruce Tsao via B4 Relay <devnull+bruce.tsao.analog.com@kernel.org>
Date: Thu, 31 Dec 2026 22:45:40 +0800
Subject: [PATCH v3 4/9] iio: dac: ad5758: build SPI frames in a byte buffer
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
Message-Id: <20261231-ad5413-upstream-v3-4-cdb880ce3280@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798728353; l=4335;
 i=bruce.tsao@analog.com; s=20261017; h=from:subject:message-id;
 bh=3Qt4w9yfr3mX4eGBoSWIwdgQrZO9FPGT+Tv3OEw+nQc=;
 b=dBbuaxVDHMLb4B3S+FLXQGd2m/s8E0A66FYDRy1EijooPBvy8OyFItMCDL1j7T2hmmHOJFq1f
 v4giY4urbXuBWcFV2MocZ8Kx05TAJHovssxGPRIwg7G5LQU2Ot3AHkS
X-Developer-Key: i=bruce.tsao@analog.com; a=ed25519;
 pk=dT7qI1i91oYvnYmY2ljmdZ0ZQoCZIzrQ8hnsyjuBedg=
X-Endpoint-Received: by B4 Relay for bruce.tsao@analog.com/20261017 with
 auth_id=1215
X-Original-From: Bruce Tsao <bruce.tsao@analog.com>
Reply-To: bruce.tsao@analog.com
Content-Transfer-Encoding: 7bit

From: Bruce Tsao <bruce.tsao@analog.com>

The SPI frames are built as a native integer and converted with
cpu_to_be32() into a __be32 buffer. Build them in a u8 buffer instead:
the address byte, the 16-bit value with put_unaligned_be16() and the
last byte, which is 0 as long as the CRC is not used. Read the value
back with get_unaligned_be16().

The frame that disables the CRC carries a CRC byte of its own, as the
CRC is still enabled when it is sent: 0x3A is the CRC-8 of the three
bytes before it. Give it as a separate byte instead of as part of a
32-bit constant.

This prepares for devices that need a CRC over the first three bytes
of each frame.

The bytes sent to the AD5758 are unchanged. The only difference is for
a register read through debugfs with an address above 0xFFFF: the
excess bits used to be ORed into the command byte and are now dropped.

Signed-off-by: Bruce Tsao <bruce.tsao@analog.com>
---
 drivers/iio/dac/ad5758.c | 44 ++++++++++++++++++++++++--------------------
 1 file changed, 24 insertions(+), 20 deletions(-)

diff --git a/drivers/iio/dac/ad5758.c b/drivers/iio/dac/ad5758.c
index 614f421bdb03..f75cd1f06752 100644
--- a/drivers/iio/dac/ad5758.c
+++ b/drivers/iio/dac/ad5758.c
@@ -13,6 +13,7 @@
 #include <linux/module.h>
 #include <linux/property.h>
 #include <linux/spi/spi.h>
+#include <linux/unaligned.h>
 #include <linux/gpio/consumer.h>
 
 #include <linux/iio/iio.h>
@@ -118,7 +119,7 @@ struct ad5758_range {
  * @dc_dc_ilim:	variable which stores the dc-to-dc converter current limit
  * @slew_time:	variable which stores the target slew time
  * @pwr_down:	variable which contains whether a channel is powered down or not
- * @d32:	spi transfer buffers
+ * @d8:	spi transfer buffers
  */
 struct ad5758_state {
 	struct spi_device *spi;
@@ -130,7 +131,7 @@ struct ad5758_state {
 	unsigned int dc_dc_ilim;
 	unsigned int slew_time;
 	bool pwr_down;
-	__be32 d32[3] __aligned(IIO_DMA_MINALIGN);
+	u8 d8[3][4] __aligned(IIO_DMA_MINALIGN);
 };
 
 /*
@@ -195,41 +196,45 @@ static const int ad5758_dc_dc_ilim[6] = {
 	150000, 200000, 250000, 300000, 350000, 400000
 };
 
+static void ad5758_spi_fill_frame(u8 *frame, unsigned int addr, u16 val)
+{
+	frame[0] = AD5758_WR_FLAG_MSK(addr);
+	put_unaligned_be16(val, &frame[1]);
+	frame[3] = 0;
+}
+
 static int ad5758_spi_reg_read(struct ad5758_state *st, unsigned int addr)
 {
 	struct spi_transfer t[] = {
 		{
-			.tx_buf = &st->d32[0],
-			.len = 4,
+			.tx_buf = st->d8[0],
+			.len = sizeof(st->d8[0]),
 			.cs_change = 1,
 		}, {
-			.tx_buf = &st->d32[1],
-			.rx_buf = &st->d32[2],
-			.len = 4,
+			.tx_buf = st->d8[1],
+			.rx_buf = st->d8[2],
+			.len = sizeof(st->d8[1]),
 		},
 	};
 	int ret;
 
-	st->d32[0] = cpu_to_be32(
-		(AD5758_WR_FLAG_MSK(AD5758_TWO_STAGE_READBACK_SELECT) << 24) |
-		(addr << 8));
-	st->d32[1] = cpu_to_be32(AD5758_WR_FLAG_MSK(AD5758_NOP) << 24);
+	ad5758_spi_fill_frame(st->d8[0], AD5758_TWO_STAGE_READBACK_SELECT, addr);
+	ad5758_spi_fill_frame(st->d8[1], AD5758_NOP, 0);
 
 	ret = spi_sync_transfer(st->spi, t, ARRAY_SIZE(t));
 	if (ret < 0)
 		return ret;
 
-	return (be32_to_cpu(st->d32[2]) >> 8) & 0xFFFF;
+	return get_unaligned_be16(&st->d8[2][1]);
 }
 
 static int ad5758_spi_reg_write(struct ad5758_state *st,
 				unsigned int addr,
 				unsigned int val)
 {
-	st->d32[0] = cpu_to_be32((AD5758_WR_FLAG_MSK(addr) << 24) |
-				 ((val & 0xFFFF) << 8));
+	ad5758_spi_fill_frame(st->d8[0], addr, val);
 
-	return spi_write(st->spi, &st->d32[0], sizeof(st->d32[0]));
+	return spi_write(st->spi, st->d8[0], sizeof(st->d8[0]));
 }
 
 static int ad5758_spi_write_mask(struct ad5758_state *st,
@@ -679,12 +684,11 @@ static bool ad5758_is_valid_mode(enum ad5758_dc_dc_mode mode)
 
 static int ad5758_crc_disable(struct ad5758_state *st)
 {
-	unsigned int mask;
-
-	mask = (AD5758_WR_FLAG_MSK(AD5758_DIGITAL_DIAG_CONFIG) << 24) | 0x5C3A;
-	st->d32[0] = cpu_to_be32(mask);
+	/* Clear SPI_CRC_EN; 0x3A is the CRC-8 of the first three bytes */
+	ad5758_spi_fill_frame(st->d8[0], AD5758_DIGITAL_DIAG_CONFIG, 0x005C);
+	st->d8[0][3] = 0x3A;
 
-	return spi_write(st->spi, &st->d32[0], 4);
+	return spi_write(st->spi, st->d8[0], sizeof(st->d8[0]));
 }
 
 static int ad5758_find_out_range(struct ad5758_state *st,

-- 
2.53.0


