Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607052;
	b=RzdQ0auN8FGWU3Ho+7IVQIDgGM18zCFCOZAld9Y/S0YfjAnlwqDxx2BD43w+w7YVNtK6
	 6DRBKcw/ssfes8/DSmHLnktQOZeFV7vPNbk8b5sZGDavE5uUnrfKSE4v5Py8vXKJQ5TW9
	 b++IPBblVeKlpNSkmfkbQ0egNPb9qFQ5mSru2WTLF7m5OcPXYc5kaBpcBumg1Ox6PfcPE
	 5d3ZFzt2+JtMwWSCc0gRfJSiJpqXkuT01vq0c/ELFdr9EfgikJOewHQ9A3fTTCe20WPvy
	 u5LpT6r9440gz+U8kF5n+uNOwdhbWXIChgZjhhZ1L8kDxlPc5TTfP1AujzdA75Qg8yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607052;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ADIRuleOP-NewSCL:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vVpyUT4bag5CFIGFy6jWIpjh6fQtwc3FKYz1a4MZ38M=;
	b=Xexkwww62x/4Ou+ttRAIZR2iCYVlyciji0hpfHEEk0ooyRtx+u0L6j4A6jVwq2k8rwjx
	 +gQXUiPV95LKJaZeb712c69+3eaTGr6DfcAI5zxwM2uAtjFZmSI2ubWCJdajTTR+V8H7W
	 x/mjeUaxUsIn/Ac3lMqU7FUv2xmnYLyqShmHT1PRm7t+gbQ4Wh8XVEYJo762zSLIwcMU/
	 +EI8D4PtID7mBjG0X7h5ZL0oTBscSihsVKwJcTyJImlECerjxHMQ54ZVN1odFIar02fT/
	 z5SsqsYqaYmJhfJJ3C7JdM0h56EXtmegPVhA7AQ0Iv6dahn8glA3sNIj1i4KII9Px4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=qb5mz1kN;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Y6mWh8vq;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B53AD606A6A2;
	Fri, 18 Dec 2026 15:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B53AD606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=qb5mz1kN;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Y6mWh8vq
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEeuak1355999;
	Fri, 18 Dec 2026 10:17:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=vVpyUT4bag5CFIGFy6jWIpjh6fQtwc3FKYz1a4MZ38M=; b=qb5mz1k
	N2KUiuYAIl1xRSuDdJEtQ5CRrk9LMg9hr3iLhEX0ijq6DtAyt3xhLQsjw+aCjhbO
	ANW+HOVEAIaYJaqLiBrnhNsM8cvLMQiOmYglXwqUn6U4K0qZexnuHjdPh2sEJIEO
	Fz8ktPj074p1MUAvn4tWvzqreT7Fw4yNiF0p0zXOPtX+l3arm/t8msNlA5nAWaeL
	O54wZN4ktZmTHz+Xz3KBFZ41Mbup9aGOqZd03263vsoVSmw2zq+OeBbrDWbDNtiK
	A2CsUC1OvIJjOGFGv9nEUAtnj3oQ4Fak1uXPq7m6A+wfbSBhxSWwQY5dmekcDBqJ
	36Qg+jrsC9IzQ0g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=vVpyU
	T4bag5CFIGFy6jWIpjh6fQtwc3FKYz1a4MZ38M=; b=Y6mWh8vqN0mFOkOql+iaS
	OgQmjrY6PnoL5igpaAwNX3mhla9XR43zkVsSOb3w7p67Ms8eKy5bq/g3RtAr3uTA
	Q+PwoN1VjK6RrhXLXHoM6w2tunNdrL1xlgi9XolhiKlSw5ADcCYjo+tLapcmoh3M
	F1+gy/7PcXNRQZe8xYTYIpU8BQw8lDy6EUrA8QvTsomk6nXGdAaTqjo7yBit4bCN
	MCboL3nCnxGGSLgNFLMJQqDCcwxr0259YrS2umYEYGaWbZmZMxbbMGBJnjSorQzE
	qVq9dN07p/HC6RB5V68I1iuboMxpTTBBZfVsyvdIrNWbuviS54EUZBg7nv/dfUSw
	Q==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jm9amj00y-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 10:17:27 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6BIFHPDB043302
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 10:17:26 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by ASHBMBX8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 10:16:24 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Fri, 18 Dec 2026 10:16:23 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.192])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BIFG3um011225;
	Fri, 18 Dec 2026 10:16:06 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Fri, 18 Dec 2026 16:10:40 +0100
