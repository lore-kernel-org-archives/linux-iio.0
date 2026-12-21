Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797848171;
	b=i4ooyqZUIRk2+0Ae1V0QTA5rwWpATlszIYfTyOTOTWA4seA3o6UC9ECT57l3hD4VnPLC
	 PnzqgyPb2ND23GDomQK9U7HIMBSygYMSe5fC5fZFc4H1340M0+zclcBAwW71+R45Z5eG1
	 ItXK5HoZFYofQ6nH2OYTRxGuqLCGP2nN8g48rZzsmQ0zCnsOVHp2u3I5yFEGDlpVUX0Hg
	 ToqdS3XeGLUwgbh8zJNpsL5Bi8PRV97ZGO3eFiQQTnr36KOdFATPQtUfywRbB0/1tbyde
	 acYQ8cM6qDoRzOrTLhXyzyIZccxYrlmGBAv6AOXSZ98bvkFTkwrcwZE6hGb1QDbCfBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848171;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JVQhmupAQfeGhxnB4owh6Jy3szEKyOsPSiO3834H2Zc=;
	b=3GiEHOvDFr5qj9sjCpOChVaP6ax4LP4WnZixMFCwL+Vs6VDz5gCTy+SoTVpvxQhyDXG8
	 QM3xyPtLNXfnnXcXzmE+s6Kc6sLeOgGVN+qdopy5jtxik5szo1sQAB8bN5SLDEXrxwb3J
	 UpZNjFffaDW4e7akIHPLu7NQbMZ0Ji/9CDFM72mv5i/sae/nOh2be8XyPGr7R8H+30Jxh
	 cdY27lJRgVof2R+E1nQchmqmMQXD//3eayg0sx26yB1hen1H47NkFohFKrcd2gePf03U4
	 5yL+xuR21c9Sv4XLOM7MMN84j8ZSgdbnzYw132GPVSy10HPrLJmcwt6+r4ntOSNKyMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBIGmNQC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 439B6606A68A;
	Mon, 21 Dec 2026 10:16:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBIGmNQC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797848170;
	b=Z65hJFQ7jfmr90KEYFg8rtOokQ7e0V6DrQYA6Eyar4rIwoVRdjzRykgel3uquNiltaOS
	 kS/E+2Bmci0yZgWSmNP65unmD29RWsE+yn/YlCLJA2ikJSwFUELi9wA52K0ch+iVkgrSL
	 T4Kgq6Hpp01uYJ5azMeRIrYV6Ab1E6XmtkrQHEMQL7q9U1uIkrS9rbscgqS1bBUSDzvmz
	 Mgx8GzKUSkyfSMz17PoKngQFCwJiWIIly2/RGEwzPi9QDqZeR0tLMlKxUH72npLIRbkCA
	 drWoVtcoQ/llozyz0rimLJtR/uywNQC4L/VIjrerJIFSDjMhlpTDaMoC6NaNqJclNDQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797848170;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JVQhmupAQfeGhxnB4owh6Jy3szEKyOsPSiO3834H2Zc=;
	b=hLfA2k7bMaAFTOOPxZanHvcU9YECJ8PWDfCwpA46vjR0k0A43vlcDq6wwJqyHHm0yZ1Y
	 xTVLh/KDnAJkEnCJTZ/m0eJE0g1M6JIRZLt6YBtRNVATuyivV/mii30n4PQOll5YysrtQ
	 uu5+4m3SG65JTg+pslNBtVEddVoadG1le6ogRcRd+5vy0ueOzxB0kz3aLTH1JgeW2B5Hr
	 hVbw+MrNPSLH6x5L3VWs55SHwqbKL3vT193UJJHIdPh//wv1B+be+FGzN5RZvteIwCiGt
	 G47zI6jN+CANSkuYG1XNcWvNQVezG8QGTefF9uXwbNSlJkPlzp9+cBR04tAH3tYdw1Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3C28D1F000DC;
	Mon, 21 Dec 2026 10:16:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848170;
	bh=JVQhmupAQfeGhxnB4owh6Jy3szEKyOsPSiO3834H2Zc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nBIGmNQCp53HqfPqHg65Teiy8kXBmwPjvH3QbL/DxwDUohXeH7uw1mcG3jLegHfhN
	 httyN2n8br8yrs7jNh/GYoKgIA+1xqAeZbCnAdMEFdUQVHmGHMeM+SNDVqMY7uHtXs
	 3jFGM/7OZCxQ+enV+2V3uJGf/u1aUU29GcrYM+nGpAQR+f2C0NKfVlfxibRdJXOiLt
	 UYb9qKKEN/RqSW8okMnqA7HZVxawZc02pIW4kgJK/BEspiqquu8jNeJFCZ5sQnqTjd
	 kqy2iHTZvr5RGlentoWzk2KtqyHlhXqYBFOtLE++X1TJ+Sw8JmwzoNOkPDxhnSBl5A
	 M8wXTVU08crVg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B955B56169;
	Mon, 21 Dec 2026 10:16:08 +0000 (UTC)
