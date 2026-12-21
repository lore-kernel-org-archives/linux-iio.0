Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797848173;
	b=Dfi1AmKuikV2x2C7cqtQrJ0AKBFKm9JU8DO1n7V48IYujgfy1nDhyl5OY3Wn+UIpVIxe
	 tz3irvQs+O/XF8zi1gBZThlYlNqdG2lgDOMYjvsr8amo3AAF9VVOG+qGhdd2TER2IBJsZ
	 2lZWy1RWNY5+5vXb4DlOZko7HIFoFyPCWxIeY0b1cZ9QRFcXA1yQ7MiYwVcpMCT13mFdi
	 5WXqOamehW92WcpsxSbgH9rlkU5aBWx4NQH8eiqrR18nJ0ClTEFzkp2FDwnXvAUXO0p5R
	 qdnjcrtkRXcG5kIcChEzRi+o3stuayqkB5Ob6NkWSI51CzqTcj3xKVHPInnjl5LBJ/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848173;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pS3f8VhYwH5H+HkuiBUrCw1V9sbw3wqiyVPAQgQvvms=;
	b=jEB+CLnqFBM4Xo01JXlD44tV2OORV85geWPH1zPljqg8DCa3bDpZUEiv8Edj9OKD7Lp7
	 ZV9ztXqRLpsBm13ouKI7BcdRGr4L8MLtYa327J3outfUb8Tb9aJP0KmL77coE7uBYtriJ
	 dImmxG+jgiOA7Mut4IL5ECcmbrEemhmb7Tdw4m48DFPLtEno7iWIb3fdNGYm9q+VXy/Bz
	 90rZFEVQLFJXpAOFq5cq7R+asOLqThu2Cq2VjS78OKWzfnfB0hU7s0J/Bzqeif86czy/D
	 RLlR1TlC3r1dUcGCIyn/Thlh0hxMIw+NqrDVOa3k/SCUB2qZ3AHTObXh8yC33GlWfow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gf5BkS0u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12078606A334;
	Mon, 21 Dec 2026 10:16:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gf5BkS0u
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797848172;
	b=tdOS3NdxRuNEpEWihfrx1GAdQQr/DjbRBPBllTfJp2qSLid1n2EyjoRADBvKOtd3YIWU
	 v3jIvVQp4a2VmtqPgoRkMi65xmAw3RrzspTkYTL90WiymFkR+jdSwnaF8a0EhPMh5eGUY
	 2uSNnB/jTrMamxxHnTfhcgjUNzpgTNrYwAViDD+stlPOjAPuyC8FlrogaXusSQIrreUma
	 Q5Hu1AbQen8PrivUHx8+xcxn7GtKvZQYxTpR8blu8YDdEX3UiZGDizcPkv/qcW8ZzO+Yu
	 TABr7Oa983q27aYAYia1SjAzHAC6Zmh+xp8XlqjZ26VG0rcL+5KDdOEG1GGxRC8aYXQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797848172;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pS3f8VhYwH5H+HkuiBUrCw1V9sbw3wqiyVPAQgQvvms=;
	b=y6ladozUocB25AM1EpTxoFAkvN8pc3bxS6YKoUDjyClp9mhcMufXIZ/EUYULs3fKvj7y
	 fEwxbxNtKdLfsq/IXXt9A4NpCJ52ztREcOH/SvfiHMR3pGEWiZglnlchx1M+tWFtzAVc7
	 ROADVUBtnGKYdaHba2jxeUzA/mIDyAfdldFA1D6RG6kV2iFtBqJULE9PP/YYP6YqAY2ax
	 N3CFINFXXvSLjXYcjpyf66hI97vZPBsucA8tW5IMiaf7klUJjq+vwa05enDEqgimAjPzo
	 tfitQCgc+Q5+RszxGtzYXKsvm8NAh7SFR/laK703xxbgNGdwDgPtStK84EVeCdHM4iA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 12BFF1F000E4;
	Mon, 21 Dec 2026 10:16:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848172;
	bh=pS3f8VhYwH5H+HkuiBUrCw1V9sbw3wqiyVPAQgQvvms=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Gf5BkS0u1+v8MH8ulrW/L1cfZSSs55IC8FpqnlCviSfIX+dKX7/S2Xh2HII8MJIO7
	 H3SOQMInmcEEVa+8X0/kFhAcAFv7hIHQ4T0LWnymll0XpYBD9mJucCBW9+M8o5AQbg
	 7ozf0tcv0SRvY0OibghDUyoo6eIXGl5QBQhcOhmkN65sedp/XeE/NALAr2jr3VYIfb
	 8/hkDcwEPsTBRZ9GHSsyh3ivTMFAJRGsqYTzaPTk2Y2uHI7dyIfUKcDZZ5xwfAlUdL
	 30CG1//gxs7jR0Rdivaqn2nGP0bM09n03Jd+MM2ZWhwFXKA4fYsCjjjtHMybxxvQ2u
	 5Rc/WIGZkS8BQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7669C56174;
	Mon, 21 Dec 2026 10:16:09 +0000 (UTC)
