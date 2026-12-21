Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797848171;
	b=wopGx7D4zilhGcx2z2xey1QmWlUqUxULJbaV1ZrPmijMprulVdxYMFVRs61BaMmI6zBJ
	 AzUlOD4H4kGMVzVDDJoVNs9TcVIp8fcznT/5UIu/ddJE5k5FzXeivXyXtKHSdtJ+LeAey
	 bioMeoJ/cQ7VPZoS82RzZrr+iSwp5UaTrpip5dh7TwcrKwml8WvfSqFH+u/2Z26jB73zL
	 1eeYGQg/rW8tweOx3bzgphN6QXB5uXHUpZUq7uKsSykdtfrVK/G4HMV9F6RYnVmPxkyV1
	 nkuXuO9nIwcP04ukHiNu52+5cZUuIo//RsXo7izfKo5gGAKJfg8vOQZ9zXVnNKWUP4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848171;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PISa10TFqC+g+viSW0oWK/59/8EP2zlKZrpTDjSZCF8=;
	b=MS1OFDhowGQDCaNYjkG2VD9xCO2QPSlQCl7GWzXPUFzW9lTWTGWLQdwwrUPFU6fuhHLk
	 0pIgFa6UwAfDEnZgn7orwF0yxLW2a5vRWGqNMyYmRu2b7othrYKKromKPXDbfrIGs6l4T
	 dxedjQS0kHnsHFQlY6lPbxuXbAi9u/weSMf9LgqF/UVGrpxYQT7dpBfpnl3oXd7Sndt/C
	 vFSZUCMk8gvbZ6t9D8+VwuudaPlTe0jb2VBLVm1pRIJl3aM282Xt7S8XC9cGWqwvK+miS
	 2vCD6kCR7n6Ttw4xbzYiaEJWDhVp9z+hInsMbvEIPGfCOmRc9DCEZqpoiZQfn1fEVxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gUtx7lIu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7630C606A690;
	Mon, 21 Dec 2026 10:16:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gUtx7lIu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797848171;
	b=00s6wgMe7v6Hby4i54VRJ3x95Jjlp2aPhU/CHmF0adatPhnCuVkw+I1K/vHYKLTYCM6n
	 WksSsdUFa6a/LmVx4IbMWFNdEgOVMR876ebOsCRdiZfl/ryXsLJtACdv3B9KAY0/BP2lD
	 uYDc99/uOPbi36visngQKYJVNB9YjrAtOdoP9ShvsRGw3KmU6bjPV01Pw8kbSUycWY5rx
	 N+YG+gFeKjrXb+9+pvu6m9nw1GDCX/ktGchRwQeRuBU97+gb7/X1ik6504KOsWpmX8of+
	 28urHRtKQnrohAR7+j68X9Mz64wAMlNoQJhwO8KRv486LO/X138hjCCEprJ6GOfqD4g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797848171;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PISa10TFqC+g+viSW0oWK/59/8EP2zlKZrpTDjSZCF8=;
	b=xFKT+A7LZ/i06v7IXUGmLy+C4+sPFpl6CIMr3yJa16ke5Y1Xd8E6dI9WvcTxm1sQDYlW
	 BpOJPRK/N0+a7xIV6s71wkKednlHsfk0RFHLQ2mVMyQUlgmB7/ly83ygj8VlS4KbHNMJc
	 PNVhIY8X/Avj5IgJsGmI/S9PVbjjuvagPTZ4dF+I1PCAYOxTZNQq4PyBerq1VrEQGdX5i
	 3k4iLA/Qi5FuT8U8OPdp2fKnolB7Bo56c5s2saJeaxcmsGlqIYUylfShKu+IZKAVskISV
	 gwGcgUintP4k43mQ7cK8c5mANy+wNzmzf1e6ZWUyNg9W5DcNrJtDMau86uG7iORIEng==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 78E861F000DD;
	Mon, 21 Dec 2026 10:16:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848171;
	bh=PISa10TFqC+g+viSW0oWK/59/8EP2zlKZrpTDjSZCF8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gUtx7lIusN7FKyYN9dS/jvQdlXfEyRpds9TSX4ik95o3Ot9TpjCIS5XIcID0DriR6
	 vpM41T6l1zgoCaoX/HB/ouzdZoZFFqoA7VJEJWxOhnMnDVqFukzxVPjOBjCHv+M4OW
	 UgMPH6WIyCg3B++Clmp5xSvSKg7rGqH3YQv73C4tqpyz30NWg/SgLSzzr0EfSMRlcW
	 lxIlEPZbowfMHvCC6sG0aSuh3YrOor0GqqxcJsuFGB0JcjdNwVja/f4VuepH7vvfI+
	 EzFxMr9bwB1AwAvMf3S3LJfg7GxvywXqClNMJq8S0I63HkJEY1OZhkfk6C6D2mTNR2
	 AhzYBvtk8ZwSg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 019185616C;
	Mon, 21 Dec 2026 10:16:09 +0000 (UTC)
