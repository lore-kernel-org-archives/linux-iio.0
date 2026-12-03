Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311260;
	b=XUTsNYCeJas8Yu6JZqbzHqV+THtMq1Us4KSS1bm9vpXp2N6yobBfUbSRa92kgCNvRCzh
	 UMh9p4miB+kqudxc5GKJz9W7ZImf4sqIQjQX68DgtsWQvFwzz3094BikvzY5L7eZY6xbw
	 8EbLyFOYAxdCNQe5eJXRSkhRzctGCEutW0ZkA/4Z8DWF0gcH60LlfBpoaHovF52xWu7NT
	 miY5A67tCV0GWm8/64lvS6xxPQl/aLnSpgMB88Z5CcV6SYS7hwcVOBFbkTxAMqyajwJ4h
	 7Yj0nUPDCjV4lVdrJ0K0lSz2Uqi2yLnR81CvvW1q+4dD5sm8cuNbv/scjTXcl0AWmWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311260;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ADIRuleOP-NewSCL:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=puBw0T7LAYIz0Y+wWmvAO7lI4Rl/5JJ3VxjGnfja4qw=;
	b=qEgd+Ebt6L8zUkj6qh/YY24qKN+R7b6k4k7I7GUdsat/LpjGo3hufRusYAnW+vwq7rgf
	 NFBbGHKaRRJUhJwI9vcvkDL17esVZmi40tTdrTPm/qUO9SDu8WeMZTfIaCPpIvqkyPjN3
	 ZM8ZFOdRHE+x+Nk/05Pf1dk5XOyMveX8gfoE0Eu5wXxMdGv8zmIEvY4g9Z2JfuQcktJ3t
	 BbOTw5kLmir6uc+JHZ0n8Z7wQo3Mruh9xsTijlLeHT9JSe4yatObzBzsCzDzs7IZacGaC
	 KA8O6xBLLX2a2wD61pGg3ab+dxWZRPeTgMAkBpDUfnobcR2cGHE3D27jc/FgmiQItXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=EdlpNd7i;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=uQ74MuY1;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A29E2606A69F;
	Thu,  3 Dec 2026 15:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A29E2606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=EdlpNd7i;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=uQ74MuY1
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EuPwr2235785;
	Thu, 3 Dec 2026 10:20:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=puBw0T7LAYIz0Y+wWmvAO7lI4Rl/5JJ3VxjGnfja4qw=; b=EdlpNd7
	iQr/BbYtCtfTDjzf4WWQQ4GDihEHDGtnu93ZMqM2R47UgkpXMfbUJlHXJD3CzJE4
	3nu/VSjH+IFIzPY/F5l2nxAlX0Fp3IxldRqdHJA3P8/iGOw7FY0vIr/OZdpuKk+0
	QiCNTn3cAnOcxzYRrs8NY7V7LmC2Of9zOVDULVM4r5E2itwqmtr+HPMmEjMKPkZ/
	lcX89CEpalByGOt471QGnePysLEPnDsKNYKTGTc9M0pjO0COUobjoX2MFqYZcA3Q
	pn/11LVy3pdbxdvwL2PKZqHUoTUr/PatA6kVJyPYF9+dp6JkR3ONbJC2ZWICzkf3
	nyFXsstv0o1s1sg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=puBw0
	T7LAYIz0Y+wWmvAO7lI4Rl/5JJ3VxjGnfja4qw=; b=uQ74MuY1fc30EZ0MKVPLy
	IvyAWiXyUVHarkoWNo25DeNTxskkWLesd4o2GjEwaGZrWSzzcV7Pkqihjm1WAzvO
	n71AeSQpnQm6lRG/CMXjuHd7dyrQiFl4IOpnWa9eRLisUsqD1ZhvmF46Js3fSAFd
	6iWRz3cjsaN98f869yjmj2yJJe8jqEigF0Fg2m3lkVtz/MUo9KGwyG+P3Y5/+4db
	Ddx3VIOi6FSfVqmSpvRbkUzVseVwPrwfM2MmAha+rkeGMei6xPqtnbCcFMNnIDQR
	VHTwnP3dpfKL3OCMMCYZgejL9hP2OOwqQ+YQFmZL4aBU3ZJYOMiwYUK40jSeFb6M
	Q==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4janpc6dy8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:20:43 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6B3FKgXh058081
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 3 Dec 2026 10:20:42 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by ASHBMBX9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 10:20:42 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 3 Dec 2026 10:20:42 -0500
Received: from HYB-e1y2fvUQ3cx.ad.analog.com (HYB-e1y2fvUQ3cx.ad.analog.com [10.44.3.64])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6B3FJrP3030373;
	Thu, 3 Dec 2026 10:20:36 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 3 Dec 2026 16:19:58 +0100
