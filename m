Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311247;
	b=1WU15boDruVGkkAUbcbZNh7bqJdhffjBeVTeXxET/thDX+jdT8LGvpQ95/yG1d/x3SR3
	 c7aaMK5t7V2mJzPNLHzlHSNQluTsNpX2jcRjm02N2Jqye4Nf/m3oQTeiH8YojmQlHOtzH
	 E7yW+zgS3+6Ns52zy3UCJnbiaX6q7ClADFXW3SnTeYCaaHmV9pXQzpfsAvvo4w9qnT7tz
	 BO2CMhcZJtZ5sPLj0NEdjbPCSlZxfDQfT8DB7VvVZN93tH+WCb68BAFGLv5SySyJM9+Fi
	 XqfSQygoarjBbUzjAlSZq33mM/DWCHM1+XWMcEzwsLZ6kl/eaxlma4NaniLmB/8p6eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311247;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-ADIRuleOP-NewSCL:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tQ+0sz5I1VRgHvtqkF+8Y40kiPoa/a24vN3dHMbTZDc=;
	b=ItL0bORwIHNYhbivkmas2UWXjJqdr25aWTBzCUiYVjpONOfC2AueXrfgNDFHPjErLdnX
	 1E1s2PpocDP4zuDL3k+RSuazrvKQ5v2+NLCMIOxd3P2HAzFyE19ZoX4lBYD9upqEu27o+
	 rkY1LfLy56k8RxiCsnyPdEY13HGonobzb1UsAdmQj0GowYplSGTNwqI7NhAAClFRcq1Hh
	 YOT2tWP5boA/8aqU3ee0vRRHUyuki9phoZY8xZx/+FB/fsk2nENxJVfBmg8gmR+zv5xAv
	 eSl2BKrGSfe1sNX7rrUgm655wS+wBewkDIRZ107PPK69XSdXPmqf5zCUnFEI+zOgqow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=m9jIrCWz;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=1jAjXa2o;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B36606A336;
	Thu,  3 Dec 2026 15:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6B36606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=m9jIrCWz;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=1jAjXa2o
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Ett9V1469619;
	Thu, 3 Dec 2026 10:20:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=tQ+0sz5I1VRgHvtqkF+8Y40kiPoa/a24vN3dHMbTZDc=; b=m9jIrCW
	zleMyLn1xonJC4G3xbp6D6VCBwPmA0ePqmyNPrKrx/GtB5ifNCjwV8uiWiCt0Kx+
	Pk42BCsIhIX8pKC8fNxzgDGQWeLWuf/eh0ssiWSwtvCPVqWEYGH0+lJzcaSYtIhW
	oE0EkixuM5wNExYmIJnDasxAHwCTUq2WLBroPEipzwdZV4L9TfRpj5eTtDLxeNQ5
	611Hvvx1NUejEMhZa1sQkRwizd/EicOwGeJMpfkP1m4hT6lDckfv386rWlVYVpiE
	HV2BgLlxb89XYfZjGxaE+pAQnSw2SO5DkAdBZoYzlP6OV1KD04veI/haQHNXZACe
	5rSsp5eri0s4lOQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=tQ+0s
	z5I1VRgHvtqkF+8Y40kiPoa/a24vN3dHMbTZDc=; b=1jAjXa2o4nOPPoiMfm+9Q
	CcM98m+8OwkWAkd0xp57iisxVuuhJowmOivvmmKZjcIgNnwWAUCyLxHAe/64KVjK
	aMLoTn2iE11Crzaak5bdV9ffpJH9dBqxownqiEh9Xh5rgrv1VU9HgI7rBat9DGEn
	i8K5lPtSCgzKtoGzu+aRr7ohXmd9tp4TU7x6lbWtJthwh8orYeoAxNe7UOxkQOmn
	DzCH1awcjboGupHSTx3Tze4bg6QF3pw/GMBe9Acslx16cBscAAUFzYS2YnDsAEu4
	fa0U97dQeWbEpQpbHcQf3YbU1G1Nd6F3UYlUN5X8v95f4q/7lZjTDy/O9yGYWe3I
	w==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4j9ypxwcyt-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:20:32 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6B3FKVVY058043
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 3 Dec 2026 10:20:31 -0500
Received: from ASHBCASHYB5.ad.analog.com (10.64.17.133) by
 ASHBMBX9.ad.analog.com (10.64.17.10) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 10:20:31 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by
 ASHBCASHYB5.ad.analog.com (10.64.17.133) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 10:20:31 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 3 Dec 2026 10:20:30 -0500
