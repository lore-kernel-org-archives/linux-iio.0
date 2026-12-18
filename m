Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606764;
	b=a8zXnhM8c6zhjUrzeRqAgI9Ha0THJvhF2normpIHSriUHzHk26hga3lJDmRkbtE1KQiF
	 U1RNGFsbjtXvY9gkG6I0jGOEK6X4ddudJxpllmeSmeCp2WkyQphvwb85EkKSsq9Z/Z1Dm
	 SttiSKA0MpVO2QMHmj96VDNnLZ7QYF8lmrDW35+dVONMEKzf4vlhpnbzmvDpPw8/QLQwR
	 E6arFWqvz18q8UOjX5tHt6jnQu+f35pABGC6WMh3qNI8CSmkxNm4zP312Vb9vcZtAF7h3
	 Df+3bYL2ae98n26BmQBlrAY0ZuN6UlNnmhVOjGn2lGpT2EjaHQiLQwCC52WwKI/LqOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606764;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ADIRuleOP-NewSCL:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KxqvMHHTDpZjuSYDzTy4nXRVENF1Q72lJ528UM5Mu5o=;
	b=LEM9FFWEFFML4Nlb9N9GUsV/2jYh8cc0mnnNz2T91XiWR+Dtnhl8VYe+CGTxeP/NCTWc
	 x7NGPsi1SyH6A5MtjU4h0tYZRLUqxBFLTPNj+F37EkcZ9i/TCGoDFOIApVkzclEhotWeZ
	 rICdeygYofVuo7ZOCdtMImHE5s/Bws7tM71Zu/BJNfsgYq9V4MkFr2RWO3akAvbhhbhDh
	 gdht1+4uST8b+ZDtDqS9F0jiPquoku3twtV+YT8YMvP8DHAyFMGPfbUJAxtY5YWli1QMh
	 zUJv+kxvB8uAXX3MyagiTSPdRFXJokVZ6bzaA/vbIZChOmzcjDeJceAa0+SjlP+JggA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=INqZjkkS;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=iS6wjh0i;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E87606A6B8;
	Fri, 18 Dec 2026 15:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51E87606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=INqZjkkS;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=iS6wjh0i
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEfBPf1374923;
	Fri, 18 Dec 2026 10:12:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=KxqvMHHTDpZjuSYDzTy4nXRVENF1Q72lJ528UM5Mu5o=; b=INqZjkk
	SPpRCoKYYnOHvJMOV1KoLa0FEJ51/shMOlS4+vFxAb/XAOO4eKF/xjHBVqCIF9TV
	Wfb66imrgWm5h04L6A7gW0uFDtQWP/LeFHkyUQ2Rv+lAYBWGkdhGxnCBZz/f6ZJj
	nGWibJrxQqbzF0ZNOaareUyo00Kyo8JGlNJjD/jZV1UY7C9l/qEsrMThuGDSfFz1
	gx718Q6WOZ/dOldqjz6fHBa8fTymmmiqohrGsmKSHwxnlR7LSgybt9V1501FFqUx
	J8IZv1eq/MCP2hBIt826b1L/wiuZhJi/xIWgQrqlsuvIDZbTuOOUadwYHzeQyKC0
	ceIBOh2FVTYdtlA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=KxqvM
	HHTDpZjuSYDzTy4nXRVENF1Q72lJ528UM5Mu5o=; b=iS6wjh0imDKejkpzhAg39
	s1KuBVl7XyL15twQInnpLWeDHY0og+7g3VgnQDFU6Ygd5HIlKCl9Yf5LL+Iar5NV
	liJ8VRVbqJlshlTXRI8pnA8W2t390ZOhXUy/wV8W6YZ+VrlL3ZjD0Bz+Qxj3Vjt3
	XKj3fB+Lr9zcgHgauPbqw9QO133pb5y3Y6dkTO8OqBkVbbH60AJQjDNArwJLojVr
	2ZFwDsmsi2K4JA0WNBNbz30ueJGFa/hlHkKM+zy50kq0zwvLK1Fjiu5H3eyfSGvV
	nhKu72rOEJbxTK14m+2IgZFHil52t59w7tu6Q/HbSO9fAyH5xeZrqNLHr2L3E6q5
	w==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jmetcym9k-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 10:12:29 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BIFCSSM032779
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 10:12:28 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by ASHBMBX8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 10:12:28 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Fri, 18 Dec 2026 10:12:28 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.192])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BIFCDIq011112;
	Fri, 18 Dec 2026 10:12:16 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Fri, 18 Dec 2026 16:10:27 +0100
