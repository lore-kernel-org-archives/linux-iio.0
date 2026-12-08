Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796695691;
	b=ku8pEaaJAO6FDTqLTxY5rEqDn6C1rN/HSgSpJ2VSLV/JkM1Exn678aH7qZZnehJRbgcW
	 YGigDnQoS2K2z6SntTtJODsy0hqyJd/Hh4TyUskJT4QT9SSDT/kZrl4zTiEf2gPwT9chp
	 Cl7NlWCG75hqFGWv8X+U3w2iVQ6GZ1hLEd2PQa/Pp68S/U7BgtyORDBFIewdp/Ki/ww89
	 d07WxDur3x3Dizm4LgzvYEfzpZcm+M3UixKiyZtlft+V1bJsSlAhD9DuX+4FBAAhN7ZyK
	 AJqdeoYrCS6+y/L7nbmu8blE0RezWKDcu/exWwBJIZvR9cDT7cn+ZipQ7bVYrHKsxmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695691;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YLYGjH/mCacsIbispZQqe3uGo+insS94ZtFyJT3P7tw=;
	b=u79yiywVlmORcXt1Rxz9MMADv3W09Ss+8thJYTWri5Gswmr+eKxflCYBdDYYv++QR9tB
	 DhllF8bpRB8Fu8PatsllGOtokEbInaEPl7mDLH2D42ZLF4VLP0jRR7ezaU3vM7dmWoQiK
	 VidszpiYcstOLtd97kuMBTlBzzzSn/Qof7sanWBGxk7gJp4F+cHwYXBwjt1l0V0frRHSS
	 n73SLJi68GkM9YrfyyB9F+efBZDxov1W1cGT2UN7Y9edbIlVPBzElVq7/Gla3UuRj8obf
	 8J8OEYpI/pepd7/buTNgey4T6YyrniTWAgmovsJEaaLEpZ1p7Oehjwuwt/Nj6gzH1XA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8x2BaNL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3FC8606A6BA;
	Tue,  8 Dec 2026 02:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8x2BaNL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796695690;
	b=Vn1ghmUWsiyvAmXLYanAzInCmqD09/tHaq1dNxGdhPL4HxF7BRhBp0L7v8eRcE/xTMOl
	 4XwaPYdJfhp6yDD46VzW49RbXQRPa7E6dLDpcl2ONtD6P9H7fb7q9S/IzLeNoh7L608dg
	 waNaeWwffzSQb/18A7J4G4MLd1RHuNBFfrRAXwHSw9Oq+Xof6P0PqxGRzjPGH9nZTV2qQ
	 WSl2lmqc0KrEpf4Lem3l+Wqkbtt0xh8G/GVo4cRJ8Kcbct/UGHIq4p0MJlonVgNmr8n3O
	 qxLDJy7DfiwMStAQCenv/q9okfYsNVejOkrdv+NnDlArV1YO7iPDqD+i1oD3KaBzK4A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796695690;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YLYGjH/mCacsIbispZQqe3uGo+insS94ZtFyJT3P7tw=;
	b=qCfBX9qE5nmWyvCMta7b/2enplJkIaRFk0tKw99GQl6+RL6WQQ0Fim9lvKNyJjsK3YdV
	 XmGQnb6t221VcaAOOxM24moKQjI8r72eYcCpKxE9XdOvOnCKcSK72uQkkA623OifzWyAP
	 Ex7olGKpatKKUq052wiX7H8M5dwWbXKPi+tpxBH9OlHHcVl/NcWwZsqcFCKYsRaoZplHk
	 zzYqdBy5j0e93vK6ZhM6DqWhwkI70/AAVR8/t1p7X7UfZjgmIDHwbS+3NaBuAGQmjwSjH
	 oW3Qms7rpKgr3Ota9ksPZ1224MyxIcaYzfbJtG8RiLPS5JRN4UD4xVO+djf/NhzCBlQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D0DBF1F00A13;
	Tue,  8 Dec 2026 02:08:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796695690;
	bh=YLYGjH/mCacsIbispZQqe3uGo+insS94ZtFyJT3P7tw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=T8x2BaNL3E2tmTCcfyNLQURUJUXHh5+SJ8qJ1tO3rz+3PwBYMgyANiMJI65dBzGNf
	 IHS7pllwA9FY/KjT3M6DxUbYFWTStGWVIkna5RbasahQNkqrfuJl4JNZth0zdV6b4N
	 bkE4mvBEIiyMZ72JEIbkZLMedX1Zapu0Ep96rvgF/sOgsCrXemDTq8YRLUtmgddPoZ
	 7UBui5GUkcJg0yKxvedXGE0jvWscUKNyeVg4WiuhW8IxKyAVhVpUhfwlECWzxiAx3C
	 hY1XIyyXwSiymOQHNeiCscZtH+vfFN/gCqCMhu3F5tyuziBkFtUoNwHgsRzzUCt/vR
	 GUWUx8yqCvkvQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 082F8510A1;
	Tue,  8 Dec 2026 02:08:08 +0000 (UTC)
