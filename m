Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918214;
	b=S1OHzcrvYo9bJHf8JaiqDrlf9XLD3l2DIJuj0A+3/Ne6lITRr3EINT3xI4TG8El6/CYh
	 3syYxzQLMz6/pj1jNAj2mamlwoGHBx1XRrOwms3ZWz1iOwsk8Vy54kXSULftn8SsANTvd
	 VUFDL87rLkpg1takQptkibRV8s3Jn9pvARMYnxsW1WwbhOA8uIjnALNAH0naDUwzOlPpQ
	 grSP4du9KwMTd4ugKMn6/q6uNIrxqa13rge7lUdvRkimshDdzQ14NgL5qzq1fLIwoSxmN
	 KUsaGexOnF2B6Rk+nA0HbShnEyqa6t/On0aHFA4EjMOTUa1+wu0BKJQnVJW8J4vtPKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918214;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-ADIRuleOP-NewSCL:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BOHiBD852roLLUrsOBtqJ/7AmPAjvMtJ5IUdFafbBvo=;
	b=MU4HflnAcwIAiayKjNmvKC6PaMQkMTas+R7QYERs5ay2iGTrjzQabHdm9x8wLoYCiEzB
	 63PYeupOzYDFIRP+Oyp01uUeBJbg4ho4XT5kuRuPzQaA5Q0IvsvfKcfTh8jEocBK5ejLv
	 TeGrc2F+9gTiAh+bbYtwVWmBCoVvdR9RTdpd/xVGYcTcRPM/6fEGPJgVRtj7gdAY7XTaI
	 UMqn1oNjs6p8MKKYnuAsy92uhUry56CPv6DqW7fQ951a5sL1eKxzcDeuzxFrpOUqg8H+m
	 fxPgrV+ehPwgeEP+TL5+NCoNxYxscn3xvdR4MwRdKoc9hoQ+qjNh+ZakMuZc14bodcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b="kL/RR4Nm";
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=i+8OquFw;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88957606A325;
	Thu, 10 Dec 2026 15:56:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88957606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=kL/RR4Nm;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=i+8OquFw
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEjmCI1973456;
	Thu, 10 Dec 2026 10:56:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=BOHiBD852roLLUrsOBtqJ/7AmPAjvMtJ5IUdFafbBvo=; b=kL/RR4N
	m1VSD0RpUJyt60MBBiVT3aoZIXXiH+c7CjPit/m7BgwFT7JMCgdzmBpcQkGArZDf
	WxCoPX2st3Tgsi1q6NPizIwiZ4dcVrS1dQlRQxOeN+GjhOo0CzGUSAdmvmnIB8II
	Vqe8G9FMo6o3ysf8M3YCIg5HkVcs0mGFpS/EuRDbswDIkrh5WwJZNCRgCEPum6ra
	CHrvvWrHpyGbjDv5bkqxToW2/H4z+xS0kop0z1Q0W+steStLsSp1osFUUx/1B0mD
	U13rxzmF8SB1uAIEnEtBoQ2HYtZNbpe561GYwJ0lFXh6ZgPfx0mLned4QvPqVTBj
	rD3GLJSWm2eK0Xg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=BOHiB
	D852roLLUrsOBtqJ/7AmPAjvMtJ5IUdFafbBvo=; b=i+8OquFwnBH9jJSSGWWzI
	plZ85FRnAj2YfWlSdCaLhLLvYHCfDTxaSXA0dNzReDZ1ml49+mXKyaHLC4re5NWT
	Q23v6xE0kdDZLD2ivhNHriAqPuxnjo8hiy1vn5B2apKXWGOk+0XRRa6Eb9IteLvl
	wdIIoFRqNN3UzekyUGQXxPBTCG5zUEUwTREsdnvjADIshU8Mug0GiKXpeMe4NpBX
	6yYVefNdb82OXkGcGV3eJydP8zXCGHvXvk/GjXSwErJiGxUpI08LZRV/HKglu4EU
	FO9TAK/fnv4kSS6vtbYHxx6ZAnn/rS8HcEy/1zkEvP15HOKl89dTR5aN6vk7nCfn
	Q==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jev47am4t-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 10:56:49 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6BAFum35044401
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 10:56:48 -0500
Received: from ASHBCASHYB4.ad.analog.com (10.64.17.132) by
 ASHBMBX8.ad.analog.com (10.64.17.5) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 10:56:48 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by
 ASHBCASHYB4.ad.analog.com (10.64.17.132) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 10:56:48 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 10 Dec 2026 10:56:48 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.191])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BAFuYVk014105;
	Thu, 10 Dec 2026 10:56:37 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 10 Dec 2026 16:52:28 +0100
