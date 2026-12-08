Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796695690;
	b=WuEiN1Cy7aeZyQYMabeYf6ek6hU3QtKDTqIxW/CyHrfbLNtJWI2H9MLnR3OaIXBfTo8t
	 B0auRvV6faWeMDKWCrs7EIgMCBZdLI1F4yNEqo3Mf5LcZBDMI+jAIqvljjXJgBGw247SR
	 VVVL2uKO8/zKgmWw6W15gxTzEOmAdPKBJpT/m42tMee1Hrk5lyaJSAD8qFfBux/6rc8Tm
	 TM0UL9SwslnXAEdLHV1qSy5kBtmb98R/amHHau0F3jq/XJkEJTfgJRRk9qkl6iVzP4al+
	 plxaQgdHZ6f269CxOdf0NxsWFSrbA/YfklIPEGhzQyNZhdZCGMcQJXlojJLJ+4Z+YCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695690;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=868h+nONlL0tgrfJ4rfNbG7l+rfTlkyKrhkRgy/ri0s=;
	b=kO7oCDC5MiZimR1+cQZV9CPXZymyureEo96fi+ESqTMZU6xc70MTICcgsbj4SZ7Ku7q2
	 NKrPmik7rBgWheTK5A1OpIMHOA0xZw5WrKAYPUWo+yzyKm1rvnaViGJ2fOsq0lJSG5xQc
	 j6Vz0IuqljwrZ/HF8p4xbYBfomyvQEzfQ9N1RqqkF+s4pepLiYswEGL+cL1GO75UlEq5M
	 vF+KcmW413QriWSg9bvq/6AdCWwARPL8xiZdAbsmxDpSzl4F3HYfulnhasPuK8Y9rBuxd
	 v8Of7/DPOJoUG0D9/KMUIiFCVgmVD4nlXa7KqV8cSRzyD9zl9Pxk4qJtT+7BOEiYz7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G/w53R8S";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7475606A6B0;
	Tue,  8 Dec 2026 02:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G/w53R8S
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796695690;
	b=IlUbi0IofnzlsZoVKFLpD1y1eCygRN15VPZJ9vmGIgtC4BSBQSnyM9GcrL8eT4UzVbh2
	 vHoL+OdP7hL4J0oICTUHASUahsOaF4DRegOIF9Vr2qUdzu1jlf/vWlBBW8rzKCImvumJs
	 MABZJs6HdlTUSoyWJWzS/itMGfj2smCyUcm+Q+MOM+GlfOPFuZY4RNydln/kLOsgDXmcD
	 +cb4Mjek14iBxSbKz+xajH9+HUByORHstxQ9zwkQ+r5DhEpZ6j/txqEdYOXo+g4UY76ZC
	 VHax96e9mPHpR6rG7Fu0IcJqGM0oRrWPWaRlUjzvO9zGYkU2vlx3IDsvxVi+mJPTgqA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796695690;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=868h+nONlL0tgrfJ4rfNbG7l+rfTlkyKrhkRgy/ri0s=;
	b=1a5pAJSOyl9w5uhS23QufqaQ8F3eT/ngvPtZ9sWmobqYRlck/d/4BO7vNsVndFblrVJG
	 DJKymQt3066Jeu97wMCk912wKq06mHbbNjikxFXomtw9IS0aTnJpDE+YEq3np6wOWqlSA
	 N+CTz0FLjKOhHeOe/Yfv7lNZGGVTNND6Nx/RMxSKQejyTrgiFMcaZWNz/6ImUpzvB2Trx
	 uGyRv/JcjOyDf2YAJyNhbjOHdfQXteZ4fN1ojoVSHZUfo1+LwdiyALVbLPFauzNWbbSnU
	 KDuKuPWnIuPlj0ZrGLnmx14bLOMLKMcjIKPpOm/FxCUWe/bTfTeHL39/2ODB564Ul7g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0C8CE1F00A15;
	Tue,  8 Dec 2026 02:08:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796695690;
	bh=868h+nONlL0tgrfJ4rfNbG7l+rfTlkyKrhkRgy/ri0s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=G/w53R8SVLbmZtGYX+bXrhRVTIfiZmMiGACobyIGlSYWgYpiPQktgVneyPd0LZc8t
	 AcByYh/fgUbrT/mvps41b2VXK4x41BtkwwLcT3o4rNcBn5cwgQXfhJ07SdRUVZQqzZ
	 t0+Ju7stavOyfMBNM2DCJTjhtTAlL4i+7cSM90RYCP18lSS0tDhjbGiOcXrCyk/U9H
	 skRlpIUXSt8HKh7fP/0VUOGmmlQ4bbh77Ta7L+TQvXewKNlRdYteSytNEp+UpIAuTS
	 /Dx0u/HokgsjKrVOG7t0j7YcHYSobAIXFKboFxrKQny00bEOIwWFKLIotch8qcdjBZ
	 7jLBh/t7LY27g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 62EA3510A9;
	Tue,  8 Dec 2026 02:08:08 +0000 (UTC)
