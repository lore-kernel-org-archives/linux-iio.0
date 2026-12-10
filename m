Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918242;
	b=DOv5nPo6HFQL+qqIArw5mPSG7gwXmwUVvS6E9GKjtQdiG1slO2/HR9tUnjUN9EMZ4/Eb
	 2ORCnp0zvwf0q/E6VZul6Gmsv2HYWKvuy2sP6QJrbBXkLKksgMLObvsBVCk9nFd5Si0sY
	 Wj/tqGITClYYZKgt5+df9+e4wl6anTCEu3Ox2StuxCcTFT4/7pLawkeS0m22g0jxYkNKb
	 xOD3CkeNja1JmIVc4duUihyIFNCiAJG+kguhoVNvbo8Hi8pImbWcRfCtMMZA1fPUxHgXx
	 +XTa8xejDwhSCqjCuBrYZ0dDn5icBPOMvkmy9PdJgAjmkl/smUYwtfWPgGt3FM9zzfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918242;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-ADIRuleOP-NewSCL:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=r0SzNfl31r8nbmlT28SMQpjnkFQEkWWGjduEDCCzYuY=;
	b=lSmtz/uoGtDfHaW6PbCzbwr7eL7tdE3V/nUw31+LkrS/UCG97155jF0K+i+wIweBpv2h
	 TIGCFAiJHJwqf1F4C3qaIpYvbbL+hwns+Tun2S8X1+FAFr9c1JX12jMOe2ymSxBDB9hRZ
	 paculhLxNn6u1i8LUCe+WLfCii8UXyZaLJJxjyaDQKuAtwaLRDTTqfQu+/jSfgVrH1SxC
	 62y9LMw2B+aqrYyQRY/2MGWxE0A3ii+7CRqKoTdC40xLIPgza6di6a6uaV9RddeKS6z+M
	 3/V6gBQdTzPSZkUHEQJ28AGyhPmTgSZTG911wQsH9Ze3cIXcH8eQ8GAE6R2/tExL2aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=mdjGKI5q;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=cXhd6LKe;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9986C606A32E;
	Thu, 10 Dec 2026 15:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9986C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=mdjGKI5q;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=cXhd6LKe
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADHmvu071705;
	Thu, 10 Dec 2026 10:57:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=r0SzNfl31r8nbmlT28SMQpjnkFQEkWWGjduEDCCzYuY=; b=mdjGKI5
	q1ySz+MANsz2vaN11Z9Tcr4bfPq1q96Xpc7HgmEZXk3Pg/3lgFkV/a3ydwZ3ezZ7
	CzzYdVNsYIMCn9yvy6pEiQcuoqL3ws/DllT6QMttHhqrWP6OK5hxI6/Zt2gfGl9O
	a3yw8YQsP5IgXz6GRN/cxU+M6m/me9OaaJxIJ0yVkAyxf4pDmnMj5hmf7AIiw75C
	4TKi4ZnNBa0MOJBKhDjsxblZsiZmN43LAuCnwzYyZ9MMnWNg2tPDaKaP85wMYOQN
	XLx20efpBqVol2da12lFTeYXNRaLVFSyoty9agZEcgxVrt5ptbGmlRj6XZHeAyFb
	9DPPTb7F8cLhmeA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=r0SzN
	fl31r8nbmlT28SMQpjnkFQEkWWGjduEDCCzYuY=; b=cXhd6LKe9BhUQOZ7k1a1M
	fisXGFJppogjCq2LO+QYjmo8jvPic4lt1YRPkftMLEuJWumhbH3ML88sb09Ofpea
	LOkLiW+orQb2cvspwaZuctobeWjkFFj/oQdLn6YnZCoAeK0lcJjI1aFk8fJCHAHk
	MkKrjsH5taNS1LcciKd/e1mptoJSxmtfNKAKJ8keKZ3gMHC3vce7IV3qRow7l6eu
	J8CxAiBn8Am5+u/GVqMF6oZ5xnsDQPTkUsCKzmcNaHNsSfKEFz1BtwvTUu2DU5AJ
	Tj0b9c7BqpwQ4zO7ooBLDrX0P1Z+N8eRJ3hX2BoTj+YSIWlZlTkFdzyWO2rj28b1
	Q==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jew8hject-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 10:57:17 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6BAFvGIp044425
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 10:57:16 -0500
Received: from ASHBCASHYB4.ad.analog.com (10.64.17.132) by
 ASHBMBX8.ad.analog.com (10.64.17.5) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 10:57:16 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by
 ASHBCASHYB4.ad.analog.com (10.64.17.132) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 10:57:16 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 10 Dec 2026 10:57:16 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.191])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BAFv3P0014116;
	Thu, 10 Dec 2026 10:57:05 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 10 Dec 2026 16:52:30 +0100
