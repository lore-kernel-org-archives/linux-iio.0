Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918071;
	b=wdnMcjQgM1G9NrOa1t3Fb3MoBro/31f/V63O2/ukd7d1FRvFwqCIPBtrFUAWBABbZqEg
	 w4ROak9cH1Htt/YUQYkO2Fo4S4FzpZMcOxx9jwPLxTHh0RFBgsZ/rtH5kh3gnGhsfnT/O
	 7BrSJDz7eoa+BTbxrmsxE/xZUCJknzGO160/7MEYC0XQY5qjD1FmNf//8pkHzmNyDtJ1X
	 CI+XdezFPpNvI6bTZAlMx9pxU9rOLxaawcate8CKvKXNm4aoFLn5yTG7gQyejjsHEiskb
	 rRY5vOBDG4ZiACdXEr8yyKmwSiGsCAsMZZ0WYynaNJGbn1yS095Cxbl1Vxjnc5GeVIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918071;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ADIRuleOP-NewSCL:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HLmkcN8T1ehywmoDzcJkFYxj/HzzS6LoxHV17yOGJRY=;
	b=iiz7vRRaNy9TnvgAf+hO8ypGK5UQWvleVfj6IkMmp76A6XD3l+B6/fnTuxTmda0s+8ix
	 0OEQTnHOFRIQvsrsSS7FWWwQYd2XBb34tx5mp2mUuRG7UEAMuxsWSkucLIH/lr6BIXQnW
	 cZWvIUgL20yuSCBKDn1/BuYnohOJnFlWGdlGlEXW/SyLp/9M8xeSzA1doXtuvufPAG84j
	 r+0gVyoMlXr6NyaVr8tUM8qpPHNjjQwyuVCA4N6r1t4kCzjcGvP+sYsweGAXHzGSZTB5+
	 F0L4XyPHxAal+9JPRLBjUp7uKq7T2/B9MdK+00iVMJPSeXHlpDBT4SZHD7N4ZjCDpNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=GOc1+xLI;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=JQsjiKo2;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1207A606A335;
	Thu, 10 Dec 2026 15:54:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1207A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=GOc1+xLI;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=JQsjiKo2
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAE3xoY071707;
	Thu, 10 Dec 2026 10:54:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=HLmkcN8T1ehywmoDzcJkFYxj/HzzS6LoxHV17yOGJRY=; b=GOc1+xL
	IUEtErrWmfNrGKv2wiT1U4vgM4AYGKaKJQmJB7afVz8shWFDwM35YyvnG3c85TJw
	0o5AIxAQJ7loy1mZPtxNxlOucUlkZOZvyg3qUfvPnHhvY/KkxgbmARrDP8Aedpoc
	cIRxtZ4U1tsE6L98AfOycmeTa/s1tAg0utkgWzbFRMps/MbbX/3rxafBhcjc28lT
	HofT7q/dxrUYnJkV+xcQn23hSNRSR7A5NvdQQCj2hTuxGWLWZLoPeEw4gcKJ6AHN
	lBa/KXdzKqM4a++tHuDvHDDycO/aMDKaMKGjAdKf4p8CNfMNu8PhvwdpWwC3gOds
	zfckq5lomi1rH7Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=HLmkc
	N8T1ehywmoDzcJkFYxj/HzzS6LoxHV17yOGJRY=; b=JQsjiKo2ueMXuWIJRaIUT
	HJAgadVzkKPMKu+OtFkk/y72ppcUyPol6XrqeoSDQhp6FciDLXQ9HPfeAxQEaXpA
	wlQJ6ofoOhjjvJH7dlGJYig18+YlhW7QZYZYPZcx/6ies3G16t4+YDeA65Gzegin
	wLP8iRd7SmnSePJQUh+qSm5ugm9UcvMNQoUArN2CI7Qngo9GK2Z+JrxnwRkhrz65
	JWqLt0AufCdUUgwAoPhc9AehwN7yfFV91TVTlOB7OABGJC+oFZ9sFht3SMlERFWE
	s+2piQIg9Y6gBCOnff0TXU0oA7sAkVoQDg8AaXWDFTEFgiDLvi4p+ypLSPvcDx9I
	g==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jew8hje0d-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 10:54:27 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6BAFsQpQ044197
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 10:54:26 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by ASHBMBX8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 10:54:26 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 10 Dec 2026 10:54:25 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.191])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BAFsCHE014018;
	Thu, 10 Dec 2026 10:54:15 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 10 Dec 2026 16:52:18 +0100
