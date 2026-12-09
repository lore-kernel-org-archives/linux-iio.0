Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824033;
	b=KB4zLCfANYG1B+CoFTccEpe2F01bOTO5xL45BR6MfHVhiD/awJOZPmMP7HY2Hk7WuM8g
	 bjN53QF2tmG/jJRlvwn7XygxPhb8ztkfpvG+T4MnPElnTCw3Lu9uH5TTU11MWYX03rFE8
	 PdflneZaWV176O3N4FZKqeDMUjwLQnzMetQybX7mxx1oYv7XtAItWitFeibVZL8HngmGb
	 q+yA7Omr6L4n7ldw82OQ7qInL6UjlHgKiwYjd9yBuOhqMQDk59eqNy+Gcy/sPk1RZMy5C
	 PmA9TLiTJWUsuk+YEx7VatNp9fW1kbQPr5GZ8TUQQrv9Uvrh5KlsRbMRYq8X4v3rCNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824033;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-ADIRuleOP-NewSCL:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HAU05BWCdjjX4AHugP7RGdIk7CSJrijfwg8hK6sLNVY=;
	b=c44DJy2rLnkRk9Htov8rwlINatL5TFSU2pa/9DbdTH31lgmIVKTiGdGkyB57NFb+Yb2J
	 qaS/NpLfVWsfUFhaiWl1B+WL881Ft4YrUzbb3GZsrt24zq5SRMG8NBs5jfwOWzDWBED8Z
	 eQUZf+r9+BX9/O9+3Dhy5Igfy+Z/z1SP1mkT52Rf+MJY9OBlUrdeKLNNsEbdEtB4YAfSx
	 L+olFUKVQasuRAbDxhtqolUawGpL5q0hYH3fM7bYCRa/meHJphCrZDA9F+f0TEfr9RPos
	 prA57TW0f+ibiAoVIqfSRn7teawcUsctWr4cMmirud2Kx47scRu9ZIibpmToiwNZ4nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=jzA9whVX;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=s9tN3UtD;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A35606A31D;
	Wed,  9 Dec 2026 13:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9A35606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=jzA9whVX;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=s9tN3UtD
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9DScWB1324804;
	Wed, 9 Dec 2026 08:47:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=HAU05BWCdjjX4AHugP7RGdIk7CSJrijfwg8hK6sLNVY=; b=jzA9whV
	XbbTcjzOfmmPdnGc3bPn6UCu5vhAhS0cOFlNT0lpStPhRoT9Iq2TDmT1ibiTBG4I
	B8kpBvjTpJAQNi1ZS0b/puwhOmR5V0MLraAgESznLyN+nFCdV1xrgzNTsIX24YGm
	k3lO+0QPC+Et41UtsYFpGoeP2ecw2/vau70/ovFBbNWoB1KqpKbnqAWVLrLgpAWW
	jRjYfNYhFC5Czg5FgYrzhkV3yahhSP9Tpo/F6gv8b+BhKOp0VEui+kfj5u9K/r6f
	sOC+vKFxjgo3+xul5LRCAJyX7Hge9hv2CJcib3NqmzBl50ADRWMFtcWMrljm4s7+
	0fPyjdkpvEfJGEg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=HAU05
	BWCdjjX4AHugP7RGdIk7CSJrijfwg8hK6sLNVY=; b=s9tN3UtD5RCRv4aq6NekP
	F+0HoBWCkxiqg0SkAEo+pNPaCaYHXBxeb9oC6bP3AlGfY+o3VPgYLqtzPHMiUfSv
	Wlzey+I+8slBAbGUZoxrHomlzG0BEX++ij+5Hush9dKVabVf2fyoIOF1DxsbqoYv
	gLE/ZwMS1fo2gNtwPZUov8LsIQOzcBxRPpWJrqQ97/HfbNQ+rO3FIlcz5JQjMczI
	+byxFYZX7MSOPCpsd/km+t+lUHqvUEcVBIiCE5agIXXteNk3RrB38piLn898Z3NU
	J+mNi5ofWG+Q5pAmooWEUh293mSsG7pfN3MBwlT4JZJp800/2Ne627pm3asUdRfm
	g==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jev4741p9-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 08:47:02 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6B9Dl1pi041312
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 9 Dec 2026 08:47:01 -0500
Received: from ASHBCASHYB4.ad.analog.com (10.64.17.132) by
 ASHBMBX9.ad.analog.com (10.64.17.10) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 08:47:01 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by
 ASHBCASHYB4.ad.analog.com (10.64.17.132) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 08:47:00 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Wed, 9 Dec 2026 08:47:00 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.190])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6B9DkkJB028148;
	Wed, 9 Dec 2026 08:46:48 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Wed, 9 Dec 2026 14:45:50 +0100