From: Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org>
Date: Mon, 21 Dec 2026 10:16:01 +0000
Subject: [PATCH v2 06/11] iio: frequency: admv1355: add automatic LO
 nulling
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
Message-Id: <20261221-admv1355-driver-v2-6-c8e081967204@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797848167; l=8862;
 i=rodrigo.alencar@analog.com; s=default; h=from:subject:message-id;
 bh=ylLQCVX5qzY9p2NKOonfdGSUtSw4BRAR6uiB4x0FbCE=;
 b=Jm/4s4cffhDU/X7pwYPX6tNXPf6Kn00gmMFMqkGXKqTOy4jOvpbCtw0qE7nEs4Euz3DAhqE3m
 R04GKQu9wPIBHblObBN+yBW8q9YlakS6oYRWRrKbhgJw/mMQHzqDz1f
X-Developer-Key: i=rodrigo.alencar@analog.com; a=ed25519;
 pk=ULeHbgU/OYh/PG/4anHDfLgldFItQHAhOktYRVLMFRo=
X-Endpoint-Received: by B4 Relay for rodrigo.alencar@analog.com/default
 with auth_id=561
X-Original-From: Rodrigo Alencar <rodrigo.alencar@analog.com>
Reply-To: rodrigo.alencar@analog.com
Content-Transfer-Encoding: 7bit

From: Rodrigo Alencar <rodrigo.alencar@analog.com>

The device has an automatic LO nulling loop that measures the LO leakage
with the internal ADC and envelope detector, and minimizes it by
adjusting the I/Q LO nulling offset currents. It is supported with the
complex IF and IF hybrid inputs, and for LO input frequencies from
12.5 GHz. With the baseband input, running it returns -EOPNOTSUPP.

Add the in_altvoltage0_calibbias_calibration attribute, following the
calibbias_calibration naming of the ad7746 driver, to run the loop as
described in the datasheet Rev. A: set up the ADC and the LO nulling
block, tap the envelope detector of the selected RF band, run the loop
for 1 ms and then stop it. The power-down and ADC mux settings, which
the sequence changes, are restored afterwards. If the loop cannot be
run, the previous offsets stay selected.

The loop selects the automatic I/Q offsets, which the device keeps
internally. Writing a calibbias attribute of the LO I/Q channels
afterwards disables the loop and switches both paths back to the manual
offsets, as the datasheet describes for manual LO nulling.

A temperature read also runs the loop, with the ADC on the temperature
sensor, which loses the automatic offsets. So after each temperature
read, even a failed one, run the automatic LO nulling again if it is in
use, unless it is no longer supported by the input and LO frequency.

Signed-off-by: Rodrigo Alencar <rodrigo.alencar@analog.com>
---
 drivers/iio/frequency/admv1355.c | 175 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 175 insertions(+)

diff --git a/drivers/iio/frequency/admv1355.c b/drivers/iio/frequency/admv1355.c
index 52c6a13e1a0d..cd707ce06b8e 100644
--- a/drivers/iio/frequency/admv1355.c
+++ b/drivers/iio/frequency/admv1355.c
@@ -85,6 +85,7 @@
 #define   ADMV1355_HPF_BYPASS_VALUE_MSK		GENMASK(5, 0)
 
 #define ADMV1355_REG_ADC_MUX			0x2A7
+#define   ADMV1355_ADC_MUX_LON			0x00
 #define   ADMV1355_ADC_MUX_TEMP			0x01
 
 #define ADMV1355_REG_ADC_CTRL			0x300
@@ -92,15 +93,21 @@
 #define   ADMV1355_ADC_CLK_EN_MSK		BIT(0)
 
 #define ADMV1355_REG_ADC_LON_CTRL		0x302
+#define   ADMV1355_LON_CURRENT_SEL_MSK		BIT(5)
 #define   ADMV1355_LON_AUTO_EN_MSK		BIT(2)
 #define   ADMV1355_ADC_RESET_MSK		BIT(1)
 
+#define ADMV1355_REG_LON_CURRENT		0x304
+#define   ADMV1355_LON_CURRENT_OPT		0x1F
+
 #define ADMV1355_REG_LON_SELECT			0x305
 #define   ADMV1355_LON_EN_MSK			BIT(5)
 #define   ADMV1355_LON_Q_SELECT_MSK		BIT(1)
 #define   ADMV1355_LON_I_SELECT_MSK		BIT(0)
 
 #define ADMV1355_REG_LON_TAP			0x306
