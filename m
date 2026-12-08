Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796695689;
	b=znxluQ8NQWqIxWHHc7/+1K7YiHYQYlz1R4z937gYa3Qlvss0i//Bmz/ZPi2De7jVhAAC
	 idsT1uPCLu3RWgxHnkcIVvQpDtlYnQVOIlPWHW6ldp0Ny1bb6BgYFyY4TT3ZJDSlvFyJE
	 WrKzk4ylSEBwnLfy44kivbIi80mbW2c4PQev4Zal4sl8RvPC4iUOdyrxGxIBwCZ5F+p49
	 cL4MbSFtRojzDvt2wI/XlLBddd5mEhIuF0kGEC0W2c7cH+w/qm80QXQ9DYRwgpo+nC2gF
	 JysqiQRqZ9YsTAtxZg6zoNFNqoaTlDVfzNC2xnHHscIUWZlliS+UrlysyVYrqbnManA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695689;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xfVoRTRlbtlYlK4Y6HjuooYQNg7C7rhkroz/GYhqdYo=;
	b=C3cMkz/upOkR5/ncztR+WTVCbBYnjPqN57EBG6wDNp69MhZxqHPrHu3Md5tK0P0NgRg7
	 IkmW9wDoP7qsTYQJrmLCnBCVLe9rG5svxy0F5z63ztvVOYFJtEKivMjSrbQVqaQRLXWlU
	 v8hmA/lOVp8hoUZoZOus59cT0aRrNnW0VfKUbtfuMSXfylM0BRztNgJsu/rnURIRbpr2B
	 8fvlilG9+cDKrjstmQ+YdNM9x4+3o1kaVFD5zHW2d+UuKjzK/hpEYq3I1l8RDql5e55KA
	 2imwXoNz8xip9sv6rTAMfYoRBi4VEOQ3xk9mCDU9xNJqZV/oEM+gGSwy3ecPek72SxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fTI/z2QL";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89DE4606A686;
	Tue,  8 Dec 2026 02:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fTI/z2QL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796695689;
	b=JHQa8Z42ZgR8kpLm3IkZy+UseOUX+CROmCi2UVYgrq0W+6piaHBGzr3IgNpILnqOUuwf
	 Gf6Ue9AoX38nZYVHZxECUrHDLZ1uS7bJd+nomitVBdPLaM1UDR50TdKMtAklBEFo0/YqK
	 Uw5pjYqJtOidLTHui6FQ23KHzamolulBTgPfQlPez75rdRD8uJLWqwRdMzYBEAQN/H0uS
	 GIFWjt/2xFsFsZfjdw2u1Yhq30MoF+z1K3bjqVccMV/B/KRCw1WLyCObYMLnS/WRRRoIq
	 FiIPQxsxtocWnyNI9yH3JiM8KtMBLuh5WINNHkLpzR8CQ7e3BiZQdZHogSBLUpicV3A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796695689;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xfVoRTRlbtlYlK4Y6HjuooYQNg7C7rhkroz/GYhqdYo=;
	b=n9060TKfrBxkXUUBUQAyIMitHKzNy1UtIUfWNRejPbzl1ZvaEiTPHRUZXzwAgLy8pzzf
	 JsfKhcssXYM1REk/BMxMWfRQtIy89AUGz8PisDUvt7gJCFmGye3zzAPyHH9JFoefZhZvd
	 PAsOIJ6wnHggZ0Nt8j86J4JRCV1xQO9rnOTMXfJYbONyOc8ASHxKPwD5UfgsdhEbFywFo
	 G7t0AeJCn0sQyMj6Bal5dQAbidX28tvHNwzYQ5abqAxPLcCJF65VmK4vkZNWbkP4efFko
	 EY0hvXF2yxXAjTbJmd7j9/ouCVCRDo9GmGfBtbZcA5CFkGEqkJfS2GnHJIue22e84bA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2563B1F00A07;
	Tue,  8 Dec 2026 02:08:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796695689;
	bh=xfVoRTRlbtlYlK4Y6HjuooYQNg7C7rhkroz/GYhqdYo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fTI/z2QLZ2ojDNIN1F84iMw8EOsMVw9PEgnAgwjVsXw5o+tmCIO3NSsNhL4TT+lmM
	 i2pkKuFWvZ9W8lgm5/EG5ReAYP3PAKbYTAnjTivo9TXFKex9tpJDGPjN3uD2dkkDoZ
	 SliaIA37KRLn8b51mB3f/BwkDLjqJ8/Kdv7bpCVysd0L/mk5kl2r2EluGpttP97WAr
	 +fNmbOv/DBjY+3LKiW3N6vF1Dr6QFgOof3CdQR117eAxuZ6LcZ1R/b7eIyfQtAmMc8
	 AL5X2MOEk3qf1Le/u28piUlh9jF3Y9vEcVdpmQCwpnb92dSUECtG4BqUTvy311aYgU
	 SwQQWLPDm4VTQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A4B5C51099;
	Tue,  8 Dec 2026 02:08:07 +0000 (UTC)