From: Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org>
Date: Mon, 07 Dec 2026 20:07:18 -0600
Subject: [PATCH 06/11] iio: frequency: admv1355: add automatic LO nulling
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
Message-Id: <20261207-admv1355-driver-v1-6-4d025b50725c@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796695686; l=8605;
 i=rodrigo.alencar@analog.com; s=default; h=from:subject:message-id;
 bh=r2GDp5X2a+sevFSlTbCGMzsiysNwuYRySEZTdBRhzEg=;
 b=s0Dk5d0WCpYP5ViP2vdgiyBRNYMz5+OT0EQa0SkZzVmMNMn3sclBzqKzvEqxRtlKWhKASPDR3
 ERxSjLCToiMD8zne4qKiqtwNR36cILUXojWhmkm4AIN5DWczAHJNHdq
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
the sequence changes, are restored afterwards.

The loop selects the automatic I/Q offsets, which the device keeps
internally. Writing a calibbias attribute of the LO I/Q channels
afterwards disables the loop and switches both paths back to the manual
offsets, as the datasheet describes for manual LO nulling.

A temperature read also runs the loop, with the ADC on the temperature
sensor, which loses the automatic offsets. So after each temperature
read, run the automatic LO nulling again if it is in use, unless it is
no longer supported by the input and LO frequency.

Signed-off-by: Rodrigo Alencar <rodrigo.alencar@analog.com>
---
 drivers/iio/frequency/admv1355.c | 169 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 169 insertions(+)

diff --git a/drivers/iio/frequency/admv1355.c b/drivers/iio/frequency/admv1355.c
index 5393bee27768..89e8e456e097 100644
--- a/drivers/iio/frequency/admv1355.c
+++ b/drivers/iio/frequency/admv1355.c
@@ -56,6 +56,7 @@
 #define ADMV1355_REG_ADC_MUX		0x2A7
 #define ADMV1355_REG_ADC_CTRL		0x300
 #define ADMV1355_REG_ADC_LON_CTRL	0x302
+#define ADMV1355_REG_LON_CURRENT	0x304
 #define ADMV1355_REG_LON_SELECT		0x305
 #define ADMV1355_REG_LON_TAP		0x306
 #define ADMV1355_REG_ADC_OUT		0x30D
@@ -103,6 +104,7 @@
 #define ADMV1355_HPF_BYPASS_VALUE_MSK	GENMASK(5, 0)
 
 /* ADMV1355_REG_ADC_MUX */
+#define ADMV1355_ADC_MUX_LON		0x00
 #define ADMV1355_ADC_MUX_TEMP		0x01
 
 /* ADMV1355_REG_ADC_CTRL */
@@ -110,15 +112,21 @@
 #define ADMV1355_ADC_CLK_EN_MSK		BIT(0)
 
 /* ADMV1355_REG_ADC_LON_CTRL */
+#define ADMV1355_LON_CURRENT_SEL_MSK	BIT(5)
 #define ADMV1355_LON_AUTO_EN_MSK	BIT(2)
 #define ADMV1355_ADC_RESET_MSK		BIT(1)
 
+/* ADMV1355_REG_LON_CURRENT */
+#define ADMV1355_LON_CURRENT_OPT	0x1F
+
 /* ADMV1355_REG_LON_SELECT */
 #define ADMV1355_LON_EN_MSK		BIT(5)
 #define ADMV1355_LON_Q_SELECT_MSK	BIT(1)
 #define ADMV1355_LON_I_SELECT_MSK	BIT(0)
 
 /* ADMV1355_REG_LON_TAP */
+#define ADMV1355_RF_LB_ENV_TAP_MSK	BIT(5)
+#define ADMV1355_RF_HB_ENV_TAP_MSK	BIT(4)
 #define ADMV1355_LON_RESET_MSK		BIT(1)
 
 /* ADMV1355_REG_IF_ENABLE */
@@ -179,6 +187,9 @@
 
 #define ADMV1355_LO_FREQ_MIN_HZ		(8850ULL * HZ_PER_MHZ)
 #define ADMV1355_LO_FREQ_MAX_HZ		(27500ULL * HZ_PER_MHZ)
+/* Automatic LO nulling is supported from this LO input frequency */
+#define ADMV1355_LON_FREQ_MIN_HZ	(12500ULL * HZ_PER_MHZ)
+#define ADMV1355_LON_SETTLE_US		1000
 
 enum admv1355_band {
 	ADMV1355_BAND_LOW,
@@ -639,6 +650,155 @@ static ssize_t admv1355_write_calibphase(struct iio_dev *indio_dev,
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
+	unsigned int val, tap, i;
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
+	ret = admv1355_lon_start(st, tap);
+
+	/* Stop the loop and restore the previous state, even on failure */
+	ret2 = regmap_multi_reg_write(st->regmap, admv1355_lon_stop_seq,
+				      ARRAY_SIZE(admv1355_lon_stop_seq));
+	for (i = 0; i < ARRAY_SIZE(admv1355_lon_saved_regs) && !ret2; i++)
+		ret2 = regmap_write(st->regmap, admv1355_lon_saved_regs[i],
+				    saved[i]);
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
@@ -652,6 +812,11 @@ static const struct iio_chan_spec_ext_info admv1355_if_complex_ext_info[] = {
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
@@ -933,6 +1098,10 @@ static int admv1355_read_temp(struct admv1355_state *st, int *val)
 	       (int)DIV_ROUND_CLOSEST(code * ADMV1355_TEMP_SCALE_NUM,
 				      ADMV1355_TEMP_SCALE_DEN);
 
+	ret = admv1355_lon_restore(st);
+	if (ret)
+		return ret;
+
 	return IIO_VAL_INT;
 }
 

-- 
2.43.0