From: Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org>
Date: Mon, 21 Dec 2026 10:15:58 +0000
Subject: [PATCH v2 03/11] iio: frequency: admv1355: add temperature sensor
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
Message-Id: <20261221-admv1355-driver-v2-3-c8e081967204@analog.com>
References: <20261221-admv1355-driver-v2-0-c8e081967204@analog.com>
In-Reply-To: <20261221-admv1355-driver-v2-0-c8e081967204@analog.com>
To: George Mois <george.mois@analog.com>, linux-iio@vger.kernel.org, 
 linux@analog.com, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org
Cc: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797848167; l=7246;
 i=rodrigo.alencar@analog.com; s=default; h=from:subject:message-id;
 bh=oEeVQZ1cwriBmMKfHONidQ0hvsrzuHBY3xyU/1fzmVw=;
 b=ztGmvFm2jto54365XyouHpWGlE27JOETMPblC/mJt3uMVUktLrBfG+dMUFSelOX6dCYUDAp3d
 alTQUyZvylxBtoOouBoPvuvTh9YI7o0YQ8oSLKiak+JIdMlXpDXZV7M
X-Developer-Key: i=rodrigo.alencar@analog.com; a=ed25519;
 pk=ULeHbgU/OYh/PG/4anHDfLgldFItQHAhOktYRVLMFRo=
X-Endpoint-Received: by B4 Relay for rodrigo.alencar@analog.com/default
 with auth_id=561
X-Original-From: Rodrigo Alencar <rodrigo.alencar@analog.com>
Reply-To: rodrigo.alencar@analog.com
Content-Transfer-Encoding: 7bit

From: Rodrigo Alencar <rodrigo.alencar@analog.com>

The device has an on-chip temperature sensor, measured by the internal
ADC, which is shared with the automatic LO nulling.

Add it as the in_temp0 channel, with a processed value in milli degrees
Celsius, T = 173 - 5/6 * ADC_CODE. Each read sets up the ADC for the
sensor, as described in the datasheet Rev. A, takes the conversion
result, disables the ADC, and restores the LO nulling and power-down
settings it changed, even if the conversion fails.

The sensor and the ADC reference are only needed for the conversions,
so keep them powered down otherwise.

Co-developed-by: George Mois <george.mois@analog.com>
Signed-off-by: George Mois <george.mois@analog.com>
Signed-off-by: Rodrigo Alencar <rodrigo.alencar@analog.com>
---
 drivers/iio/frequency/admv1355.c | 105 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 104 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/frequency/admv1355.c b/drivers/iio/frequency/admv1355.c
index 81c313f556cb..6f1104bf09ea 100644
--- a/drivers/iio/frequency/admv1355.c
+++ b/drivers/iio/frequency/admv1355.c
@@ -58,6 +58,8 @@
 #define   ADMV1355_NVM_REFRESH_STEP2		0x54
 
 #define ADMV1355_REG_POWER_DOWN			0x13E
+#define   ADMV1355_TEMP_SENSOR_PD_MSK		BIT(7)
+#define   ADMV1355_ADC_REF_PD_MSK		BIT(3)
 #define   ADMV1355_RF_HS_PD_MSK			BIT(1)
 
 #define ADMV1355_REG_FILTER_LUT_EN		0x202
@@ -80,11 +82,27 @@
 #define   ADMV1355_HPF_SELECT_MSK		BIT(7)
 #define   ADMV1355_HPF_BYPASS_VALUE_MSK		GENMASK(5, 0)
 
