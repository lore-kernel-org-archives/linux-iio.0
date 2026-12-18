Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606755;
	b=TxoFOQnvWqKRC4nj1SvJXXZkFzMCwPDzvGJn6IkKJwOl0IF6oNp7yzjFQr0CEwBFpOhh
	 svqEKkNSFZWv0jPeGCR9EYjin1+H4SXzQaTqwZMDiBVgBVGljiH9gilOGmAQxf5jMLPZ7
	 ct0UKPC+j8p3btxsaCczEMAGOg5aA9CsQ2/ug+TXX1BDloSc3Of++/yP++I2/BQf9fTgC
	 dGCNi8JFDYp5onqgsiTFrOEFbsAH9W6yKigTeGonAwykd5L+7FnRFUH5AhiNESC1TVuVe
	 65W3IGJIC3qx7wXUfIGohGMzkHB61LpQyXHPK6RoEc+4PXA4Ri9oRryXLQO8CrKC8qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606755;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ADIRuleOP-NewSCL:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vasO323GzW4c1dy7qk6/IoAVy0eXkQeEFLXRGBGnVkw=;
	b=383JGPm77UY6viqdG8jKDAyC6FE3Yyr2u4J6Pdy3kfNQKvncoJPjJC+cB1KiYCSWu7cv
	 xCaKtW0fNgARQerSY/Vtu9sGEsBpKpaYxOTellKdFYhd6KDVQISUpCCJpDDIX3hY/pdQc
	 DGezyNA6HQUCL7H05oNq/eRHytS3fGgT9pHp/9BAc99Js0zoV5cBJDghzvt4EWu1+AmSM
	 q98CBNf/rFiH+sRVpRpObiiYxiFwBNTZKT7Q6zjKs1gDqG2HQc/9XKovZmfqzqN/Nf0yy
	 HO9siQVPWn1OtVaZTYx/spfGFbwYVZbMgJOVLqWWV3XQt9CNIhgmrIvY+kr89DjVDJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=CFnR3dY7;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=n6SAZuOr;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A0DE60A382B;
	Fri, 18 Dec 2026 15:12:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A0DE60A382B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=CFnR3dY7;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=n6SAZuOr
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEfcxq3322535;
	Fri, 18 Dec 2026 10:11:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=vasO323GzW4c1dy7qk6/IoAVy0eXkQeEFLXRGBGnVkw=; b=CFnR3dY
	7ox8l/QCxHsVpBmgxH214T5p+4+HdfJJUXQ/C10ck/Rq/uuMwRNCn1GUQvBptWUO
	duF2srxFKQfxEXVBQ4C1m9osvAiOZ+xCOC0omcA9/FQZ9Iie/7A3mpRbEzpkfl/7
	fWHBYQxNAuvpWc4F/wE/tvS1u3/xVkG0zqxm/wJf5J6EG6d6GBpcxNzkPPBQ2dh1
	QkEZnrO98eccFv8s9u8C+6QmyuMW8j2MDf6fMLHV9yK9F5GGutFCk2Lr76T9w9nE
	OY/ZCYR3H05SyZvdlpsNtGxd9zQrRCpuShq3ClR3mwiTWPfq16nwnv/4Twfml9xK
	F03WgMzTxGTe/1A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=vasO3
	23GzW4c1dy7qk6/IoAVy0eXkQeEFLXRGBGnVkw=; b=n6SAZuOrxHE5ucklphWgZ
	ow4CqNQYBIAc1JHCaHdyKuouyxXwEal/ncbD3157Dz7iGquLZkm4SFDgSCyWISR8
	wt+8duwd6E37E/rMzjwMm5lPOSHA9q2aEAskfXaAUqesIwR3LlNHeh1+tQzLyTNx
	4FKH91lEmKNyjRMM74/shbshHJJMWdfoneFyYHn7kzEKzhqpAXjO31m8PUa32hP3
	r+8UbklcGq54aoGsMTBy0eXnX/95oEv7GVLFaLU719wru9iurR08gkAz1+qheWLJ
	gUmlPDvaA/UVlsjpbrmVzzyAfB2jmrQuteSJlYTnFzGrmc3KrEA5/ARly6ocup7P
	Q==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jm5pp2g8t-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 10:11:59 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BIFBwUC032740
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 10:11:58 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by ASHBMBX9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 10:11:57 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Fri, 18 Dec 2026 10:11:57 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.192])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BIFBhoa011090;
	Fri, 18 Dec 2026 10:11:46 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Fri, 18 Dec 2026 16:10:25 +0100
Subject: [PATCH v3 05/21] iio: adc: ad4170-4: Fix out-of-bounds accesses to
 pins_fn[]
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
Message-ID: <20261218-ad419x-release-v3-5-8c0cc98464b5@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797606622; l=2696;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=3fiTyfSYO7SdBprxGYgxXfUySAaJuGDxiSr4kZlITGM=;
 b=bfLATtSajBMnl+k1+E3uEzVBj8g0VBhwFUEhSqlVElSIKZQNhc9Lj+tyUqzgt56HHbQhhNaUa
 Py15LPXP2a4BeO+qjr+l6gZc8+2pczIpeylbTApVAH6i9P+bnfX8uJY
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX4isKoIaD1S9s
 1VFHFTCa4gYSY5TU8+UyuitMOUYm4g9F8KiR38UcnZCEAYK+TqtDu6phngKLuR/aDgOgOM33si6
 WzIF2mnyGa2dpA7uHToNXuZv2uaYo/ZNsOC25KmLNn67iouQuxkN
