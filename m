Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606765;
	b=j+AuOR+T9S3FkERzYM+CC19z4ZGN98TMfK/CFHetwYaWKKaWLPFyQZ2Yoyv4TygQ85Ix
	 Zq/4GazLL3Wg8Yixke2tovEdjkNSINsjwTaObIJRjqWkU6ljqiPVgvoT3sjkm6lcngKpN
	 v8RTUacNafYeS2vygim0akFMTAWeAL/19MJEUoMpV6HCBeXwSFQ4uwrxAHZbdTo07pNXP
	 7Q2PSzoE/XDhSGDNVYoRL3CrOcEYeZ0Sp62Xyl8z6jQNUlohY6RN1HONG8f+JlRsZR14f
	 kOK22zoCjig9FJGWqhkyA2Ed+KYCypoDKmJyqKOJVM79xE8Hvx5e6T6/O6UMWtACKqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606765;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-ADIRuleOP-NewSCL:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Mx/B9Yb9Qy6UsFotwRElSMPHuVFbUEV1oVXRXxeiAWY=;
	b=rxeu20xGMyENzOYvX5lEN4lrJEYOhi+6gH1JvX3ypLxh1gN5gII8F5l1JOihL5t1ZqTD
	 ZLklP/HT95sCbbf1q8KcVHt1534Ee3e0wRVFezzOzDsBhzttF8KZvQkVkxO5CzE4wmjF1
	 Vcnqz9DpvduQMJOpeIm3HPCNtePqbNJzR98av7zAcuNhjH7udhRhDt9zviSV6Tw3cC3gh
	 6X3f7AwlgPjjeKqHLFIFnEPRLwx0p3rCuATQXfnIzrKnCGCQ2fX/xrTgrfCyWGdK1iwMA
	 ere244SvTVrc7INMqnfBsrz2LAtpvdCe9D9kDBnI4Kqn3F+xw+7fNRRlMQle/pN+rVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=rmAYOsw9;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=KaPNQ8WL;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E5E260A260B;
	Fri, 18 Dec 2026 15:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E5E260A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=rmAYOsw9;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=KaPNQ8WL
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEetpM1355875;
	Fri, 18 Dec 2026 10:12:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=Mx/B9Yb9Qy6UsFotwRElSMPHuVFbUEV1oVXRXxeiAWY=; b=rmAYOsw
	90L7ZRzaGd0GG5PRl2lmEtEwy+AwsUrEjiMoU491rFfSn0PAbuG9C4nIAcesukmX
	aSbSZDJKAYsna+qBrY7hRN+WwPkFEY4lIdwhtKUvuexVG4ubqHHXLixXykO+56sT
	uSuBzmtDdb8NboihkJwibvolMNuexvcSJzlNO/Z0AYvlHNRhgEzrGhYE6th5+GMq
	+zdV1bz3idla+LZ5O3Iy1uvDgGQqVUclHjTAjaGjsWM6FXbOPbjocnESoS/eq8yA
	dcd3SynDhMWn3sh30E3xJXucC+Jhq6R622oAAFFduAf95ea/n2+JkkEDei71hYJt
	inJM24BXaMSlxUw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=Mx/B9
	Yb9Qy6UsFotwRElSMPHuVFbUEV1oVXRXxeiAWY=; b=KaPNQ8WLfaJAsKdKtpQBZ
	Jk5851Tklfy7OP3cJrlolkZgeuZXp5aL3E8V0EbMPS4aneqzFeJ+GzkyuqOc0yio
	HsCr0P6CKuo7xhsDSRAzvL87kyfAkmriBHg/65KgLVlH0Lz6sxPL27ZQ7QaUGSCZ
	tf33UaYZ4/VpTOQ5RfB9rMP46w/u66UohPBRrePlEirV7fvBcD1wrPYGtAlKLGYw
	BmdJZuZ5uGriU7gK3cEaDhx4GsjEXCvsjvbl28JXD/cicQvuO+b3zeiCA2KZVnqb
	51kfHyuAzQqQTP4CLAcSSJDqxDLL2wtAIA9dv9FPjZp5N3G1fPovfNAXgOAKW++n
	w==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jm9amhy3r-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 10:12:14 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BIFCD39032755
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 10:12:13 -0500
Received: from ASHBCASHYB5.ad.analog.com (10.64.17.133) by
 ASHBMBX9.ad.analog.com (10.64.17.10) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 10:12:13 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by
 ASHBCASHYB5.ad.analog.com (10.64.17.133) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 10:12:13 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Fri, 18 Dec 2026 10:12:13 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.192])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BIFBwNs011108;
	Fri, 18 Dec 2026 10:12:01 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Fri, 18 Dec 2026 16:10:26 +0100