Subject: [PATCH v2 16/18] iio: adc: ad4170-4: Drop ad4170_iout_pin_tbl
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
Message-ID: <20261210-ad419x-release-v2-16-f51041539ebe@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796917961; l=3147;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=jO50/KuEa/cNCGrIOsKSrjynpjuuuQ9y+v8Pne68ex4=;
 b=f5Y0J4t4Hv6GQVYbG7ljA3UVuZ+5Kwqkvocbi4fe0NBZtNYH3rL6E0XW3UVwupKjc7FZsWta5
 +OWeUGmxnNtAXLDGc7AkdJzEL1L1lEJr4mz29g7Ribrv3QxDLEVsmy9
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Authority-Analysis: v=2.4 cv=CeOdd7rl c=1 sm=1 tr=0 ts=6b1acbc1 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22 a=gAnH3GRIAAAA:8
 a=n_rYziN4xFNKJIfHsjgA:9 a=QEXdDO2ut3YA:10 a=t30qsMHlJzOsgWiHt2r7:22
X-Proofpoint-GUID: skL_64Uc_adgJceQaoQqcEuDvw07SAbW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfXwdzvKayKX/4G
 IVrIM2swjiArSHE2GF/YdMDkOu4Q1YXPDqSixBAl4mpYP2O4E5LkdUtQxOVy4CskcFtpXK5O6UI
 y6rJcHFY/HUOMfTOrByPDrGYCH8sjbU6J65p6uOvRvxgQR7uZXFaVJcMSz4LHCQb1tv4R/EUvCn
 YV2p1QejIM8Xt9rFCgZFj8ccKGtWvU4T/7sk10ThNrBgxHqYGzgIJyJU1BqViIVGzzA3Jw+yplj
 vEoBQj2b7am7xmiMrvBRaAZMgbUjBVvgrepQ6BBvYaCc7erFm58yYP6bXTc/P9Aa9sF57Uq1smk
 9h2E4P1ShIkUZqzfF9bQBbDO3096FnxFped2fla3GoTAd+iNopEwMsKb+hglmp06SuJJoh1vRsf
 Xp2ZR7ho+IVk/Pwl5g5aKQfvrXJ/nwmJ4SPtRO2fkXa7PD8ifddPPP08yK3iGFP7JRd5yO6JYtc
 rcUZzcx4BbHBp4Qhvyg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX4ke+V18yaB65
 JW3mu2hmrl9VW/UpQ5nA6Vj8YQqqcfMQ159nraeddQoHIpdT5dR4xix+wJL+o9Kw8hKO++Pf55H
 8SfAyg6jieCMIna3odCBBAsqG+ZW71PNs+PZjg2t0R4F9Xm8yIkb
X-Proofpoint-ORIG-GUID: skL_64Uc_adgJceQaoQqcEuDvw07SAbW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 bulkscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100063

The valid CURRENT_SOURCEn I_OUT_PIN values are the analog input pins and
GPIO0 to GPIO3, which are two contiguous ranges. Check them directly
instead of looking the pin up in a table listing every value, and check
the pin availability in the same branch that identifies the pin type.

This prepares for devices with a different number of analog input pins,
for which a fixed table of valid pins would no longer fit.

No functional change intended.

Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 drivers/iio/adc/ad4170-4.c | 34 +++++-----------------------------
 1 file changed, 5 insertions(+), 29 deletions(-)

diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
index b08349e9da9c..aea4e74b9e53 100644
--- a/drivers/iio/adc/ad4170-4.c
+++ b/drivers/iio/adc/ad4170-4.c
@@ -340,22 +340,6 @@ static const unsigned int ad4190_sinc5_filt_fs_tbl[] = {
 	4, 8, 12, 16, 20, 40, 48, 80, 100, 256,
 };
 
-static const unsigned int ad4170_iout_pin_tbl[] = {
-	AD4170_CURRENT_SRC_I_OUT_PIN_AIN(0),
-	AD4170_CURRENT_SRC_I_OUT_PIN_AIN(1),
-	AD4170_CURRENT_SRC_I_OUT_PIN_AIN(2),
-	AD4170_CURRENT_SRC_I_OUT_PIN_AIN(3),
-	AD4170_CURRENT_SRC_I_OUT_PIN_AIN(4),
-	AD4170_CURRENT_SRC_I_OUT_PIN_AIN(5),
-	AD4170_CURRENT_SRC_I_OUT_PIN_AIN(6),
-	AD4170_CURRENT_SRC_I_OUT_PIN_AIN(7),
-	AD4170_CURRENT_SRC_I_OUT_PIN_AIN(8),
-	AD4170_CURRENT_SRC_I_OUT_PIN_GPIO(0),
-	AD4170_CURRENT_SRC_I_OUT_PIN_GPIO(1),
-	AD4170_CURRENT_SRC_I_OUT_PIN_GPIO(2),
-	AD4170_CURRENT_SRC_I_OUT_PIN_GPIO(3),
-};
-
 static const unsigned int ad4170_iout_current_ua_tbl[] = {
 	0, 10, 50, 100, 250, 500, 1000, 1500,
 };
@@ -1817,19 +1801,8 @@ static int ad4170_gpio_init(struct iio_dev *indio_dev)
 static int ad4170_validate_excitation_pin(struct ad4170_state *st, u32 pin)
 {
 	struct device *dev = &st->spi->dev;
-	unsigned int i;
-
-	/* Check the pin number is valid */
-	for (i = 0; i < ARRAY_SIZE(ad4170_iout_pin_tbl); i++)
-		if (ad4170_iout_pin_tbl[i] == pin)
-			break;
 
-	if (i == ARRAY_SIZE(ad4170_iout_pin_tbl))
-		return dev_err_probe(dev, -EINVAL,
-				     "Invalid excitation pin: %u\n",
-				     pin);
-
-	/* Check the pin is available */
+	/* Check the pin number is valid and the pin is available */
 	if (pin <= AD4170_MAX_ANALOG_PINS) {
 		if (st->pins_fn[pin] != AD4170_PIN_UNASSIGNED)
 			return dev_err_probe(dev, -EINVAL,
@@ -1837,7 +1810,8 @@ static int ad4170_validate_excitation_pin(struct ad4170_state *st, u32 pin)
 					     pin, st->pins_fn[pin]);
 
 		st->pins_fn[pin] |= AD4170_PIN_CURRENT_OUT;
-	} else {
+	} else if (pin >= AD4170_CURRENT_SRC_I_OUT_PIN_GPIO(0) &&
+		   pin <= AD4170_CURRENT_SRC_I_OUT_PIN_GPIO(3)) {
 		unsigned int gpio = pin - AD4170_CURRENT_SRC_I_OUT_PIN_GPIO(0);
 
 		if (st->gpio_fn[gpio] != AD4170_GPIO_UNASSIGNED)
@@ -1846,6 +1820,8 @@ static int ad4170_validate_excitation_pin(struct ad4170_state *st, u32 pin)
 					     gpio, st->gpio_fn[gpio]);
 
 		st->gpio_fn[gpio] |= AD4170_GPIO_AC_EXCITATION;
+	} else {
+		return dev_err_probe(dev, -EINVAL, "Invalid excitation pin: %u\n", pin);
 	}
 
 	return 0;

-- 
2.43.0