Subject: [PATCH v2 18/18] iio: adc: ad4170-4: Add support for AD4171-8,
 AD4190-8 and AD4195-8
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
Content-Transfer-Encoding: 8bit
Message-ID: <20261210-ad419x-release-v2-18-f51041539ebe@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796917961; l=11105;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=HEydg5T3CLdvFWfMWDC9AxLRO8e5Lce2N8qIVqm/vgQ=;
 b=IrVYwXZ5ngbGbRrLBh/klerR9KE4Mqv7oaFDqy+DBxaK+G+kNr7rsUAs9JPjYpRzo8mi4NS53
 3Wwr0G0TDMWBkd0F/VF679eGEOCfx0FwwnWbrUCzdAD9xoDrM40fF09
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-GUID: GQnTxfsXWlJDTTXvocnvCxZAovo757IT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX693UWeMnG9/J
 gkmtP0JFw9Aqdc8hojDf5qhY5MjRjEKKeLeBipGS/hE3QsoW04fyqkQCpGNFUAjLojDT9vENS2V
 5PwH3RSHVE7zmyL4uj7cX5Z8y69CBo0rR2QVB20IVwEHEB7J7TJuqPosDUH2Fke8dp4oleNzvtT
 5lxnZdMwOnaHf4uukMCmuUq15PMhP0p+VDBgkhb0z3QP5fr1nGN/Im1orEfJj1Bv1nRETbidvYM
 WyzClp3g6u9oCrGMLnu/pqXOtjd2GOCGZCEloHrxWLVtygh1JyBtN2U8lrYrDooRYQ15rvhAYfI
 RPtq+FVbQ75AsGdNyNfMa87OQRUpZ7oo+lnh2QRt8rdIMn/OjHD83X2s74EYq0xPq7mIE2jA4Sf
 0LY/7JrVK5kS3LTwEFSHc4nnPht4hjuUT86ytnXDIOo85K9gOQuicAheYtgY8RJocwF51bLO1Z5
 8Mhn9YaGolUFG2hXJog==
X-Authority-Analysis: v=2.4 cv=e8GT2qp/ c=1 sm=1 tr=0 ts=6b1acbdd cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=OmVn7CZJonkx5R5zMQLL:22 a=gAnH3GRIAAAA:8
 a=D28nho7qLnZghlVwDV0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX1lu3NNTjvATk
 klJv7Q77IXBIfRnMIFk7d6kKhOsmYMvsDHPvj3PscQU8lyhZf67DMLlvu5+uG0euh4Y7RufT/iA
 YMVfkVcQUbvvIVAmONE9rzSktg3edRLctdYPl7Q1Xu19StjY1/7r
X-Proofpoint-ORIG-GUID: GQnTxfsXWlJDTTXvocnvCxZAovo757IT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100063

The AD4171-8, AD4190-8, and AD4195-8 are eight differential input members
of the AD4170 family. They expose analog inputs AIN0 to AIN15 plus a
dedicated AINCOM pin. The AD4190-8 and AD4195-8 have no integrated DAC and
share the AD4190-4 sinc5 FS range and clock divider, while the AD4171-8
keeps the AD4170-4 feature set, so its maximum output data rate is
500 kSPS.

Move the remaining per-device difference, the analog pin count, into
chip_info so input validation adapts at runtime. That also lifts the
adi,vbias-pins count limit to the nine analog input pins the four input
devices actually have.

AINCOM (input number 16) can be the positive or negative input of a
channel on these parts. Accept it during channel input validation, and
track its use separately from pins_fn[], which only tracks the regular
analog input pins, so that AINCOM follows the same rules as those pins
when shared between channel inputs and excitation current outputs.

CURRENT_SOURCEn I_OUT_PIN accepts the same set of inputs, so excitation
pin validation follows the analog pin count as well and accepts AINCOM
where it exists.

Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 drivers/iio/adc/Kconfig    | 10 ++++--
 drivers/iio/adc/ad4170-4.c | 90 ++++++++++++++++++++++++++++++++++++++--------
 2 files changed, 84 insertions(+), 16 deletions(-)

diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
index 82e2eb652e16..8721a5383d14 100644
--- a/drivers/iio/adc/Kconfig
+++ b/drivers/iio/adc/Kconfig
@@ -149,8 +149,14 @@ config AD4170_4
 	depends on COMMON_CLK
 	depends on GPIOLIB
 	help
-	  Say yes here to build support for Analog Devices AD4170-4 SPI analog
-	  to digital converters (ADC).
+	  This driver supports the following Analog Devices SPI ADCs.
+
+	    - AD4170-4
+	    - AD4171-8
+	    - AD4190-4
+	    - AD4190-8
+	    - AD4195-4
+	    - AD4195-8
 
 	  To compile this driver as a module, choose M here: the module will be
 	  called ad4170-4.
diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
index aea4e74b9e53..96e4aff8d9b5 100644
--- a/drivers/iio/adc/ad4170-4.c
+++ b/drivers/iio/adc/ad4170-4.c
@@ -139,6 +139,7 @@
 
 /* AD4170_CHAN_MAP_REG constants */
 #define AD4170_CHAN_MAP_AIN(x)			(x)
+#define AD4170_CHAN_MAP_AINCOM			16
 #define AD4170_CHAN_MAP_TEMP_SENSOR		17
 #define AD4170_CHAN_MAP_AVDD_AVSS_P		18
 #define AD4170_CHAN_MAP_AVDD_AVSS_N		18
@@ -184,11 +185,10 @@
 
 /* Device properties and auxiliary constants */
 
-#define AD4170_NUM_ANALOG_PINS				9
 #define AD4170_NUM_GPIO_PINS				4
 #define AD4170_MAX_ADC_CHANNELS				16
 #define AD4170_MAX_IIO_CHANNELS				(AD4170_MAX_ADC_CHANNELS + 1)
-#define AD4170_MAX_ANALOG_PINS				8
+#define AD4170_MAX_ANALOG_PINS				16
 #define AD4170_MAX_SETUPS				8
 #define AD4170_INVALID_SETUP				9
 #define AD4170_SPI_INST_PHASE_LEN			2
@@ -363,8 +363,10 @@ struct ad4170_chip_info {
 	const char *name;
 	const unsigned int *sinc5_filt_fs_tbl;
 	unsigned int sinc5_filt_fs_tbl_size;
+	unsigned int num_analog_pins;
 	unsigned int clock_div;
 	unsigned int num_current_src;
+	bool has_aincom;
 	bool has_gpio_ac_excitation;
 };
 
@@ -372,15 +374,28 @@ static const struct ad4170_chip_info ad4170_chip_info = {
 	.name = "ad4170-4",
 	.sinc5_filt_fs_tbl = ad4170_sinc5_filt_fs_tbl,
 	.sinc5_filt_fs_tbl_size = ARRAY_SIZE(ad4170_sinc5_filt_fs_tbl),
+	.num_analog_pins = 9,
 	.clock_div = 1,
 	.num_current_src = 4,
 	.has_gpio_ac_excitation = true,
 };
 
+static const struct ad4170_chip_info ad4171_8_chip_info = {
+	.name = "ad4171-8",
+	.sinc5_filt_fs_tbl = ad4170_sinc5_filt_fs_tbl,
+	.sinc5_filt_fs_tbl_size = ARRAY_SIZE(ad4170_sinc5_filt_fs_tbl),
+	.num_analog_pins = 16,
+	.clock_div = 1,
+	.num_current_src = 4,
+	.has_aincom = true,
+	.has_gpio_ac_excitation = true,
+};
+
 static const struct ad4170_chip_info ad4190_chip_info = {
 	.name = "ad4190-4",
 	.sinc5_filt_fs_tbl = ad4190_sinc5_filt_fs_tbl,
 	.sinc5_filt_fs_tbl_size = ARRAY_SIZE(ad4190_sinc5_filt_fs_tbl),
+	.num_analog_pins = 9,
 	.clock_div = 2,
 	.num_current_src = 2,
 };
