Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606849;
	b=CLYXFFQPaDggeIphk6tmd1WOyG0XV+Oeh9LkrCiGasvcCVWGETH1rttuJyS4bxRwXEL+
	 B8HIXQ7YGjHPh86MxkRsgrgPyQYwGaYFZWvUaoIiZAKgQYOVM1k6fPo8U1iqjtQ4I6dXy
	 ++948++PzUj1CHcGSALEILGE2KTNTGcjEhI7hwn//t/RTaciLEqKeS/ZiL2gwyfjy9Cli
	 ATKVsh8+p/HGqrQJxtZ70Za4E3ExZ9tC2FRzmguarn1uSD/zQ3+B5ZGihtzd2j9fPQF6I
	 zmmqqoeE/rv61w+n33qBfSoRboEykTrz3AEZjqkHZpKGpvWualg51e/I7kjYzVzWg4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606849;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ADIRuleOP-NewSCL:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=C4M8ut3vYAnnfBtYv0KUUIYj+zlFaMaXh48ItSfhG1w=;
	b=q2/pjxac0OCBnV/ADR9FSqHOnBWjSaWV0wGbSzrUU93xmqLlnUn+n2otJYCWg1miwcVU
	 9WuqZeluqludcYDRxESvYCRcDak2bJSK4eLF0jxCgyWIWlhFNBuSrhWI+hvVz6Rak9szx
	 FhArOqv0VeJKOTcGRVjvcT5faLEc816RmeqFC9Ctz2Ny08sOIHzQT6omMcaIQUTsrGBOi
	 pe3XC1LEDm7Ai97/p7EmQkEOhtars6ZdQjIkqX0SdG/ZtXArX6S79vRxVPXAEWN/WMroT
	 ES7s1eLCk9Q5zKDeoWMhrxIv+Bnq8McHyQNjY9Bmp+KmHnbHKevUYsb4azMRce1QJ+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=gJMi1edn;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=RhHvnAor;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D0D607A918;
	Fri, 18 Dec 2026 15:14:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31D0D607A918
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=gJMi1edn;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=RhHvnAor
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEeuv91356050;
	Fri, 18 Dec 2026 10:14:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=C4M8ut3vYAnnfBtYv0KUUIYj+zlFaMaXh48ItSfhG1w=; b=gJMi1ed
	nVeDDMZiPqpZlyaCsty9vxuQ4htf5Ofak6brbVc4Nh4GR9FIWshuKEZykX460Wau
	LD78OSXxcIfdZN55k/yDjEB4u5o85h2fzcml7WLHpgxflawrQbVFW3IBcVtf/4xh
	hOu3aJ/1HjKbVQqdd48i7dTkUfThJW7tDM1M5qaOWzPoU9wW62f77qH1lm17lTed
	pibK4mgZofrZyLHjXHfaNuKNiEFIuWLP/66Y8hTLvOARM0Zje3JTajg+e0kz+a7q
	XhVrZLqnRW+Wed7LS/O6NxioQmYlzGr3bGVLplgI0hXFuN5xpginlSR5LgtngIrJ
	W41B1sEepzFQg0w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=C4M8u
	t3vYAnnfBtYv0KUUIYj+zlFaMaXh48ItSfhG1w=; b=RhHvnAorVQwC19sxZT2YN
	mzEtqMDapHBVv+AYadQ71CBZq66sohipPEnjv3FYIEbaK9ylweHw+/RLtcakqkgC
	r6bKBD6ywq3nRFK1UIQx/7MGQuGXk89SU/jvmzaPp71Eo1/OhVpZGS3vU1YtpeJB
	tci/SCD+XOjNdRIisHtRRKm7tQ0tdY+zZKc1HBtXE5hdndyf3gdk5gwKS96FadMX
	E1kRWJVGo6k76uttrqlOw4qBfcZA71lVavr2EN8GooEdinEAgaC93lTSq98cQt1n
	ySTpeRSFtEOQJskiq6cpXkM1UYANSm3Te3jVs05iLvvTzqlgCD0Y2SPL8fXhOftJ
	w==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jm9amhyff-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 10:13:59 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BIFDwwF032881
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 10:13:58 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by ASHBMBX9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 10:13:58 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Fri, 18 Dec 2026 10:13:58 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.192])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BIFDi3x011147;
	Fri, 18 Dec 2026 10:13:47 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Fri, 18 Dec 2026 16:10:33 +0100
Subject: [PATCH v3 13/21] iio: adc: ad4170-4: Restrict current sources and
 AC excitation to supported parts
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
Message-ID: <20261218-ad419x-release-v3-13-8c0cc98464b5@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797606622; l=3472;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=TBQUmIulLFrhjR3JndE8d+WCjzdlFlfGG5XVQYYKzbc=;
 b=eu4KDNh7BBv9RrCA2Bmfk8PsKMxELAMg+O+lBcoJx3MyZeXUNA5itY11KKE50Wbes6h7EX7Mv
 dd7xyMS06IRDlBDTPz1sF3UxiquqBbWbSt2Kz4r1a0p5DqVJlWaoQm5
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Authority-Analysis: v=2.4 cv=c5k+0h9l c=1 sm=1 tr=0 ts=6b254db8 cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=uXIjobp8t2wMuQ0fPvqm:22 a=gAnH3GRIAAAA:8
 a=oR3NRrtO5ajZSyHClg0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX3urVr7fqSpPn
 sgCzEmtLarOd2ysZkjIdoFBpwh+tFNylGmh4hM9OBtW07d3CHQT5z9yPVORcBvMI6V1ZkRIPzTH
 VJwnahAfonNm+RrsUrgZp3rz3UlEa7b4x8fCs2GQuwAFEx6Dr8fP
