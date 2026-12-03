Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311253;
	b=y6VOO7iC9+dOwp13gZeGQDF6C7fjx7eE88DNT66wuvQJrRMFbAzomYaIYH/xwdLzwUfP
	 pFzcMmRtg+KtEHJVlqP4xgVKqqnp/oyhGtkfwdxlKtFRnB3kJ3SENAIA1uX//H/Zy3flV
	 rGcT2vQGebKQAbfhjMUx5rwsuVeK7nYPSvsiRX5iDoJ/rsivw67ZDabLUOz0NG6jbJtE2
	 FeW53XMTphmMECm58AtPXLYm7MTuh+Hkkb/Uia2MKOQIq8IZ6U+ck9ArHJUezp8DiDqu+
	 M6O/PPPQn16qgH6hb+X4EJAoBY6V8ndjYq+Gf8bI9tgLQM9zGaGq0DkEV1X8XdUUlGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311253;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ADIRuleOP-NewSCL:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uRLyoHubUkHP8Byhfin9sDASSrTLF4TUniJ1vU25RSU=;
	b=vrGZkaMAv5jPnGPY06qLXAkTKgfHD/iHDbs+HaKE2CXg1vNKofLsugTyaHPBCtQUnV7n
	 z7iwg3FE9Rs51+WAyGU8zYlrT1qZY0k4KRGaGBMhmpmZtMqM3SPjAs3E2SMxZ7cHrzWbc
	 LA/cXaDFrMtBEL4cD88xMkwcKBrw9+S31p34UIGuEknwAvKL2dfmkrENoS5hsFg3klumO
	 BRtaU8BVDGCDQ0x1SOxE2XvJ4bhOYSv2/5unfSp17FspbTNKNL4ic+d2IlNAT0Dr+RksK
	 7VqWzBer4q4NyhjH9Y8w9l1xN45EsiGRg8uIkI8AI9Y3iGbDlDQnb2enGL+iK6YOofg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=cNhXfPWt;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=1Mw139PT;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7ED860A5BC2;
	Thu,  3 Dec 2026 15:20:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7ED860A5BC2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=cNhXfPWt;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=1Mw139PT
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EtP6i010766;
	Thu, 3 Dec 2026 10:20:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=uRLyoHubUkHP8Byhfin9sDASSrTLF4TUniJ1vU25RSU=; b=cNhXfPW
	tI3B2ms40dzYrsk4vyiKtCCWhJpa6BIMOq9LrXj7MKGWtwb7icdjjeZ9CLSKZV6P
	6t07uRkRpkCCg6S1tVs5c5i2QJzUqpXbwYv7ludQzEC03orjfjYPHVgxHUvwTkBg
	iVZa3Y6O3xBNd0iMmQov1zC6Y3QQURx0c/wPWKHGtTbjEPWNGLLNjloiyAhj08U1
	3rx10OeSALajstR9XeudJZESkwTzCztTDmSxLFh56CAu6Jf05aMlWuTKq5UNRn7q
	PIS0osU86hNG5JW2Lp4cwqUTNb4L30zHL5OrIBHH30YXkXCFSyITVvbA1Pnp0yvb
	MI8D6kugwyurZ6w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=uRLyo
	HubUkHP8Byhfin9sDASSrTLF4TUniJ1vU25RSU=; b=1Mw139PT+FzrEAk804ktA
	RpWbRxnfSxjeQmV+56illiRHm91h3niaEGmV+E9QgcDRsvM0tm4706Mklp07hbR6
	J5bNs5lgrx3pcnlCShOZqkS9gSjK54erjwjVabpBHR5/4y07v9vxNnvljk+38LCb
	X8nxeo5CH1uADkMigi3wtu1t5v77bZVa/QdeyWYBWNPAmc7JxKVBo2hRFmn4USvc
	71DlQznuw2IOPZAC8SVKHi5Pdj3SuqN/NDdAy+y1dmNgCEJxoP2gTLquEk0S9nca
	Nv/MJQD0deQaprR1qd/lQNpa55HrLPU7SO3CHR46ympNVaNKQ+/hakHzEH2Hc4d0
	g==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jac7a9877-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:20:22 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6B3FKLS6057991
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 3 Dec 2026 10:20:21 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by ASHBMBX9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 10:20:21 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 3 Dec 2026 10:20:21 -0500
Received: from HYB-e1y2fvUQ3cx.ad.analog.com (HYB-e1y2fvUQ3cx.ad.analog.com [10.44.3.64])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6B3FJrOr030373;
	Thu, 3 Dec 2026 10:20:15 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 3 Dec 2026 16:19:48 +0100