Received: from HYB-e1y2fvUQ3cx.ad.analog.com (HYB-e1y2fvUQ3cx.ad.analog.com [10.44.3.64])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6B3FJrOw030373;
	Thu, 3 Dec 2026 10:20:26 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 3 Dec 2026 16:19:53 +0100
Subject: [PATCH 13/18] iio: adc: ad4170-4: Restrict current sources and AC
 excitation to supported parts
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
Message-ID: <20261203-ad419x-release-v1-13-18578ab50524@analog.com>
References: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
In-Reply-To: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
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
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796311193; l=3217;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=kKx99VFZai7ppNAQAPNQLE3COy8wNfzBZn8apf6NBnc=;
 b=7gVhZoLO5+p42K2GNU2zL2+SMv5Q+0CYonJDK/Sw5PWQqAC05S6HHGx1Y8Jau/u+NoeDs9aMs
 gr4beLjOxJDCIgFeEgfB+PMABK9FJpBYfZQCI/T00T+fuwIG1x6Ga4+
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-ORIG-GUID: -4ep7uQdli2WhAYVDyR1v9Ea3iL1MsZg
X-Authority-Analysis: v=2.4 cv=ZfKIpcVA c=1 sm=1 tr=0 ts=6b1188c0 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22 a=gAnH3GRIAAAA:8
 a=oR3NRrtO5ajZSyHClg0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfX6uGt860qp3l1
 Hzfv7sXJEFqxHnLEnESgZ3Qk8Gw8rFgRhG2xGjnH8s14m8gAdYRzSf4CTp2A848/HaOFQKRcwb9
 uaaJb0gVG5iubA9Qfe7GSR1zT8nYH1bA98mTsKDpFlHYM+BjQ5e7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfX99T+hskOvaM6
 yvJggqeLycyHwdXOJmPNgawjJQ825eJKio9Yc+LBnnXt3F09ReUBKemGa3lWMzv777TGNDHXjUV
 tGPFXpKEO8RfdwLjwgs4hS/lWS8RVWkIQZq1RHeWcFY8PjZ8dich1hSfBIRMyZwJ837gcrcK5Yc
 HASTS2o8Awb6NXo2XipHAI4iECwQJ1W/IILuXwAQzbt7EHHYdeDwaf8fMa+QlGFYCoodr76qMpE
 mEGxfpXzIw73NU24yZkL63yndnzqly+Lz6sy0Z1Ggrq7MIvIe1hBPye2s5G5pm2SBgJFkJsfNQ3
 f4dncn+YO9vpz0MgU2UYZHMSvss4JONgRWliSkLJfwJnhRjyNvleaY0/1e7xlc/pb+N019yecrQ
 z9L9aS7b1tZNuPAcjkmSn8DXOTjaOsLOOL39MOepFZw6blK8fueiJfjkepDvJ/VnGSCVoLFMtXf
 oYNmCv888kdUXj7lAwQ==
X-Proofpoint-GUID: -4ep7uQdli2WhAYVDyR1v9Ea3iL1MsZg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 malwarescore=0 impostorscore=0
 clxscore=1011 adultscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030061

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
 drivers/iio/adc/ad4170-4.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
index 5ffc845266a2..b96b6810e6ac 100644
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
@@ -1947,11 +1953,11 @@ static int ad4170_setup_current_src(struct ad4170_state *st,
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
 
@@ -2040,6 +2046,10 @@ static int ad4170_setup_bridge(struct ad4170_state *st,
 							exc_curs, num_exc_pins,
 							ac_excited);
 
+	if (!st->chip->has_gpio_ac_excitation)
+		return dev_err_probe(&st->spi->dev, -EINVAL,
+				     "AC excitation through GPIOs not supported\n");
+
 	/*
 	 * Else, use predefined ACX1, ACX1 negated, ACX2, ACX2 negated signals
 	 * to AC excite the bridge. Those signals are output on GPIO2, GPIO0,

-- 
2.43.0