X-Authority-Analysis: v=2.4 cv=BsYIUoX5 c=1 sm=1 tr=0 ts=6b254d3f cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22 a=gAnH3GRIAAAA:8
 a=p0FPYb--UfFQhR-lFgsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: Tq9WMfLfE3BF2XbvQgz_bHSLe6AlvI5E
X-Proofpoint-ORIG-GUID: Tq9WMfLfE3BF2XbvQgz_bHSLe6AlvI5E
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfXxvGhf+SL+ZWL
 bYIc+gpvC07BOICFzMQgHKCDQYs8L1unO7Ab3zUK4ry/kgmZiyj9fDw5UwgL79lLQpfw9ohVF7Z
 JP9jh/C32ES/UyrQOeIHw3YSvNC7Y148j5ChDacPM1OQP/GAk94mv3iE3M3b2Rf0RiyAQJHF440
 dfB5vO6iwef/x2vtPZ0J7wLdPQv7JuRXaQ+uHEcl4/Kc08zHbW2SHcch+dZfeK/KE++fUd40iLo
 vtssosN+YW0eBRS7TqnWCNpCln30nGRWiViuC3HJE78vhaKiw7DBokuIGWW4I79xPk6kQe9ooEZ
 4vzX5rzREP7Dh37gQ+3wCDnHpYPolBbC/oxYoyPR+bGVLjkuqwUysObYm6cZQIUYc6W3qvA2n24
 5C1MnUni2+Q1APsxNygPa9tg/Bp72w2lBW4o6aj8HrNZVwsPZwR9WLiSz1zw1XcfFsXB65/Awzw
 GEzYwDPctUz6mPsaa6Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 priorityscore=1501 phishscore=0
 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180060

pins_fn[] has nine entries, one for each physical analog input, but the
binding also allows special mux inputs as channel selections. For
example, it uses common-mode-channel = <29> to select REFOUT for a
pseudo-differential unipolar channel. During probe,
ad4170_get_ain_voltage_uv() reads pins_fn[29] while checking for VBIAS.
A device tree that follows the binding can therefore trigger an
out-of-bounds read.

Only look up VBIAS in pins_fn[] for physical analog inputs. Apply the
same check in ad4170_parse_external_sensor().

Also validate adi,vbias-pins before indexing pins_fn[]. The binding
already limits this property to AIN0 through AIN8, so this check
protects against malformed firmware.

Fixes: 6098df897d13 ("iio: adc: ad4170-4: Add support for weigh scale, thermocouple, and RTD sens")
Reviewed-by: Nuno Sá <nuno.sa@analog.com>
Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 drivers/iio/adc/ad4170-4.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
index a04ab03f3938..9bad480e69d7 100644
--- a/drivers/iio/adc/ad4170-4.c
+++ b/drivers/iio/adc/ad4170-4.c
@@ -984,7 +984,8 @@ static int ad4170_get_ain_voltage_uv(struct ad4170_state *st, int ain_n,
 	 * So, we do AVDD - AVSS to compute the DC voltage generated by the bias
 	 * voltage generator.
 	 */
-	if (st->pins_fn[ain_n] & AD4170_PIN_VBIAS) {
+	if (ain_n < AD4170_NUM_ANALOG_PINS &&
+	    st->pins_fn[ain_n] & AD4170_PIN_VBIAS) {
 		int v_diff = st->vrefs_uv[AD4170_AVDD_SUP] - st->vrefs_uv[AD4170_AVSS_SUP];
 		*ain_voltage = v_diff / 2;
 		return 0;
@@ -2144,7 +2145,8 @@ static int ad4170_parse_external_sensor(struct ad4170_state *st,
 	ac_excited = fwnode_property_read_bool(child, "adi,excitation-ac");
 
 	if (s_type == AD4170_THERMOCOUPLE_SENSOR) {
-		if (st->pins_fn[chan->channel2] & AD4170_PIN_VBIAS) {
+		if (chan->channel2 < AD4170_NUM_ANALOG_PINS &&
+		    st->pins_fn[chan->channel2] & AD4170_PIN_VBIAS) {
 			reg_val = BIT(chan->channel2);
 			ret = regmap_write(st->regmap, AD4170_V_BIAS_REG, reg_val);
 			if (ret)
@@ -2568,8 +2570,14 @@ static int ad4170_parse_firmware(struct iio_dev *indio_dev)
 			return dev_err_probe(dev, ret,
 					     "Failed to read vbias pins\n");
 
-		for (i = 0; i < num_vbias_pins; i++)
+		for (i = 0; i < num_vbias_pins; i++) {
+			if (vbias_pins[i] >= AD4170_NUM_ANALOG_PINS)
+				return dev_err_probe(dev, -EINVAL,
+						     "Invalid vbias pin %u\n",
+						     vbias_pins[i]);
+
 			st->pins_fn[vbias_pins[i]] |= AD4170_PIN_VBIAS;
+		}
 	}
 
 	ret = ad4170_parse_channels(indio_dev);

-- 
2.43.0