From: Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org>
Date: Mon, 07 Dec 2026 20:07:16 -0600
Subject: [PATCH 04/11] iio: frequency: admv1355: support low baseband
 common-mode voltages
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
Message-Id: <20261207-admv1355-driver-v1-4-4d025b50725c@analog.com>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
In-Reply-To: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796695686; l=6173;
 i=rodrigo.alencar@analog.com; s=default; h=from:subject:message-id;
 bh=ANeYW7EjScBekQ63syGuP6cELwsnBVvS5SWIpFGSgYc=;
 b=5m/8045me946IfyxkaXmn6bTRQky1tFD5Pl7VN3TcVdrOIeKxiuBY4tvSNGg2KLQ+dEElKTWD
 Ih2l19mgF2ECJNC3Yhw7h66IUQVo3vJsAOc/3IHCrr6SckoVoy5+Jbi
X-Developer-Key: i=rodrigo.alencar@analog.com; a=ed25519;
 pk=ULeHbgU/OYh/PG/4anHDfLgldFItQHAhOktYRVLMFRo=
X-Endpoint-Received: by B4 Relay for rodrigo.alencar@analog.com/default
 with auth_id=561
X-Original-From: Rodrigo Alencar <rodrigo.alencar@analog.com>
Reply-To: rodrigo.alencar@analog.com
Content-Transfer-Encoding: 7bit

From: Rodrigo Alencar <rodrigo.alencar@analog.com>

When the baseband I/Q inputs are driven with a common-mode voltage of
0.5 V or less, the mixer gate bias and the baseband switches must be
configured manually, following the datasheet Table 19. Above 0.5 V the
device adjusts the bias automatically.

Read the baseband common-mode voltage from the adi,baseband-vicm-microvolt
property and, when it is 0.5 V or less, apply the manual settings for the
nearest 50 mV step. The mixer gate bias is shared by all inputs, so the
property only applies when adi,input-mode selects the baseband input.

Signed-off-by: Rodrigo Alencar <rodrigo.alencar@analog.com>
---
 drivers/iio/frequency/admv1355.c | 103 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 101 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/frequency/admv1355.c b/drivers/iio/frequency/admv1355.c
index 6ef86a72b427..4e579077a428 100644
--- a/drivers/iio/frequency/admv1355.c
+++ b/drivers/iio/frequency/admv1355.c
@@ -59,6 +59,9 @@
 #define ADMV1355_REG_LON_TAP		0x306
 #define ADMV1355_REG_ADC_OUT		0x30D
 #define ADMV1355_REG_IF_ENABLE		0x602
+#define ADMV1355_REG_MIXER_GATE		0x700
+#define ADMV1355_REG_BB_SW_NMOS		0x702
+#define ADMV1355_REG_BB_SW_PMOS		0x703
 #define ADMV1355_REG_LO_X4_FILTER	0x800
 #define ADMV1355_REG_LO_X3_FILTER	0x801
 #define ADMV1355_REG_LO_X1_FILTER	0x802
@@ -124,6 +127,14 @@
 #define ADMV1355_IF_COMPLEX_EN_MSK	(ADMV1355_IF_HIGH_FREQ_EN_MSK | \
 					 ADMV1355_IF_LOW_FREQ_EN_MSK)
 
+/* ADMV1355_REG_MIXER_GATE */
+#define ADMV1355_MIXER_GATE_SELECT_MSK	BIT(5)
+#define ADMV1355_MIXER_GATE_MSK		GENMASK(4, 0)
+
+/* ADMV1355_REG_BB_SW_NMOS / ADMV1355_REG_BB_SW_PMOS */
+#define ADMV1355_BB_SW_SELECT_MSK	BIT(5)
+#define ADMV1355_BB_SW_MSK		GENMASK(4, 0)
+
 /* ADMV1355_REG_RF_BAND_PHASE_Q */
 #define ADMV1355_RF_BAND_SELECT_MSK	BIT(7)
 #define ADMV1355_LO_PHASE_Q_MSK		GENMASK(6, 2)
@@ -159,6 +170,11 @@
 #define ADMV1355_TEMP_SCALE_NUM		5000
 #define ADMV1355_TEMP_SCALE_DEN		6
 
+/* Baseband input common-mode voltage */
+#define ADMV1355_BB_VICM_MAX_UV		1550000
+#define ADMV1355_BB_VICM_MANUAL_MAX_UV	500000
+#define ADMV1355_BB_VICM_STEP_UV	50000
+
 #define ADMV1355_LO_FREQ_MIN_HZ		(8850ULL * HZ_PER_MHZ)
 #define ADMV1355_LO_FREQ_MAX_HZ		(27500ULL * HZ_PER_MHZ)
 
@@ -254,6 +270,31 @@ static const struct admv1355_lo_filter_table admv1355_lo_filter_table_narrow = {
 	.band_high_mhz = 18000,
 };
 