Subject: [PATCH v3 07/21] iio: adc: ad4170-4: Fix output data rate on
 AD4190-4 and AD4195-4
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
Message-ID: <20261218-ad419x-release-v3-7-8c0cc98464b5@analog.com>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
In-Reply-To: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
To: Marcelo Schmitt <marcelo.schmitt@analog.com>,
        =?utf-8?q?Nuno_S=C3=A1?=
	<nuno.sa@analog.com>,
        Michael Hennerich <Michael.Hennerich@analog.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof
 Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ana-Maria
 Cusco <ana-maria.cusco@analog.com>
CC: Conor Dooley <conor.dooley@microchip.com>, <linux-iio@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux@analog.com>,
        <devicetree@vger.kernel.org>, Janani Sunil <jananisunil.dev@gmail.com>,
        Janani Sunil <janani.sunil@analog.com>,
        Jonathan Cameron <jic23@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797606622; l=4059;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=MM+4KaOA3j2mXhWv7zEhA3+IbIJUnZzySAl41vXOkfI=;
 b=J/ctfpCeBa4TN7yUX7BWz1StPccrN0pdie0KmD9vmzhSKjLFNdxKoxBZTXo0ZDyPL7d0MOnCT
 THtw1PMD/EXB/YhZF/9JbqnD26fDHCZQEQO5YHsg6RzP9GPE4pT5wuA
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX3rtp/jnX9XBe
 VCsnOh2AaGysxW+xk9SC4kpihhANja0dtt7lSpNxyJW3R1XVJO+QMWGJGTx9m4INifyu11+gbeK
 y0lLg8Xw31AW9QWeOz9dwk2b57SAjOnRpACSwuiBFSBkkUO9XmOs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX/jMKaahYZb2A
 4lHXayv+DAv9dqO/9A3Cb2uz7dqHNqfa/+JYKDWNPzjdx35vLt+hUKCCxyyt3qNIJsQ5VPkPOKB
 osfeIamw3AP3dKmQk3J+uEfL4k87Yn+xQfg8/WTNKUj0xqlTZdyqs8HvPKYVsh6KnWfc3W2cdqv
 NUwXe4UfZGCD7z2rBZFfoySp7xaqrB1NhKoMLbl8LnUcTnPrWQtSFaZvAhA81gSBEVzUaw37Kl+
 rX1NWUUEMa6v/EVsiKG8vndhETIqiD5q+rTWjhpbCGtrJJteHQGWUA3qyLaGJwYdk+Bh6pJjL3F
 UT3CsAZEDE6i2Z/l6HUeXlCVItAqzKF8i9yEIOFxMz2KGYBTECD3OQ387NdoaUFNoKiQxa38LCh
 aT3eOPvpyKZbDG8yLZPYTMLQRDbAZVjL/chUXF2XVG7f+jQqJx9KrqNQPZ8q4LSDmC0TgunEJLb
 r1WYOu+n5Ar5dMK4pfA==
X-Authority-Analysis: v=2.4 cv=JJOuIMKb c=1 sm=1 tr=0 ts=6b254d5d cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=OmVn7CZJonkx5R5zMQLL:22 a=gAnH3GRIAAAA:8
 a=pzBHx4Tfc4aFZkoC4qIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: YLU2JnMhbldpiAjnFmtDWyR8es6bySDP
X-Proofpoint-GUID: YLU2JnMhbldpiAjnFmtDWyR8es6bySDP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 impostorscore=0
 bulkscore=0 clxscore=1015 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180060

The main clock divider (CLOCKDIV in CLOCK_CTRL) defaults to divide-by-1
on the AD4170-4, but to divide-by-2 on the AD4190-4 and AD4195-4. The
driver uses the undivided input clock for the sample rate table and the
conversion timeout. On AD4190-4 and AD4195-4 this doubles the reported
sampling frequencies and halves the calculated settling time.

Add a per-device clock_div to chip_info and divide the main clock by it.
Initialize each channel's FILTER_FS to its reset value of 4. A fixed
default sampling frequency assumes a 16 MHz clock and can make probe fail
with -EINVAL for a valid external clock. For example, with a 12 MHz clock
the default filter on AD4190-4 runs at 46875 samples per second.

Fixes: 5731f2a06c0f ("iio: adc: Add basic support for AD4170-4")
Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---