X-Proofpoint-ORIG-GUID: Xax37fG0eGOlNq9ApoajviKnsCbK6tRe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX2Hd0jwY2OT1s
 vNsm/e3/jcoM4ttr/kFHwPHX9w5SNo4W3M5Byl1k+5ZlGzq0FvVr5linpybYn9TUqtQ7RFzAfRd
 Ua94bHcFQUaqdL3hG9DmuSQLJJVQ+DElGl9+wUE2aO2CmibdSf1euLPU4jyY+U3IwP1yaSLVj9S
 Xa4uwrud3KELYDaxor2BjaEb++vQu1G1gRr09Z1Mmi9Gk8yjqddG5qtfmf1h0+HJGMgscMPX3gu
 qOj/Kh+AeeVDhXdbwkaYmQMNK2GULhYSMbXKyrmtbOHbbcjFH0YleHvOdRVTokYHmW+5rqHqR4A
 7683pq0fqL81mGusRLdK6SD3Gs4lSIPEywOVSQWpj8Gc8AcnG7LG/RQya7tcbWsq4DKftE+2l8H
 WCrzUMhs3a3kp3WW7LPZ0ipJ5ddp9JW+GAqbdZAREEM5hbTyXawwgFMLOvqovxesSDmGL1tMDBf
 bmdj4ojQ3Q03kYpBhpw==
X-Proofpoint-GUID: Xax37fG0eGOlNq9ApoajviKnsCbK6tRe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180060

The AD4190-4 and AD4195-4 have two excitation current sources instead
of four, and their CHOP_ADC field reserves the GPIO AC excitation codes
10 and 11. The driver allocates current sources across all channels
from four slots regardless of the device, so a third current-excited
channel programs the absent CURRENT_SOURCE2, and an AC-excited bridge
without excitation currents programs a reserved CHOP_ADC value.

Add the number of current sources and GPIO AC excitation support to
chip_info, bound the allocation by the former and reject the GPIO AC
excitation mode on devices without it.

Fixes: 6098df897d13 ("iio: adc: ad4170-4: Add support for weigh scale, thermocouple, and RTD sens")
Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 drivers/iio/adc/ad4170-4.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
index 7188850ab462..bd4f70cbf7cc 100644
--- a/drivers/iio/adc/ad4170-4.c
+++ b/drivers/iio/adc/ad4170-4.c
@@ -380,6 +380,8 @@ struct ad4170_chip_info {
 	const unsigned int *sinc5_filt_fs_tbl;
 	unsigned int sinc5_filt_fs_tbl_size;
 	unsigned int clock_div;
+	unsigned int num_current_src;
+	bool has_gpio_ac_excitation;
 };
 
 static const struct ad4170_chip_info ad4170_chip_info = {
@@ -387,6 +389,8 @@ static const struct ad4170_chip_info ad4170_chip_info = {
 	.sinc5_filt_fs_tbl = ad4170_sinc5_filt_fs_tbl,
 	.sinc5_filt_fs_tbl_size = ARRAY_SIZE(ad4170_sinc5_filt_fs_tbl),
 	.clock_div = 1,
+	.num_current_src = 4,
+	.has_gpio_ac_excitation = true,
 };
 
 static const struct ad4170_chip_info ad4190_chip_info = {
@@ -394,6 +398,7 @@ static const struct ad4170_chip_info ad4190_chip_info = {
 	.sinc5_filt_fs_tbl = ad4190_sinc5_filt_fs_tbl,
 	.sinc5_filt_fs_tbl_size = ARRAY_SIZE(ad4190_sinc5_filt_fs_tbl),
 	.clock_div = 2,
+	.num_current_src = 2,
 };
 
 static const struct ad4170_chip_info ad4195_chip_info = {
@@ -401,6 +406,7 @@ static const struct ad4170_chip_info ad4195_chip_info = {
 	.sinc5_filt_fs_tbl = ad4190_sinc5_filt_fs_tbl,
 	.sinc5_filt_fs_tbl_size = ARRAY_SIZE(ad4190_sinc5_filt_fs_tbl),
 	.clock_div = 2,
+	.num_current_src = 2,
 };
 
 /*
@@ -1935,11 +1941,11 @@ static int ad4170_setup_current_src(struct ad4170_state *st,
 		unsigned int pin = exc_pins[i];
 		unsigned int current_src = 0;
 
-		for (j = 0; j < AD4170_NUM_CURRENT_SRC; j++)
+		for (j = 0; j < st->chip->num_current_src; j++)
 			if (st->cur_src_pins[j] == AD4170_CURRENT_SRC_DISABLED)
 				break;
 
-		if (j == AD4170_NUM_CURRENT_SRC)
+		if (j == st->chip->num_current_src)
 			return dev_err_probe(&st->spi->dev, -EINVAL,
 					     "Too many excitation current sources\n");
 
@@ -2013,6 +2019,7 @@ static int ad4170_setup_bridge(struct ad4170_state *st,
 			       unsigned int *exc_curs, int num_exc_pins,
 			       bool ac_excited)
 {
+	struct device *dev = &st->spi->dev;
 	unsigned long gpio_mask;
 	unsigned int i;
 	int ret;
@@ -2028,6 +2035,10 @@ static int ad4170_setup_bridge(struct ad4170_state *st,
 							exc_curs, num_exc_pins,
 							ac_excited);
 
+	if (!st->chip->has_gpio_ac_excitation)
+		return dev_err_probe(dev, -EINVAL,
+				     "AC excitation through GPIOs not supported\n");
+
 	/*
 	 * Else, use predefined ACX1, ACX1 negated, ACX2, ACX2 negated signals
 	 * to AC excite the bridge. Those signals are output on GPIO2, GPIO0,

-- 
2.43.0