From: Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org>
Date: Mon, 07 Dec 2026 20:07:20 -0600
Subject: [PATCH 08/11] iio: frequency: admv1355: add wideband LO filter
 settings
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
Message-Id: <20261207-admv1355-driver-v1-8-4d025b50725c@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796695686; l=4954;
 i=rodrigo.alencar@analog.com; s=default; h=from:subject:message-id;
 bh=+y59v1DiCJD1umzJLgK1Ps4fFV8S+pR1VagM0Prg3hY=;
 b=yv09tQv5zriqs/rgDLe2R+GpMiFfXsCn5rjjUADBd4OQfmqAr6MdQpAgl6+rj9mQpfZyOs11y
 s0w0N+Cv5NkBGMA+XN4OaCozrigf1rAkK9mZyyWWDsCIYmtnB7N8zf+
X-Developer-Key: i=rodrigo.alencar@analog.com; a=ed25519;
 pk=ULeHbgU/OYh/PG/4anHDfLgldFItQHAhOktYRVLMFRo=
X-Endpoint-Received: by B4 Relay for rodrigo.alencar@analog.com/default
 with auth_id=561
X-Original-From: Rodrigo Alencar <rodrigo.alencar@analog.com>
Reply-To: rodrigo.alencar@analog.com
Content-Transfer-Encoding: 7bit

From: Rodrigo Alencar <rodrigo.alencar@analog.com>

The LO tunable filters can be set for narrow-band operation, tuned for
each LO frequency range to minimize the spurious mixer products, or for
wideband operation, which keeps a healthy LO drive while the LO
frequency changes continuously, at the expense of spurious products.
The driver only supported the narrow-band settings.

Add the wideband settings from the datasheet Rev. A Table 18, with their
own LO band threshold, selected through the filter_type attribute of the
LO channel, with the "narrowband" and "wideband" values. The narrow-band
settings remain the default.

While the filter LUT is enabled, reading or writing the filter type
returns -EBUSY, as the LUT entries hold raw LO filter settings, which
do not map back to a filter type.

Signed-off-by: Rodrigo Alencar <rodrigo.alencar@analog.com>
---
 drivers/iio/frequency/admv1355.c | 77 +++++++++++++++++++++++++++++++++++++++-
 1 file changed, 76 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/frequency/admv1355.c b/drivers/iio/frequency/admv1355.c
index ff9f805a6a68..af95f8a8ed54 100644
--- a/drivers/iio/frequency/admv1355.c
+++ b/drivers/iio/frequency/admv1355.c
@@ -346,6 +346,21 @@ static const struct admv1355_lo_filter_table admv1355_lo_filter_table_narrow = {
 	.band_high_mhz = 18000,
 };
 
+/*
+ * Wideband LO tunable filter settings, for a continuously changing LO, at
+ * the expense of spurious products. See datasheet Rev. A Table 18.
+ */
+static const struct admv1355_lo_filter admv1355_lo_filters_wide[] = {
+	{ 13000, 0x318, 0x05, 0x00, 0x1F, 0x08 },
+	{ U32_MAX, 0x1A7, 0x05, 0x00, 0x1F, 0x80 },
+};
+
+static const struct admv1355_lo_filter_table admv1355_lo_filter_table_wide = {
+	.filters = admv1355_lo_filters_wide,
+	.num_filters = ARRAY_SIZE(admv1355_lo_filters_wide),
+	.band_high_mhz = 13000,
+};
+
 /**
  * struct admv1355_filter_lut_fw - Filter LUT firmware format
  * @magic:	ADMV1355_FILTER_LUT_FW_MAGIC
@@ -477,6 +492,8 @@ struct admv1355_state {
 	bool half_duplex;
 	/* The LO input frequency follows the rate of the LO input clock */
 	bool lo_clk;
