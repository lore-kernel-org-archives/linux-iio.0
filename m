Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824022;
	b=PYzFFBGQuyWjfchjG8eKvp8qoaHsfJiADOchOhR3tFK7oEC6jhhlvBrLuI7FrsewF+tz
	 tLVl6RLkxp62IiFoCM3mwIKddYh7USW2rNoQ3N4ApsZHIdfD9tA8o1HnnPXwrhJUQv9ar
	 ZdUNk19u1QpZoN34TRDvO9y1keVgcVpHOMBLeVOlLgOhHwsHeib56riqEYALoYi25UFPv
	 KCQugVKGaZQFfxVXn9+Vc0CaQN5jcwcLA9Q1vyMS01w8WUwpjPDGgsOlOsHFU3sa9svti
	 PBuOe/ThMZpbrxp6+VFjODQIfRYgzxXGjLKhmCavMSRZXabf+Ek2MhasXm7hwgAF4Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824022;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-ADIRuleOP-NewSCL:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=l1U0Fc7dkmX1hZua8M0Qs1jaw0pDjfK93cM2uo2S5J0=;
	b=jOGwCbjBj3cr3FbDuDHgZw2zsdsldBQcLj4Rtmjj9Z6ElWFrYsC6Xm2gkW1xSK4v28ft
	 9Z5iAFqB+SUhEjjpQvLWjvSaTiTFvJlM+JDZOOi5GA73LjgUiPLPfUC4ZafjnKVC7CAMI
	 gg4PMl+ZnWPGxv+x/sySlM8X0OhQmeaSHc4E9aMascZWKfjkSTz5dbQoZpjCBhRnutzuC
	 wD8XqQZjtJli7rcG5VjY1ZQGYiSK4CPRcjHBcIKM8fRls8sjS5s4CII8tqbPNZB7Qnrlp
	 mLCXhG33pUTeh/gC/J9K/O+vvYUYJgKEEPvgEWtAh8RX7j6ceHooWsw3Fv1IA/pmlAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=LFS4HdRk;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b="1VdOQ/MQ";
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A79E2606A31D;
	Wed,  9 Dec 2026 13:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A79E2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=LFS4HdRk;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=1VdOQ/MQ
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9DcKPU4190486;
	Wed, 9 Dec 2026 08:46:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=l1U0Fc7dkmX1hZua8M0Qs1jaw0pDjfK93cM2uo2S5J0=; b=LFS4HdR
	km4z6hWa4RIAZfF5LzLCcrqsodc8vtG4iTqIERODZd/kfskM1Vhl5eb8HXapAj16
	f7JBN4kreaFm/Z+fijs6elZnGcEEu6agn3jp66p7cTGy7tNmf04wLVQ/6g4oBiNn
	he9ajxAk5bcwjIGVh98qAdkq4jHQNrMB2CJTD2hZL5tXeMobNs0g71NzPgjbOHS7
	sevqgCXGyUR3BKGUdaA0Y3iJ757Q6zgGnAv6Vzyd+01NGwAziz4bJDAaqjUUjU5j
	QlXs6bmtBBBLc8BBhaTHaSmDf8jgkIXoMGn4M/BaeUv9ps3XEKm2a5RnPVnG0wAw
	n/tq5PMsxjrTWuw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=l1U0F
	c7dkmX1hZua8M0Qs1jaw0pDjfK93cM2uo2S5J0=; b=1VdOQ/MQL8fEFJ0OvMTz4
	b6F6Ixs9MJ/hEeEryQzlddrWDyEBl9z+1FhINM5hXN48u+kwcq4QFJHUeztvK7Nx
	CuHeNhWBRF+Txz3QdQ6lZ9hGHiBaxFzJ3sHzaK38Z8Gc7Ob3BPryTiDU+4LpJidh
	+PNwRWIbdRAwxRN2OVqiUjkBWTndSxj3wzKEU0LZcCx1isR7y9STVnh+CiMBFXx/
	O5VSWU+W1N7alGQrXGhD1smR+MC3OrXqPq4pRxHItH2/QHak6g1jee2Z9VlrSPVC
	SEt12bg+Ms43iLrJ5/u+8GwS8P39/8FQSssyHEfDPJ3WJlLA2/BTJhMHnp6PArQz
	g==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jem61eckx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 08:46:44 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6B9DkhGn041300
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 9 Dec 2026 08:46:43 -0500
Received: from ASHBCASHYB5.ad.analog.com (10.64.17.133) by
 ASHBMBX9.ad.analog.com (10.64.17.10) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 08:46:43 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by
 ASHBCASHYB5.ad.analog.com (10.64.17.133) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 08:46:43 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Wed, 9 Dec 2026 08:46:43 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.190])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6B9DkQKb028143;
	Wed, 9 Dec 2026 08:46:28 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Wed, 9 Dec 2026 14:45:49 +0100
