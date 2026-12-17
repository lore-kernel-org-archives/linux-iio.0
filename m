Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797514365;
	b=kVvXVI1Ffl1lZ2AqmjSiRuOpav6xxd78IbPEL8M1ZmNATSudC2ZqDPqbI1g0DagMhnNs
	 ejRINtPcstMB7hAgl4X+fEbukRCbfRvQJyV4olVefkl+BnvhqifFrO+Rh/EFlHinJ8DVI
	 8mIThn6ntHGYJ1oer0cvZxcMa9cox0UAfBGC6aaiwBIT3VwBFBCADEAZVtYX+2ZUWh48i
	 1cOvOLfae2TqqSi26W+WQglS3m+xHykKLwpKmppwv17UnPLvND2c/AbAL3IvqHd9nYBtu
	 1Lxf8PoNl0+JeYui2tyR+RRFCl6HW/isuEX9YWqqNi8xRdy7ozv1cBAP0Aqn/ey+r+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514365;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=t/6gVqV/pf3zU6RXcd7tcJS7bg/LnzkPAQievZToguE=;
	b=e4/kLawXVFB/t23kusXctbG67PaADgnqN5gmKlRez1LREASJLdxJkWYYszFMTdONOedt
	 PUkfvu445ju32+LtB2vkHiOSzi1SJXQKuirht5uWCTl+fDX+QT4gLo3Rbw96cb9m7Z/1I
	 uytOC5rH1Eh07JPA2pAUqqZpYpfiYN9FsQeeXOblj3hhTqw4sCIGegpV8X+2I0BpN8zFs
	 86SAFuxZpFACyhUDpLxxTtsBBVTeILN+xWEKLjtxUE0ddr6aynBTh87hRgwQOiKEGETFJ
	 Hk3G+mx9iRr+y5wCCqQvnqE9m/q/RdFrmjjYs8CfJ1lxtFHDH8bXU44kFy0A1RfOoFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JqRAl0UD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92911606A33C;
	Thu, 17 Dec 2026 13:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JqRAl0UD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797514365;
	b=XiCHHkvRkooMhHLFIgCYMQfXpbWSAmsjl4MOzh7c6rE2nUw2yb5p8rHFfQ+giskZAcah
	 sIaQOauaMNamdLl+vQ5oDye3pLqEch9oTMZ4gS5PbIAqHDAOOQQA/wF7sV3r1u2G3MFt4
	 A6psRQGlJgltDQ1rFvvFUN2de0BlleJyQWqX0qsespAZTpLYBiPfnncDNm6+ru5ZDHyJC
	 3/TdUb9ZW8KOjyCS3tXIltIkKk6SNGryk8TUpzfQT9Z3GtbcGtN4ThiSBic38BJ5kZatc
	 ScvcUeJ89zZih0jYE7W+b9oG/UlTc5NOqe1NfX7etJYox5kV6w6Hpxmcfc9Gyf4CDzQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514365;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=t/6gVqV/pf3zU6RXcd7tcJS7bg/LnzkPAQievZToguE=;
	b=F3tOhmT6s/1eaiKkxU29cAtjlJJh8/HiOiTFFCz/hh9K2ErvN7k1p1E0tWhqOvMiNYYJ
	 GPeDCLLlOHTDk/JfNNis6lXlIz9bqG7M2JutDo710vgHNh/TTd2qTS9ERJBNoI14ovEzy
	 a6zYW93b5+g7pSeKDT/YXoACtYvZbs39ZtBHOogVYWGVfkVqH5TIa8bOsYff+jdP05GvB
	 bsjyKgtmiJu6aelrPklAXFdjwx/HoJdhKFxhwjbsjN7+Yr+0gvDcpK1IbsZWjPCBv4JWQ
	 rj9UMl2k2ZC7mrfMnIn9mRDTAJkAM9Xf7KST/ak7IvA2bq98qlZUgZhClRouUt7QKWQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 31DD61F01567;
	Thu, 17 Dec 2026 13:32:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514365;
	bh=t/6gVqV/pf3zU6RXcd7tcJS7bg/LnzkPAQievZToguE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JqRAl0UDaLjw3o1kwp9n5Xs/9MTQoKIPpZEB7geEGKIBh3Ed9XldAmCPR8mmy7RHJ
	 j3PWVBcO5p0e3WhtfBkkzqK30++9IcJOT2pUOyW0eUXY/A3F12zOfINgHTuDW2HdxP
	 2fAESLP3hGHVNS3TuQVP5Sb+Aox2nCVXgENHOUy8v1VUCSoaKpzKWw24hI8Jn0b3nq
	 Iw12+4d48QnjL2g8I4D2J3eKS/jkMGGt1M0OM0cdZmwl0XnoSr56pq9C3NR/53h3Rf
	 HrhwL9hax7aKaRq6AWu/WbpKyU59yaumuKRf422n2iOr27G491ShEXHw4eibizgufp
	 Arv0IKDxY3KWg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B66DC54CC6;
	Thu, 17 Dec 2026 13:32:43 +0000 (UTC)