AI-assisted review identified the probe failure with a valid external clock.
---
 drivers/iio/adc/ad4170-4.c | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
index f36d4bc2af29..d4a7654bb28b 100644
--- a/drivers/iio/adc/ad4170-4.c
+++ b/drivers/iio/adc/ad4170-4.c
@@ -194,7 +194,6 @@
 #define AD4170_SPI_INST_PHASE_LEN			2
 #define AD4170_SPI_MAX_XFER_LEN				6
 #define AD4170_NUM_CURRENT_SRC				4
-#define AD4170_DEFAULT_SAMP_RATE			(125 * HZ_PER_KHZ)
 
 #define AD4170_INT_REF_2_5V				2500000
 
@@ -211,6 +210,7 @@
 #define AD4170_SINC5_MIN_FS				1
 #define AD4170_SINC5_MAX_FS				256
 
+#define AD4170_FILTER_FS_REG_DEFAULT			4
 #define AD4170_GAIN_REG_DEFAULT				0x555555
 
 #define AD4170_ADC_CTRL_CONT_READ_EXIT			0xA5
@@ -374,18 +374,22 @@ static const char * const ad4170_sensor_type[] = {
 
 struct ad4170_chip_info {
 	const char *name;
+	unsigned int clock_div;
 };
 
 static const struct ad4170_chip_info ad4170_chip_info = {
 	.name = "ad4170-4",
+	.clock_div = 1,
 };
 
 static const struct ad4170_chip_info ad4190_chip_info = {
 	.name = "ad4190-4",
+	.clock_div = 2,
 };
 
 static const struct ad4170_chip_info ad4195_chip_info = {
 	.name = "ad4195-4",
+	.clock_div = 2,
 };
 
 /*
@@ -437,6 +441,7 @@ static const char * const ad4170_filt_names[] = {
 
 struct ad4170_state {
 	struct mutex lock; /* Protect read-modify-write and multi write sequences */
+	const struct ad4170_chip_info *chip;
 	int vrefs_uv[AD4170_MAX_SUP];
 	u32 mclk_hz;
 	struct ad4170_setup_info setup_infos[AD4170_MAX_SETUPS];
@@ -2471,7 +2476,7 @@ static int ad4170_clock_select(struct iio_dev *indio_dev)
 
 	if (!ext_clk) {
 		/* Use internal clock reference */
-		st->mclk_hz = AD4170_INT_CLOCK_16MHZ;
+		st->mclk_hz = AD4170_INT_CLOCK_16MHZ / st->chip->clock_div;
 		st->clock_ctrl |= FIELD_PREP(AD4170_CLOCK_CTRL_CLOCKSEL_MSK,
 					     AD4170_CLOCK_CTRL_CLOCKSEL_INT_OUT);
 
@@ -2498,6 +2503,8 @@ static int ad4170_clock_select(struct iio_dev *indio_dev)
 				     st->mclk_hz);
 	}
 
+	st->mclk_hz /= st->chip->clock_div;
+
 	return 0;
 }
 
@@ -2614,6 +2621,7 @@ static int ad4170_initial_config(struct iio_dev *indio_dev)
 		chan_info = &st->chan_infos[chan->address];
 
 		setup = &chan_info->setup;
+		setup->filter_fs = AD4170_FILTER_FS_REG_DEFAULT;
 		setup->gain = AD4170_GAIN_REG_DEFAULT;
 		ret = ad4170_write_channel_setup(st, chan->address, false);
 		if (ret)
@@ -2628,12 +2636,6 @@ static int ad4170_initial_config(struct iio_dev *indio_dev)
 			return dev_err_probe(dev, ret,
 					     "Failed to write CHAN_MAP_REG\n");
 
-		ret = ad4170_set_channel_freq(st, chan,
-					      AD4170_DEFAULT_SAMP_RATE, 0);
-		if (ret)
-			return dev_err_probe(dev, ret,
-					     "Failed to set channel freq\n");
-
 		ret = ad4170_fill_scale_tbl(indio_dev, chan);
 		if (ret)
 			return dev_err_probe(dev, ret,
@@ -2926,6 +2928,7 @@ static int ad4170_probe(struct spi_device *spi)
 	if (!chip)
 		return -EINVAL;
 
+	st->chip = chip;
 	indio_dev->name = chip->name;
 	indio_dev->info = &ad4170_info;
 

-- 
2.43.0