Subject: [PATCH 1/3] iio: adc: ad7768: Derive power mode from modulator
 frequency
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
Content-Transfer-Encoding: 7bit
Message-ID: <20261209-ad7768-power-mode-v1-1-0489ab11896d@analog.com>
References: <20261209-ad7768-power-mode-v1-0-0489ab11896d@analog.com>
In-Reply-To: <20261209-ad7768-power-mode-v1-0-0489ab11896d@analog.com>
To: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Michael Hennerich
	<Michael.Hennerich@analog.com>,
        Jonathan Cameron <jic23@kernel.org>,
        "David
 Lechner" <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>
CC: <linux@analog.com>, <linux-iio@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>,
        Janani Sunil
	<jananisunil.dev@gmail.com>,
        Janani Sunil <janani.sunil@analog.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796823962; l=12310;
 i=janani.sunil@analog.com; s=20261204; h=from:subject:message-id;
 bh=zLXN43fWpkILVg0t9l4eC146DY/mKclokd5yohoaYWA=;
 b=A7qO6Nl+u2q841K4JidJlroK3U+Xcf+upSYOXQORQtb4N77ud4yT/IC07ld9zkbuRJWZ35Hew
 rIm7HJV6hEDBvlDuAX2XcHqCeMaf6pq9Jyj8O6objhbl4/LPMR3bhcb
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=3xjKf3X67DXqV0IvObqiCJeB3fgDQyNgb85YYg50Zec=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MSBTYWx0ZWRfX/bzfZ+C71fJM
 ql+iQ9eQRqDz/0hiU8W66GqzmrLSGXLqVYJm0UbJfBeh8Vg1EiqpOsyWGQa+cKUhuYeSVpFXXM9
 FpyKXhz/xSSuOldk6P1/8qKT9A8E1RJDUdkR0BaRw6o7pQm6NjdN
X-Proofpoint-ORIG-GUID: G6bVR1ctVep1imcd65LD7aFipNmDvfVC
X-Authority-Analysis: v=2.4 cv=NZlzRGD4 c=1 sm=1 tr=0 ts=6b195bc4 cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=uXIjobp8t2wMuQ0fPvqm:22 a=gAnH3GRIAAAA:8
 a=JZMbAqS2CgPHh8-fvu0A:9 a=QEXdDO2ut3YA:10 a=br55WurUj89AL1qEz8Q6:22
X-Proofpoint-GUID: G6bVR1ctVep1imcd65LD7aFipNmDvfVC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MSBTYWx0ZWRfX+u1ivRfI3lJy
 g+dTmNQokCvzVkpC8f+7+anvNFj4HOKEnqD0xTWTApu+eDdzYhxhGB18UdXMeBCurGi0leCfljF
 SmbNZRzXOoURJwGBNwEh5iOyY+AMvrPZlHUx/hxbLvkk1IS/GQlIVUyUw8ZnLVDPOOJyc61po9T
 OFYpn5+C5tfVVDh7Xm0dovSYv3MRhINkJlA0tnOJUr5qTY2KgL+kyf5OWv3dqJiyu4DDInku7Ed
 97N71XpBfrRLbLIj2GKGNK6E+rPce4thcml9ZjfeXMw/TFkKaly79Yr/qhD3brLFtapsQyM4GhI
 yLzYV08jOiTJ1ovzmncODcboCGkHQiMIFyEkLEEpIEMGyfZ6z2s3wBJ2vgVcXxSqheCrJE4cw9T
 rDSEHwUPaVeVFWWg4OFYkJDIHnZ/dDXUirC4W3eWQ/kiw5JSWNGUU2Q41G0uDRLps7ILr/4VSSH
 5CT8A8XpLRlO5Z7ZasA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 malwarescore=0 suspectscore=0
 phishscore=0 spamscore=0 adultscore=0 impostorscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090051

