Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798775474;
	b=Ic41/dCIDM7XDL6x0a82ZIcm2eeQbTan91mKXlZ7bIjk8to8WrsJmMfak0OY/WN2LTuY
	 YkhDvheI/HKANYCV7zE5UGIFtanWsNq8dDaCJzEUqhRjkoKRDuE0xUX8Y6MGqqTZpHii/
	 i0MliI5AttivWm77C/9Mufk/ljD99bj4BTsGaujEgf+rwWSIxkmy3AyDDtwguelLL6q7F
	 jKTQIzFV6WK2UUhHzJbK6CKAZyQf4rqBsnW5ScVuezZI05AQ1cI5uFgOUWbxrp7p6Us3O
	 +MBiYo+jjsSU7MVjsopN28mFKNRB2Gyi1L9anfb0C4roHFLl9/9oom6jJt21vssl9vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798775474;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=HD0nbYzfrgHcRZxjBXPNFUC/vYu3KDsksPls34Cr2Zk=;
	b=ZNXR8t5DqZQ2f6BGj5GYaY1Am8yirTABlOTwDlV2QBXGL5EWkVR0TWfbO7nGLYfdXu8X
	 hV01X96CShYgFyKO8tNKXLZFXRbSgg1xsvRRdGuBzOsMTfE9B2baLUanDA+K+HHC9WPr6
	 cz7XYm2bCmcp3WuMsPkcP0uXhDgnveETQNRkuszOEoMFOd4GBB4URmCgnZ9HU/8RCXMXf
	 KbHrLiW3fTY3mubEA/jyBM+vgZA4cPJWOyJZctGyDp3DlYXLX7rwbki/6GYXRt0ye1t3F
	 8ClXmFgxXX3CBYnHKs0sWOB9Jrc+aMaZbBqn2Vh5jBIutdPgI2vUEZRCrW8vNt73sng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eastwillow.dev;
	spf=pass smtp.mailfrom=eastwillow.dev;
	dkim=pass header.d=eastwillow.dev header.i=@eastwillow.dev header.a=rsa-sha256 header.s=fm2 header.b=Nlwn89pc;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RwCLi+9Z;
	arc=none smtp.remote-ip=202.12.124.139