Subject: [PATCH v2 06/18] iio: adc: ad4170-4: Fix voltage bias programming
 and offset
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
Message-ID: <20261210-ad419x-release-v2-6-f51041539ebe@analog.com>
References: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
In-Reply-To: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796917961; l=4308;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=83nib32F7GV7sQ+HWX5QlcOl01FDOZ2cY5jZXwD34uk=;
 b=dPjox7kP/vv/hsB6a+xTG2VKZNI2QIsWWS7o2RVPiz4pphf7zljabrKXN+U61s7LwNB9dj6Sy
 WTLiUl9NlovBlkeF4rG8tD1jAuA8e9UK6Bynv1CpkuynieqgU1oi80r
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-GUID: KDEapotkVgq6Xea0n7Pr0a4Y5Cx8CvIZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX7CHlg7L/D4XE
 YNq5xDvEk+ASBAkwtueZrB13iEp5XGSZndG822neTbFu80jWMV5/RoyGb189Gf04tDgWADc0dtc
 x5pK/TU76bd53VmM8jg234Nqb8Z3I8PmEQ+3Q1CCm/qo74nVA1UBEjkJj6A+mUYQSq6pSbgShDR
 umi+eTsB/sK138+MzUrOCBaIx2MHR53vXw3NO8wtKw3VAzSD+/hQqbgHaZr0sRXzzZm75QZZfgm
 C8HiJqybpx6QnrTC50WQ0FAaEV6rn44CzwzL8wjXw9zXQ+Tzw3xOBL2k1ovivzeyxzHL8G/Y+p3
 yRK86CkjLQgpZB/UBkjuHxLHmr6mG5WeN2qWNc3dZT/kCErGnKqEsLV4fPQbcu3eZOxgbTzL7+x
 5LRWjPzFohgGPzsc+Vvju3quI4an1dclt7t8JiGr3bKYTa0TefDeT14C8V83utZJQN+RC2+Uz7s
 bkWsNcZ0YFt2X6gjNXA==
X-Authority-Analysis: v=2.4 cv=e8GT2qp/ c=1 sm=1 tr=0 ts=6b1acb33 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=OmVn7CZJonkx5R5zMQLL:22 a=gAnH3GRIAAAA:8
 a=yIu8qQKE3-YXA84DV6AA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX/aXQfF2qOTG3
 O1kmDJpWUpaP1amVqSm4ZcUcr9hRFfVYRFOl56SzDMsWa/DLZSAiHJ9LoPE51TWOtanfRvi+Eg7
 C48CnIvlZdb1QGlcqsj3jTGufQrFgEcwYGIPePmtDJ4lgB3ExpUK
X-Proofpoint-ORIG-GUID: KDEapotkVgq6Xea0n7Pr0a4Y5Cx8CvIZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100063

A bipolar voltage channel with diff-channels = <0 1> measures AIN0
relative to AIN1. For a floating source, setting adi,vbias-pins = <1>
on the ADC node holds AIN1 at mid-supply and gives the source a DC
reference. With AVDD at 5 V and AVSS at 0 V, AIN1 is biased to 2.5 V.

The adi,vbias-pins are recorded in pins_fn[] when parsing the firmware,
but V_BIAS is only written while setting up a thermocouple with
excitation properties. The bias is therefore never applied for other
channels, each thermocouple write replaces the whole register so a
later channel clears the bias of an earlier one, and a write failure is
logged and then discarded.

VBIAS is (AVDD + AVSS) / 2. The driver stores AVSS as a negative
voltage on split supplies, so subtracting it gives half the supply
span. With +/-2.5 V supplies, the driver uses 2.5 V for a pin biased
at 0 V and calculates an incorrect IIO offset.

Program V_BIAS once with all the listed pins after parsing them, and
fail probe if the write fails. Calculate the bias voltage for the
IIO offset using the signed supply midpoint.

The split-supply offset bug was identified and corrected with Codex.