Subject: [PATCH 08/18] iio: adc: ad4170-4: Fix output data rate on AD4190-4
 and AD4195-4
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
Message-ID: <20261203-ad419x-release-v1-8-18578ab50524@analog.com>
References: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
In-Reply-To: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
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
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796311193; l=4042;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=cazTte/hdeYDEDZR7BBBCDu6WHiIjjfKgpfZtrdzejY=;
 b=hAhUwaj0PpypztrR1lhkZ6wy8aEdQIoo2vPtlKLxAd8DU0kDPP7GKmS2O8xCIcYME+ySBcPeN
 mFoqDDTkmAbAMs3q6QOapnRzYot6cPNCQnuQRwh3az7vGRgcchPo/I6
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Authority-Analysis: v=2.4 cv=EvJHPicA c=1 sm=1 tr=0 ts=6b1188b6 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=uXIjobp8t2wMuQ0fPvqm:22 a=gAnH3GRIAAAA:8
 a=pzBHx4Tfc4aFZkoC4qIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfXxownpF0CLem/
 ISxCxdfsYwVMzHryYYafLLdFnaj3dOy0HAJA71ynki2fGe+4yMb0+kDUtNSO9WR+lLZqgMbzCBf
 T1/f8Vg0BXn4bXwMvcORmm3zgA+QDxmTQq7ls0JxqXuJI+Tb5XaANkfT1M0ioSKQD9B9HEogpCb
 funXZpXozedoYIGL4g0ayAxU5g50z5ayoFY8o00Q9k0QDWw0Ma6U5GrtHEaz78Txqme7ANqiRlb
 lgW4h6bOpF7hk4rB2FMuonvKyaJheoehL5tIJwaazKyI7a3FepNiWe0/ANnaPdRhZlaCcEdGtw3
 ZvYHUKktEt9vWKMk2hPCUrt5x7+cNmRD541wdTvCFH35EGRDUCGFODlRpM3Ky5kyf8FWf9wPWSw
 0ZhAoUFL/v6kLOwj9U/nF1tmLpqeWI91OiQ2sBlt0XWDJwhYSoUi1YyZYWGVwEt/LI2uOItUNYs
 goB36MSx6kILCZG90LA==
X-Proofpoint-ORIG-GUID: kf6TOCBsPKdAj1rM5rGeUuWYiuKiuydh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfX1pVZoDjUnVDB
 sHJhqqsVKlrSEg8nW+LtsZc+xHPEyM2hQ28wF5JwZ/uo/SwKOQwTowzlg9xo8EsabfQEqBjlRAg
 i6fZ2ipjYwqEttWUJzVCJVFE0GNQEPsrOC8mWOqcOLgnAZLERR/v
X-Proofpoint-GUID: kf6TOCBsPKdAj1rM5rGeUuWYiuKiuydh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 malwarescore=0 impostorscore=0 phishscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 clxscore=1011
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030061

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

The external-clock case was identified during review with Codex.

Fixes: 5731f2a06c0f ("iio: adc: Add basic support for AD4170-4")
Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 drivers/iio/adc/ad4170-4.c | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
index 575ac8d61301..0a5d29200ff2 100644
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
@@ -2479,7 +2484,7 @@ static int ad4170_clock_select(struct iio_dev *indio_dev)
 
 	if (!ext_clk) {
 		/* Use internal clock reference */
-		st->mclk_hz = AD4170_INT_CLOCK_16MHZ;
+		st->mclk_hz = AD4170_INT_CLOCK_16MHZ / st->chip->clock_div;
 		st->clock_ctrl |= FIELD_PREP(AD4170_CLOCK_CTRL_CLOCKSEL_MSK,
 					     AD4170_CLOCK_CTRL_CLOCKSEL_INT_OUT);
 
@@ -2506,6 +2511,8 @@ static int ad4170_clock_select(struct iio_dev *indio_dev)
 				     st->mclk_hz);
 	}
 
+	st->mclk_hz /= st->chip->clock_div;
+
 	return 0;
 }
 
@@ -2622,6 +2629,7 @@ static int ad4170_initial_config(struct iio_dev *indio_dev)
 		chan_info = &st->chan_infos[chan->address];
 
 		setup = &chan_info->setup;
+		setup->filter_fs = AD4170_FILTER_FS_REG_DEFAULT;
 		setup->gain = AD4170_GAIN_REG_DEFAULT;
 		ret = ad4170_write_channel_setup(st, chan->address, false);
 		if (ret)
@@ -2636,12 +2644,6 @@ static int ad4170_initial_config(struct iio_dev *indio_dev)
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
@@ -2934,6 +2936,7 @@ static int ad4170_probe(struct spi_device *spi)
 	if (!chip)
 		return -EINVAL;
 
+	st->chip = chip;
 	indio_dev->name = chip->name;
 	indio_dev->info = &ad4170_info;
 

-- 
2.43.0