Subject: [PATCH v3 20/21] iio: adc: ad4170-4: Prepare for per-device analog
 input layouts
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
Message-ID: <20261218-ad419x-release-v3-20-8c0cc98464b5@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797606622; l=7975;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=PAKGwZEYnhUzAHXIpPMc4ZQyJSX+6yY0PLGpR66JQYw=;
 b=bel+wqtcbaq30oF8RFDkQfCDt1wVUukH8i3gh5cEkMAd3VckFUbP0E4z88m8srWIGsBEQXtQz
 0DVnsfDpNGlD3xCVElYf5K5AH9yma86UlaECsm7gkEqH9ot8TbywCCY
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Authority-Analysis: v=2.4 cv=c5k+0h9l c=1 sm=1 tr=0 ts=6b254e87 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=uXIjobp8t2wMuQ0fPvqm:22 a=gAnH3GRIAAAA:8
 a=n0eVQlgyqh4qke3dikwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX7zJ66g5S3O41
 Di6ZhPVbtKkwzTNe76rbY9J1JBj35qzwcgJfWZZZYbk1LUlz7/4KoENi4ketVb4E6E/OdQhNHiV
 3LRgwedye6cMTXX3sbJc8ep0ICTsYz9cu8ZKO7UVPmQcUqIq/8Gs
X-Proofpoint-ORIG-GUID: lweRCJSqBHpaojdU03xngGMmrHJwyoJ9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfXx0dF53rKc+EP
 eWPxOlBVZC5Sk/cTtpBMfzUleaI/09Q31f9me5aBlFvHKsFSHUmXo0ZqGxTd02XTh+r6LQAv+pF
 1IDQjLTQVsb5hdEaX/vBE06280WLoVa9rKSed/vcu044BBWNNfysDFHrs8D+Rzj5Y1YLljI033f
 3RtZVkxKMP9upRZTDTpu7kWKx5lXHkZU/T7NlC3ZLl3q/v54zCKfdoWlH5zQOsxJGVb354NU8T6
 2ocq2HWB+14yLhZNtzlucG6hCt21dFpUpmFkATRqfjP0OLz1hekEfFEzSm6MdF7YejC6tPqa6EC
 uKOzyCFUwUnVS2uwhbUJT5gzWVFohLgKMyLohk22KyO8ra+ZbEQVFk6kREaFG9/K2BZrhY7IrcK
 SEq6UPb3SnPIjnP+0SN4WB74J1Rygc+j23FqL7SSvmALkqQDuHZA580ecHxUn/GhZV+fM92/4V7
 T5zhZ28ln+Hgow7XLnA==
X-Proofpoint-GUID: lweRCJSqBHpaojdU03xngGMmrHJwyoJ9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180060

Move the number of analog input pins into chip_info and use it to
validate channel inputs, excitation outputs and voltage bias pins.
Size the pin tracking and voltage bias arrays for up to 16 ordinary
analog inputs.

Track AINCOM separately and make its availability a per-device
property. Keep all existing parts at nine analog inputs with AINCOM
disabled, preserving their pin validation behavior.

Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 drivers/iio/adc/ad4170-4.c | 55 +++++++++++++++++++++++++++++++++-------------
 1 file changed, 40 insertions(+), 15 deletions(-)

diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
index 7c4a0c40fb61..3c3674260d19 100644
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
 