@@ -389,8 +404,29 @@ static const struct ad4170_chip_info ad4195_chip_info = {
 	.name = "ad4195-4",
 	.sinc5_filt_fs_tbl = ad4190_sinc5_filt_fs_tbl,
 	.sinc5_filt_fs_tbl_size = ARRAY_SIZE(ad4190_sinc5_filt_fs_tbl),
+	.num_analog_pins = 9,
+	.clock_div = 2,
+	.num_current_src = 2,
+};
+
+static const struct ad4170_chip_info ad4190_8_chip_info = {
+	.name = "ad4190-8",
+	.sinc5_filt_fs_tbl = ad4190_sinc5_filt_fs_tbl,
+	.sinc5_filt_fs_tbl_size = ARRAY_SIZE(ad4190_sinc5_filt_fs_tbl),
+	.num_analog_pins = 16,
+	.clock_div = 2,
+	.num_current_src = 2,
+	.has_aincom = true,
+};
+
+static const struct ad4170_chip_info ad4195_8_chip_info = {
+	.name = "ad4195-8",
+	.sinc5_filt_fs_tbl = ad4190_sinc5_filt_fs_tbl,
+	.sinc5_filt_fs_tbl_size = ARRAY_SIZE(ad4190_sinc5_filt_fs_tbl),
+	.num_analog_pins = 16,
 	.clock_div = 2,
 	.num_current_src = 2,
+	.has_aincom = true,
 };
 
 /*
@@ -458,7 +494,8 @@ struct ad4170_state {
 	struct iio_trigger *trig;
 	struct clk_hw int_clk_hw;
 	unsigned int clock_ctrl;
-	unsigned int pins_fn[AD4170_NUM_ANALOG_PINS];
+	unsigned int pins_fn[AD4170_MAX_ANALOG_PINS];
+	unsigned int aincom_fn;
 	int gpio_fn[AD4170_NUM_GPIO_PINS];
 	unsigned int cur_src_pins[AD4170_NUM_CURRENT_SRC];
 	struct gpio_chip gpiochip;
@@ -970,9 +1007,9 @@ static const struct iio_chan_spec ad4170_temp_channel_template = {
 /*
  * Receives the number of a multiplexed AD4170 input (ain_n), and stores the
  * voltage (in µV) of the specified input into ain_voltage. If the input number
- * is a ordinary analog input (AIN0 to AIN8), stores zero into ain_voltage.
- * If a voltage regulator required by a special input is unavailable, return
- * error code. Return 0 on success.
+ * is an ordinary analog input pin, AINCOM, or the temperature sensor, stores
+ * zero into ain_voltage. If a voltage regulator required by a special input is
+ * unavailable, return error code. Return 0 on success.
  */
 static int ad4170_get_ain_voltage_uv(struct ad4170_state *st, int ain_n,
 				     int *ain_voltage)