Subject: [PATCH 2/3] iio: adc: ad7768: Allow selecting the modulator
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
Message-ID: <20261209-ad7768-power-mode-v1-2-0489ab11896d@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796823962; l=13203;
 i=janani.sunil@analog.com; s=20261204; h=from:subject:message-id;
 bh=RF9CMMwjj2NvrMofZVfckjM2ZvawMlVAc7GhO+LmCDs=;
 b=PFa6QWsOJsHZoJtgevoypxYuXv359r209GFX/bzWQP6r5wJyZdruDfaFGzRdGIf86kgghUlcw
 J5L4PCPpSXzD+AK2MZUuNhQvYFBuorSJSkmVHbafgXigyjOx092uw7X
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=3xjKf3X67DXqV0IvObqiCJeB3fgDQyNgb85YYg50Zec=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Authority-Analysis: v=2.4 cv=CeOdd7rl c=1 sm=1 tr=0 ts=6b195bd6 cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22 a=gAnH3GRIAAAA:8
 a=gttdV8bUB-4H8fNg_KcA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: PvwHKsVtJh2PedO-ePrUehhYT3mWIcKH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MSBTYWx0ZWRfX0FX52L7dwAlz
 71E7WclpBORubGDbXSt2dYEmz2TlUCoM+WY7J1C2en/IuCjKFjV5yP28+6nd1V5JUOV4QCfukyU
 B+G6f3BodJy3vL+JaESTNli/9E1rx/sCgzlpyl/9ygFhRUzFR+0MKONbLs0qgVzX/4qXqQX4/Jx
 WSoMNErGsam19O2vG634zFwG5ra+i9YRBrShxJCJpXkXMU5VmawG8rFUr0t3qVH6vtuDPfCza8P
 /tNLYNXgoVP3DTUpoqqVTAUSCXUZfWoMfVoBUIy678RMoj+K9X9df4YMfvfJ28kmhfJL2dr46eT
 Q2L1Ka/VJF3cUWwZUkVMxpxIPZNFcYwhJz7fYJIkjOGTumGSx8/u2bqAvfzFk4db6Z2SqFeE3o8
 0XONXtALzBvhZH3Lcnyhrw+ovChEwBJ2KgRFG78XOX7CmkOVrZb5v01cw915furo2Z4j5piojJ3
 sZHu0QA+hfE5ld/lBzw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MSBTYWx0ZWRfX/OdypP7JDHKT
 RRsqf8K7HwWamzemHYFRWqlNLndzVKGnT7pAk5dJ15ANeJtyeRzLyoRQXEfC0W0Lw0n/rhqP5rp
 Xb+3Qo4zHaw93HLlvLOVOXJPsXZRGZb0cmjHcHKbLYY1AmWE4Dj8
X-Proofpoint-ORIG-GUID: PvwHKsVtJh2PedO-ePrUehhYT3mWIcKH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 bulkscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090051

Several MCLK dividers can produce the same output data rate with
different power and noise characteristics. Let userspace choose the
divider by setting the device-wide modulator frequency.

Expose modulator_frequency and modulator_frequency_available. Allow
changes while buffered capture is disabled and apply the selected
divider and power mode when capture starts.

List and accept only the channel sampling frequencies supported by the
selected divider. Preserve each channel's decimation when the modulator
frequency changes and update its requested sampling frequency accordingly.

Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 drivers/iio/adc/ad7768.c | 229 +++++++++++++++++++++++++++++++----------------
 1 file changed, 150 insertions(+), 79 deletions(-)

