Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918086;
	b=RnneSRuQW9+FDLWsc9NazEEe7qN8xqa5szBAKbI7O1u9Q1zAUr7kfdENwvk+3LjUS3eO
	 dxJrkfKoAaRsYq78cCxqpp5IFWGIHB7WcXHxUPEmxvWjGZ6BdW46MOeUFTUG35q0iG7kt
	 WEjSlq3f+61anKunMGj5ks5wM0L9bs0kAxFbkRj2awpyTFj0UmcZj0JpQS2NEHugFWjkb
	 gw8Phe/ubpbattQJdA/QgcisSV0NNjZ5mOMlFarrhu04b0oIOUlcYytTs/jsObRmu+47I
	 59O6mY3iPf1Ac57r2iLg16mUJ6aWetw7/yOLD4+D6qaulNx3XMIe9c5tgMjIzgc/VUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918086;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-ADIRuleOP-NewSCL:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cn+IQZX2sg7+Us3m7F/OoOA4EhAM59D14zOexra/szo=;
	b=QD6lH62u7V36mglcblnaHomQU4208Kn474TOYhyRqadm0s03Y0lWieyhuvka4L6g/dxg
	 nQ21yCLwuERutLTiQOLq+o4Hjc9XxbcCrzuh+q7kTxtmy8qeSijGmm18qrSYTt84VZeuJ
	 pEDs1QL7MKGDa/OmJOsSggz960svqfRKRFbI+O99XxnEPD+dyVeO5vRkH3LfwP+ZAAxkL
	 H7PUb7Zhj2/ucxhTcUGy7qm7Ec4KDcqY7ksjVa6bOTjv2jSfIwARKgaPO1lGfsb8OMhUn
	 g9g+naMhKX7mgsEn/seoSAai/1J1587a3W199uGCb9sb7SZoSJuplgsKl3tlom+VH1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=qzHZ8DwD;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=tuyLRamN;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1828B606A331;
	Thu, 10 Dec 2026 15:54:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1828B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=qzHZ8DwD;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=tuyLRamN
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACGpLw1957875;
	Thu, 10 Dec 2026 10:54:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=cn+IQZX2sg7+Us3m7F/OoOA4EhAM59D14zOexra/szo=; b=qzHZ8Dw
	D5/FIisRd6floBC4N5yZhabsTH95TJcZtH5o5aGzCftsP3kRVJy0cdHtdyHPFg1U
	tkJ9nVMUkC+g79AhaA+ozdssDNNBOItNm0PJAnPs1EwOEM72sf9wOgXC7DBWTX8b
	du+4yCVtP+Zw3FzfMWRFPPLnzhvriXJkH3lbINyXCWllLkrJlfgzvytXQJ2jtTAX
	YbdvAF9hA01HXO0AHJW4IcJzXpLbUcmtk+rINQC3ZoA/LMHM4X0shYrjliKGK0d4
	v2ksVgKRWKX2avJ07idNcOOg+t/C+i3k6HwQVRNoRVSfEnFvVvWspeF8/dpEBXyI
	6EakHl0Uctgc8Jg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=cn+IQ
	ZX2sg7+Us3m7F/OoOA4EhAM59D14zOexra/szo=; b=tuyLRamN0YEGng6uh6FuY
	+kGUeZxLTlFR2ig8+Bv/GmABmS/zpV6iACBaNkLR3v3/YNnY8TY8CIs6I36secRn
	UAsPwhtXqnI8IrsR7b+dp1iD78yl80VLjPsC3h6y3Nh/MPMvO296e3qa1j7PX6xR
	Em0jFqM0i4o7KZJ3cAvzDgv08BqSNQq+z9Cq8JA0vNbjJsxB9ghe/z6nfctDlX0+
	fwUpwrIUaUqUySpuugWQoXFHnwNi00BA3svxga7Pti7M5fpDdUZsFQOtu4t9+tPV
	vdPtVLWpRatFM4oyzlW+VlDXiOMhQnZa/ZWOzqbm4nl6oRklffBhf8XZFXdtJowl
	w==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jev47aksb-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 10:54:41 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6BAFseKQ044221
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 10:54:40 -0500
Received: from ASHBCASHYB4.ad.analog.com (10.64.17.132) by
 ASHBMBX8.ad.analog.com (10.64.17.5) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 10:54:40 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by
 ASHBCASHYB4.ad.analog.com (10.64.17.132) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 10:54:40 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 10 Dec 2026 10:54:40 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.191])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BAFsREU014023;
	Thu, 10 Dec 2026 10:54:29 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 10 Dec 2026 16:52:19 +0100