From: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Date: Thu, 17 Dec 2026 15:31:01 +0200
Subject: [PATCH 4/4] iio: accel: kx022a: add KX120-1089 support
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
Message-Id: <20261217-6768-kx022-v1-4-490d0ccd4c57@protonmail.com>
References: <20261217-6768-kx022-v1-0-490d0ccd4c57@protonmail.com>
In-Reply-To: <20261217-6768-kx022-v1-0-490d0ccd4c57@protonmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matti Vaittinen <mazziesaccount@gmail.com>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 Roman Vivchar <rva333@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797514361; l=9649;
 i=rva333@protonmail.com; s=20260510; h=from:subject:message-id;
 bh=NrVsrhgiALvh/mLQIFx4pI639Ffz/Iob9nBRDjwx+oA=;
 b=8rNpo/axrmSpiw7J12qtioHOpTyyMCt6kye//RCNFXBYnZ/PdWyTnCzirrmJg6kXXHfVmP6wM
 DCjmi4gWMoTCmGjdP78zmLbezSkfo7ppRJeHyCgF95ZzXj4nc2zZ+jm
X-Developer-Key: i=rva333@protonmail.com; a=ed25519;
 pk=zww/nWjBGoQ4POXCG0BV6fx2iuXK6jx77rsKPA5YK5Y=
X-Endpoint-Received: by B4 Relay for rva333@protonmail.com/20260510 with
 auth_id=777
X-Original-From: Roman Vivchar <rva333@protonmail.com>
Reply-To: rva333@protonmail.com
Content-Transfer-Encoding: 7bit

From: Roman Vivchar <rva333@protonmail.com>

The KX120-1089 is a 3-axis accelerometer found in smartphones such as
Realme C3. It has chip ID 0x49, supports +/- 2G, 4G and 8G ranges, uses
different ODR register encoding, and features a 2048 byte FIFO with an
11-bit sample level in BUF_STATUS_1/2 and 10-bit watermark split in
BUF_CNTL{1,2} registers.

Add support for this chip.

Signed-off-by: Roman Vivchar <rva333@protonmail.com>
---
 drivers/iio/accel/Kconfig             |  4 +-
 drivers/iio/accel/kionix-kx022a-i2c.c |  2 +
 drivers/iio/accel/kionix-kx022a-spi.c |  2 +
 drivers/iio/accel/kionix-kx022a.c     | 88 +++++++++++++++++++++++++++++++++++
 drivers/iio/accel/kionix-kx022a.h     |  4 ++
 5 files changed, 98 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/accel/Kconfig b/drivers/iio/accel/Kconfig
index c6fce69ac470..e7c4d857ea4c 100644
--- a/drivers/iio/accel/Kconfig
+++ b/drivers/iio/accel/Kconfig
@@ -480,7 +480,7 @@ config IIO_KX022A_SPI
 	help
 	  Enable support for the Kionix digital tri-axis accelerometers
 	  connected to SPI interface. Supported devices are:
-	    KX022A, KX132-1211, KX132ACR-LBZ
+	    KX022A, KX120-1089, KX132-1211, KX132ACR-LBZ
 
 config IIO_KX022A_I2C
 	tristate "Kionix KX022A tri-axis digital accelerometer I2C interface"