Decouple the MCLK divider configuration from the power mode and
select the lowest-power mode whose recommended modulator frequency
range includes the resulting frequency.

The sampling-frequency interface continues to select the MCLK divider
automatically based on the requested output data rates.

Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 drivers/iio/adc/ad7768.c | 142 ++++++++++++++++++++++++++++++++++-------------
 1 file changed, 102 insertions(+), 40 deletions(-)

diff --git a/drivers/iio/adc/ad7768.c b/drivers/iio/adc/ad7768.c
index aa2db87a1b9f..30ea814ab560 100644
--- a/drivers/iio/adc/ad7768.c
+++ b/drivers/iio/adc/ad7768.c
@@ -51,6 +51,9 @@
 #define     AD7768_POWER_MODE_POWER_MODE_FAST		0x3
 #define   AD7768_POWER_MODE_LVDS_ENABLE			BIT(3)
 #define   AD7768_POWER_MODE_MCLK_DIV_MSK		GENMASK(1, 0)
+#define     AD7768_POWER_MODE_MCLK_DIV_32		0x0
+#define     AD7768_POWER_MODE_MCLK_DIV_8		0x2
+#define     AD7768_POWER_MODE_MCLK_DIV_4		0x3
 
 #define AD7768_REG_GENERAL_CONFIG			0x05
 #define   AD7768_GEN_CONFIG_VCM_SEL_MSK			GENMASK(1, 0)
@@ -107,7 +110,7 @@
 #define AD7768_MIN_MCLK_FREQ_HZ				(1150 * HZ_PER_KHZ)
 #define AD7768_MIN_XTAL_FREQ_HZ				(8 * HZ_PER_MHZ)
 #define AD7768_MAX_MCLK_FREQ_HZ				(34 * HZ_PER_MHZ)
-#define AD7768_MAX_FREQ_PER_MODE			6
+#define AD7768_MAX_FREQ_PER_DIV				6
 #define AD7768_MAX_CHANNEL				8
 #define AD7768_NUM_CHANNEL_MODES			2
 #define AD7768_CALIB_SIGN_BIT				23
