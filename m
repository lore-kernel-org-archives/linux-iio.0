Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796695692;
	b=XQfHpeKO5MGerqV7mKVlcxyFMWlismKCuPH/O/7vqQPEk041iYhs0ywqG1fIkllSPMUY
	 YKu/BxuaVuffDIPe3QNxtvNcrV6WQcGx8bycaf/P/JpJ3yZ2pJ/GYjOO/advTqTYRWLif
	 F8x/pUP9bfWvVwo+4l3QURImQWgY0UiF15C68Ao1ugzzPW7EsqKltCNWad/IVSkTHa5cI
	 BPYWlideO5gYiTbEtOSUtqxnboYH7ZFpMB1RN1M9GQF8JSU9YwFVaNfTcbg2loRmKp0/j
	 lbTIvaN1Fhtq3uTqyEGPU5PqPHgyaJxoN7p71LgQuI8fzMfpwBEWNP32YPKFvNdnb6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695692;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KWh1/3TpyaByhbM9sEBk26OfIrhacyJDi5xYScVcnBg=;
	b=Q+ZU69Uu5rabRECgaxQussklTrNecMNmktHNRVMpY3ZaGo+BAGPSUenQ4EsUD+KZFZXg
	 db297yEVXbtTdDVQQ47ZQL1H5F1avy4Q3IkoDmJrc9kAqh/8sOzj6T3aZm6wp+8a1jz+Z
	 co/hFOoTA+YBvWrt0NZStggAbu+H8NTZZpx27YFFpP43JiFgo8aBLsvAVaBk5SAlKJNwF
	 vsfDynycJanQ4TqOdpVhkRXwsu85fV6ztz3ASLqs9+HTxPxBipAty3XCdngjYr4wz73cR
	 cfnVogCMuK6Z+myMrMK5/tUnKuaIPUZKTbf39KYMcv+5uBf1uQM7dYohllmpXFmFscg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AqP/lVAw";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F4260A261A;
	Tue,  8 Dec 2026 02:08:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AqP/lVAw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796695691;
	b=pMYAbFuecqiRMHlRe3uXEm5ercgVljW+X+VGJUp/bO3egW+zOQ6tx/6qDK2J6/8yw3Ss
	 8omCU1LirQfFSpz4BWaktGZ/opeVt4N5j+okexXKl0KOlT0JbbtpeQvE58Ph66/OW13Xz
	 Nxxq1b0Suv6I4ltUnYbci8CpFDT2hR8ULosyrO7bfYF6Wy5X1EuK/CKGZ6f/sn+/Qy/cX
	 UAu+ZbKOHt7MQMXOMDfDpTa0NGajcFNZ3STiUhagFWCu0zN+LGFmSAw3ml3noTd0M+YoQ
	 S5LCwkLpLQcE4VPSF4lFL+itOo0+2q3JHDIn8drTdg5v+YBP81jghEadRmzV/yqOPew==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796695691;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KWh1/3TpyaByhbM9sEBk26OfIrhacyJDi5xYScVcnBg=;
	b=d9AQlC+DT+sk+4KLl48uoW+Ged4+jtzIYtOKy4dA3/Mvv/FAmeghsSrYViQEVX7NL/za
	 WFKPNG3LjljDKeJ8z8K6dGQ4tHD6q4UxOsTL0PIK9tqJam54Fj3GHiAVa9FxFEfqGG6ol
	 Z0DGgvx/VN0sEhzm0jhz2osA/qwqtmkFnQpNzEEr8Nqrmn/ZE86U9j6XgUFemzPX9ecuf
	 Rgl6yAC6lSwjUwJTDeYlbO//2NZAmqHfLAZulSF1XyrzKWsIYmY5AUqSXAKoHG0rtF+oC
	 pQNdFtwvSChIVDNaswlCI2D57ncbe9suxtCE7QzVK9Elg1d/4DBcYNj69MN3m79e+DA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E06A61F00A07;
	Tue,  8 Dec 2026 02:08:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796695691;
	bh=KWh1/3TpyaByhbM9sEBk26OfIrhacyJDi5xYScVcnBg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AqP/lVAwOzleDcEZ3szoIzPPgeo+3Vrt9kST02Bzxi0vvWYJNqy9WqwNGZzF+ESmv
	 X6laMy9UHuXPMqSKHjpxE5p7gUSQ55OyZvzPBKPiHd6SIbFsjvB/Z1YAQjvKwGjM5Y
	 5B6W4PHcJKXlSctBoISUON0/Pj8pvpiRYNLtZY3jdFQ7oTVFUKCy02cRgGlkySl8Sd
	 llPB43M+t6H4X+qbX7MBKc08JZFSp7qBKnT/KQVWSz5gMdkJazmluLJRYmnfABZyAW
	 ckLyShNDlEDoH0CjTg/pb+Q8srpb2mtN97lC8BiXfWnPgWODHGGo84veKcRnlshPrT
	 0rAwqdloSEZOA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8FB71510AC;
	Tue,  8 Dec 2026 02:08:08 +0000 (UTC)
