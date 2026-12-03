Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311258;
	b=xautnlNfm6Yp8YuY6sriZtsQGBMzmb/2vBeCLGJml27hlf7Rm3fWl7aFQIYFe0EYb+Zv
	 n3yyeAYyczGQcQuKUv3THqeVgfiEH4VkqKJsMkf8xmc3w0EIRodK9F5eQ1wIc0MkkTps5
	 PIKf0Q39DqsZOg6PT/U08ETjMFsGHwjRCcmqA8GuTrkb4fUwCgxPH83AvxD8oJnRnmG5B
	 bCeV3n2R3Y/aVSQKjtiZJid47vnUsUjVtBcLhZRR08oxoBB7tR4ici334+A5D5cnEMpuO
	 B+LaeWXm4QOoxHIckWhOVM9TlHMLz0perYJaJhWbC7pyGT/3c2tuSehCtSQSIIgS91A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311258;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ADIRuleOP-NewSCL:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3XxsbcT4yAlNbySn3H9guwm73Sd++iy5YTRSKFdEMEc=;
	b=HZ1lYZjZLKNuDrqctP6Po1owcclD8ZwllthgM37gS1BybRirBOFS3yVve+Ku/ZsDCNUh
	 V6vjxQWYzr2Aj52Hf2oDjKn6VhzLHe9sD1zcBh0aff9fX10QivJ1Q3bYzeWLp10h9xV5H
	 5HH/Z+ZJYHOSsDd9vFSY5sLfCcaIxez9U3TMzGWtnXAledaY+g12MBgLvIM7Bvd/jpidY
	 0yL+WY4i4n9DrBB73w03ldRL6MJAw/OozjgiyG98O2UqRTrNYpSlNItp6dnPTQmHJ34hn
	 pDeUhCSzYTEfO/jEIC5chfsTs7iX/m0C0R9NvHMaf+v6A6fVTl5i6SC0dDrhgghY/nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=iJLShBVC;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=msgxH2LD;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A9D606A681;
	Thu,  3 Dec 2026 15:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06A9D606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=iJLShBVC;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=msgxH2LD
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Etkbt137560;
	Thu, 3 Dec 2026 10:20:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=3XxsbcT4yAlNbySn3H9guwm73Sd++iy5YTRSKFdEMEc=; b=iJLShBV
	CDnCuKSd0CCGkLtqdYl75FYDUrz4QVjYlAC5SKnCPszqAaSb3xeDy+rjP/5SqMnQ
	weeFAMCOAp3RH6i3Llg0FPiaeUq9kaU/87JCvvTmq0DUd1UG3biPsi9PXdv6f8Rm
	COcJrNGzCFVXkbzhoBEYVpF0zjf894Akx4/uxPJjLBmWwAF4q9OWz+0D/0rIa4eN
	GgTxbJxaeVoKMaXJ5IRCmaIBzQbpbgUEXDTAp2ZCxXkrulvMdv7HLHjLjLQGEUtI
	Vj7/GyBsOcoIVSgetrk1igPyDhblJZcKGNA+C5VqDedPP58mcKnKcWNzIukryJwd
	mcRtYktAJLXEEWA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=3Xxsb
	cT4yAlNbySn3H9guwm73Sd++iy5YTRSKFdEMEc=; b=msgxH2LDlp4cW2sCYXpvc
	TpT/cjIPX31gfXEXkmpfJWjEODyHaKy9+yR0qcVkWyj4UlXd0wRGU66JnSVw9qt2
	d6VQNR3kqbOMNySoUyr0ZaqcDKC2dFn2lt3tUzSGHg1XBWpy9bwEDFP72g4cjP+F
	GW9AHk2a4vwwKJbPiR1EkWp19GLPbtkxfqHm6gYYgGnQbxZqYtpE/tYv350yecE4
	1NsgKhNkxP1wgfffDhN6Bome9FRcgBcZg4iFTeHxDWxUBq+Ol2bmz4eXksDaDFRr
	U1Fx5sqSji+n0CAmVI6wrgAlYVbzV+Fo2x5VVGw123udP3WIjMl6FZOPnDrmIAQ+
	w==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jadyk0s06-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:20:39 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6B3FKcep058069
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 3 Dec 2026 10:20:38 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by ASHBMBX9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 10:20:38 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 3 Dec 2026 10:20:36 -0500
Received: from HYB-e1y2fvUQ3cx.ad.analog.com (HYB-e1y2fvUQ3cx.ad.analog.com [10.44.3.64])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6B3FJrP1030373;
	Thu, 3 Dec 2026 10:20:32 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 3 Dec 2026 16:19:56 +0100