@@ -982,7 +1019,7 @@ static int ad4170_get_ain_voltage_uv(struct ad4170_state *st, int ain_n,
 
 	*ain_voltage = 0;
 	/* VBIAS is the midpoint between AVDD and the signed AVSS. */
-	if (ain_n < AD4170_NUM_ANALOG_PINS &&
+	if (ain_n < st->chip->num_analog_pins &&
 	    st->pins_fn[ain_n] & AD4170_PIN_VBIAS) {
 		*ain_voltage = (st->vrefs_uv[AD4170_AVDD_SUP] +
 				st->vrefs_uv[AD4170_AVSS_SUP]) / 2;
@@ -1045,7 +1082,7 @@ static int ad4170_get_ain_voltage_uv(struct ad4170_state *st, int ain_n,
 
 static int ad4170_validate_analog_input(struct ad4170_state *st, int pin)
 {
-	if (pin <= AD4170_MAX_ANALOG_PINS) {
+	if (pin < st->chip->num_analog_pins) {
 		if (st->pins_fn[pin] & AD4170_PIN_CURRENT_OUT)
 			return dev_err_probe(&st->spi->dev, -EINVAL,
 					     "Pin %d already used with fn %u.\n",
@@ -1058,15 +1095,27 @@ static int ad4170_validate_analog_input(struct ad4170_state *st, int pin)
 
 static int ad4170_validate_channel_input(struct ad4170_state *st, int pin, bool com)
 {
+	struct device *dev = &st->spi->dev;
+
+	if (st->chip->has_aincom && pin == AD4170_CHAN_MAP_AINCOM) {
+		if (st->aincom_fn & AD4170_PIN_CURRENT_OUT)
+			return dev_err_probe(dev, -EINVAL,
+					     "AINCOM already used with fn %u.\n",
+					     st->aincom_fn);
+
+		st->aincom_fn |= AD4170_PIN_ANALOG_IN;
+		return 0;
+	}
+
 	/* Check common-mode input pin is mapped to a special input. */
 	if (com && (pin < AD4170_CHAN_MAP_AVDD_AVSS_P || pin > AD4170_CHAN_MAP_REFOUT))
-		return dev_err_probe(&st->spi->dev, -EINVAL,
+		return dev_err_probe(dev, -EINVAL,
 				     "Invalid common-mode input pin number. %d\n",
 				     pin);
 
 	/* Check differential input pin is mapped to a analog input pin. */
-	if (!com && pin > AD4170_MAX_ANALOG_PINS)
-		return dev_err_probe(&st->spi->dev, -EINVAL,
+	if (!com && pin >= st->chip->num_analog_pins)
+		return dev_err_probe(dev, -EINVAL,
 				     "Invalid analog input pin number. %d\n",
 				     pin);
 
@@ -1803,7 +1852,7 @@ static int ad4170_validate_excitation_pin(struct ad4170_state *st, u32 pin)
 	struct device *dev = &st->spi->dev;
 
 	/* Check the pin number is valid and the pin is available */
-	if (pin <= AD4170_MAX_ANALOG_PINS) {
+	if (pin < st->chip->num_analog_pins) {
 		if (st->pins_fn[pin] != AD4170_PIN_UNASSIGNED)
 			return dev_err_probe(dev, -EINVAL,
 					     "Pin %u already used with fn %u\n",
@@ -1820,6 +1869,13 @@ static int ad4170_validate_excitation_pin(struct ad4170_state *st, u32 pin)
 					     gpio, st->gpio_fn[gpio]);
 
 		st->gpio_fn[gpio] |= AD4170_GPIO_AC_EXCITATION;
+	} else if (st->chip->has_aincom && pin == AD4170_CHAN_MAP_AINCOM) {
+		if (st->aincom_fn != AD4170_PIN_UNASSIGNED)
+			return dev_err_probe(dev, -EINVAL,
+					     "AINCOM already used with fn %u\n",
+					     st->aincom_fn);
+
+		st->aincom_fn |= AD4170_PIN_CURRENT_OUT;
 	} else {
 		return dev_err_probe(dev, -EINVAL, "Invalid excitation pin: %u\n", pin);
 	}
@@ -2554,7 +2610,7 @@ static int ad4170_parse_firmware(struct iio_dev *indio_dev)
 
 	ret = device_property_count_u32(dev, "adi,vbias-pins");
 	if (ret > 0) {
-		if (ret > AD4170_MAX_ANALOG_PINS)
+		if (ret > st->chip->num_analog_pins)
 			return dev_err_probe(dev, -EINVAL,
 					     "Too many vbias pins %u\n", ret);
 
@@ -2568,7 +2624,7 @@ static int ad4170_parse_firmware(struct iio_dev *indio_dev)
 					     "Failed to read vbias pins\n");
 
 		for (i = 0; i < num_vbias_pins; i++) {
-			if (vbias_pins[i] >= AD4170_NUM_ANALOG_PINS)
+			if (vbias_pins[i] >= st->chip->num_analog_pins)
 				return dev_err_probe(dev, -EINVAL,
 						     "Invalid vbias pin %u\n",
 						     vbias_pins[i]);
@@ -2986,16 +3042,22 @@ static int ad4170_probe(struct spi_device *spi)
 
 static const struct spi_device_id ad4170_id_table[] = {
 	{ .name = "ad4170-4", .driver_data = (kernel_ulong_t)&ad4170_chip_info },
+	{ .name = "ad4171-8", .driver_data = (kernel_ulong_t)&ad4171_8_chip_info },
 	{ .name = "ad4190-4", .driver_data = (kernel_ulong_t)&ad4190_chip_info },
+	{ .name = "ad4190-8", .driver_data = (kernel_ulong_t)&ad4190_8_chip_info },
 	{ .name = "ad4195-4", .driver_data = (kernel_ulong_t)&ad4195_chip_info },
+	{ .name = "ad4195-8", .driver_data = (kernel_ulong_t)&ad4195_8_chip_info },
 	{ }
 };
 MODULE_DEVICE_TABLE(spi, ad4170_id_table);
 
 static const struct of_device_id ad4170_of_match[] = {
 	{ .compatible = "adi,ad4170-4", .data = &ad4170_chip_info },
+	{ .compatible = "adi,ad4171-8", .data = &ad4171_8_chip_info },
 	{ .compatible = "adi,ad4190-4", .data = &ad4190_chip_info },
+	{ .compatible = "adi,ad4190-8", .data = &ad4190_8_chip_info },
 	{ .compatible = "adi,ad4195-4", .data = &ad4195_chip_info },
+	{ .compatible = "adi,ad4195-8", .data = &ad4195_8_chip_info },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, ad4170_of_match);

-- 
2.43.0