From: Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org>
Date: Mon, 07 Dec 2026 20:07:21 -0600
Subject: [PATCH 09/11] iio: frequency: admv1355: add RF filter control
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
Message-Id: <20261207-admv1355-driver-v1-9-4d025b50725c@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796695686; l=8090;
 i=rodrigo.alencar@analog.com; s=default; h=from:subject:message-id;
 bh=LGMY5XVwlv5AIyxZd2+jYGsgJjFJyXV9JUu1RBT/Xk0=;
 b=FOlUGbw/RI8BI9NVASzlVSkyKR7SGcFWzGb+Vr/bFOLIfCxREwgy/uIcmej/VBKrn9PBA/7MZ
 fcMmH8YcGdnACDSYB6Ia2yp6Um9faWfhl3Zeumx6QQrXlvpvI+IXZkZ
X-Developer-Key: i=rodrigo.alencar@analog.com; a=ed25519;
 pk=ULeHbgU/OYh/PG/4anHDfLgldFItQHAhOktYRVLMFRo=
X-Endpoint-Received: by B4 Relay for rodrigo.alencar@analog.com/default
 with auth_id=561
X-Original-From: Rodrigo Alencar <rodrigo.alencar@analog.com>
Reply-To: rodrigo.alencar@analog.com
Content-Transfer-Encoding: 7bit

From: Rodrigo Alencar <rodrigo.alencar@analog.com>

The RF signal chains have tunable filters to help with sideband
rejection: a low-pass filter in both bands, with 16 settings, and a
high-pass filter in the high band, with 64 settings. The datasheet only
specifies that the cutoff frequency is inversely proportional to the
setting, with no characterization of the cutoff for each setting. The
driver kept them at the widest setting, unless set by the filter LUT.

Add the filter_low_pass_raw and filter_high_pass_raw attributes to the
RF output channel, with their available ranges, to set the filters
through the bypass registers, which have the full resolution. As the
cutoff frequencies are not known, the standard 3dB frequency attributes
cannot be used, so add unscaled variants.

Unlike the other settings controlled by the filter LUT, the RF filters
keep their bypass while the LUT is enabled: writing a filter setting
then overrides the LUT entry for that filter, until a filter preset is
written again, which takes the filters back to the LUT. Otherwise,
reading a filter setting while the LUT is enabled returns the setting
applied by the LUT, which the LUT entries hold with a lower resolution,
scaled back to the bypass register range.

Signed-off-by: Rodrigo Alencar <rodrigo.alencar@analog.com>
---
 drivers/iio/frequency/admv1355.c | 188 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 187 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/frequency/admv1355.c b/drivers/iio/frequency/admv1355.c
index af95f8a8ed54..d92655f67c1f 100644
--- a/drivers/iio/frequency/admv1355.c
+++ b/drivers/iio/frequency/admv1355.c
@@ -96,6 +96,7 @@
 #define ADMV1355_REG_LON_OFFSET_I	0x808
 #define ADMV1355_REG_LON_OFFSET_Q	0x809
 #define ADMV1355_REG_IF_DSA		0x80A
+#define ADMV1355_REG_RF_FILTER		0x80B
 #define ADMV1355_REG_LO_DOUBLER_BAND	0x80C
 #define ADMV1355_REG_FILTER_LUT		0x900
 #define ADMV1355_REG_GAIN_LUT		0xE00
@@ -145,9 +146,19 @@
 
 /* ADMV1355_REG_RF_LPF_BYPASS / ADMV1355_REG_RF_HPF_BYPASS */
 #define ADMV1355_LPF_SELECT_MSK		BIT(4)