@@ -128,17 +131,35 @@ enum ad7768_clock_source {
 
 struct ad7768_power_mode_info {
 	unsigned int mode;
-	unsigned int mclk_div;
+	unsigned int min_fmod_hz;
+	unsigned int max_fmod_hz;
 };
 
 static const struct ad7768_power_mode_info ad7768_power_modes[] = {
-	{ .mode = AD7768_POWER_MODE_POWER_MODE_LOW, .mclk_div = 32 },
-	{ .mode = AD7768_POWER_MODE_POWER_MODE_MEDIAN, .mclk_div = 8 },
-	{ .mode = AD7768_POWER_MODE_POWER_MODE_FAST, .mclk_div = 4 },
+	{ .mode = AD7768_POWER_MODE_POWER_MODE_LOW,
+	  .min_fmod_hz = 36 * HZ_PER_KHZ,
+	  .max_fmod_hz = 1024 * HZ_PER_KHZ },
+	{ .mode = AD7768_POWER_MODE_POWER_MODE_MEDIAN,
+	  .min_fmod_hz = 1024 * HZ_PER_KHZ,
+	  .max_fmod_hz = 4096 * HZ_PER_KHZ },
+	{ .mode = AD7768_POWER_MODE_POWER_MODE_FAST,
+	  .min_fmod_hz = 4096 * HZ_PER_KHZ,
+	  .max_fmod_hz = 8192 * HZ_PER_KHZ },
+};
+
+struct ad7768_mclk_div_info {
+	unsigned int reg_value;
+	unsigned int divisor;
+};
+
+static const struct ad7768_mclk_div_info ad7768_mclk_divs[] = {
+	{ .reg_value = AD7768_POWER_MODE_MCLK_DIV_32, .divisor = 32 },
+	{ .reg_value = AD7768_POWER_MODE_MCLK_DIV_8, .divisor = 8 },
+	{ .reg_value = AD7768_POWER_MODE_MCLK_DIV_4, .divisor = 4 },
 };
 
 #define AD7768_MAX_FREQS \
-	(AD7768_MAX_FREQ_PER_MODE + ARRAY_SIZE(ad7768_power_modes))
+	(AD7768_MAX_FREQ_PER_DIV + ARRAY_SIZE(ad7768_mclk_divs))
 
 struct ad7768_precharge_config {
 	bool prebufp_en;
@@ -160,7 +181,7 @@ struct ad7768_convdelay_params {
 
 struct ad7768_avail_freq {
 	unsigned int n_freqs;
-	struct ad7768_freq_config freq_cfg[AD7768_MAX_FREQ_PER_MODE];
+	struct ad7768_freq_config freq_cfg[AD7768_MAX_FREQ_PER_DIV];
 };
 
 struct ad7768_chip_info {
@@ -181,12 +202,12 @@ struct ad7768_state {
 	unsigned int datalines;
 	enum ad7768_clock_source clock_source;
 	const struct ad7768_chip_info *chip_info;
-	struct ad7768_avail_freq avail_freq[ARRAY_SIZE(ad7768_power_modes)];
+	struct ad7768_avail_freq avail_freq[ARRAY_SIZE(ad7768_mclk_divs)];
 	unsigned int n_freqs;
 	int freqs[AD7768_MAX_FREQS];
 	u64 ch_convdelay_ps[AD7768_MAX_CHANNEL];
 	unsigned int ch_freq[AD7768_MAX_CHANNEL];
-	unsigned int power_mode_idx;
+	unsigned int mclk_div_idx;
 	enum ad7768_filter_type ch_filter[AD7768_MAX_CHANNEL];
 	struct iio_backend *back;
 	struct regulator_dev *vcm_rdev;
@@ -341,7 +362,7 @@ static int ad7768_register_vcm_regulator(struct device *dev,
 	return PTR_ERR_OR_ZERO(st->vcm_rdev);
 }
 
-static const unsigned int ad7768_dec_rate[AD7768_MAX_FREQ_PER_MODE] = {
+static const unsigned int ad7768_dec_rate[AD7768_MAX_FREQ_PER_DIV] = {
 	32, 64, 128, 256, 512, 1024,
 };
 
@@ -647,12 +668,38 @@ static int ad7768_sync(struct ad7768_state *st)
 			       AD7768_DATA_CONTROL_SPI_SYNC);
 }
 
-static int ad7768_set_power_mode(struct ad7768_state *st,
-				 unsigned int mode_idx)
+static unsigned int
+ad7768_get_modulator_freq(const struct ad7768_state *st,
+			  unsigned int mclk_div_idx)
+{
+	return clk_get_rate(st->mclk) / ad7768_mclk_divs[mclk_div_idx].divisor;
+}
+
+static int ad7768_find_power_mode(unsigned int fmod_hz)
+{
+	for (unsigned int i = 0; i < ARRAY_SIZE(ad7768_power_modes); i++)
+		if (fmod_hz >= ad7768_power_modes[i].min_fmod_hz &&
+		    fmod_hz <= ad7768_power_modes[i].max_fmod_hz)
+			return i;
+
+	return -EINVAL;
+}
+
+static int ad7768_set_operating_point(struct ad7768_state *st,
+				      unsigned int mclk_div_idx)
 {
 	const struct ad7768_power_mode_info *mode_info;
+	const struct ad7768_mclk_div_info *div_info;
+	unsigned int fmod_hz;
+	int mode_idx;
 	int ret;
 
+	fmod_hz = ad7768_get_modulator_freq(st, mclk_div_idx);
+	mode_idx = ad7768_find_power_mode(fmod_hz);
+	if (mode_idx < 0)
+		return mode_idx;
+
+	div_info = &ad7768_mclk_divs[mclk_div_idx];
 	mode_info = &ad7768_power_modes[mode_idx];
 	ret = regmap_update_bits(st->regmap, AD7768_REG_POWER_MODE,
 				 AD7768_POWER_MODE_POWER_MODE_MSK |
@@ -660,7 +707,7 @@ static int ad7768_set_power_mode(struct ad7768_state *st,
 				 FIELD_PREP(AD7768_POWER_MODE_POWER_MODE_MSK,
 					    mode_info->mode) |
 				 FIELD_PREP(AD7768_POWER_MODE_MCLK_DIV_MSK,
-					    mode_info->mode));
+					    div_info->reg_value));
 	if (ret)
 		return ret;
 
@@ -668,16 +715,18 @@ static int ad7768_set_power_mode(struct ad7768_state *st,
 	if (ret)
 		return ret;
 
-	st->power_mode_idx = mode_idx;
+	st->mclk_div_idx = mclk_div_idx;
 
 	return 0;
 }
 
 static const struct ad7768_freq_config *
 ad7768_find_freq_config(const struct ad7768_state *st,
-			unsigned int mode_idx, unsigned int freq)
+			unsigned int mclk_div_idx, unsigned int freq)
 {
-	const struct ad7768_avail_freq *avail_freq = &st->avail_freq[mode_idx];
+	const struct ad7768_avail_freq *avail_freq;
+
+	avail_freq = &st->avail_freq[mclk_div_idx];
 
 	for (unsigned int i = 0; i < avail_freq->n_freqs; i++) {
 		if (freq == avail_freq->freq_cfg[i].freq_hz)
@@ -694,7 +743,7 @@ static int ad7768_set_clk_divs(struct ad7768_state *st, unsigned int freq)
 	unsigned int chan_per_doutx;
 	unsigned int dclk_div_reg;
 
-	freq_cfg = ad7768_find_freq_config(st, st->power_mode_idx, freq);
+	freq_cfg = ad7768_find_freq_config(st, st->mclk_div_idx, freq);
 	if (!freq_cfg)
 		return -EINVAL;
 
@@ -740,7 +789,7 @@ static int ad7768_set_mode_decimation(struct ad7768_state *st,
 {
 	const struct ad7768_freq_config *freq_cfg;
 
-	freq_cfg = ad7768_find_freq_config(st, st->power_mode_idx, freq);
+	freq_cfg = ad7768_find_freq_config(st, st->mclk_div_idx, freq);
 	if (!freq_cfg)
 		return -EINVAL;
 
@@ -753,25 +802,25 @@ static int ad7768_set_mode_decimation(struct ad7768_state *st,
 static int ad7768_set_lowest_noise_mode(struct ad7768_state *st,
 					const unsigned long *scan_mask)
 {
-	unsigned int mode_idx = ARRAY_SIZE(ad7768_power_modes);
+	unsigned int mclk_div_idx = ARRAY_SIZE(ad7768_mclk_divs);
 
 	/*
 	 * The output data rate ranges overlap between the power modes. At a
 	 * common ODR, the faster mode has lower noise, so prefer the fastest
 	 * mode that supports every enabled channel.
 	 */
-	while (mode_idx--) {
+	while (mclk_div_idx--) {
 		unsigned int channel;
 
 		for_each_set_bit(channel, scan_mask, st->chip_info->num_channels) {
-			if (!ad7768_find_freq_config(st, mode_idx,
+			if (!ad7768_find_freq_config(st, mclk_div_idx,
 						     st->ch_freq[channel]))
 				break;
 		}
 
 		/* All enabled channels support their requested frequency. */
 		if (channel == st->chip_info->num_channels)
-			return ad7768_set_power_mode(st, mode_idx);
+			return ad7768_set_operating_point(st, mclk_div_idx);
 	}
 
 	return -EINVAL;
@@ -780,9 +829,9 @@ static int ad7768_set_lowest_noise_mode(struct ad7768_state *st,
 static bool ad7768_freq_supported_in_any_mode(const struct ad7768_state *st,
 					      unsigned int freq)
 {
-	for (unsigned int mode_idx = 0;
-	     mode_idx < ARRAY_SIZE(ad7768_power_modes); mode_idx++) {
-		if (ad7768_find_freq_config(st, mode_idx, freq))
+	for (unsigned int mclk_div_idx = 0;
+	     mclk_div_idx < ARRAY_SIZE(ad7768_mclk_divs); mclk_div_idx++) {
+		if (ad7768_find_freq_config(st, mclk_div_idx, freq))
 			return true;
 	}
 
@@ -871,7 +920,7 @@ static int ad7768_get_convdelay_params(struct ad7768_state *st, unsigned int ch,
 	unsigned long mclk;
 	u64 mult;
 
-	freq_cfg = ad7768_find_freq_config(st, st->power_mode_idx,
+	freq_cfg = ad7768_find_freq_config(st, st->mclk_div_idx,
 					   st->ch_freq[ch]);
 	if (!freq_cfg)
 		return -EINVAL;
@@ -916,7 +965,7 @@ static int ad7768_get_convdelay_params(struct ad7768_state *st, unsigned int ch,
 	if (!mclk || mclk > U32_MAX)
 		return -EINVAL;
 
-	mclk_div = ad7768_power_modes[st->power_mode_idx].mclk_div;
+	mclk_div = ad7768_mclk_divs[st->mclk_div_idx].divisor;
 	params->step_ps =
 		DIV_ROUND_CLOSEST_ULL(mult * PSEC_PER_SEC * mclk_div, (u32)mclk);
 	if (params->step_ps > U32_MAX)
@@ -1342,34 +1391,38 @@ static int ad7768_configure_precharge_buffers(struct iio_dev *indio_dev,
 
 static void ad7768_set_available_sampling_freqs(struct ad7768_state *st)
 {
-	unsigned int n_power_modes = ARRAY_SIZE(ad7768_power_modes);
+	unsigned int n_mclk_divs = ARRAY_SIZE(ad7768_mclk_divs);
 	unsigned int mclk = clk_get_rate(st->mclk);
 
-	for (unsigned int mode_idx = 0; mode_idx < n_power_modes; mode_idx++) {
+	for (unsigned int div_idx = 0; div_idx < n_mclk_divs; div_idx++) {
 		unsigned int dec = ARRAY_SIZE(ad7768_dec_rate);
 		struct ad7768_avail_freq *avail_freq;
-		unsigned int div;
+		unsigned int fmod_hz;
 
-		avail_freq = &st->avail_freq[mode_idx];
-		div = ad7768_power_modes[mode_idx].mclk_div;
+		fmod_hz = mclk / ad7768_mclk_divs[div_idx].divisor;
+		if (ad7768_find_power_mode(fmod_hz) < 0)
+			continue;
+
+		avail_freq = &st->avail_freq[div_idx];
 		while (dec--) {
 			struct ad7768_freq_config *freq_cfg;
 
 			freq_cfg = &avail_freq->freq_cfg[avail_freq->n_freqs++];
 			freq_cfg->dec_rate = dec;
-			freq_cfg->freq_hz = mclk / (ad7768_dec_rate[dec] * div);
+			freq_cfg->freq_hz = fmod_hz / ad7768_dec_rate[dec];
 		}
 	}
 
-	/* One DOUT line cannot carry the AD7768 fast-mode x32 output rate. */
+	/* One DOUT line cannot carry the AD7768 MCLK/4 x32 output rate. */
 	if (st->datalines == 1 &&
-	    st->chip_info->num_channels == AD7768_MAX_CHANNEL)
-		st->avail_freq[n_power_modes - 1].n_freqs--;
+	    st->chip_info->num_channels == AD7768_MAX_CHANNEL &&
+	    st->avail_freq[n_mclk_divs - 1].n_freqs)
+		st->avail_freq[n_mclk_divs - 1].n_freqs--;
 
-	for (unsigned int mode_idx = 0; mode_idx < n_power_modes; mode_idx++) {
+	for (unsigned int div_idx = 0; div_idx < n_mclk_divs; div_idx++) {
 		const struct ad7768_avail_freq *avail_freq;
 
-		avail_freq = &st->avail_freq[mode_idx];
+		avail_freq = &st->avail_freq[div_idx];
 		for (unsigned int i = 0; i < avail_freq->n_freqs; i++) {
 			unsigned int freq = avail_freq->freq_cfg[i].freq_hz;
 
@@ -1385,13 +1438,22 @@ static int ad7768_init_sampling_freqs(struct ad7768_state *st)
 {
 	const struct ad7768_avail_freq *avail_freq;
 	unsigned int default_freq;
+	int div_idx;
 	int ret;
 
-	ret = ad7768_set_power_mode(st, ARRAY_SIZE(ad7768_power_modes) - 1);
+	for (div_idx = ARRAY_SIZE(ad7768_mclk_divs) - 1; div_idx >= 0;
+	     div_idx--)
+		if (st->avail_freq[div_idx].n_freqs)
+			break;
+
+	if (div_idx < 0)
+		return -EINVAL;
+
+	ret = ad7768_set_operating_point(st, div_idx);
 	if (ret)
 		return ret;
 
-	avail_freq = &st->avail_freq[st->power_mode_idx];
+	avail_freq = &st->avail_freq[st->mclk_div_idx];
 	default_freq = avail_freq->freq_cfg[avail_freq->n_freqs - 1].freq_hz;
 	for (unsigned int channel = 0;
 	     channel < st->chip_info->num_channels; channel++) {

-- 
2.43.0