+#define ADMV1355_REG_ADC_MUX			0x2A7
+#define   ADMV1355_ADC_MUX_TEMP			0x01
+
+#define ADMV1355_REG_ADC_CTRL			0x300
+#define   ADMV1355_ADC_EN_MSK			BIT(3)
+#define   ADMV1355_ADC_CLK_EN_MSK		BIT(0)
+
+#define ADMV1355_REG_ADC_LON_CTRL		0x302
+#define   ADMV1355_LON_AUTO_EN_MSK		BIT(2)
+#define   ADMV1355_ADC_RESET_MSK		BIT(1)
+
 #define ADMV1355_REG_LON_SELECT			0x305
 #define   ADMV1355_LON_EN_MSK			BIT(5)
 #define   ADMV1355_LON_Q_SELECT_MSK		BIT(1)
 #define   ADMV1355_LON_I_SELECT_MSK		BIT(0)
 
+#define ADMV1355_REG_LON_TAP			0x306
+#define   ADMV1355_LON_RESET_MSK		BIT(1)
+
+#define ADMV1355_REG_ADC_OUT			0x30D
+
 #define ADMV1355_REG_IF_ENABLE			0x602
 #define   ADMV1355_IF_HYBRID_EN_MSK		BIT(3)
 #define   ADMV1355_IF_HIGH_FREQ_EN_MSK		BIT(2)
@@ -133,6 +151,11 @@
 /* IF DSAI/DSAQ: 0 dB to -1.5 dB in 0.1 dB steps */
 #define ADMV1355_IF_DSA_STEP_UDB	(MICRO / 10)
 
+/* Temperature in milli degrees Celsius: 173000 - 5000 / 6 * ADC_CODE */
+#define ADMV1355_TEMP_OFFSET_MDEG	173000
+#define ADMV1355_TEMP_SCALE_NUM		5000
+#define ADMV1355_TEMP_SCALE_DEN		6
+
 #define ADMV1355_LO_FREQ_MIN_HZ		(8850ULL * HZ_PER_MHZ)
 #define ADMV1355_LO_FREQ_MAX_HZ		(27500ULL * HZ_PER_MHZ)
 