+#define ADMV1355_LPF_BYPASS_VALUE_MSK	GENMASK(3, 0)
 #define ADMV1355_HPF_SELECT_MSK		BIT(7)
 #define ADMV1355_HPF_BYPASS_VALUE_MSK	GENMASK(5, 0)
 
+/*
+ * ADMV1355_REG_RF_FILTER, only used through the filter LUT: the HPF value is
+ * applied multiplied by 4, and the low band LPF value, from 0 to 7, by 2.
+ */
+#define ADMV1355_RF_HPF_MSK		GENMASK(7, 4)
+#define ADMV1355_RF_LPF_MSK		GENMASK(3, 0)
+#define ADMV1355_RF_HPF_LUT_SCALE	4
+#define ADMV1355_RF_LPF_LB_LUT_SCALE	2
+
 /* ADMV1355_REG_ADC_MUX */
 #define ADMV1355_ADC_MUX_LON		0x00
 #define ADMV1355_ADC_MUX_TEMP		0x01
@@ -1069,6 +1080,154 @@ static ssize_t admv1355_write_lon_calibration(struct iio_dev *indio_dev,
 	return len;
 }
 
+enum admv1355_rf_filter {
+	ADMV1355_RF_LPF,
+	ADMV1355_RF_HPF,
+};
+
+/* Read back the RF filter setting applied by the filter LUT */
+static int admv1355_read_rf_filter_lut(struct admv1355_state *st,
+				       enum admv1355_rf_filter filter,
+				       unsigned int *val)
+{
+	unsigned int band, data;
+	int ret;
+
+	ret = admv1355_filter_readback(st, ADMV1355_REG_RF_FILTER, &data);
+	if (ret)
+		return ret;
+
+	if (filter == ADMV1355_RF_HPF) {
+		*val = FIELD_GET(ADMV1355_RF_HPF_MSK, data) *
+		       ADMV1355_RF_HPF_LUT_SCALE;
+		return 0;
+	}
+
+	ret = admv1355_filter_readback(st, ADMV1355_REG_RF_BAND_PHASE_Q, &band);
+	if (ret)
+		return ret;
+
+	*val = FIELD_GET(ADMV1355_RF_LPF_MSK, data);
+	if (!FIELD_GET(ADMV1355_RF_BAND_SELECT_MSK, band))
+		*val *= ADMV1355_RF_LPF_LB_LUT_SCALE;
+
+	return 0;
+}
+
+/*
+ * The RF chain filters are set by an unscaled value: the higher the value,
+ * the lower the cutoff frequency. The LPF is in both RF bands, the HPF only
+ * in the high band.
+ */
+static ssize_t admv1355_read_rf_filter(struct iio_dev *indio_dev,
+				       uintptr_t private,
+				       const struct iio_chan_spec *chan,
+				       char *buf)
+{
+	struct admv1355_state *st = iio_priv(indio_dev);
+	unsigned int val;
+	bool bypass;
+	int ret;
+
+	guard(mutex)(&st->lock);
+
+	switch (private) {
+	case ADMV1355_RF_LPF:
+		ret = regmap_read(st->regmap, ADMV1355_REG_RF_LPF_BYPASS, &val);
+		if (ret)
+			return ret;
+
+		bypass = val & ADMV1355_LPF_SELECT_MSK;
+		val = FIELD_GET(ADMV1355_LPF_BYPASS_VALUE_MSK, val);
+		break;
+	case ADMV1355_RF_HPF:
+		ret = regmap_read(st->regmap, ADMV1355_REG_RF_HPF_BYPASS, &val);
+		if (ret)
+			return ret;
+
+		bypass = val & ADMV1355_HPF_SELECT_MSK;
+		val = FIELD_GET(ADMV1355_HPF_BYPASS_VALUE_MSK, val);
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	/* Without the bypass, the setting comes from the filter LUT */
+	if (!bypass) {
+		ret = admv1355_read_rf_filter_lut(st, private, &val);
+		if (ret)
+			return ret;
+	}
+
+	return sysfs_emit(buf, "%u\n", val);
+}
+
+/*
+ * Set the bypass, which overrides the filter LUT setting until a filter preset
+ * gets written again.
+ */
+static ssize_t admv1355_write_rf_filter(struct iio_dev *indio_dev,
+					uintptr_t private,
+					const struct iio_chan_spec *chan,
+					const char *buf, size_t len)
+{
+	struct admv1355_state *st = iio_priv(indio_dev);
+	unsigned int val, data;
+	int ret;
+
+	ret = kstrtouint(buf, 10, &val);
+	if (ret)
+		return ret;
+
+	guard(mutex)(&st->lock);
+
+	switch (private) {
+	case ADMV1355_RF_LPF:
+		if (val > FIELD_MAX(ADMV1355_LPF_BYPASS_VALUE_MSK))
+			return -EINVAL;
+
+		data = FIELD_PREP(ADMV1355_LPF_BYPASS_VALUE_MSK, val) |
+		       ADMV1355_LPF_SELECT_MSK;
+		ret = regmap_update_bits(st->regmap, ADMV1355_REG_RF_LPF_BYPASS,
+					 ADMV1355_LPF_BYPASS_VALUE_MSK |
+					 ADMV1355_LPF_SELECT_MSK, data);
+		break;
+	case ADMV1355_RF_HPF:
+		if (val > FIELD_MAX(ADMV1355_HPF_BYPASS_VALUE_MSK))
+			return -EINVAL;
+
+		data = FIELD_PREP(ADMV1355_HPF_BYPASS_VALUE_MSK, val) |
+		       ADMV1355_HPF_SELECT_MSK;
+		ret = regmap_update_bits(st->regmap, ADMV1355_REG_RF_HPF_BYPASS,
+					 ADMV1355_HPF_BYPASS_VALUE_MSK |
+					 ADMV1355_HPF_SELECT_MSK, data);
+		break;
+	default:
+		return -EINVAL;
+	}
+	if (ret)
+		return ret;
+
+	return len;
+}
+
+static ssize_t admv1355_read_rf_filter_avail(struct iio_dev *indio_dev,
+					     uintptr_t private,
+					     const struct iio_chan_spec *chan,
+					     char *buf)
+{
+	switch (private) {
+	case ADMV1355_RF_LPF:
+		return sysfs_emit(buf, "[0 1 %lu]\n",
+				  FIELD_MAX(ADMV1355_LPF_BYPASS_VALUE_MSK));
+	case ADMV1355_RF_HPF:
+		return sysfs_emit(buf, "[0 1 %lu]\n",
+				  FIELD_MAX(ADMV1355_HPF_BYPASS_VALUE_MSK));
+	default:
+		return -EINVAL;
+	}
+}
+
 static const struct reg_sequence admv1355_gain_lut_off_seq[] = {
 	{ ADMV1355_REG_GAIN_LUT_BYPASS, ADMV1355_GAIN_LUT_BYPASS_EN_MSK },
 	{ ADMV1355_REG_GAIN_LOAD_EN, 0x00 },
@@ -1216,8 +1375,9 @@ static int admv1355_set_filter_preset(struct admv1355_state *st,
 	if (ret)
 		return ret;
 
+	/* Also take the RF filters back from their bypass */
 	if (st->filter_lut_en)
-		return 0;
+		return admv1355_rf_filters_direct(st, false);
 
 	return admv1355_filter_lut_on(st);
 }
@@ -1340,6 +1500,32 @@ static const struct iio_chan_spec_ext_info admv1355_rf_ext_info[] = {
 		.read = admv1355_read_preset_avail,
 		.private = ADMV1355_FILTER_LUT_ENTRIES - 1,
 	},
+	{
+		.name = "filter_low_pass_raw",
+		.shared = IIO_SEPARATE,
+		.read = admv1355_read_rf_filter,
+		.write = admv1355_write_rf_filter,
+		.private = ADMV1355_RF_LPF,
+	},
+	{
+		.name = "filter_low_pass_raw_available",
+		.shared = IIO_SEPARATE,
+		.read = admv1355_read_rf_filter_avail,
+		.private = ADMV1355_RF_LPF,
+	},
+	{
+		.name = "filter_high_pass_raw",
+		.shared = IIO_SEPARATE,
+		.read = admv1355_read_rf_filter,
+		.write = admv1355_write_rf_filter,
+		.private = ADMV1355_RF_HPF,
+	},
+	{
+		.name = "filter_high_pass_raw_available",
+		.shared = IIO_SEPARATE,
+		.read = admv1355_read_rf_filter_avail,
+		.private = ADMV1355_RF_HPF,
+	},
 	{ }
 };
 

-- 
2.43.0