@@ -372,6 +374,7 @@ static const struct ad4170_chip_info ad4170_chip_info = {
 	.name = "ad4170-4",
 	.sinc5_filt_fs_tbl = ad4170_sinc5_filt_fs_tbl,
 	.sinc5_filt_fs_tbl_size = ARRAY_SIZE(ad4170_sinc5_filt_fs_tbl),
+	.num_analog_pins = 9,
 	.clock_div = 1,
 	.num_current_src = 4,
 	.has_gpio_ac_excitation = true,
@@ -381,6 +384,7 @@ static const struct ad4170_chip_info ad4190_chip_info = {
 	.name = "ad4190-4",
 	.sinc5_filt_fs_tbl = ad4190_sinc5_filt_fs_tbl,
 	.sinc5_filt_fs_tbl_size = ARRAY_SIZE(ad4190_sinc5_filt_fs_tbl),
+	.num_analog_pins = 9,
 	.clock_div = 2,
 	.num_current_src = 2,
 };
@@ -389,6 +393,7 @@ static const struct ad4170_chip_info ad4195_chip_info = {
 	.name = "ad4195-4",
 	.sinc5_filt_fs_tbl = ad4190_sinc5_filt_fs_tbl,
 	.sinc5_filt_fs_tbl_size = ARRAY_SIZE(ad4190_sinc5_filt_fs_tbl),
+	.num_analog_pins = 9,
 	.clock_div = 2,
 	.num_current_src = 2,
 };
@@ -458,7 +463,8 @@ struct ad4170_state {
 	struct iio_trigger *trig;
 	struct clk_hw int_clk_hw;
 	unsigned int clock_ctrl;
-	unsigned int pins_fn[AD4170_NUM_ANALOG_PINS];
+	unsigned int pins_fn[AD4170_MAX_ANALOG_PINS];
+	unsigned int aincom_fn;
 	int gpio_fn[AD4170_NUM_GPIO_PINS];
 	unsigned int cur_src_pins[AD4170_NUM_CURRENT_SRC];
 	struct gpio_chip gpiochip;
@@ -970,9 +976,9 @@ static const struct iio_chan_spec ad4170_temp_channel_template = {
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
@@ -982,7 +988,7 @@ static int ad4170_get_ain_voltage_uv(struct ad4170_state *st, int ain_n,
 
 	*ain_voltage = 0;
 	/* VBIAS is the midpoint between AVDD and the signed AVSS. */
-	if (ain_n < AD4170_NUM_ANALOG_PINS &&
+	if (ain_n < st->chip->num_analog_pins &&
 	    st->pins_fn[ain_n] & AD4170_PIN_VBIAS) {
 		*ain_voltage = (st->vrefs_uv[AD4170_AVDD_SUP] +
 				st->vrefs_uv[AD4170_AVSS_SUP]) / 2;
@@ -1045,7 +1051,7 @@ static int ad4170_get_ain_voltage_uv(struct ad4170_state *st, int ain_n,
 
 static int ad4170_validate_analog_input(struct ad4170_state *st, int pin)
 {
-	if (pin <= AD4170_MAX_ANALOG_PINS) {
+	if (pin < st->chip->num_analog_pins) {
 		if (st->pins_fn[pin] & AD4170_PIN_CURRENT_OUT)
 			return dev_err_probe(&st->spi->dev, -EINVAL,
 					     "Pin %d already used with fn %u.\n",
@@ -1058,15 +1064,27 @@ static int ad4170_validate_analog_input(struct ad4170_state *st, int pin)
 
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
 
@@ -1803,7 +1821,7 @@ static int ad4170_validate_excitation_pin(struct ad4170_state *st, u32 pin)
 	struct device *dev = &st->spi->dev;
 
 	/* Check the pin number is valid and the pin is available */
-	if (pin <= AD4170_MAX_ANALOG_PINS) {
+	if (pin < st->chip->num_analog_pins) {
 		if (st->pins_fn[pin] != AD4170_PIN_UNASSIGNED)
 			return dev_err_probe(dev, -EINVAL,
 					     "Pin %u already used with fn %u\n",
@@ -1820,6 +1838,13 @@ static int ad4170_validate_excitation_pin(struct ad4170_state *st, u32 pin)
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
@@ -2515,7 +2540,7 @@ static int ad4170_clock_select(struct iio_dev *indio_dev)
 
 static int ad4170_parse_firmware(struct iio_dev *indio_dev)
 {
-	unsigned int vbias_pins[AD4170_NUM_ANALOG_PINS];
+	unsigned int vbias_pins[AD4170_MAX_ANALOG_PINS];
 	struct ad4170_state *st = iio_priv(indio_dev);
 	unsigned int num_vbias_pins, vbias_mask = 0;
 	struct device *dev = &st->spi->dev;
@@ -2554,7 +2579,7 @@ static int ad4170_parse_firmware(struct iio_dev *indio_dev)
 
 	ret = device_property_count_u32(dev, "adi,vbias-pins");
 	if (ret > 0) {
-		if (ret > ARRAY_SIZE(vbias_pins))
+		if (ret > st->chip->num_analog_pins)
 			return dev_err_probe(dev, -EINVAL,
 					     "Too many vbias pins %u\n", ret);
 
@@ -2568,7 +2593,7 @@ static int ad4170_parse_firmware(struct iio_dev *indio_dev)
 					     "Failed to read vbias pins\n");
 
 		for (i = 0; i < num_vbias_pins; i++) {
-			if (vbias_pins[i] >= AD4170_NUM_ANALOG_PINS)
+			if (vbias_pins[i] >= st->chip->num_analog_pins)
 				return dev_err_probe(dev, -EINVAL,
 						     "Invalid vbias pin %u\n",
 						     vbias_pins[i]);

-- 
2.43.0