Received: from flow-b4-smtp.messagingengine.com (flow-b4-smtp.messagingengine.com [202.12.124.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C625C606A31F
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 03:51:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C625C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=eastwillow.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eastwillow.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=eastwillow.dev header.i=@eastwillow.dev header.a=rsa-sha256 header.s=fm2 header.b=Nlwn89pc;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RwCLi+9Z
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailflow.stl.internal (Postfix) with ESMTP id 560071308F1C
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 22:51:13 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Thu, 31 Dec 2026 22:51:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eastwillow.dev;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm2; t=1798775472; x=
	1798779072; bh=HD0nbYzfrgHcRZxjBXPNFUC/vYu3KDsksPls34Cr2Zk=; b=N
	lwn89pc4HFS7340Q1vTnnmCzntXZXoxvjB5bHn0LviY1PrGlfs89VbtP8L367Bql
	BNKv4A8qr47/e3KTSqrflvv+X7ZXFuiTEql2YEjfTjgQ9CBUEiO6pbPHlgmCTIHd
	pfYslHBsbK92A/7AaVAsiBh063kZ1Y3GhuiKUgIfl8NU1X1wFlT5jRfyO7kHjKec
	Q3moeM15tpTogUNMuBuwIiiu4MGpi7TbLRe/Ao0qxTRWBk3OG3sl/q+DH8ub7+J9
	skN8rbKkJw/D/HJdN1qRt5+uVMUv4/wyVBtkR8BU7qBSuP8bfT65BIg0dG2gH3sR
	BhteQ7Dw8M47lMkWjPW+w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798775472; x=1798779072; bh=H
	D0nbYzfrgHcRZxjBXPNFUC/vYu3KDsksPls34Cr2Zk=; b=RwCLi+9Zcu5idkIOG
	+Ajar+qVsbb+Gtsaw7M33RHVUYe/vQDu/iJgahATicbuC4NOPBhUojgrqyoKdV8y
	JsXm+eqi1RWrNDethpUKpEV88Fls4So2mvpTu4gP2U+z1aAkj1DvSw+jpz9ITzV0
	PDxQOKYaa6IWiV89BMiieiAF5cEcesZwpaqucw2jXzfX8EAfzknWuOGwtGP6stFr
	cmxjSZJDgMrBDDid/uNEYy8if6ssyh2S3NgpmBvvfAPkeC4hcJFC/AqgTKWlAelL
	k/sAPNfmB2xmr0MFOOMuYh4SHmf4Nc7fN5bIE2P9PQc3J3k7jd0vbSGAe4GqbGlQ
	NT7qA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=eastwillow.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798775472; d=eastwillow.dev;
	mf=PHl1dGlAZWFzdHdpbGxvdy5kZXY+;
	rt=PGxpbnV4LWlpb0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:lEXdOESf9XMKq9TkL/0aU49BSNzCzwv/kPCC8n3fXv1tu2g
	hASA4fjqiK5ndCX7JojaQUukBqwyVARgSNdK0diB5l5vAUKqDbVsOrGb3GqAnlaf
	hg1cP/xKUiSlBbBgCdr2UE8q9bd4kfrORCT8gKz7wkdniQbvbUaHt0/R8TcG6Iw3
	vJrigpt6g4bHo+CiMgkf0VmVxNu9Bm0hOMoo9aruswqqQoykzMjF7BTxpuirQhku
	lSIEEynR/nRaWEqfQEgacFWXAoddkrBDfLbl8QSdH6J+wfJHFGsx3N3Ib4ux3U6r
	Crpm7vO2t50OJOauszNTt0fhll0VbMi7a/m/v6Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:7KijtLaUKW8kQXUPXwmSbW47uXX0O1irsjQBmi7IKvg=:5PZ11WT6iHebW+G8iLadPnycg/okw5A7Z8ptj7ynaEs=;
X-ME-Sender: <xms:sCI3awYDBn25Z1SJqhtkF3oH1zRg56vm4t0jbN8ozoWXnWwBTlR1CA>
    <xme:sCI3a8Ebfi6wOD5djrjcU3iCEZ9H8zu1iMiJbx03iAzg6W3_1aUZpv97SwzTuS_Kq
    zVDrCs5oDSfmulmx3vAuhJHShm8Y-pROaDIMXRdYkXXXmOqOcIMKStf>
X-ME-Received: <xmr:sCI3a5ILQlRtOB9RbAzAIJGpH9eA1cA2UUUaxmw4uklp1Wn_YOAIRH-ApIo5pY_4iIVL_zC22bSs3whjLVTj8niZBApRbFFu58TCB-U>
X-ME-Proxy-Cause: dmFkZTGNmpCL/X4pETTmI/lnfCNgF4jPTc7KeU9FheBAoSjdSaeEC8USrPjkHe9A1wY7Nv
    Z1eZMVtZ1FtXMZRvUySEHNz/EVoPlZejiUes294O5l3EDQShdIu730SzyULc/zWc+J5y0M
    L2YI4x8g0fDG8f6NnPeQSRS74HR11oTh1EYOj1Z4SLxLBj7enPzX3bSucLsIN2vEY3pNhF
    Bpq/e7/SnNVkRjzzG6xGWVWsjVvi4IM5lGOiiEoSspLdXe7DY6ppwG48/g9HMUSI4a1DwA
    MBs+YofMwEMPTIJ4+PyYKYCZ6aS1WcYWHFDvP7rknFKAzPRGKixj3QcsIaiW4KR0wtDsa+
    SsYE9yTGa/NT/ym6Vp5oD2aZ6sKL6Ss7SmNNZ3aBGD+wTcLNSw3UUjxOoG+zjOtPc6kZh4
    lLReC+bNcv7r/YCY6nFU/SuxAZK0A2KRPThyVQILmyI/mbG9bb+Xr7sATAhXXaBql97+R/
    K2DvzOe13BiIWoykpcjdiJSnwua3VOeaTFisYWfq7d2z5eJASSROpNlP/VkNxWmnpdxgZW
    K7oz+OZt1QjolB7pjgFHZkikA8F785lojslFT1s1VpF28CCioGTq/dqnEPB0uXx/Sz3tXK
    Gnd4u//1R8RzWmIaOw0ERD8CvIa0AW+vyE3k2fKXwFrmlG39zsyime/YgHwg
X-ME-Proxy: <xmx:sCI3a_N4ac_EGy4tHr-mYLf_7Sjhpx5FoW1KwuBaWj9GwaNKrgCKRw>
    <xmx:sCI3axktccChlP-bIoXBnLdGjMsXUMRZZlAQcHA47aDTYcY2zfPvrA>
    <xmx:sCI3a76kKW7XP6aiNpNWSw6H63g6Qzjg96SSdDNjil1DgcyEbCwLYg>
    <xmx:sCI3a92Wcoi_CX1BNOzEj_cRTnU4shW8ZErXOMo3kITG03uhvuW6DA>
    <xmx:sCI3awWBAfuFdU49xIkGNLTeizWCJLqErvo7gS6858P6cZfCOXxX8g0i>
Feedback-ID: i2ab64a9a:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 31 Dec 2026 22:51:09 -0500 (EST)
From: Yu-Ti Kuo <yuti@eastwillow.dev>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Marc Titinger <mtitinger@baylibre.com>
Subject: [PATCH 3/3] iio: adc: ina2xx: Use regmap_fields for config
Date: Fri,  1 Jan 2027 11:48:32 +0800
Message-ID: <20270101034835.3000344-4-yuti@eastwillow.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101034835.3000344-1-yuti@eastwillow.dev>
References: <20270101034835.3000344-1-yuti@eastwillow.dev>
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

Replace INA219_DEFAULT_BRNG (1, the hardwaregain denominator) and the
hardcoded 16/32 bus voltage range values with INA219_VBUS_RANGE_16V,
INA219_VBUS_RANGE_32V, and INA219_DEFAULT_RANGE_VBUS. Userspace
hardwaregain input/output stays 1 or 2 unchanged.

Fix the INA226_DEFAULT_IT typo (1110 -> 1100 us) so the default values
match INA219_CONFIG_DEFAULT (0x399F) and INA226_CONFIG_DEFAULT (0x4327).

Replace the manual INA2XX_CONFIG bit masks and shifts with per-family
reg_field tables in ina2xx_config[], aliasing F_PGA to F_AVG so the
arrays stay dense for devm_regmap_field_bulk_alloc().

Update the config setters to call regmap_field_write() before updating
chip->* fields so a failed I2C write does not leave stale cached state,
and let invalid writes in ina2xx_write_raw() return -EINVAL before
touching I2C.

Allocate chip->fields in ina2xx_probe(), initialize the cached defaults
directly instead of calling the setters before ina2xx_init(), and use
regmap_field_write(chip->fields[F_MODE], 0) in ina2xx_remove().

Signed-off-by: Yu-Ti Kuo <yuti@eastwillow.dev>
---
Compile-tested with ARCH=arm64 W=1 (0 warnings) stacked atop patches
1 and 2 and tested on Orange Pi 5 Plus (RK3588) i2c-5 with TI INA219
(0x40), INA226 (0x41), and INA236B (0x48): probe defaults matched
0x399F (532 us) and 0x4327 (1100 us, avg=4), non-default sysfs writes
matched CONFIG readbacks, invalid writes returned -EINVAL, and raw
plus 4ch+ts buffered capture passed.

Note: this series keeps the existing REGCACHE_NONE configuration, so
ina2xx_is_volatile_reg() is intentionally left unchanged.

 drivers/iio/adc/ina2xx-adc.c | 212 ++++++++++++++++++-----------------
 1 file changed, 109 insertions(+), 103 deletions(-)

diff --git a/drivers/iio/adc/ina2xx-adc.c b/drivers/iio/adc/ina2xx-adc.c
index c0d6ab8e54a3..6798e91a7ae7 100644
--- a/drivers/iio/adc/ina2xx-adc.c
+++ b/drivers/iio/adc/ina2xx-adc.c
@@ -48,43 +48,30 @@
 /* settings - depend on use case */
 #define INA219_CONFIG_DEFAULT           0x399F	/* PGA=1/8, BRNG=32V */
 #define INA219_DEFAULT_IT		532
-#define INA219_DEFAULT_BRNG             1   /* 32V */
+#define INA219_VBUS_RANGE_16V           16
+#define INA219_VBUS_RANGE_32V           32
+#define INA219_DEFAULT_RANGE_VBUS       INA219_VBUS_RANGE_32V
 #define INA219_DEFAULT_PGA              125 /* 1000/8 */
 #define INA226_CONFIG_DEFAULT           0x4327
 #define INA226_DEFAULT_AVG              4
-#define INA226_DEFAULT_IT		1110
+#define INA226_DEFAULT_IT		1100
 
 #define INA2XX_RSHUNT_DEFAULT           10000
 
 /*
- * bit masks for reading the settings in the configuration register
- * FIXME: use regmap_fields.
+ * INA2XX_CONFIG register fields. F_PGA aliases F_AVG because INA219
+ * has PGA/BRNG while INA226/INA236 have AVG; keeping the arrays dense
+ * avoids zero-initialized holes in devm_regmap_field_bulk_alloc().
  */
-#define INA2XX_MODE_MASK	GENMASK(2, 0)
-
-/* Gain for VShunt: 1/8 (default), 1/4, 1/2, 1 */
-#define INA219_PGA_MASK		GENMASK(12, 11)
-#define INA219_SHIFT_PGA(val)	((val) << 11)
-
-/* VBus range: 32V (default), 16V */
-#define INA219_BRNG_MASK	BIT(13)
-#define INA219_SHIFT_BRNG(val)	((val) << 13)
-
-/* Averaging for VBus/VShunt/Power */
-#define INA226_AVG_MASK		GENMASK(11, 9)
-#define INA226_SHIFT_AVG(val)	((val) << 9)
-
-/* Integration time for VBus */
-#define INA219_ITB_MASK		GENMASK(10, 7)
-#define INA219_SHIFT_ITB(val)	((val) << 7)
-#define INA226_ITB_MASK		GENMASK(8, 6)
-#define INA226_SHIFT_ITB(val)	((val) << 6)
-
-/* Integration time for VShunt */
-#define INA219_ITS_MASK		GENMASK(6, 3)
-#define INA219_SHIFT_ITS(val)	((val) << 3)
-#define INA226_ITS_MASK		GENMASK(5, 3)
-#define INA226_SHIFT_ITS(val)	((val) << 3)
+enum ina2xx_fields {
+	F_MODE,
+	F_ITS,
+	F_ITB,
+	F_AVG,
+	F_PGA = F_AVG,
+	F_BRNG,
+	F_MAX_FIELDS
+};
 
 /* INA219 Bus voltage register, low bits are flags */
 #define INA219_OVF		BIT(0)
@@ -139,10 +126,13 @@ struct ina2xx_config {
 	int power_lsb_factor;
 	enum ina2xx_ids chip_id;
 	const struct regmap_config *regmap_config;
+	const struct reg_field *reg_fields;
+	unsigned int num_fields;
 };
 
 struct ina2xx_chip_info {
 	struct regmap *regmap;
+	struct regmap_field *fields[F_MAX_FIELDS];
 	struct task_struct *task;
 	const struct ina2xx_config *config;
 	struct mutex state_lock;
@@ -160,6 +150,21 @@ struct ina2xx_chip_info {
 	} scan;
 };
 
+static const struct reg_field ina219_reg_fields[] = {
+	[F_MODE] = REG_FIELD(INA2XX_CONFIG, 0, 2),
+	[F_ITS]  = REG_FIELD(INA2XX_CONFIG, 3, 6),
+	[F_ITB]  = REG_FIELD(INA2XX_CONFIG, 7, 10),
+	[F_PGA]  = REG_FIELD(INA2XX_CONFIG, 11, 12),
+	[F_BRNG] = REG_FIELD(INA2XX_CONFIG, 13, 13),
+};
+
+static const struct reg_field ina226_reg_fields[] = {
+	[F_MODE] = REG_FIELD(INA2XX_CONFIG, 0, 2),
+	[F_ITS]  = REG_FIELD(INA2XX_CONFIG, 3, 5),
+	[F_ITB]  = REG_FIELD(INA2XX_CONFIG, 6, 8),
+	[F_AVG]  = REG_FIELD(INA2XX_CONFIG, 9, 11),
+};
+
 static const struct ina2xx_config ina2xx_config[] = {
 	[ina219] = {
 		.name = "ina219",
@@ -171,6 +176,8 @@ static const struct ina2xx_config ina2xx_config[] = {
 		.power_lsb_factor = 20,
 		.chip_id = ina219,
 		.regmap_config = &ina219_regmap_config,
+		.reg_fields = ina219_reg_fields,
+		.num_fields = ARRAY_SIZE(ina219_reg_fields),
 	},
 	[ina226] = {
 		.name = "ina226",
@@ -182,6 +189,8 @@ static const struct ina2xx_config ina2xx_config[] = {
 		.power_lsb_factor = 25,
 		.chip_id = ina226,
 		.regmap_config = &ina226_regmap_config,
+		.reg_fields = ina226_reg_fields,
+		.num_fields = ARRAY_SIZE(ina226_reg_fields),
 	},
 	[ina236] = {
 		.name = "ina236",
@@ -193,6 +202,8 @@ static const struct ina2xx_config ina2xx_config[] = {
 		.power_lsb_factor = 32,
 		.chip_id = ina236,
 		.regmap_config = &ina226_regmap_config,
+		.reg_fields = ina226_reg_fields,
+		.num_fields = ARRAY_SIZE(ina226_reg_fields),
 	},
 };
 
@@ -287,7 +298,7 @@ static int ina2xx_read_raw(struct iio_dev *indio_dev,
 			return IIO_VAL_FRACTIONAL;
 
 		case INA2XX_BUS_VOLTAGE:
-			*val = chip->range_vbus == 32 ? 1 : 2;
+			*val = chip->range_vbus == INA219_VBUS_RANGE_32V ? 1 : 2;
 			return IIO_VAL_INT;
 		}
 		return -EINVAL;
@@ -304,10 +315,9 @@ static int ina2xx_read_raw(struct iio_dev *indio_dev,
  */
 static const int ina226_avg_tab[] = { 1, 4, 16, 64, 128, 256, 512, 1024 };
 
-static int ina226_set_average(struct ina2xx_chip_info *chip, unsigned int val,
-			      unsigned int *config)
+static int ina226_set_average(struct ina2xx_chip_info *chip, unsigned int val)
 {
-	int bits;
+	int bits, ret;
 
 	if (val > 1024 || val < 1)
 		return -EINVAL;
@@ -315,10 +325,11 @@ static int ina226_set_average(struct ina2xx_chip_info *chip, unsigned int val,
 	bits = find_closest(val, ina226_avg_tab,
 			    ARRAY_SIZE(ina226_avg_tab));
 
-	chip->avg = ina226_avg_tab[bits];
+	ret = regmap_field_write(chip->fields[F_AVG], bits);
+	if (ret)
+		return ret;
 
-	*config &= ~INA226_AVG_MASK;
-	*config |= INA226_SHIFT_AVG(bits) & INA226_AVG_MASK;
+	chip->avg = ina226_avg_tab[bits];
 
 	return 0;
 }
@@ -328,9 +339,9 @@ static const int ina226_conv_time_tab[] = { 140, 204, 332, 588, 1100,
 					    2116, 4156, 8244 };
 
 static int ina226_set_int_time_vbus(struct ina2xx_chip_info *chip,
-				    unsigned int val_us, unsigned int *config)
+				    unsigned int val_us)
 {
-	int bits;
+	int bits, ret;
 
 	if (val_us > 8244 || val_us < 140)
 		return -EINVAL;
@@ -338,18 +349,19 @@ static int ina226_set_int_time_vbus(struct ina2xx_chip_info *chip,
 	bits = find_closest(val_us, ina226_conv_time_tab,
 			    ARRAY_SIZE(ina226_conv_time_tab));
 
-	chip->int_time_vbus = ina226_conv_time_tab[bits];
+	ret = regmap_field_write(chip->fields[F_ITB], bits);
+	if (ret)
+		return ret;
 
-	*config &= ~INA226_ITB_MASK;
-	*config |= INA226_SHIFT_ITB(bits) & INA226_ITB_MASK;
+	chip->int_time_vbus = ina226_conv_time_tab[bits];
 
 	return 0;
 }
 
 static int ina226_set_int_time_vshunt(struct ina2xx_chip_info *chip,
-				      unsigned int val_us, unsigned int *config)
+				      unsigned int val_us)
 {
-	int bits;
+	int bits, ret;
 
 	if (val_us > 8244 || val_us < 140)
 		return -EINVAL;
@@ -357,10 +369,11 @@ static int ina226_set_int_time_vshunt(struct ina2xx_chip_info *chip,
 	bits = find_closest(val_us, ina226_conv_time_tab,
 			    ARRAY_SIZE(ina226_conv_time_tab));
 
-	chip->int_time_vshunt = ina226_conv_time_tab[bits];
+	ret = regmap_field_write(chip->fields[F_ITS], bits);
+	if (ret)
+		return ret;
 
-	*config &= ~INA226_ITS_MASK;
-	*config |= INA226_SHIFT_ITS(bits) & INA226_ITS_MASK;
+	chip->int_time_vshunt = ina226_conv_time_tab[bits];
 
 	return 0;
 }
@@ -390,7 +403,7 @@ static int ina219_lookup_int_time(unsigned int *val_us, int *bits)
 }
 
 static int ina219_set_int_time_vbus(struct ina2xx_chip_info *chip,
-				    unsigned int val_us, unsigned int *config)
+				    unsigned int val_us)
 {
 	int bits, ret;
 	unsigned int val_us_best = val_us;
@@ -399,16 +412,17 @@ static int ina219_set_int_time_vbus(struct ina2xx_chip_info *chip,
 	if (ret)
 		return ret;
 
-	chip->int_time_vbus = val_us_best;
+	ret = regmap_field_write(chip->fields[F_ITB], bits);
+	if (ret)
+		return ret;
 
-	*config &= ~INA219_ITB_MASK;
-	*config |= INA219_SHIFT_ITB(bits) & INA219_ITB_MASK;
+	chip->int_time_vbus = val_us_best;
 
 	return 0;
 }
 
 static int ina219_set_int_time_vshunt(struct ina2xx_chip_info *chip,
-				      unsigned int val_us, unsigned int *config)
+				      unsigned int val_us)
 {
 	int bits, ret;
 	unsigned int val_us_best = val_us;
@@ -417,28 +431,30 @@ static int ina219_set_int_time_vshunt(struct ina2xx_chip_info *chip,
 	if (ret)
 		return ret;
 
-	chip->int_time_vshunt = val_us_best;
+	ret = regmap_field_write(chip->fields[F_ITS], bits);
+	if (ret)
+		return ret;
 
-	*config &= ~INA219_ITS_MASK;
-	*config |= INA219_SHIFT_ITS(bits) & INA219_ITS_MASK;
+	chip->int_time_vshunt = val_us_best;
 
 	return 0;
 }
 
 static const int ina219_vbus_range_tab[] = { 1, 2 };
 static int ina219_set_vbus_range_denom(struct ina2xx_chip_info *chip,
-				       unsigned int range,
-				       unsigned int *config)
+				       unsigned int range)
 {
-	if (range == 1)
-		chip->range_vbus = 32;
-	else if (range == 2)
-		chip->range_vbus = 16;
-	else
+	int ret;
+
+	if (range != 1 && range != 2)
 		return -EINVAL;
 
-	*config &= ~INA219_BRNG_MASK;
-	*config |= INA219_SHIFT_BRNG(range == 1 ? 1 : 0) & INA219_BRNG_MASK;
+	ret = regmap_field_write(chip->fields[F_BRNG], range == 1 ? 1 : 0);
+	if (ret)
+		return ret;
+
+	chip->range_vbus = range == 1 ? INA219_VBUS_RANGE_32V :
+					INA219_VBUS_RANGE_16V;
 
 	return 0;
 }
@@ -448,10 +464,9 @@ static const int ina219_vshunt_gain_frac[] = {
 	125, 1000, 250, 1000, 500, 1000, 1000, 1000 };
 
 static int ina219_set_vshunt_pga_gain(struct ina2xx_chip_info *chip,
-				      unsigned int gain,
-				      unsigned int *config)
+				      unsigned int gain)
 {
-	int bits;
+	int bits, ret;
 
 	if (gain < 125 || gain > 1000)
 		return -EINVAL;
@@ -459,11 +474,11 @@ static int ina219_set_vshunt_pga_gain(struct ina2xx_chip_info *chip,
 	bits = find_closest(gain, ina219_vshunt_gain_tab,
 			    ARRAY_SIZE(ina219_vshunt_gain_tab));
 
-	chip->pga_gain_vshunt = ina219_vshunt_gain_tab[bits];
-	bits = 3 - bits;
+	ret = regmap_field_write(chip->fields[F_PGA], 3 - bits);
+	if (ret)
+		return ret;
 
-	*config &= ~INA219_PGA_MASK;
-	*config |= INA219_SHIFT_PGA(bits) & INA219_PGA_MASK;
+	chip->pga_gain_vshunt = ina219_vshunt_gain_tab[bits];
 
 	return 0;
 }
@@ -498,7 +513,6 @@ static int ina2xx_write_raw(struct iio_dev *indio_dev,
 			    int val, int val2, long mask)
 {
 	struct ina2xx_chip_info *chip = iio_priv(indio_dev);
-	unsigned int config, tmp;
 	int ret;
 
 	if (iio_buffer_enabled(indio_dev))
@@ -506,15 +520,9 @@ static int ina2xx_write_raw(struct iio_dev *indio_dev,
 
 	mutex_lock(&chip->state_lock);
 
-	ret = regmap_read(chip->regmap, INA2XX_CONFIG, &config);
-	if (ret)
-		goto err;
-
-	tmp = config;
-
 	switch (mask) {
 	case IIO_CHAN_INFO_OVERSAMPLING_RATIO:
-		ret = ina226_set_average(chip, val, &tmp);
+		ret = ina226_set_average(chip, val);
 		break;
 
 	case IIO_CHAN_INFO_INT_TIME:
@@ -522,19 +530,15 @@ static int ina2xx_write_raw(struct iio_dev *indio_dev,
 		case ina226:
 		case ina236:
 			if (chan->address == INA2XX_SHUNT_VOLTAGE)
-				ret = ina226_set_int_time_vshunt(chip, val2,
-								 &tmp);
+				ret = ina226_set_int_time_vshunt(chip, val2);
 			else
-				ret = ina226_set_int_time_vbus(chip, val2,
-							       &tmp);
+				ret = ina226_set_int_time_vbus(chip, val2);
 			break;
 		case ina219:
 			if (chan->address == INA2XX_SHUNT_VOLTAGE)
-				ret = ina219_set_int_time_vshunt(chip, val2,
-								 &tmp);
+				ret = ina219_set_int_time_vshunt(chip, val2);
 			else
-				ret = ina219_set_int_time_vbus(chip, val2,
-							       &tmp);
+				ret = ina219_set_int_time_vbus(chip, val2);
 			break;
 		default:
 			ret = -EINVAL;
@@ -544,18 +548,15 @@ static int ina2xx_write_raw(struct iio_dev *indio_dev,
 	case IIO_CHAN_INFO_HARDWAREGAIN:
 		if (chan->address == INA2XX_SHUNT_VOLTAGE)
 			ret = ina219_set_vshunt_pga_gain(chip, val * 1000 +
-							 val2 / 1000, &tmp);
+							 val2 / 1000);
 		else
-			ret = ina219_set_vbus_range_denom(chip, val, &tmp);
+			ret = ina219_set_vbus_range_denom(chip, val);
 		break;
 
 	default:
 		ret = -EINVAL;
 	}
 
-	if (!ret && (tmp != config))
-		ret = regmap_write(chip->regmap, INA2XX_CONFIG, tmp);
-err:
 	mutex_unlock(&chip->state_lock);
 
 	return ret;
@@ -1009,6 +1010,13 @@ static int ina2xx_probe(struct i2c_client *client)
 		return PTR_ERR(chip->regmap);
 	}
 
+	ret = devm_regmap_field_bulk_alloc(&client->dev, chip->regmap,
+					   chip->fields,
+					   chip->config->reg_fields,
+					   chip->config->num_fields);
+	if (ret)
+		return ret;
+
 	mutex_init(&chip->state_lock);
 
 	if (of_property_read_u32(client->dev.of_node, "shunt-resistor", &val) < 0)
@@ -1018,28 +1026,26 @@ static int ina2xx_probe(struct i2c_client *client)
 	if (ret)
 		return ret;
 
-	/* Patch the current config register with default. */
-	val = chip->config->config_default;
-
+	/* Match software cache to chip->config->config_default. */
 	switch (type) {
 	case ina226:
 	case ina236:
-		ina226_set_average(chip, INA226_DEFAULT_AVG, &val);
-		ina226_set_int_time_vbus(chip, INA226_DEFAULT_IT, &val);
-		ina226_set_int_time_vshunt(chip, INA226_DEFAULT_IT, &val);
+		chip->avg = INA226_DEFAULT_AVG;
+		chip->int_time_vbus = INA226_DEFAULT_IT;
+		chip->int_time_vshunt = INA226_DEFAULT_IT;
 		break;
 	case ina219:
 		chip->avg = 1;
-		ina219_set_int_time_vbus(chip, INA219_DEFAULT_IT, &val);
-		ina219_set_int_time_vshunt(chip, INA219_DEFAULT_IT, &val);
-		ina219_set_vbus_range_denom(chip, INA219_DEFAULT_BRNG, &val);
-		ina219_set_vshunt_pga_gain(chip, INA219_DEFAULT_PGA, &val);
+		chip->int_time_vbus = INA219_DEFAULT_IT;
+		chip->int_time_vshunt = INA219_DEFAULT_IT;
+		chip->range_vbus = INA219_DEFAULT_RANGE_VBUS;
+		chip->pga_gain_vshunt = INA219_DEFAULT_PGA;
 		break;
 	default:
 		return -EINVAL;
 	}
 
-	ret = ina2xx_init(chip, val);
+	ret = ina2xx_init(chip, chip->config->config_default);
 	if (ret) {
 		dev_err(&client->dev, "error configuring the device\n");
 		return ret;
@@ -1080,7 +1086,7 @@ static void ina2xx_remove(struct i2c_client *client)
 	iio_device_unregister(indio_dev);
 
 	/* Powerdown */
-	ret = regmap_clear_bits(chip->regmap, INA2XX_CONFIG, INA2XX_MODE_MASK);
+	ret = regmap_field_write(chip->fields[F_MODE], 0);
 	if (ret)
 		dev_warn(&client->dev, "Failed to power down device (%pe)\n",
 			 ERR_PTR(ret));
-- 
2.53.0