Fixes: 6098df897d13 ("iio: adc: ad4170-4: Add support for weigh scale, thermocouple, and RTD sens")
Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 drivers/iio/adc/ad4170-4.c | 32 +++++++++++---------------------
 1 file changed, 11 insertions(+), 21 deletions(-)

diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
index 9bad480e69d7..f36d4bc2af29 100644
--- a/drivers/iio/adc/ad4170-4.c
+++ b/drivers/iio/adc/ad4170-4.c
@@ -977,17 +977,11 @@ static int ad4170_get_ain_voltage_uv(struct ad4170_state *st, int ain_n,
 	int v_diff;
 
 	*ain_voltage = 0;
-	/*
-	 * The voltage bias (vbias) sets the common-mode voltage of the channel
-	 * to (AVDD + AVSS)/2. If provided, AVSS supply provides the magnitude
-	 * (absolute value) of the negative voltage supplied to the AVSS pin.
-	 * So, we do AVDD - AVSS to compute the DC voltage generated by the bias
-	 * voltage generator.
-	 */
+	/* VBIAS is the midpoint between AVDD and the signed AVSS. */
 	if (ain_n < AD4170_NUM_ANALOG_PINS &&
 	    st->pins_fn[ain_n] & AD4170_PIN_VBIAS) {
-		int v_diff = st->vrefs_uv[AD4170_AVDD_SUP] - st->vrefs_uv[AD4170_AVSS_SUP];
-		*ain_voltage = v_diff / 2;
+		*ain_voltage = (st->vrefs_uv[AD4170_AVDD_SUP] +
+				st->vrefs_uv[AD4170_AVSS_SUP]) / 2;
 		return 0;
 	}
 
@@ -2114,9 +2108,9 @@ static int ad4170_parse_external_sensor(struct ad4170_state *st,
 					struct iio_chan_spec *chan,
 					unsigned int s_type)
 {
-	unsigned int num_exc_pins, reg_val;
-	struct device *dev = &st->spi->dev;
 	u32 pins[2], exc_pins[4], exc_curs[4];
+	struct device *dev = &st->spi->dev;
+	unsigned int num_exc_pins;
 	bool ac_excited;
 	int ret;
 
@@ -2144,15 +2138,6 @@ static int ad4170_parse_external_sensor(struct ad4170_state *st,
 
 	ac_excited = fwnode_property_read_bool(child, "adi,excitation-ac");
 
-	if (s_type == AD4170_THERMOCOUPLE_SENSOR) {
-		if (chan->channel2 < AD4170_NUM_ANALOG_PINS &&
-		    st->pins_fn[chan->channel2] & AD4170_PIN_VBIAS) {
-			reg_val = BIT(chan->channel2);
-			ret = regmap_write(st->regmap, AD4170_V_BIAS_REG, reg_val);
-			if (ret)
-				dev_err_probe(dev, ret, "Failed to set vbias\n");
-		}
-	}
 	if (s_type == AD4170_WEIGH_SCALE_SENSOR)
 		ret = ad4170_setup_bridge(st, child, setup, exc_pins, exc_curs,
 					  num_exc_pins, ac_excited);
@@ -2520,8 +2505,8 @@ static int ad4170_parse_firmware(struct iio_dev *indio_dev)
 {
 	unsigned int vbias_pins[AD4170_MAX_ANALOG_PINS];
 	struct ad4170_state *st = iio_priv(indio_dev);
+	unsigned int num_vbias_pins, vbias_mask = 0;
 	struct device *dev = &st->spi->dev;
-	unsigned int num_vbias_pins;
 	int reg_data, ret;
 	u32 int_pin_sel;
 	unsigned int i;
@@ -2577,7 +2562,12 @@ static int ad4170_parse_firmware(struct iio_dev *indio_dev)
 						     vbias_pins[i]);
 
 			st->pins_fn[vbias_pins[i]] |= AD4170_PIN_VBIAS;
+			vbias_mask |= BIT(vbias_pins[i]);
 		}
+
+		ret = regmap_write(st->regmap, AD4170_V_BIAS_REG, vbias_mask);
+		if (ret)
+			return dev_err_probe(dev, ret, "Failed to set vbias\n");
 	}
 
 	ret = ad4170_parse_channels(indio_dev);

-- 
2.43.0