Subject: [PATCH v3 06/21] iio: adc: ad4170-4: Fix voltage bias programming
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
Content-Transfer-Encoding: 8bit
Message-ID: <20261218-ad419x-release-v3-6-8c0cc98464b5@analog.com>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
In-Reply-To: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797606622; l=4372;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=g/84AnyuplXFJNpkXI8T6qoSSZFK3zHzX69DzN1USgA=;
 b=ms7SvUECwPytnVRoVGYleW1v4kPxcLgyqqfz1hamis5CQa0acf+PEAUSff0kZ4Ny5uEFd9FYP
 S6Qbr7kLAZFB5Nw6UXE78JQPOQ9um4E1qcPUPBLddnfK8rzgj8dtRuS
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Authority-Analysis: v=2.4 cv=c5k+0h9l c=1 sm=1 tr=0 ts=6b254d4e cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=uXIjobp8t2wMuQ0fPvqm:22 a=gAnH3GRIAAAA:8
 a=yIu8qQKE3-YXA84DV6AA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX2+8Dpzrvkc2S
 TjFEq3WI9sU1kIdUSBaRnWyneaJX5ZuGSaK8xyL173JmsmQb9tEP2HUIZeCo+kbjSDeh6bHWSWR
 9OTWuBZxgQidE9jRtgw0UgI5g8xIv6XpiM2DCFblb08lmEsZVM/6
X-Proofpoint-ORIG-GUID: Pwg7zufF4_fl68rsFiXU-UivEIEyjr_2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfXy9KDhTLvPzcn
 d/swPJ/qykHFUzx4TYf1afm7TNO3kxp5nFPddFDpMNqbAic57XHLdd0v5Q51KKSa6RU3suLT3BC
 Z9c4RZVw217WawUGQ1OB5gNhjdUrsr9GL+6c+pkaP1SCmgttxXjf0IlVlbWgSJskt+Ulg6X44Nc
 ji7Vu4do+2RwSGQ97qRsySPImT+yXPuO/DX0mGGXI8CdHyDc/Zk6+H158MYNTRpq0Z3YjSdX7z7
 vMTCZDKU5U4i95o0FcdmL4nLnvIh6djYm6PlSvWMhCXeA14fEHk6TSyiHjcU1pEU1A0rTLjAQdB
 L4d76jg2j3GPQGm0DjlZ8dvKjI6UfDXX2MPOruWM6i43YYjUSuLJm4bwmCfIcKmsnlNpr3zRAvm
 GxfF7M0LHN6vBG4gNg9MlcG8iaBJchGZUMqLKiYhyoBx+mU83Xc11XrW/6/YCPVtGnOiKstGtrn
 kCHJzD8z4vKKqwfaDMQ==
X-Proofpoint-GUID: Pwg7zufF4_fl68rsFiXU-UivEIEyjr_2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180060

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

Fixes: 6098df897d13 ("iio: adc: ad4170-4: Add support for weigh scale, thermocouple, and RTD sens")
Reviewed-by: Nuno Sá <nuno.sa@analog.com>
Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---

AI assistance was used to identify and correct the split-supply offset calculation.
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