@@ -490,7 +490,7 @@ config IIO_KX022A_I2C
 	help
 	  Enable support for the Kionix digital tri-axis accelerometers
 	  connected to I2C interface. Supported devices are:
-	    KX022A, KX132-1211, KX132ACR-LBZ
+	    KX022A, KX120-1089, KX132-1211, KX132ACR-LBZ
 
 config KXSD9
 	tristate "Kionix KXSD9 Accelerometer Driver"
diff --git a/drivers/iio/accel/kionix-kx022a-i2c.c b/drivers/iio/accel/kionix-kx022a-i2c.c
index 42388636ca31..62eb6b24476a 100644
--- a/drivers/iio/accel/kionix-kx022a-i2c.c
+++ b/drivers/iio/accel/kionix-kx022a-i2c.c
@@ -37,6 +37,7 @@ static int kx022a_i2c_probe(struct i2c_client *i2c)
 
 static const struct i2c_device_id kx022a_i2c_id[] = {
 	{ .name = "kx022a", .driver_data = (kernel_ulong_t)&kx022a_chip_info },
+	{ .name = "kx120-1089", .driver_data = (kernel_ulong_t)&kx120_chip_info },
 	{ .name = "kx132-1211", .driver_data = (kernel_ulong_t)&kx132_chip_info },
 	{ .name = "kx134-1211", .driver_data = (kernel_ulong_t)&kx134_chip_info },
 	{ .name = "kx132acr-lbz", .driver_data = (kernel_ulong_t)&kx132acr_chip_info },
@@ -47,6 +48,7 @@ MODULE_DEVICE_TABLE(i2c, kx022a_i2c_id);
 
 static const struct of_device_id kx022a_of_match[] = {
 	{ .compatible = "kionix,kx022a", .data = &kx022a_chip_info },
+	{ .compatible = "kionix,kx120-1089", .data = &kx120_chip_info },
 	{ .compatible = "kionix,kx132-1211", .data = &kx132_chip_info },
 	{ .compatible = "kionix,kx134-1211", .data = &kx134_chip_info },
 	{ .compatible = "rohm,kx132acr-lbz", .data = &kx132acr_chip_info },
diff --git a/drivers/iio/accel/kionix-kx022a-spi.c b/drivers/iio/accel/kionix-kx022a-spi.c
index e30d21083dc8..f8f5836e0e75 100644
--- a/drivers/iio/accel/kionix-kx022a-spi.c
+++ b/drivers/iio/accel/kionix-kx022a-spi.c
@@ -37,6 +37,7 @@ static int kx022a_spi_probe(struct spi_device *spi)
 
 static const struct spi_device_id kx022a_id[] = {
 	{ .name = "kx022a", .driver_data = (kernel_ulong_t)&kx022a_chip_info },
+	{ .name = "kx120-1089", .driver_data = (kernel_ulong_t)&kx120_chip_info },
 	{ .name = "kx132-1211", .driver_data = (kernel_ulong_t)&kx132_chip_info },
 	{ .name = "kx134-1211", .driver_data = (kernel_ulong_t)&kx134_chip_info },
 	{ .name = "kx132acr-lbz", .driver_data = (kernel_ulong_t)&kx132acr_chip_info },
@@ -47,6 +48,7 @@ MODULE_DEVICE_TABLE(spi, kx022a_id);
 
 static const struct of_device_id kx022a_of_match[] = {
 	{ .compatible = "kionix,kx022a", .data = &kx022a_chip_info },
+	{ .compatible = "kionix,kx120-1089", .data = &kx120_chip_info },
 	{ .compatible = "kionix,kx132-1211", .data = &kx132_chip_info },
 	{ .compatible = "kionix,kx134-1211", .data = &kx134_chip_info },
 	{ .compatible = "rohm,kx132acr-lbz", .data = &kx132acr_chip_info },
diff --git a/drivers/iio/accel/kionix-kx022a.c b/drivers/iio/accel/kionix-kx022a.c
index 870729cfeef0..ee772fc244dd 100644
--- a/drivers/iio/accel/kionix-kx022a.c
+++ b/drivers/iio/accel/kionix-kx022a.c
@@ -6,6 +6,7 @@
  */
 
 #include <linux/array_size.h>
+#include <linux/bitfield.h>
 #include <linux/bitmap.h>
 #include <linux/cleanup.h>
 #include <linux/delay.h>
@@ -55,6 +56,9 @@
 #define KX022A_FIFO_MAX_BYTES					\
 	(KX022A_FIFO_LENGTH * KX022A_FIFO_SAMPLES_SIZE_BYTES)
 
+/* The KX120 has FIFO which can store 340 samples of HiRes data. */
+#define KX120_FIFO_LENGTH			340
+
 enum {
 	KX022A_STATE_SAMPLE,
 	KX022A_STATE_FIFO,
@@ -162,6 +166,33 @@ static const struct regmap_config kx022a_regmap_config = {
 	.cache_type = REGCACHE_MAPLE,
 };
 
+static const struct regmap_range kx120_write_only_ranges[] = {
+	{
+		.range_min = KX022A_REG_SELF_TEST,
+		.range_max = KX022A_REG_SELF_TEST,
+	}, {
+		.range_min = KX022A_REG_BUF_CLEAR,
+		.range_max = KX022A_REG_BUF_CLEAR,
+	},
+};
+
+static const struct regmap_access_table kx120_wo_regs = {
+	.no_ranges = &kx120_write_only_ranges[0],
+	.n_no_ranges = ARRAY_SIZE(kx120_write_only_ranges),
+};
+
+static const struct regmap_config kx120_regmap_config = {
+	.reg_bits = 8,
+	.val_bits = 8,
+	.volatile_table = &kx022a_volatile_regs,
+	.rd_table = &kx120_wo_regs,
+	.wr_table = &kx022a_ro_regs,
+	.rd_noinc_table = &kx022a_nir_regs,
+	.precious_table = &kx022a_precious_regs,
+	.max_register = KX022A_MAX_REGISTER,
+	.cache_type = REGCACHE_MAPLE,
+};
+
 /* Regmap configs kx132 */
 static const struct regmap_range kx132_volatile_ranges[] = {
 	{
@@ -402,6 +433,10 @@ static const u8 kx022a_odr_regvals[] = {
 	0x0, 0x1, 0x2, 0x3, 0x4, 0x5, 0x6, 0x7, 0x8,
 };
 
+static const u8 kx120_odr_regvals[] = {
+	0x8, 0x9, 0xa, 0xb, 0x0, 0x1, 0x2, 0x3, 0x4,
+};
+
 /*
  * range is typically +-2G/4G/8G/16G, distributed over the amount of bits.
  * The scale table can be calculated using
@@ -421,6 +456,13 @@ static const int kx022a_scale_table[][2] = {
 	{ 0, 4788403 },
 };
 
+/* KX120 ranges are (+/-) 2, 4, 8 G */
+static const int kx120_scale_table[][2] = {
+	{ 0, 598550 },
+	{ 0, 1197101 },
+	{ 0, 2394202 },
+};
+
 /* KX134ACR-LBZ ranges are (+/-) 8, 16, 32, 64 G */
 static const int kx134acr_lbz_scale_table[][2] = {
 	{ 0, 2394202 },
@@ -633,6 +675,21 @@ static int kx022a_fifo_set_wmi(struct kx022a_data *data)
 				  KX022A_MASK_WM_TH, threshold);
 }
 
+static int kx120_fifo_set_wmi(struct kx022a_data *data)
+{
+	int ret;
+
+	ret = regmap_write(data->regmap, data->chip_info->buf_cntl1,
+			   data->watermark & 0xff);
+	if (ret)
+		return ret;
+
+	return regmap_update_bits(data->regmap, data->chip_info->buf_cntl2,
+				  KX120_MASK_WM_TH_HI,
+				  FIELD_PREP(KX120_MASK_WM_TH_HI,
+					     data->watermark >> 8));
+}
+
 static int kx022a_get_axis(struct kx022a_data *data,
 			   struct iio_chan_spec const *chan,
 			   int *val)
@@ -1239,6 +1296,37 @@ const struct kx022a_chip_info kx022a_chip_info = {
 };
 EXPORT_SYMBOL_NS_GPL(kx022a_chip_info, "IIO_KX022A");
 
+const struct kx022a_chip_info kx120_chip_info = {
+	.name				= "kx120-1089",
+	.regmap_config			= &kx120_regmap_config,
+	.channels			= kx022a_channels,
+	.num_channels			= ARRAY_SIZE(kx022a_channels),
+	.scale_table			= kx120_scale_table,
+	.scale_table_size		= ARRAY_SIZE(kx120_scale_table) *
+					  ARRAY_SIZE(kx120_scale_table[0]),
+	.odr_regvals			= kx120_odr_regvals,
+	.fifo_length			= KX120_FIFO_LENGTH,
+	.who				= KX022A_REG_WHO,
+	.id				= KX120_ID,
+	.cntl				= KX022A_REG_CNTL,
+	.cntl2				= KX022A_REG_CNTL2,
+	.odcntl				= KX022A_REG_ODCNTL,
+	.buf_cntl1			= KX022A_REG_BUF_CNTL1,
+	.buf_cntl2			= KX022A_REG_BUF_CNTL2,
+	.buf_clear			= KX022A_REG_BUF_CLEAR,
+	.buf_status1			= KX022A_REG_BUF_STATUS_1,
+	.buf_smp_lvl_mask		= KX120_MASK_BUF_SMP_LVL,
+	.buf_read			= KX022A_REG_BUF_READ,
+	.inc1				= KX022A_REG_INC1,
+	.inc4				= KX022A_REG_INC4,
+	.inc5				= KX022A_REG_INC5,
+	.inc6				= KX022A_REG_INC6,
+	.xout_l				= KX022A_REG_XOUT_L,
+	.get_fifo_bytes_available	= kx132_get_fifo_bytes_available,
+	.fifo_set_wmi			= kx120_fifo_set_wmi,
+};
+EXPORT_SYMBOL_NS_GPL(kx120_chip_info, "IIO_KX022A");
+
 const struct kx022a_chip_info kx132_chip_info = {
 	.name			  = "kx132-1211",
 	.regmap_config		  = &kx132_regmap_config,
diff --git a/drivers/iio/accel/kionix-kx022a.h b/drivers/iio/accel/kionix-kx022a.h
index 3d1149fcdd4c..dc11026a2fb3 100644
--- a/drivers/iio/accel/kionix-kx022a.h
+++ b/drivers/iio/accel/kionix-kx022a.h
@@ -13,6 +13,7 @@
 
 #define KX022A_REG_WHO		0x0f
 #define KX022A_ID		0xc8
+#define KX120_ID		0x49
 #define KX132ACR_LBZ_ID		0xd8
 #define KX134ACR_LBZ_ID		0xcc
 
@@ -51,8 +52,10 @@
 #define KX022A_REG_BUF_CNTL2	0x3b
 #define KX022A_MASK_BUF_EN	BIT(7)
 #define KX022A_MASK_BRES16	BIT(6)
+#define KX120_MASK_WM_TH_HI	GENMASK(3, 2)
 #define KX022A_REG_BUF_STATUS_1	0x3c
 #define KX022A_REG_BUF_STATUS_2	0x3d
+#define KX120_MASK_BUF_SMP_LVL	GENMASK(10, 0)
 #define KX022A_REG_BUF_CLEAR	0x3e
 #define KX022A_REG_BUF_READ	0x3f
 #define KX022A_MASK_ODR		GENMASK(3, 0)
@@ -204,6 +207,7 @@ struct kx022a_chip_info {
 int kx022a_probe_internal(struct device *dev, const struct kx022a_chip_info *chip_info);
 
 extern const struct kx022a_chip_info kx022a_chip_info;
+extern const struct kx022a_chip_info kx120_chip_info;
 extern const struct kx022a_chip_info kx132_chip_info;
 extern const struct kx022a_chip_info kx134_chip_info;
 extern const struct kx022a_chip_info kx132acr_chip_info;

-- 
2.56.1