Subject: [PATCH 18/18] iio: adc: ad4170-4: Add support for AD4171-8,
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
Message-ID: <20261203-ad419x-release-v1-18-18578ab50524@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796311193; l=11195;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=D7tW23YDpRtFZy2h/+d1SHVXfmXxH7/RfornM6TLwRo=;
 b=Xh8i1JJJbSwD2yEsNwvuWcHCbTIQHVsVcCJijHurhy/8s1NdeITZ8QxMPFEXFnlnenDpep58o
 UW3tS1HCJu3AVLmW2DyEjoOp1cpaxaxq5/9lDxic4di1q1O64NmWgz4
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-GUID: QAxOtydjnTAFQ0Y9wcj4iVJGnj2KSS4m
X-Proofpoint-ORIG-GUID: QAxOtydjnTAFQ0Y9wcj4iVJGnj2KSS4m
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfX6KK+W5n7WI2G
 fvB1O3M/Iuvvw3X5x2Wze4RCvpLWJz6aV1uvIGF8FSX8YKxNEM4Mu2yVMm0zI4+wlvEyx8BoiqH
 lvbIerYaRr4nno0tYT4RRlqNZQvU9g6IIBB8k8zUpP4n1+k+GOPq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfXx1YM2qaTnWs1
 NSAk2WxHrGEfiKnGAcgHC88/AkVzRe2pvrU/SRCFw+ctkryVehi79qiRvkqGbaq18cwZjue035p
 YiFtRGw91KSJiABrhxg0B6mymleKPGTndFIvljsQviaqx4YUdoX5RfMN/4wgHyk6zL/gBp7P60Q
 6bxm62cbYr0tPuZhHqa6rjzIU4TwVVCmfhRj0Rk9+vQIyzOYIxQ2BxNdVo3Cc2J7PmtJznOdaBr
 82fyx2JKE2jEiWPpPtpkxuFqHuVmrwKwhz864KDXDJbdxeiwbtmjtDTHwOECBmY6/1vh+rvxSMN
 CceTw1UcABXZom3ON4SGxGzPgdq+/T2SFS6MlrijhmCXCMjgVP8VwoUDfO9vLK/kwmfmPSoPwu0
 Nn1f5scUhKgMivYPqOnBcaaAckBQjtrdB00CQhC+YpeE41H+mpcMRw8fhM0DcfBDtFkX/AlQOEm
 v3ZDmbt7+69kLQDtSkw==
X-Authority-Analysis: v=2.4 cv=X9fHu2Te c=1 sm=1 tr=0 ts=6b1188cb cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22 a=gAnH3GRIAAAA:8
 a=D28nho7qLnZghlVwDV0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 clxscore=1015
 spamscore=0 phishscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030061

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
 drivers/iio/adc/Kconfig    |  5 +--
 drivers/iio/adc/ad4170-4.c | 85 +++++++++++++++++++++++++++++++++++++++-------
 2 files changed, 76 insertions(+), 14 deletions(-)

diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
index 82e2eb652e16..4aff5c620c8c 100644
--- a/drivers/iio/adc/Kconfig
+++ b/drivers/iio/adc/Kconfig
@@ -149,8 +149,9 @@ config AD4170_4
 	depends on COMMON_CLK
 	depends on GPIOLIB
 	help
-	  Say yes here to build support for Analog Devices AD4170-4 SPI analog
-	  to digital converters (ADC).
+	  Say yes here to build support for Analog Devices AD4170-4, AD4171-8,
+	  AD4190-4, AD4190-8, AD4195-4, and AD4195-8 SPI analog to digital
+	  converters (ADC).
 
 	  To compile this driver as a module, choose M here: the module will be
 	  called ad4170-4.
diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
index 6c3b3b3a387a..7c16fc784c92 100644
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
@@ -389,10 +404,31 @@ static const struct ad4170_chip_info ad4195_chip_info = {
 	.name = "ad4195-4",
 	.sinc5_filt_fs_tbl = ad4190_sinc5_filt_fs_tbl,
 	.sinc5_filt_fs_tbl_size = ARRAY_SIZE(ad4190_sinc5_filt_fs_tbl),
+	.num_analog_pins = 9,
 	.clock_div = 2,
 	.num_current_src = 2,
 };
 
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
+	.clock_div = 2,
+	.num_current_src = 2,
+	.has_aincom = true,
+};
+
 /*
  * There are 8 of each MISC, AFE, FILTER, FILTER_FS, OFFSET, and GAIN
  * configuration registers. That is, there are 8 miscellaneous registers, MISC0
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
@@ -975,9 +1012,9 @@ static const struct iio_chan_spec ad4170_temp_channel_template = {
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
@@ -993,7 +1030,7 @@ static int ad4170_get_ain_voltage_uv(struct ad4170_state *st, int ain_n,
 	 * So, we do AVDD - AVSS to compute the DC voltage generated by the bias
 	 * voltage generator.
 	 */
