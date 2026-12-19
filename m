Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797700876;
	b=SP7+KZmzUgy0kRGLS72UYOAy7gSu87n6qGwnUQSeFnqKBnvriFjOgZXvJ+7EZ0IWboRf
	 19jB6NnyUKrFYs5fU7xYSRSStoCe4QW2tLeVvnAhhCzNuCjldmP3Gx81+vxpk1Ic9V+Qk
	 FBuqEOEMw/hp2OJz4Cs7RXLMIpfXp2CJQG02Mr0+Oys+0gukV6TCZH4Q1ukI1vyZHkM12
	 8VN7bnqv3ZUWZEXr8zlS96+wT8GscuL19drGiGuumm9DVywVbjsTGCFOF9cfffQs3WGm3
	 nb+qjGN2eyojs81u9I7aiwEsuPWBV6g0D/ztBRjZtFp2tqYIEZwUSWM0OFqcya0bqqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700876;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ESotYRwKhuGxGhxQGUv2axo02dmytr9u4P+QZ/1aJz8=;
	b=H2zxudSPXSi1QKFjb7I7rJtLxcHz5cntiuyHgxGDELjgBcxKJtdZCVrxJrQePY3yLyAC
	 79karGBdVwm5vnydJ0/kIet+cTvfbe4s/U7/+hIX5Fspvtgcjc8XuZw7ciwy2trU0KsVL
	 LCTpS464jN+bYhyH0HgnNzqEzNKqohBm7vmTCnB814fnqqgfKss25qx8S1G1EfwRb1yc7
	 D5h01ra/rghRy7gSiJCk/SmI49UB7h1lF3PIPnR9ux6/9O++Vg7qZoWDlJvl4wivIr8eG
	 uT+KOxNVrTAbVu4hrzDPCFtY8C5PLu94tagir5cevslmlSQ8gLC5CUavtiP0dGrrDSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HJA+h3pN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E076F606A682;
	Sat, 19 Dec 2026 17:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HJA+h3pN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797700875;
	b=q4DXlRx/Si70QUCUwuB4LIU3nr1+J0lhThmOPQ5ANQ6fYXAuNMie+FTrk0RTvstq7pPL
	 xiumv9ueIpdjlP4egb7CBYO9isGTsaHwmPZu9cSulooMJl8nL8ciEFNZf9DGAtsyg4CPq
	 wXFvLeqPW04nG7UQdmn91rhmLkVlUFdYcTVdcQd3ObkfIbo+BhkhK8yeFfdniEql7SgfS
	 D8grNUqCcbhinx26zkGzNIDs6TmvmMHrkpwHPKmlau+yu3nBAyHZhulWl4ymgDRT92FNO
	 uYJtYj8GFJ6n8Hk892cctTSpxFlq/Qug2ZvHR1KH6zybOjSqAaPjoivpIC0zOMhNkrQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797700875;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ESotYRwKhuGxGhxQGUv2axo02dmytr9u4P+QZ/1aJz8=;
	b=raSDxpWz3uoatiCVQXEWPpJgLfawo6wHApbZ9LIdNMQhErrCJiDj5Ct0vRVVATtSEFvm
	 s3bYepz75yjPniIt9W07MRQiPfMh4KSG9utpXZPAnAlje5xGtI4sPKxiilr8vEGvGMNUf
	 5SPl2efrV1QrgksMebUr36dnehWRpHwVXbE69tVl3eEqxOEBabbQkYh71Nxm97uC5uOLV
	 l0cp8sY2I1pqMn69A2kkb70cr31SmYBxgbpAguLTnSsnFebmDuAncxOw207U0k3RBJjg1
	 kOvEaE5D3oWZNvv6qcmXDtJHON+1zChiaf2haLLy6PPWFfuOs8DGUYSYftYU/MBEFrg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9BC461F000DC;
	Sat, 19 Dec 2026 17:21:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797700875;
	bh=ESotYRwKhuGxGhxQGUv2axo02dmytr9u4P+QZ/1aJz8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HJA+h3pNUwpQC7SWnLGmRYF0CckjuC5zuYpi5+L6fh+9jDooE6TjMgx0K1ZVg2cX9
	 13Hgw5m5P/9jotxgkYUeaeBBzOWZbJvWsNiruI5NYX8I0pMwyGB0XcjXGk5mjMsD1v
	 OVqlH4+i3d1fqdBhonyJCxczd4krto/+arQa5AUKNXHZ1phU4gr4kuIBDcT/n4xeYL
	 pou2bJDdebHQvP4lND1cybtCgJrzHLZIIMbf3aYS1werONNYEcwwWazssm1j8B5lr3
	 Zd6xFBG2i9odcvPGU4FRTqFf/dB5CNaKzh/h0czLc0+ALbJYJDmMR0c96ZHnvrymJh
	 Hb+W6LCEQiGjw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 29FCA55977;
	Sat, 19 Dec 2026 17:21:14 +0000 (UTC)