Subject: [PATCH 16/18] iio: adc: ad4170-4: Drop ad4170_iout_pin_tbl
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
Message-ID: <20261203-ad419x-release-v1-16-18578ab50524@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796311193; l=3227;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=Ry0xplLeBNt2L/QgywhJCZVL+4dapiQauqVoDT8uqlo=;
 b=gM8mRFKhsMvzOSEd3vi5vZt0koQPrWK5vAnQOdBoTJVQu1sG+phmDPnT1pGx+34uM3bD6qwq8
 ivaDCUta/KHApTRyfUPAdSVZ+pfBklNElBjCwgYR4mT63tRIjJPc2cX
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfXydaDSxGPaslG
 FHMnC2iZzef4FmIDQQNJxJuKeznq9BhCZxBwRBGoCseQL2d749GRaPS3yX9d22jT84OaH/ntpW8
 U63Om686HGYQtVDicdRdCcib0lmYn4WZ34Xnsft2K0TuWEP7jQzz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfX3Zd8/cCNEcHA
 Is3tUFVtEk+ezhOuIG7Y8rcjyWtTom7HSGwnUXW35Cxssj5Li6xf68foomxCBN4vfKlF+bT2YHS
 sAnzoIzW6q81oKhIgJvD1y20u9ai1REyFlDa+ck+Nb94QfXudGnLZfU4getAfm4CXLke0ba3kU4
 wirATSbCPl8C+YWOe2iSm4Y3VbT+cqbUA5rmlY2zuujhjr5i3Ny/bE/3XabSA5Ac5K82X2Wb7rS
 szGMjQ+HmkIz9Gq1UBGlrmxy3LtABRFtvrSLRvAcXsTfR4vK8jAEQC4OLAgHI1NLQxzlAc5wtT1
 KrgOqlLbdabGvhZM33+uw7OwylJyMMk4SMI9O2fO5Yo8Lzon+NPNfe+V9Bxtn2cKeBPIGLHE3TR
 kXHCT7rEmnZd8opHPNMumVGuXKoYUrwoGmDCZPdCriohdkNebPnuJSRpUK9iUWWwlmVyjX6S0RS
 s1xbWfxXWqLNgN5UPkg==
X-Proofpoint-GUID: 66-hyDF8XekOWksFR86LM-k78flTz8Jq
X-Proofpoint-ORIG-GUID: 66-hyDF8XekOWksFR86LM-k78flTz8Jq
X-Authority-Analysis: v=2.4 cv=P9WvFSAu c=1 sm=1 tr=0 ts=6b1188c7 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=OmVn7CZJonkx5R5zMQLL:22 a=gAnH3GRIAAAA:8
 a=n_rYziN4xFNKJIfHsjgA:9 a=QEXdDO2ut3YA:10 a=t30qsMHlJzOsgWiHt2r7:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 clxscore=1015 adultscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030061

The valid CURRENT_SOURCEn I_OUT_PIN values are the analog input pins and
GPIO0 to GPIO3, which are two contiguous ranges. Check them directly
instead of looking the pin up in a table listing every value, and check
the pin availability in the same branch that identifies the pin type.

This prepares for devices with a different number of analog input pins,
for which a fixed table of valid pins would no longer fit.

No functional change intended.

Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 drivers/iio/adc/ad4170-4.c | 36 ++++++------------------------------
 1 file changed, 6 insertions(+), 30 deletions(-)

diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
index 7062ef306f58..6c3b3b3a387a 100644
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
@@ -1829,19 +1813,8 @@ static int ad4170_gpio_init(struct iio_dev *indio_dev)
 static int ad4170_validate_excitation_pin(struct ad4170_state *st, u32 pin)
 {
 	struct device *dev = &st->spi->dev;
-	unsigned int i;
-
-	/* Check the pin number is valid */
-	for (i = 0; i < ARRAY_SIZE(ad4170_iout_pin_tbl); i++)
-		if (ad4170_iout_pin_tbl[i] == pin)
-			break;
-
-	if (i == ARRAY_SIZE(ad4170_iout_pin_tbl))
-		return dev_err_probe(dev, -EINVAL,
-				     "Invalid excitation pin: %u\n",
-				     pin);
 
-	/* Check the pin is available */
+	/* Check the pin number is valid and the pin is available */
 	if (pin <= AD4170_MAX_ANALOG_PINS) {
 		if (st->pins_fn[pin] != AD4170_PIN_UNASSIGNED)
 			return dev_err_probe(dev, -EINVAL,
@@ -1849,7 +1822,9 @@ static int ad4170_validate_excitation_pin(struct ad4170_state *st, u32 pin)
 					     pin, st->pins_fn[pin]);
 
 		st->pins_fn[pin] |= AD4170_PIN_CURRENT_OUT;
-	} else {
+		return 0;
+	} else if (in_range(pin, AD4170_CURRENT_SRC_I_OUT_PIN_GPIO(0),
+			    AD4170_NUM_GPIO_PINS)) {
 		unsigned int gpio = pin - AD4170_CURRENT_SRC_I_OUT_PIN_GPIO(0);
 
 		if (st->gpio_fn[gpio] != AD4170_GPIO_UNASSIGNED)
@@ -1858,9 +1833,10 @@ static int ad4170_validate_excitation_pin(struct ad4170_state *st, u32 pin)
 					     gpio, st->gpio_fn[gpio]);
 
 		st->gpio_fn[gpio] |= AD4170_GPIO_AC_EXCITATION;
+		return 0;
 	}
 
-	return 0;
+	return dev_err_probe(dev, -EINVAL, "Invalid excitation pin: %u\n", pin);
 }
 
 static int ad4170_validate_excitation_pins(struct ad4170_state *st,

-- 
2.43.0