Subject: [PATCH v2 07/18] iio: adc: ad4170-4: Fix output data rate on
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
Message-ID: <20261210-ad419x-release-v2-7-f51041539ebe@analog.com>
References: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
In-Reply-To: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
To: Marcelo Schmitt <marcelo.schmitt@analog.com>,
        =?utf-8?q?Nuno_S=C3=A1?=
	<nuno.sa@analog.com>,
        Michael Hennerich <Michael.Hennerich@analog.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Ana-Maria Cusco" <ana-maria.cusco@analog.com>
CC: Conor Dooley <conor.dooley@microchip.com>, <linux-iio@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux@analog.com>,
        <devicetree@vger.kernel.org>, Janani Sunil <jananisunil.dev@gmail.com>,
        Janani Sunil <janani.sunil@analog.com>,
        Jonathan Cameron <jic23@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796917961; l=4042;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=+HnbKUh8sxQZGfHvG+AdLKoltWFE9tnskryuYt/IYEw=;
 b=kn6S09i5VejKA6K26qeIFi9iEE8m/d+gnOf8gTs1ZHUZkSaYdqMAxfW0lliFxBitH5wG8zcfw
 C1/u9vziyHGBovEWoRzflhh0pV6tvB1VDTgNWxaI2j0ZJIEFfMEx10D
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Authority-Analysis: v=2.4 cv=CeOdd7rl c=1 sm=1 tr=0 ts=6b1acb41 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22 a=gAnH3GRIAAAA:8
 a=pzBHx4Tfc4aFZkoC4qIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: uOYZRD9s_Ps1n6pWoeAuVq-eiuVnllFF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX9e0+QA5B1ixu
 Xv2C76L7x97VEOJlOmASmBKjqjJ9JeP4Lj7hvQgI7KiWqwM2aO0KmHAPSRMBZIXOuGxinBK52+8
 XKIwcgynwLvQWMEivjE/AEL1nuEYU21KSuA0o5E0zntLU3yAV0z/6P1AST/5BJc2HNLJnSMQcMc
 iiJ+vvohqqg+zMgg2nDkrMowFbl5UGBK5a2170572vdZvJaRMPE3z+4aXKC+f+6/APj0bs3jFt+
 8Pz3wcdFguY+MMsL3f0Wf3Pa3+Clmo05QJKgQhsmekwsHSuBUvy5tPwqV1lmCQgd3xLh2X7WTHb
 QN7vpQhrEGjlxt3Yp1V8uB1y5sA2iVcAIQl3q0Lt6YOAw2oCX82rFGxFD46bISYB+ugDtu59vV1
 CLfbmoPWarfDRq4UD1KesmvP3zsT3zZVhZA3lWCzE/rH4LKUCSpFNNGesMzpQJH4yKwICEmk6oa
 EkP3p6QGLBvbBPuDxJA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX/mi9yrnlKlBE
 TVBJyLeTBFo62kDf7/xn31/O0LN6yVK1b86HLG0UobLSMUfSIymnNghCEcGK89yzvk5X4KT/cXZ
 6pQJk8yHzFnjYnkKq4Vvj151fa6xrEl3jFiG2Ro99vryoAIr1ZTZ
X-Proofpoint-ORIG-GUID: uOYZRD9s_Ps1n6pWoeAuVq-eiuVnllFF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 bulkscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100063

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