From: Bruce Tsao via B4 Relay <devnull+bruce.tsao.analog.com@kernel.org>
Date: Sun, 20 Dec 2026 01:20:07 +0800
Subject: [PATCH v2 3/4] iio: dac: ad5758: build SPI frames in a byte buffer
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
Message-Id: <20261220-ad5413-upstream-v2-3-d4ec64d1431c@analog.com>
References: <20261220-ad5413-upstream-v2-0-d4ec64d1431c@analog.com>
In-Reply-To: <20261220-ad5413-upstream-v2-0-d4ec64d1431c@analog.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-iio@vger.kernel.org, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux@analog.com, 
 Bruce Tsao <bruce.tsao@analog.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797700872; l=3930;
 i=bruce.tsao@analog.com; s=20261017; h=from:subject:message-id;
 bh=mKSmP6mVy1pNc7PFaFkTNDSfcUk1TTO/0Fp/O+m1ItY=;
 b=m6gsf+7Ds5EfoET5HeYR5yE4oAyCQ453S0Yd4xlb/N4eYpb6nTQZTwHq5FokXNdhLaBB0gnIx
 GiJBNK87z4oCFdRlnFEec7uNarfTalME6npE06Ij5S/19Rm5cUU68he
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

This prepares for devices that need a CRC over the first three bytes
of each frame.

The bytes sent to the AD5758 are unchanged. The only difference is for
a register read through debugfs with an address above 0xFFFF: the
excess bits used to be ORed into the command byte and are now dropped.

Signed-off-by: Bruce Tsao <bruce.tsao@analog.com>
---
 drivers/iio/dac/ad5758.c | 41 ++++++++++++++++++++++++-----------------
 1 file changed, 24 insertions(+), 17 deletions(-)

diff --git a/drivers/iio/dac/ad5758.c b/drivers/iio/dac/ad5758.c
index 73e39e3529a3..b88e1b1e528c 100644
--- a/drivers/iio/dac/ad5758.c
+++ b/drivers/iio/dac/ad5758.c
@@ -13,6 +13,7 @@
 #include <linux/module.h>
 #include <linux/property.h>
 #include <linux/spi/spi.h>
+#include <linux/unaligned.h>
 #include <linux/gpio/consumer.h>
 
 #include <linux/iio/iio.h>
@@ -116,7 +117,7 @@ struct ad5758_range {
  * @dc_dc_ilim:	variable which stores the dc-to-dc converter current limit
  * @slew_time:	variable which stores the target slew time
  * @pwr_down:	variable which contains whether a channel is powered down or not
- * @d32:	spi transfer buffers
+ * @d8:	spi transfer buffers
  */
 struct ad5758_state {
 	struct spi_device *spi;
@@ -128,7 +129,7 @@ struct ad5758_state {
 	unsigned int dc_dc_ilim;
 	unsigned int slew_time;
 	bool pwr_down;
-	__be32 d32[3] __aligned(IIO_DMA_MINALIGN);
+	u8 d8[3][4] __aligned(IIO_DMA_MINALIGN);
 };
 
 /*
@@ -193,41 +194,47 @@ static const int ad5758_dc_dc_ilim[6] = {
 	150000, 200000, 250000, 300000, 350000, 400000
 };
 
+static void ad5758_spi_fill_frame(u8 *frame, unsigned int addr,
+				  unsigned int val)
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
+	ad5758_spi_fill_frame(st->d8[0], AD5758_TWO_STAGE_READBACK_SELECT,
+			      addr);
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
@@ -680,9 +687,9 @@ static int ad5758_crc_disable(struct ad5758_state *st)
 	unsigned int mask;
 
 	mask = (AD5758_WR_FLAG_MSK(AD5758_DIGITAL_DIAG_CONFIG) << 24) | 0x5C3A;
-	st->d32[0] = cpu_to_be32(mask);
+	put_unaligned_be32(mask, st->d8[0]);
 
-	return spi_write(st->spi, &st->d32[0], 4);
+	return spi_write(st->spi, st->d8[0], sizeof(st->d8[0]));
 }
 
 static int ad5758_find_out_range(struct ad5758_state *st,

-- 
2.53.0