+struct admv1355_mixer_gate {
+	u8 gate;
+	u8 nmos;
+	u8 pmos;
+};
+
+/*
+ * Manual mixer gate bias for the baseband input, needed for a common-mode
+ * voltage of 0.5 V or less, indexed by VICM in 50 mV steps. See datasheet
+ * Rev. A Table 19.
+ */
+static const struct admv1355_mixer_gate admv1355_bb_mixer_gates[] = {
+	{ 0x02, 0x0A, 0x00 },	/* 0 V */
+	{ 0x03, 0x0B, 0x00 },	/* 0.05 V */
+	{ 0x04, 0x0B, 0x00 },	/* 0.1 V */
+	{ 0x05, 0x0C, 0x00 },	/* 0.15 V */
+	{ 0x06, 0x0C, 0x00 },	/* 0.2 V */
+	{ 0x07, 0x0D, 0x00 },	/* 0.25 V */
+	{ 0x08, 0x0D, 0x00 },	/* 0.3 V */
+	{ 0x09, 0x0E, 0x00 },	/* 0.35 V */
+	{ 0x0A, 0x0E, 0x00 },	/* 0.4 V */
+	{ 0x0B, 0x0F, 0x00 },	/* 0.45 V */
+	{ 0x0C, 0x0F, 0x00 },	/* 0.5 V */
+};
+
 struct admv1355_state {
 	struct spi_device *spi;
 	struct regmap *regmap;
@@ -267,6 +308,8 @@ struct admv1355_state {
 	u64 lo_rate;
 	struct gpio_desc *reset_gpio;
 	struct gpio_desc *enable_gpio;
+	/* Manual mixer gate bias for the baseband input, NULL if automatic */
+	const struct admv1355_mixer_gate *bb_mixer_gate;
 	struct notifier_block nb;
 	/* Serializes multi-register sequences and read-modify-write cycles */
 	struct mutex lock;
@@ -1205,6 +1248,20 @@ static const struct reg_sequence admv1355_init_seq[] = {
 	{ ADMV1355_REG_IF_DSA, 0x00 },
 };
 
+static int admv1355_set_mixer_gate(struct admv1355_state *st,
+				   const struct admv1355_mixer_gate *mg)
+{
+	const struct reg_sequence seq[] = {
+		{ ADMV1355_REG_MIXER_GATE, ADMV1355_MIXER_GATE_SELECT_MSK |
+		  FIELD_PREP(ADMV1355_MIXER_GATE_MSK, mg->gate) },
+		{ ADMV1355_REG_BB_SW_NMOS, ADMV1355_BB_SW_SELECT_MSK |
+		  FIELD_PREP(ADMV1355_BB_SW_MSK, mg->nmos) },
+		{ ADMV1355_REG_BB_SW_PMOS, FIELD_PREP(ADMV1355_BB_SW_MSK, mg->pmos) },
+	};
+
+	return regmap_multi_reg_write(st->regmap, seq, ARRAY_SIZE(seq));
+}
+
 static int admv1355_setup(struct admv1355_state *st)
 {
 	unsigned int id_l, id_h;
@@ -1252,8 +1309,15 @@ static int admv1355_setup(struct admv1355_state *st)
 	if (ret)
 		return ret;
 
-	return regmap_write(st->regmap, ADMV1355_REG_IF_ENABLE,
-			    admv1355_input_en[st->input_mode]);
+	ret = regmap_write(st->regmap, ADMV1355_REG_IF_ENABLE,
+			   admv1355_input_en[st->input_mode]);
+	if (ret)
+		return ret;
+
+	if (!st->bb_mixer_gate)
+		return 0;
+
+	return admv1355_set_mixer_gate(st, st->bb_mixer_gate);
 }
 
 static int admv1355_get_chip_addr(struct admv1355_state *st)
@@ -1295,6 +1359,37 @@ static int admv1355_get_input_mode(struct admv1355_state *st)
 	return 0;
 }
 
+static int admv1355_get_bb_vicm(struct admv1355_state *st)
+{
+	struct device *dev = &st->spi->dev;
+	u32 vicm;
+	int ret;
+
+	if (st->input_mode != ADMV1355_INPUT_BASEBAND)
+		return 0;
+
+	ret = device_property_read_u32(dev, "adi,baseband-vicm-microvolt", &vicm);
+	if (ret == -EINVAL)
+		return 0;
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "failed to read adi,baseband-vicm-microvolt\n");
+
+	if (vicm > ADMV1355_BB_VICM_MAX_UV)
+		return dev_err_probe(dev, -EINVAL,
+				     "baseband VICM %u uV out of range\n", vicm);
+
+	/* The mixer gate bias is set automatically above 0.5 V */
+	if (vicm > ADMV1355_BB_VICM_MANUAL_MAX_UV)
+		return 0;
+
+	st->bb_mixer_gate =
+		&admv1355_bb_mixer_gates[DIV_ROUND_CLOSEST(vicm,
+							   ADMV1355_BB_VICM_STEP_UV)];
+
+	return 0;
+}
+
 static void admv1355_power_off(void *data)
 {
 	struct admv1355_state *st = data;
@@ -1331,6 +1426,10 @@ static int admv1355_probe(struct spi_device *spi)
 	if (ret)
 		return ret;
 
+	ret = admv1355_get_bb_vicm(st);
+	if (ret)
+		return ret;
+
 	ret = devm_mutex_init(dev, &st->lock);
 	if (ret)
 		return ret;

-- 
2.43.0