+	/* LO tunable filter settings for a wideband LO */
+	bool lo_filter_wideband;
 	/* LUT state, when enabled the LUT outputs override direct settings */
 	bool filter_lut_en;
 	bool gain_lut_en;
@@ -568,7 +585,8 @@ admv1355_find_lo_filter(const struct admv1355_lo_filter_table *table,
 
 static int admv1355_set_lo_filters(struct admv1355_state *st, u64 rate)
 {
-	const struct admv1355_lo_filter_table *table = &admv1355_lo_filter_table_narrow;
+	const struct admv1355_lo_filter_table *table = st->lo_filter_wideband ?
+		&admv1355_lo_filter_table_wide : &admv1355_lo_filter_table_narrow;
 	u32 rate_mhz = div_u64(rate, HZ_PER_MHZ);
 	const struct admv1355_lo_filter *f = admv1355_find_lo_filter(table, rate_mhz);
 	const struct reg_sequence seq[] = {
@@ -1331,6 +1349,60 @@ static const struct iio_chan_spec_ext_info admv1355_if_complex_ext_info[] = {
 	{ }
 };
 
+enum admv1355_lo_filter_type {
+	ADMV1355_LO_FILTER_NARROWBAND,
+	ADMV1355_LO_FILTER_WIDEBAND,
+};
+
+static const char * const admv1355_lo_filter_types[] = {
+	[ADMV1355_LO_FILTER_NARROWBAND] = "narrowband",
+	[ADMV1355_LO_FILTER_WIDEBAND] = "wideband",
+};
+
+static int admv1355_get_lo_filter_type(struct iio_dev *indio_dev,
+				       const struct iio_chan_spec *chan)
+{
+	struct admv1355_state *st = iio_priv(indio_dev);
+
+	guard(mutex)(&st->lock);
+
+	/* The LUT entries hold raw LO filter settings, not the type */
+	if (st->filter_lut_en)
+		return -EBUSY;
+
+	return st->lo_filter_wideband;
+}
+
+static int admv1355_set_lo_filter_type(struct iio_dev *indio_dev,
+				       const struct iio_chan_spec *chan,
+				       unsigned int type)
+{
+	struct admv1355_state *st = iio_priv(indio_dev);
+	bool prev;
+	int ret;
+
+	guard(mutex)(&st->lock);
+
+	if (st->filter_lut_en)
+		return -EBUSY;
+
+	prev = st->lo_filter_wideband;
+	st->lo_filter_wideband = type == ADMV1355_LO_FILTER_WIDEBAND;
+
+	ret = admv1355_set_lo_filters(st, st->lo_rate);
+	if (ret)
+		st->lo_filter_wideband = prev;
+
+	return ret;
+}
+
+static const struct iio_enum admv1355_lo_filter_type_enum = {
+	.items = admv1355_lo_filter_types,
+	.num_items = ARRAY_SIZE(admv1355_lo_filter_types),
+	.get = admv1355_get_lo_filter_type,
+	.set = admv1355_set_lo_filter_type,
+};
+
 static const struct iio_chan_spec_ext_info admv1355_lo_ext_info[] = {
 	{
 		.name = "calibbias_calibration",
@@ -1339,6 +1411,9 @@ static const struct iio_chan_spec_ext_info admv1355_lo_ext_info[] = {
 	},
 	IIO_ENUM("sideband", IIO_SEPARATE, &admv1355_sideband_enum),
 	IIO_ENUM_AVAILABLE("sideband", IIO_SEPARATE, &admv1355_sideband_enum),
+	IIO_ENUM("filter_type", IIO_SEPARATE, &admv1355_lo_filter_type_enum),
+	IIO_ENUM_AVAILABLE("filter_type", IIO_SEPARATE,
+			   &admv1355_lo_filter_type_enum),
 	{ }
 };
 

-- 
2.43.0


