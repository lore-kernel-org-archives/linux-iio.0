Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606902;
	b=IsjaocBy/agNWJw0tD1gmO+QhdqykTrbQ2bOZSDem5G8qp3BGKsi/5ATkd6v+Oowfs6i
	 h1QVLENljSkivGagA5t8S9dpeFYgK1VrOO6E09tVqkpGBNQdpHVe/V66l2v/ypa74KpD4
	 FwWauUv44snrxAB3VLlDUzQ4kc+dR2rQdBsGjBuCzNHFjjmy8TDo1HxT5JN65xUqyChiv
	 zjQoz2WqXs6+MdDa8p1VZBBYeO/sjxtMyKsMTyBBlJccdwlhKRw9MzZ+Y49XQi8KUajHi
	 /tQmFTyhLIOHiIuC8qrnZ//1zXQvdhjUavrJ+kUB3bjS82LKe7jE3Npw/RKK3MVU8qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606902;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ADIRuleOP-NewSCL:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BOHiBD852roLLUrsOBtqJ/7AmPAjvMtJ5IUdFafbBvo=;
	b=PFq73oh8Q4vW96kIeBMF7UKNoqcQOn2FFvoDCvAst1NLzIrN6a4hP2MWITJfXfkNw1RE
	 vAcRRQ8GQf2xDR4H8Np+X3B+kj5leSr8g09FXSndj3B/RZwoW0QCLDD70aGBCsmhCbIdr
	 twxd5vVPy3TH9mpxHUsubMyrjFNEENOAIOMrk6My6DhcxkOzvE6CfxSUvnbpna5f63hXC
	 T0zxFrYuojiGcLW7ncI7DMLpDneeV5lhXC4JhAQ5Mm2+siztj8KUio1nbZ1SoFn3uUuSQ
	 TuMdMTvN0xJHiEkUPnm/zqkmQKBrMR0hrA35NhnRRmOCpT3aYQ/zZpZsmf93npgKMvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=kEwlghFp;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=fJ0+nRJ7;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C9A4607A912;
	Fri, 18 Dec 2026 15:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C9A4607A912
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=kEwlghFp;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=fJ0+nRJ7
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEelPG2520039;
	Fri, 18 Dec 2026 10:14:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=BOHiBD852roLLUrsOBtqJ/7AmPAjvMtJ5IUdFafbBvo=; b=kEwlghF
	prlcNuceWABLRhxH1rlNWzXJ8OeuZULAEsyWMD7xO8yIPUbaI5HeOHRsTuBbWDwW
	jFKUWBDm9LHQFLKpLzunQ29er7AjhZ6VNCSFNKtNgtBI6wmgzYDBLxkzxwnCNWva
	pC+sw+sNF3ozTY0jdOJ4EDHhPcTH90WQVATCdkHnLpXpDiu7/W21v1UHNHrIMP1h
	jA9IXedqdQKW3ULo88i9CdskECllL1p8mXnf8ofHDFLkMHxHFYR6bL77hEVziv+1
	XETAWZI1A9DerlSztRPXEMq2YJmAIagZ7hMGQX8gTqdUSwVBhv/USGAlI5wWEgGu
	F9lLJnJbT2sopdw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=BOHiB
	D852roLLUrsOBtqJ/7AmPAjvMtJ5IUdFafbBvo=; b=fJ0+nRJ7E41Up+Z9mB+KQ
	XPdKnL+EYrNJCPeE8HvCvPqPusta7hKekj6f6YyFlgA3cqgqJWclZQ4qarecX/yl
	wcdLTr+r0mcXYqYLmOMJj/8EcgIWqSXMAqeOWgAoBKzukfNg1NWWl4KYQcI9EnBM
	XJTQwxYEu26UptA1dhP3n6MnHRZdrna6HfRcfK2fmNFknfqmyGcBeIgI9SNngnEm
	cuOoHEakxk2IPU+9OBkg0hU4rJV96yWwLykERw6ahMduw79mYo4VaS9PWy7rQ2ky
	KPpJXfyrRFj4W0wjcTVF7bYrdqX3U5o0y0bz1AUd5OA+kavQYXMmpyUOMZjYSZ/C
	g==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jmc6t0pam-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 10:14:46 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BIFEi6K032941
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 10:14:44 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by ASHBMBX9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 10:14:44 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Fri, 18 Dec 2026 10:14:44 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.192])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BIFEUjZ011163;
	Fri, 18 Dec 2026 10:14:33 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Fri, 18 Dec 2026 16:10:36 +0100
Subject: [PATCH v3 16/21] iio: adc: ad4170-4: Drop ad4170_iout_pin_tbl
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
Message-ID: <20261218-ad419x-release-v3-16-8c0cc98464b5@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797606622; l=3147;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=jO50/KuEa/cNCGrIOsKSrjynpjuuuQ9y+v8Pne68ex4=;
 b=yG7xjEl7qgAXBkFP65S7vHj6TD0fBIGEpSoVpoTinw2yqy2J7ZuU9IGhhtIhAyAA8g76zzVTk
 th1FkCS8WeDA/LU3p2asAnOZ+u6OC3ANr0AVbMLkG8OP0N3JSinUMyJ
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-GUID: CssK9-Ws3SyG-NOoTTEidusV5uZCwZ70
X-Authority-Analysis: v=2.4 cv=QKD91QLL c=1 sm=1 tr=0 ts=6b254de6 cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22 a=gAnH3GRIAAAA:8
 a=n_rYziN4xFNKJIfHsjgA:9 a=QEXdDO2ut3YA:10 a=t30qsMHlJzOsgWiHt2r7:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX35jhTLYFxPGf
 +qbwJKqh28DeQCe6Lw8rrN6ZoDTeI/Q5raoPbYNbPCjXLl7ZbH4TNoJO3BVpVoC+Het7FYIqcf0
 ftTnoQNnxZ40mOO/uINJrxjolGa93xxGNY70cy8DMhy4nQGEhwzbRMBOavxET62unJDEidr052I
 WNuNpwfXgkXhKqbNnSUlxvOHQkok1nfLfXeofcG2A6Tw7UYdFRilFYsUGr018VTHlI0RW1eRjV3
 iI00GXLa/OTeOPI8yMGL0CjuLtpk6B4GuvRMi8w+ag4ECz3K96FpmCofwpWvlYx5JTbh33QV4lF
 mqYrz4FPHhWg4uPixTVRk9mV57LWnIoggyglPlilaC4JdsB/SiWQoVSBHakVL7l3iLk5sIM9VhJ
 oaeXiltMzk4TYKOPxtWhtMVKtb9rJY5dhFCnzOrKLfwNrJeXzSEjdcUd6ol1lsVwVa1/BdCpdsv
 l+P+efVG5LKpGtia4/g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX4FNS1pxw/I8S
 tkn6iXX55fvuIRu5Vfxhhf39lJgHZfWZWzFKYat8BpT8NrJBGy+XOjx5aFrcNuP0Uro1uyhvb8P
 wt96GQsyumnMZ+d1yDiUyT+WPshwuoh4Hb12bGZB+JZK9gB5C/1k
X-Proofpoint-ORIG-GUID: CssK9-Ws3SyG-NOoTTEidusV5uZCwZ70
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 phishscore=0 adultscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180060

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