diff --git a/drivers/iio/adc/ad7768.c b/drivers/iio/adc/ad7768.c
index 30ea814ab560..8db6d499986d 100644
--- a/drivers/iio/adc/ad7768.c
+++ b/drivers/iio/adc/ad7768.c
@@ -15,6 +15,7 @@
 #include <linux/delay.h>
 #include <linux/device.h>
 #include <linux/err.h>
+#include <linux/kstrtox.h>
 #include <linux/log2.h>
 #include <linux/math.h>
 #include <linux/minmax.h>
@@ -27,6 +28,7 @@
 #include <linux/regulator/driver.h>
 #include <linux/reset.h>
 #include <linux/spi/spi.h>
+#include <linux/sysfs.h>
 #include <linux/time.h>
 #include <linux/types.h>
 #include <linux/unaligned.h>
@@ -158,9 +160,6 @@ static const struct ad7768_mclk_div_info ad7768_mclk_divs[] = {
 	{ .reg_value = AD7768_POWER_MODE_MCLK_DIV_4, .divisor = 4 },
 };
 
-#define AD7768_MAX_FREQS \
-	(AD7768_MAX_FREQ_PER_DIV + ARRAY_SIZE(ad7768_mclk_divs))
-
 struct ad7768_precharge_config {
 	bool prebufp_en;
 	bool prebufn_en;
@@ -203,8 +202,9 @@ struct ad7768_state {
 	enum ad7768_clock_source clock_source;
 	const struct ad7768_chip_info *chip_info;
 	struct ad7768_avail_freq avail_freq[ARRAY_SIZE(ad7768_mclk_divs)];
-	unsigned int n_freqs;
-	int freqs[AD7768_MAX_FREQS];
+	int freqs[ARRAY_SIZE(ad7768_mclk_divs)][AD7768_MAX_FREQ_PER_DIV];
+	unsigned int modulator_freqs[ARRAY_SIZE(ad7768_mclk_divs)];
+	unsigned int n_modulator_freqs;
 	u64 ch_convdelay_ps[AD7768_MAX_CHANNEL];
 	unsigned int ch_freq[AD7768_MAX_CHANNEL];
 	unsigned int mclk_div_idx;
@@ -685,6 +685,21 @@ static int ad7768_find_power_mode(unsigned int fmod_hz)
 	return -EINVAL;
 }
 
+static int ad7768_find_mclk_div(const struct ad7768_state *st,
+				unsigned int fmod_hz)
+{
+	for (unsigned int i = 0; i < ARRAY_SIZE(ad7768_mclk_divs); i++) {
+		unsigned int available_fmod;
+
+		available_fmod = ad7768_get_modulator_freq(st, i);
+		if (fmod_hz == available_fmod &&
+		    ad7768_find_power_mode(available_fmod) >= 0)
+			return i;
+	}
+
+	return -EINVAL;
+}
+
 static int ad7768_set_operating_point(struct ad7768_state *st,
 				      unsigned int mclk_div_idx)
 {
@@ -736,6 +751,22 @@ ad7768_find_freq_config(const struct ad7768_state *st,
 	return NULL;
 }
 
+static const struct ad7768_freq_config *
+ad7768_find_dec_rate_config(const struct ad7768_state *st,
+			    unsigned int mclk_div_idx,
+			    unsigned int dec_rate)
+{
+	const struct ad7768_avail_freq *avail_freq;
+
+	avail_freq = &st->avail_freq[mclk_div_idx];
+	for (unsigned int i = 0; i < avail_freq->n_freqs; i++) {
+		if (dec_rate == avail_freq->freq_cfg[i].dec_rate)
+			return &avail_freq->freq_cfg[i];
+	}
+
+	return NULL;
+}
+
 static int ad7768_set_clk_divs(struct ad7768_state *st, unsigned int freq)
 {
 	const struct ad7768_freq_config *freq_cfg;
@@ -785,57 +816,15 @@ static int ad7768_set_clk_divs(struct ad7768_state *st, unsigned int freq)
 }
 
 static int ad7768_set_mode_decimation(struct ad7768_state *st,
-				      unsigned int freq, unsigned int mode)
+				      unsigned int dec_rate, unsigned int mode)
 {
-	const struct ad7768_freq_config *freq_cfg;
-
-	freq_cfg = ad7768_find_freq_config(st, st->mclk_div_idx, freq);
-	if (!freq_cfg)
+	if (dec_rate >= ARRAY_SIZE(ad7768_dec_rate))
 		return -EINVAL;
 
 	return regmap_update_bits(st->regmap, AD7768_REG_CH_MODE(mode),
 				  AD7768_CH_MODE_DEC_RATE_MSK,
 				  FIELD_PREP(AD7768_CH_MODE_DEC_RATE_MSK,
-					     freq_cfg->dec_rate));
-}
-
-static int ad7768_set_lowest_noise_mode(struct ad7768_state *st,
-					const unsigned long *scan_mask)
-{
-	unsigned int mclk_div_idx = ARRAY_SIZE(ad7768_mclk_divs);
-
-	/*
-	 * The output data rate ranges overlap between the power modes. At a
-	 * common ODR, the faster mode has lower noise, so prefer the fastest
-	 * mode that supports every enabled channel.
-	 */
-	while (mclk_div_idx--) {
-		unsigned int channel;
-
-		for_each_set_bit(channel, scan_mask, st->chip_info->num_channels) {
-			if (!ad7768_find_freq_config(st, mclk_div_idx,
-						     st->ch_freq[channel]))
-				break;
-		}
-
-		/* All enabled channels support their requested frequency. */
-		if (channel == st->chip_info->num_channels)
-			return ad7768_set_operating_point(st, mclk_div_idx);
-	}
-
-	return -EINVAL;
-}
-
-static bool ad7768_freq_supported_in_any_mode(const struct ad7768_state *st,
-					      unsigned int freq)
-{
-	for (unsigned int mclk_div_idx = 0;
-	     mclk_div_idx < ARRAY_SIZE(ad7768_mclk_divs); mclk_div_idx++) {
-		if (ad7768_find_freq_config(st, mclk_div_idx, freq))
-			return true;
-	}
-
-	return false;
+					     dec_rate));
 }
 
 static int ad7768_set_sampling_freq(struct iio_dev *indio_dev,
@@ -843,10 +832,10 @@ static int ad7768_set_sampling_freq(struct iio_dev *indio_dev,
 {
 	struct ad7768_state *st = iio_priv(indio_dev);
 
-	if (!freq || !ad7768_freq_supported_in_any_mode(st, freq))
+	guard(mutex)(&st->lock);
+	if (!freq || !ad7768_find_freq_config(st, st->mclk_div_idx, freq))
 		return -EINVAL;
 
-	guard(mutex)(&st->lock);
 	st->ch_freq[channel] = freq;
 
 	return 0;
@@ -890,21 +879,111 @@ static const struct iio_enum ad7768_filter_types_enum = {
 	.get = ad7768_get_filter_mode,
 };
 
+static ssize_t ad7768_read_modulator_frequency(struct iio_dev *indio_dev,
+					       uintptr_t private,
+					       const struct iio_chan_spec *chan,
+					       char *buf)
+{
+	struct ad7768_state *st = iio_priv(indio_dev);
+	unsigned int fmod_hz;
+
+	guard(mutex)(&st->lock);
+	fmod_hz = ad7768_get_modulator_freq(st, st->mclk_div_idx);
+
+	return sysfs_emit(buf, "%u\n", fmod_hz);
+}
+
+static ssize_t ad7768_write_modulator_frequency(struct iio_dev *indio_dev,
+						uintptr_t private,
+						const struct iio_chan_spec *chan,
+						const char *buf, size_t len)
+{
+	struct ad7768_state *st = iio_priv(indio_dev);
+	unsigned int ch_freq[AD7768_MAX_CHANNEL];
+	unsigned int fmod_hz;
+	int mclk_div_idx;
+	int ret;
+
+	ret = kstrtouint(buf, 10, &fmod_hz);
+	if (ret)
+		return ret;
+
+	IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
+	if (IIO_DEV_ACQUIRE_FAILED(claim))
+		return -EBUSY;
+
+	guard(mutex)(&st->lock);
+	mclk_div_idx = ad7768_find_mclk_div(st, fmod_hz);
+	if (mclk_div_idx < 0)
+		return mclk_div_idx;
+
+	for (unsigned int channel = 0; channel < st->chip_info->num_channels; channel++) {
+		const struct ad7768_freq_config *new_cfg;
+		const struct ad7768_freq_config *old_cfg;
+
+		old_cfg = ad7768_find_freq_config(st, st->mclk_div_idx,
+						  st->ch_freq[channel]);
+		if (!old_cfg)
+			return -EINVAL;
+
+		new_cfg = ad7768_find_dec_rate_config(st, mclk_div_idx,
+						      old_cfg->dec_rate);
+		if (!new_cfg)
+			return -EINVAL;
+
+		ch_freq[channel] = new_cfg->freq_hz;
+	}
+
+	st->mclk_div_idx = mclk_div_idx;
+	for (unsigned int channel = 0; channel < st->chip_info->num_channels; channel++)
+		st->ch_freq[channel] = ch_freq[channel];
+
+	return len;
+}
+
+static ssize_t
+ad7768_read_modulator_frequency_available(struct iio_dev *indio_dev,
+					  uintptr_t private,
+					  const struct iio_chan_spec *chan,
+					  char *buf)
+{
+	struct ad7768_state *st = iio_priv(indio_dev);
+	ssize_t len = 0;
+
+	for (unsigned int i = 0; i < st->n_modulator_freqs; i++)
+		len += sysfs_emit_at(buf, len, "%u%c", st->modulator_freqs[i],
+				     i == st->n_modulator_freqs - 1 ? '\n' : ' ');
+
+	return len;
+}
+
 static struct iio_chan_spec_ext_info ad7768_ext_info[] = {
 	IIO_ENUM("filter_type", IIO_SEPARATE, &ad7768_filter_types_enum),
 	IIO_ENUM_AVAILABLE("filter_type", IIO_SEPARATE, &ad7768_filter_types_enum),
+	{
+		.name = "modulator_frequency",
+		.shared = IIO_SHARED_BY_ALL,
+		.read = ad7768_read_modulator_frequency,
+		.write = ad7768_write_modulator_frequency,
+	},
+	{
+		.name = "modulator_frequency_available",
+		.shared = IIO_SHARED_BY_ALL,
+		.read = ad7768_read_modulator_frequency_available,
+	},
 	{ }
 };
 
 static int ad7768_find_matching_mode(const bool *mode_used,
-				     const unsigned int *mode_freq,
+				     const unsigned int *mode_dec_rate,
 				     const enum ad7768_filter_type *mode_filter,
-				     unsigned int freq,
+				     unsigned int dec_rate,
 				     enum ad7768_filter_type filter)
 {
 	for (unsigned int mode = 0; mode < AD7768_NUM_CHANNEL_MODES; mode++) {
 		if (!mode_used[mode] ||
-		    (mode_freq[mode] == freq && mode_filter[mode] == filter))
+		    (mode_dec_rate[mode] == dec_rate &&
+		     mode_filter[mode] == filter))
 			return mode;
 	}
 
@@ -1035,6 +1114,7 @@ static int ad7768_apply_channel_modes(struct iio_dev *indio_dev,
 				      const unsigned long *scan_mask)
 {
 	enum ad7768_filter_type mode_filter[AD7768_NUM_CHANNEL_MODES] = { };
+	unsigned int mode_dec_rate[AD7768_NUM_CHANNEL_MODES] = { };
 	unsigned int mode_freq[AD7768_NUM_CHANNEL_MODES] = { };
 	bool mode_used[AD7768_NUM_CHANNEL_MODES] = { };
 	struct ad7768_state *st = iio_priv(indio_dev);
@@ -1047,10 +1127,7 @@ static int ad7768_apply_channel_modes(struct iio_dev *indio_dev,
 
 	guard(mutex)(&st->lock);
 
-	ret = ad7768_set_lowest_noise_mode(st, scan_mask);
-	if (ret == -EINVAL)
-		return dev_err_probe(dev, ret,
-				     "No power mode supports all ODRs\n");
+	ret = ad7768_set_operating_point(st, st->mclk_div_idx);
 	if (ret)
 		return ret;
 
@@ -1059,11 +1136,14 @@ static int ad7768_apply_channel_modes(struct iio_dev *indio_dev,
 	ad7768_keep_xtal_channel_active(st, &standby_mask);
 
 	for_each_set_bit(c, scan_mask, st->chip_info->num_channels) {
+		const struct ad7768_freq_config *freq_cfg;
 		unsigned int mask;
 		int mode;
 
-		mode = ad7768_find_matching_mode(mode_used, mode_freq,
-						 mode_filter, st->ch_freq[c],
+		freq_cfg = ad7768_find_freq_config(st, st->mclk_div_idx,
+						   st->ch_freq[c]);
+		mode = ad7768_find_matching_mode(mode_used, mode_dec_rate,
+						 mode_filter, freq_cfg->dec_rate,
 						 st->ch_filter[c]);
 		if (mode < 0)
 			return dev_err_probe(dev, -EINVAL,
@@ -1071,6 +1151,7 @@ static int ad7768_apply_channel_modes(struct iio_dev *indio_dev,
 					     AD7768_NUM_CHANNEL_MODES);
 
 		mode_freq[mode] = st->ch_freq[c];
+		mode_dec_rate[mode] = freq_cfg->dec_rate;
 		mode_filter[mode] = st->ch_filter[c];
 		mode_used[mode] = true;
 
@@ -1091,7 +1172,7 @@ static int ad7768_apply_channel_modes(struct iio_dev *indio_dev,
 		if (!mode_used[mode])
 			continue;
 
-		ret = ad7768_set_mode_decimation(st, mode_freq[mode], mode);
+		ret = ad7768_set_mode_decimation(st, mode_dec_rate[mode], mode);
 		if (ret)
 			return ret;
 
@@ -1305,9 +1386,10 @@ static int ad7768_read_avail(struct iio_dev *indio_dev,
 	if (info != IIO_CHAN_INFO_SAMP_FREQ)
 		return -EINVAL;
 
-	*vals = st->freqs;
+	guard(mutex)(&st->lock);
+	*vals = st->freqs[st->mclk_div_idx];
 	*type = IIO_VAL_INT;
-	*length = st->n_freqs;
+	*length = st->avail_freq[st->mclk_div_idx].n_freqs;
 
 	return IIO_AVAIL_LIST;
 }
@@ -1403,13 +1485,16 @@ static void ad7768_set_available_sampling_freqs(struct ad7768_state *st)
 		if (ad7768_find_power_mode(fmod_hz) < 0)
 			continue;
 
+		st->modulator_freqs[st->n_modulator_freqs++] = fmod_hz;
 		avail_freq = &st->avail_freq[div_idx];
 		while (dec--) {
+			unsigned int freq_idx = avail_freq->n_freqs++;
 			struct ad7768_freq_config *freq_cfg;
 
-			freq_cfg = &avail_freq->freq_cfg[avail_freq->n_freqs++];
+			freq_cfg = &avail_freq->freq_cfg[freq_idx];
 			freq_cfg->dec_rate = dec;
 			freq_cfg->freq_hz = fmod_hz / ad7768_dec_rate[dec];
+			st->freqs[div_idx][freq_idx] = freq_cfg->freq_hz;
 		}
 	}
 
@@ -1418,20 +1503,6 @@ static void ad7768_set_available_sampling_freqs(struct ad7768_state *st)
 	    st->chip_info->num_channels == AD7768_MAX_CHANNEL &&
 	    st->avail_freq[n_mclk_divs - 1].n_freqs)
 		st->avail_freq[n_mclk_divs - 1].n_freqs--;
-
-	for (unsigned int div_idx = 0; div_idx < n_mclk_divs; div_idx++) {
-		const struct ad7768_avail_freq *avail_freq;
-
-		avail_freq = &st->avail_freq[div_idx];
-		for (unsigned int i = 0; i < avail_freq->n_freqs; i++) {
-			unsigned int freq = avail_freq->freq_cfg[i].freq_hz;
-
-			if (st->n_freqs && st->freqs[st->n_freqs - 1] >= freq)
-				continue;
-
-			st->freqs[st->n_freqs++] = freq;
-		}
-	}
 }
 
 static int ad7768_init_sampling_freqs(struct ad7768_state *st)

-- 
2.43.0

