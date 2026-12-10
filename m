Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918170;
	b=Mn6vfpuBRKfbaJsQjhj+P2rwZjpoNezbV3p6uJpoDWLY06i7QgXjnKPuznLv0tu+EMSX
	 evJ3XEE/QMVd65LqIBwL6B3SGK+Vnz4qZyTiUYZgzLm65/B70e04B2FUI4h6I3CUgMtq9
	 JxEq3+wxoMC8zcSNCH9OLtdKe1qQWHJ4+F5+NxUDCp8FSo5X4uq+MCeDGf/FbNM4agNP3
	 2DencQnLm/whgXovgBGuFG0ozi93Z+7rSGjn29bfMPt/qBljmrRglJyED6eJgRo8dUgpo
	 jWZNJrYJY5CTWxy7MV2Hk7hW3j/pSM80V3xnsyIUePykBAMtG8yPQ45vtquuHIFYWDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918170;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ADIRuleOP-NewSCL:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=C4M8ut3vYAnnfBtYv0KUUIYj+zlFaMaXh48ItSfhG1w=;
	b=AwCqzi3yfQA3iUGagr0Fox5Ndfmglc2OosBQdiCdrneyNM6hcXU01Csy+2X68MAaakA1
	 VIt1a29u23HZY07cY1bhB4WVBBsVjUBBwgLbS08CA+7VmzzY2iCYqCda9Hknngf9Z8Vhr
	 G1WIHLBS7lk2Oq+xaf1yYcuz9gkDz34hkmYfHIvsaXcgDaaPncL/9G/HfH0etv5wFzCaS
	 ugO05eekBBityy+2/VdOnflXdScS2P8ni7KJiol3gxtt88ddxxzM+DBgHbXqWvvm8AwV1
	 2DwbE1FbbndP407DjWQy1XeCFYr/8zcUguILIYHC1jxZoeioyMmXjgea/p5YxzCg+0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=uDsLaG+J;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=dpApr+b5;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70175606A31A;
	Thu, 10 Dec 2026 15:56:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70175606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=uDsLaG+J;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=dpApr+b5
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAE3xon071707;
	Thu, 10 Dec 2026 10:56:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=C4M8ut3vYAnnfBtYv0KUUIYj+zlFaMaXh48ItSfhG1w=; b=uDsLaG+
	Jb9ucWNJ7HzEPp2p1X9fIw/S4nCi4pie+f1s0Ynooonr/utB33Wfn8gVeDAA4ugW
	PxZfu2qIwDMrgk7wme2DC1LVtCpti8eoiB98cM3Y9dTIv1ehS7wixy2AvDgeyw8W
	H3DCnFGylyT0DxNBS3MVIEJ0SPCDzu9T0oeYb9vc3mZohqOuOvzjnoO56wdMqB9m
	2AH4E57V6o62+MAGzf/jW/oz+U+hwciIvKv8OYJ4lwDKtteaezbZzMUgNKJ23Iis
	t9tFjG0iTwfkR6YnnENhms15cw6ezu03c2yTzcaHlVmG5fzNmTHL3RZ+IN2SdcUj
	SV3HwKtSN+22jYg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=C4M8u
	t3vYAnnfBtYv0KUUIYj+zlFaMaXh48ItSfhG1w=; b=dpApr+b5KUeZuoI4Wv3Hy
	QeSC2GF4TlUvTOnLBiW4W1tjIdcwkYJj2dgbRH/W5dckFCD82b/Ew7z9IkkoqqCU
	FXryuRilvUERHfmp6vdqjm4267k1BN9sWWVeX/6u36A5gUkLm5ZttBqNt2QGooyk
	fBuSVXwXMz3V1KvnkjP669jKNIDbb/HmswgVQuzqZKTTNKrwctbUneaZgdr2QO5x
	jU40FUGWNDWppwY4B77Yj89rnEW2F4yF6SKL5z1D8DndnIYjD4Y4kMFI2PsE9nAQ
	ojU+chavkeTD7zIGNhIxWidE924fBsqEsvXO/70B0OESPqPlL2V5YPuZQuhDzn3t
	A==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jew8hje76-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 10:56:07 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6BAFu5Q5044360
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 10:56:06 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by ASHBMBX9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 10:56:05 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 10 Dec 2026 10:56:05 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.191])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BAFtqXT014089;
	Thu, 10 Dec 2026 10:55:54 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 10 Dec 2026 16:52:25 +0100
Subject: [PATCH v2 13/18] iio: adc: ad4170-4: Restrict current sources and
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
Message-ID: <20261210-ad419x-release-v2-13-f51041539ebe@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796917961; l=3472;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=TBQUmIulLFrhjR3JndE8d+WCjzdlFlfGG5XVQYYKzbc=;
 b=GclmwdVjYLnOOJmlifK3R6v8+wGbG+Np3k1+bjS8YVMZIUYGuo3vDAmiJ53Uoz6I/UtMwp4m8
 eYFzS29nQ88D6sQ6hL22Ik6AemQvMlVoqpqEEtXAfFROdGAcDDEv2Yf
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-GUID: r-Nw_b3gsk5AmqGhdzv0Yo9z7fspt2qO
X-Authority-Analysis: v=2.4 cv=e8GT2qp/ c=1 sm=1 tr=0 ts=6b1acb97 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=OmVn7CZJonkx5R5zMQLL:22 a=gAnH3GRIAAAA:8
 a=oR3NRrtO5ajZSyHClg0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX6oOmtnVPKnIw
 3roc2jl64+P+khk9/l5QFwaYB8IGyKDVDYdy75t43U2GV1Mft03T41fzZ8aIa6W7tMyYA+bu8UO
 6EYJ5Zo3OUknp32S6MPtiOn2y2t2B40N2JMYuoTQgLmjmhf4qNcQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfXy7IFdY5vrINp
 F0++0qkeQbB2CCcbq6r6Hrfa9AYlii5YrQYAfCAshzE1OnHiu1oYtnQXSZsgeN1xSS/2DcoWZB0
 kS7fOkviOs7+XcVQsZfCzl5a5MZ9RPMovQxXAX1adPLnWlHBjLZYWd6/F9Vyxgn0PaIk2luohM7
 3UbrPyty5jFPAbVc00LJX33jPwwYzGwbaAXqzE8xLa5vN5jNdU2OrGjroup90G+znc3RZnrJttW
 ueiY/jwWRBJ3c9TKM/FbTtnbYjUdKuWfZC1c0pKc7vSai1KRh5UTk14oKgYWa1tKyu8fcw7Te9c
 /xDOJgQ21BxeUGFsJ3hJBpH3TKvllDDCeh0X9Upv3v8OkOOmDDIlqYAOxvJJidtWGlhVw/IPzKl
 NlgfaEld00OIStB16XJuNk5e/vWKeA==
X-Proofpoint-ORIG-GUID: r-Nw_b3gsk5AmqGhdzv0Yo9z7fspt2qO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 bulkscore=0 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100063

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