-	if (ain_n < AD4170_NUM_ANALOG_PINS &&
+	if (ain_n < st->chip->num_analog_pins &&
 	    st->pins_fn[ain_n] & AD4170_PIN_VBIAS) {
 		int v_diff = st->vrefs_uv[AD4170_AVDD_SUP] - st->vrefs_uv[AD4170_AVSS_SUP];
 		*ain_voltage = v_diff / 2;
@@ -1056,7 +1093,7 @@ static int ad4170_get_ain_voltage_uv(struct ad4170_state *st, int ain_n,
 
 static int ad4170_validate_analog_input(struct ad4170_state *st, int pin)
 {
-	if (pin <= AD4170_MAX_ANALOG_PINS) {
+	if (pin < st->chip->num_analog_pins) {
 		if (st->pins_fn[pin] & AD4170_PIN_CURRENT_OUT)
 			return dev_err_probe(&st->spi->dev, -EINVAL,
 					     "Pin %d already used with fn %u.\n",
@@ -1069,6 +1106,16 @@ static int ad4170_validate_analog_input(struct ad4170_state *st, int pin)
 
 static int ad4170_validate_channel_input(struct ad4170_state *st, int pin, bool com)
 {
+	if (st->chip->has_aincom && pin == AD4170_CHAN_MAP_AINCOM) {
+		if (st->aincom_fn & AD4170_PIN_CURRENT_OUT)
+			return dev_err_probe(&st->spi->dev, -EINVAL,
+					     "AINCOM already used with fn %u.\n",
+					     st->aincom_fn);
+
+		st->aincom_fn |= AD4170_PIN_ANALOG_IN;
+		return 0;
+	}
+
 	/* Check common-mode input pin is mapped to a special input. */
 	if (com && (pin < AD4170_CHAN_MAP_AVDD_AVSS_P || pin > AD4170_CHAN_MAP_REFOUT))
 		return dev_err_probe(&st->spi->dev, -EINVAL,
@@ -1076,7 +1123,7 @@ static int ad4170_validate_channel_input(struct ad4170_state *st, int pin, bool
 				     pin);
 
 	/* Check differential input pin is mapped to a analog input pin. */
-	if (!com && pin > AD4170_MAX_ANALOG_PINS)
+	if (!com && pin >= st->chip->num_analog_pins)
 		return dev_err_probe(&st->spi->dev, -EINVAL,
 				     "Invalid analog input pin number. %d\n",
 				     pin);
@@ -1815,7 +1862,7 @@ static int ad4170_validate_excitation_pin(struct ad4170_state *st, u32 pin)
 	struct device *dev = &st->spi->dev;
 
 	/* Check the pin number is valid and the pin is available */
-	if (pin <= AD4170_MAX_ANALOG_PINS) {
+	if (pin < st->chip->num_analog_pins) {
 		if (st->pins_fn[pin] != AD4170_PIN_UNASSIGNED)
 			return dev_err_probe(dev, -EINVAL,
 					     "Pin %u already used with fn %u\n",
@@ -1834,6 +1881,14 @@ static int ad4170_validate_excitation_pin(struct ad4170_state *st, u32 pin)
 
 		st->gpio_fn[gpio] |= AD4170_GPIO_AC_EXCITATION;
 		return 0;
+	} else if (st->chip->has_aincom && pin == AD4170_CHAN_MAP_AINCOM) {
+		if (st->aincom_fn != AD4170_PIN_UNASSIGNED)
+			return dev_err_probe(dev, -EINVAL,
+					     "AINCOM already used with fn %u\n",
+					     st->aincom_fn);
+
+		st->aincom_fn |= AD4170_PIN_CURRENT_OUT;
+		return 0;
 	}
 
 	return dev_err_probe(dev, -EINVAL, "Invalid excitation pin: %u\n", pin);
@@ -2564,7 +2619,7 @@ static int ad4170_parse_firmware(struct iio_dev *indio_dev)
 
 	ret = device_property_count_u32(dev, "adi,vbias-pins");
 	if (ret > 0) {
-		if (ret > AD4170_MAX_ANALOG_PINS)
+		if (ret > st->chip->num_analog_pins)
 			return dev_err_probe(dev, -EINVAL,
 					     "Too many vbias pins %u\n", ret);
 
@@ -2578,7 +2633,7 @@ static int ad4170_parse_firmware(struct iio_dev *indio_dev)
 					     "Failed to read vbias pins\n");
 
 		for (i = 0; i < num_vbias_pins; i++) {
-			if (vbias_pins[i] >= AD4170_NUM_ANALOG_PINS)
+			if (vbias_pins[i] >= st->chip->num_analog_pins)
 				return dev_err_probe(dev, -EINVAL,
 						     "Invalid vbias pin %u\n",
 						     vbias_pins[i]);
@@ -2996,16 +3051,22 @@ static int ad4170_probe(struct spi_device *spi)
 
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