+#define   ADMV1355_RF_LB_ENV_TAP_MSK		BIT(5)
+#define   ADMV1355_RF_HB_ENV_TAP_MSK		BIT(4)
 #define   ADMV1355_LON_RESET_MSK		BIT(1)
 
 #define ADMV1355_REG_ADC_OUT			0x30D
@@ -175,6 +182,9 @@
 
 #define ADMV1355_LO_FREQ_MIN_HZ		(8850ULL * HZ_PER_MHZ)
 #define ADMV1355_LO_FREQ_MAX_HZ		(27500ULL * HZ_PER_MHZ)
+/* Automatic LO nulling is supported from this LO input frequency */
+#define ADMV1355_LON_FREQ_MIN_HZ	(12500ULL * HZ_PER_MHZ)
+#define ADMV1355_LON_SETTLE_US		1000
 
 enum admv1355_band {
 	ADMV1355_BAND_LOW,
@@ -646,6 +656,163 @@ static ssize_t admv1355_write_calibphase(struct iio_dev *indio_dev,
 	return len;
 }
 
+static const unsigned int admv1355_lon_saved_regs[] = {
+	ADMV1355_REG_POWER_DOWN,
+	ADMV1355_REG_ADC_MUX,
+};
+
+/* Automatic LO nulling, see datasheet Rev. A p. 72 */
+static const struct reg_sequence admv1355_lon_setup_seq[] = {
+	{ ADMV1355_REG_ADC_LON_CTRL, ADMV1355_ADC_RESET_MSK },
+	{ ADMV1355_REG_ADC_CTRL, ADMV1355_ADC_EN_MSK | ADMV1355_ADC_CLK_EN_MSK },
+	{ ADMV1355_REG_LON_TAP, ADMV1355_LON_RESET_MSK },
+	/* Also selects the automatic I/Q offsets */
+	{ ADMV1355_REG_LON_SELECT, ADMV1355_LON_EN_MSK },
+	{ ADMV1355_REG_POWER_DOWN, 0x00 },
+	{ ADMV1355_REG_ADC_MUX, ADMV1355_ADC_MUX_LON },
+};
+
+/* Run after tapping the envelope detector of the selected RF band */
+static const struct reg_sequence admv1355_lon_run_seq[] = {
+	{ ADMV1355_REG_ADC_LON_CTRL,
+	  ADMV1355_LON_CURRENT_SEL_MSK | ADMV1355_ADC_RESET_MSK },
+	{ ADMV1355_REG_LON_CURRENT, ADMV1355_LON_CURRENT_OPT },
+	{ ADMV1355_REG_ADC_LON_CTRL,
+	  ADMV1355_LON_CURRENT_SEL_MSK | ADMV1355_LON_AUTO_EN_MSK |
+	  ADMV1355_ADC_RESET_MSK, ADMV1355_LON_SETTLE_US },
+};
+
+static const struct reg_sequence admv1355_lon_stop_seq[] = {
+	{ ADMV1355_REG_ADC_LON_CTRL,
+	  ADMV1355_LON_CURRENT_SEL_MSK | ADMV1355_ADC_RESET_MSK },
+	{ ADMV1355_REG_LON_TAP, ADMV1355_LON_RESET_MSK },
+	{ ADMV1355_REG_ADC_CTRL, 0x00 },
+};
+
+static int admv1355_lon_start(struct admv1355_state *st, unsigned int tap)
+{
+	int ret;
+
+	ret = regmap_multi_reg_write(st->regmap, admv1355_lon_setup_seq,
+				     ARRAY_SIZE(admv1355_lon_setup_seq));
+	if (ret)
+		return ret;
+
+	ret = regmap_write(st->regmap, ADMV1355_REG_LON_TAP,
+			   tap | ADMV1355_LON_RESET_MSK);
+	if (ret)
+		return ret;
+
+	return regmap_multi_reg_write(st->regmap, admv1355_lon_run_seq,
+				      ARRAY_SIZE(admv1355_lon_run_seq));
+}
+
+/* Automatic LO nulling needs an IF input, and an LO from 12.5 GHz */
+static int admv1355_lon_check(struct admv1355_state *st)
+{
+	if (st->input_mode == ADMV1355_INPUT_BASEBAND)
+		return -EOPNOTSUPP;
+
+	if (st->lo_rate < ADMV1355_LON_FREQ_MIN_HZ)
+		return -EINVAL;
+
+	return 0;
+}
+
+static int admv1355_run_lo_nulling(struct admv1355_state *st)
+{
+	unsigned int saved[ARRAY_SIZE(admv1355_lon_saved_regs)];
+	unsigned int val, select, tap, i;
+	int ret, ret2;
+
+	ret = admv1355_lon_check(st);
+	if (ret)
+		return ret;
+
+	ret = regmap_read(st->regmap, ADMV1355_REG_RF_BAND_PHASE_Q, &val);
+	if (ret)
+		return ret;
+
+	tap = val & ADMV1355_RF_BAND_SELECT_MSK ? ADMV1355_RF_HB_ENV_TAP_MSK :
+						  ADMV1355_RF_LB_ENV_TAP_MSK;
+
+	for (i = 0; i < ARRAY_SIZE(admv1355_lon_saved_regs); i++) {
+		ret = regmap_read(st->regmap, admv1355_lon_saved_regs[i],
+				  &saved[i]);
+		if (ret)
+			return ret;
+	}
+
+	ret = regmap_read(st->regmap, ADMV1355_REG_LON_SELECT, &select);
+	if (ret)
+		return ret;
+
+	ret = admv1355_lon_start(st, tap);
+
+	/* Stop the loop and restore the previous state, even on failure */
+	ret2 = regmap_multi_reg_write(st->regmap, admv1355_lon_stop_seq,
+				      ARRAY_SIZE(admv1355_lon_stop_seq));
+	for (i = 0; i < ARRAY_SIZE(admv1355_lon_saved_regs) && !ret2; i++)
+		ret2 = regmap_write(st->regmap, admv1355_lon_saved_regs[i],
+				    saved[i]);
+
+	/* Without new offsets, keep the previous ones selected */
+	if (ret && !ret2)
+		ret2 = regmap_write(st->regmap, ADMV1355_REG_LON_SELECT, select);
+
+	return ret ?: ret2;
+}
+
+/*
+ * The ADC conversions also run the LO nulling loop, which loses the automatic
+ * LO nulling offsets when it is enabled. Run the automatic LO nulling again,
+ * if it is in use and still supported.
+ */
+static int admv1355_lon_restore(struct admv1355_state *st)
+{
+	unsigned int val;
+	int ret;
+
+	ret = regmap_read(st->regmap, ADMV1355_REG_LON_SELECT, &val);
+	if (ret)
+		return ret;
+
+	val &= ADMV1355_LON_EN_MSK | ADMV1355_LON_Q_SELECT_MSK |
+	       ADMV1355_LON_I_SELECT_MSK;
+	if (val != ADMV1355_LON_EN_MSK)
+		return 0;
+
+	if (admv1355_lon_check(st))
+		return 0;
+
+	return admv1355_run_lo_nulling(st);
+}
+
+static ssize_t admv1355_write_lon_calibration(struct iio_dev *indio_dev,
+					      uintptr_t private,
+					      const struct iio_chan_spec *chan,
+					      const char *buf, size_t len)
+{
+	struct admv1355_state *st = iio_priv(indio_dev);
+	bool run;
+	int ret;
+
+	ret = kstrtobool(buf, &run);
+	if (ret)
+		return ret;
+
+	if (!run)
+		return -EINVAL;
+
+	guard(mutex)(&st->lock);
+
+	ret = admv1355_run_lo_nulling(st);
+	if (ret)
+		return ret;
+
+	return len;
+}
+
 static const struct iio_chan_spec_ext_info admv1355_rf_ext_info[] = {
 	IIO_ENUM("band", IIO_SEPARATE, &admv1355_rf_band_enum),
 	IIO_ENUM_AVAILABLE("band", IIO_SEPARATE, &admv1355_rf_band_enum),
@@ -659,6 +826,11 @@ static const struct iio_chan_spec_ext_info admv1355_if_complex_ext_info[] = {
 };
 
 static const struct iio_chan_spec_ext_info admv1355_lo_ext_info[] = {
+	{
+		.name = "calibbias_calibration",
+		.shared = IIO_SEPARATE,
+		.write = admv1355_write_lon_calibration,
+	},
 	IIO_ENUM("sideband", IIO_SEPARATE, &admv1355_sideband_enum),
 	IIO_ENUM_AVAILABLE("sideband", IIO_SEPARATE, &admv1355_sideband_enum),
 	{ }
@@ -931,6 +1103,9 @@ static int admv1355_read_temp(struct admv1355_state *st, int *val)
 	for (i = 0; i < ARRAY_SIZE(admv1355_temp_saved_regs) && !ret2; i++)
 		ret2 = regmap_write(st->regmap, admv1355_temp_saved_regs[i],
 				    saved[i]);
+	/* Even if the conversion failed, as the ADC loop ran */
+	if (!ret2)
+		ret2 = admv1355_lon_restore(st);
 	if (ret)
 		return ret;
 	if (ret2)

-- 
2.43.0