From: Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org>
Date: Mon, 21 Dec 2026 10:15:59 +0000
Subject: [PATCH v2 04/11] iio: frequency: admv1355: support low baseband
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
Message-Id: <20261221-admv1355-driver-v2-4-c8e081967204@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797848167; l=5956;
 i=rodrigo.alencar@analog.com; s=default; h=from:subject:message-id;
 bh=q1M+AGb0uz6uVjNki3cZz4R/7WRwTwvnibqKcuDhLgc=;
 b=+8N6WcFS0NNWUlwBAOAoUbb3wfUikGH+y9jGpKDBLCa1//LCfOgvf7n/LkTcxBlHfjCMWmw0I
 W5RLIVHZ2yyASA2GZgMbweEUb1gpxjz8Qrp80+8dtcNcXmR9FoUESLi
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
 drivers/iio/frequency/admv1355.c | 102 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 100 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/frequency/admv1355.c b/drivers/iio/frequency/admv1355.c
index 6f1104bf09ea..35b01db4c473 100644
--- a/drivers/iio/frequency/admv1355.c
+++ b/drivers/iio/frequency/admv1355.c
@@ -111,6 +111,16 @@
 #define   ADMV1355_IF_COMPLEX_EN_MSK		(ADMV1355_IF_HIGH_FREQ_EN_MSK | \
 						 ADMV1355_IF_LOW_FREQ_EN_MSK)
 
+#define ADMV1355_REG_MIXER_GATE			0x700
+#define   ADMV1355_MIXER_GATE_SELECT_MSK	BIT(5)
+#define   ADMV1355_MIXER_GATE_MSK		GENMASK(4, 0)
+
+#define ADMV1355_REG_BB_SW_NMOS			0x702
+/* Also the switch field of ADMV1355_REG_BB_SW_PMOS */
+#define   ADMV1355_BB_SW_SELECT_MSK		BIT(5)
+#define   ADMV1355_BB_SW_MSK			GENMASK(4, 0)
+
+#define ADMV1355_REG_BB_SW_PMOS			0x703
 #define ADMV1355_REG_LO_X4_FILTER		0x800
 #define ADMV1355_REG_LO_X3_FILTER		0x801
 #define ADMV1355_REG_LO_X1_FILTER		0x802
@@ -156,6 +166,11 @@
 #define ADMV1355_TEMP_SCALE_NUM		5000
 #define ADMV1355_TEMP_SCALE_DEN		6
 
+/* Baseband input common-mode voltage */
+#define ADMV1355_BB_VICM_MAX_UV		1550000
+#define ADMV1355_BB_VICM_MANUAL_MAX_UV	500000
+#define ADMV1355_BB_VICM_STEP_UV	50000
+
 #define ADMV1355_LO_FREQ_MIN_HZ		(8850ULL * HZ_PER_MHZ)
 #define ADMV1355_LO_FREQ_MAX_HZ		(27500ULL * HZ_PER_MHZ)
 
@@ -251,6 +266,31 @@ static const struct admv1355_lo_filter_table admv1355_lo_filter_table_narrow = {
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
 struct admv1355_state;
 
 /* LO input clock, followed through its rate change notifier */
@@ -278,6 +318,8 @@ struct admv1355_state {
 	struct admv1355_lo_clk *lo_clk;
 	struct gpio_desc *reset_gpio;
 	struct gpio_desc *enable_gpio;
+	/* Manual mixer gate bias for the baseband input, NULL if automatic */
+	const struct admv1355_mixer_gate *bb_mixer_gate;
 	/* Serializes multi-register sequences and read-modify-write cycles */
 	struct mutex lock;
 	/* Mixer input (enum admv1355_input_mode), set by the devicetree */
@@ -1238,6 +1280,20 @@ static const struct reg_sequence admv1355_init_seq[] = {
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
 	__le16 id;
@@ -1282,8 +1338,15 @@ static int admv1355_setup(struct admv1355_state *st)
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
@@ -1325,6 +1388,37 @@ static int admv1355_get_input_mode(struct admv1355_state *st)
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
@@ -1361,6 +1455,10 @@ static int admv1355_probe(struct spi_device *spi)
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