@@ -166,6 +189,7 @@ enum admv1355_chan_idx {
 	ADMV1355_CHAN_LO,
 	ADMV1355_CHAN_LO_I,
 	ADMV1355_CHAN_LO_Q,
+	ADMV1355_CHAN_TEMP,
 	ADMV1355_CHAN_IF_COMPLEX,
 	ADMV1355_CHAN_IF_I,
 	ADMV1355_CHAN_IF_Q,
@@ -176,6 +200,7 @@ static const char * const admv1355_chan_labels[] = {
 	[ADMV1355_CHAN_LO] = "lo",
 	[ADMV1355_CHAN_LO_I] = "lo_i",
 	[ADMV1355_CHAN_LO_Q] = "lo_q",
+	[ADMV1355_CHAN_TEMP] = "temp",
 	[ADMV1355_CHAN_IF_COMPLEX] = "if_complex",
 	[ADMV1355_CHAN_IF_I] = "if_i",
 	[ADMV1355_CHAN_IF_Q] = "if_q",
@@ -651,6 +676,13 @@ static const struct iio_chan_spec admv1355_channels[] = {
 	},
 	[ADMV1355_CHAN_LO_I] = ADMV1355_LO_IQ_CHAN(ADMV1355_CHAN_LO_I, IIO_MOD_I),
 	[ADMV1355_CHAN_LO_Q] = ADMV1355_LO_IQ_CHAN(ADMV1355_CHAN_LO_Q, IIO_MOD_Q),
+	[ADMV1355_CHAN_TEMP] = {
+		.type = IIO_TEMP,
+		.indexed = 1,
+		.channel = 0,
+		.address = ADMV1355_CHAN_TEMP,
+		.info_mask_separate = BIT(IIO_CHAN_INFO_PROCESSED),
+	},
 	[ADMV1355_CHAN_IF_COMPLEX] = {
 		.type = IIO_ALTVOLTAGE,
 		.indexed = 1,
@@ -802,6 +834,72 @@ static int admv1355_read_calibbias(struct admv1355_state *st,
 	return admv1355_filter_readback(st, reg, val);
 }
 
+/* ADC configuration for the temperature sensor, see datasheet Rev. A p. 76 */
+static const struct reg_sequence admv1355_temp_start_seq[] = {
+	{ ADMV1355_REG_ADC_LON_CTRL, ADMV1355_ADC_RESET_MSK },
+	{ ADMV1355_REG_ADC_CTRL, ADMV1355_ADC_EN_MSK | ADMV1355_ADC_CLK_EN_MSK },
+	{ ADMV1355_REG_LON_TAP, ADMV1355_LON_RESET_MSK },
+	/* Power up the sensor and the ADC reference */
+	{ ADMV1355_REG_POWER_DOWN, ADMV1355_RF_HS_PD_MSK },
+	{ ADMV1355_REG_ADC_MUX, ADMV1355_ADC_MUX_TEMP },
+	{ ADMV1355_REG_ADC_LON_CTRL,
+	  ADMV1355_LON_AUTO_EN_MSK | ADMV1355_ADC_RESET_MSK, 1000 },
+};
+
+static const struct reg_sequence admv1355_temp_stop_seq[] = {
+	{ ADMV1355_REG_ADC_LON_CTRL, ADMV1355_ADC_RESET_MSK },
+	{ ADMV1355_REG_ADC_CTRL, 0x00 },
+};
+
+static const unsigned int admv1355_temp_saved_regs[] = {
+	ADMV1355_REG_ADC_LON_CTRL,
+	ADMV1355_REG_LON_TAP,
+	ADMV1355_REG_POWER_DOWN,
+	ADMV1355_REG_ADC_MUX,
+};
+
+static int admv1355_read_temp(struct admv1355_state *st, int *val)
+{
+	unsigned int saved[ARRAY_SIZE(admv1355_temp_saved_regs)];
+	unsigned int code, i;
+	int ret, ret2;
+
+	guard(mutex)(&st->lock);
+
+	for (i = 0; i < ARRAY_SIZE(admv1355_temp_saved_regs); i++) {
+		ret = regmap_read(st->regmap, admv1355_temp_saved_regs[i],
+				  &saved[i]);
+		if (ret)
+			return ret;
+	}
+
+	ret = regmap_multi_reg_write(st->regmap, admv1355_temp_start_seq,
+				     ARRAY_SIZE(admv1355_temp_start_seq));
+	if (!ret)
+		ret = regmap_read(st->regmap, ADMV1355_REG_ADC_OUT, &code);
+
+	/*
+	 * Disable the ADC and restore the previous state, which also powers
+	 * down the sensor and the ADC reference, even if the conversion failed.
+	 */
+	ret2 = regmap_multi_reg_write(st->regmap, admv1355_temp_stop_seq,
+				      ARRAY_SIZE(admv1355_temp_stop_seq));
+	for (i = 0; i < ARRAY_SIZE(admv1355_temp_saved_regs) && !ret2; i++)
+		ret2 = regmap_write(st->regmap, admv1355_temp_saved_regs[i],
+				    saved[i]);
+	if (ret)
+		return ret;
+	if (ret2)
+		return ret2;
+
+	/* T = 173 - 5/6 * ADC_CODE, in degrees Celsius */
+	*val = ADMV1355_TEMP_OFFSET_MDEG -
+	       (int)DIV_ROUND_CLOSEST(code * ADMV1355_TEMP_SCALE_NUM,
+				      ADMV1355_TEMP_SCALE_DEN);
+
+	return IIO_VAL_INT;
+}
+
 static int admv1355_read_raw(struct iio_dev *indio_dev,
 			     const struct iio_chan_spec *chan,
 			     int *val, int *val2, long mask)
@@ -812,6 +910,8 @@ static int admv1355_read_raw(struct iio_dev *indio_dev,
 	int ret;
 
 	switch (mask) {
+	case IIO_CHAN_INFO_PROCESSED:
+		return admv1355_read_temp(st, val);
 	case IIO_CHAN_INFO_HARDWAREGAIN:
 		if (chan->address == ADMV1355_CHAN_RF)
 			return admv1355_read_rf_gain(st, val, val2);
@@ -1124,7 +1224,10 @@ static int admv1355_nvm_init(struct admv1355_state *st)
 
 /* Minimum settings from datasheet Rev. A Tables 20 and 21 */
 static const struct reg_sequence admv1355_init_seq[] = {
-	{ ADMV1355_REG_POWER_DOWN, ADMV1355_RF_HS_PD_MSK },
+	/* The temperature sensor and the ADC are only powered for conversions */
+	{ ADMV1355_REG_POWER_DOWN, ADMV1355_TEMP_SENSOR_PD_MSK |
+				   ADMV1355_ADC_REF_PD_MSK |
+				   ADMV1355_RF_HS_PD_MSK },
 	{ ADMV1355_REG_FILTER_LUT_EN, 0x00 },
 	{ ADMV1355_REG_FILTER_LOAD_EN, 0x00 },
 	{ ADMV1355_REG_RF_LPF_BYPASS, ADMV1355_LPF_SELECT_MSK },

-- 
2.43.0


