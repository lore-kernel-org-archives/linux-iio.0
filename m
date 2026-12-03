Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311232;
	b=DEeGA99eV9QHtFGXYZXn+xZrfPf1BS8rElRa1Bb2RkSU2JLOa2bOK0PdmUf4+6euCo3P
	 v7mAXzMkldLn56+Ec999TQxC5ImOXO/UcTanO2b3oWzfptO+a2namEl/8DubMjO/DIhRy
	 f2AVhp7+38yUHEYRiODu0MT6hWlJHQDvQsmu3TgAcY11psUCqDfcWEPqTBrTR8IxTCPUF
	 Lw+HBSEWVyUP+RWs8PbTNQ0V+SM+I8EZySurFfetb0T0INXYCR6Qe/VkiJs5Ol48BUsjW
	 ewQdPG0L9fzXG1NtYSrfLDjG07pvi8Cofn94QuajB88FcASuck59Upv4xghYrmJmPkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311232;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-ADIRuleOP-NewSCL:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=d3XglX6Odzlt7dLX9HfMRh4gJ6vwIIahuSswrjRf4L8=;
	b=l3XfE87BNEhiEVBDRgGxuj8lHQlpX7Tfo/BiHf97iDlwgofZ+x1YhvvrtGF3YO1VT0Al
	 fQlIUD3jC8okGfYJDVslXHFLcMFbpie0/RzcmKEsWIYWAiMqdagEZiBxrqmqU73zrRvQo
	 0gFb/gcFtpipT+XX0tCiSWm0VT8Y6cG0aROJHm/bxEqOuHMX8VSFjpApv39FXA75pgDGq
	 ieOaAt7ipdER/cWOjCjvt6wbPF6/JzbG/5D/ITkMohv2WqLX7bmKkYFTLb4wj4gy2KIQJ
	 QbnSVCXwOSMgevHq3j+z46EF0fnFK0qlICBuo2eeyCSD86VfFNk3HseRVNfJkme9UDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=of9T7iHE;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=XmW4CSmC;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1597606A690;
	Thu,  3 Dec 2026 15:20:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1597606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=of9T7iHE;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=XmW4CSmC
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Etp8l1469576;
	Thu, 3 Dec 2026 10:20:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=d3XglX6Odzlt7dLX9HfMRh4gJ6vwIIahuSswrjRf4L8=; b=of9T7iH
	EC9Ov0L0U+zmDF9sOhZO12UupYdkOIq1SiH8apc9FYQfcqIaa6tCSU0GIkANzDjc
	E9NBxyxm8GIRFgbK+vKq88FonYH0sxA7BT9nQZbaZBgCZw4GxHyz8npcbSImQJ9U
	48FhIaYvD9qDGov5DxZGJeljv38udWLHud4ZiO14a9nXV4hbymVeGwinQb/xuC8y
	lWHN6zGs157bBG61gXiBozKvLJD7JStDoA9BynXUUx3Vsi426SqlBBIxHbtmQYhx
	fZABt8c7/2aBPEJf88iSKXTcv2EluUWj4RFB3TURHcUrmmKOAuR/B8nuxfYjciPm
	tCHn+5DJgo6Z9dw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=d3Xgl
	X6Odzlt7dLX9HfMRh4gJ6vwIIahuSswrjRf4L8=; b=XmW4CSmC97+bex8aIAH48
	h902v5k9Q/vV+TTzVS5jf5k5f8QZUJzEaqcRyrEn1Ffk0+g9PgakKRJ4J1t3psSr
	weg0iskitfTHIWFZe7CqjiBcHKtd1W8nsSAsc7cLb/mnHX88k60tk4ZCoLMT89G7
	uDZL7J9i9lgerXTO7qMjTQFZXs62lvzFp18WrBQ5uY6bhzrgshjjzBNIZbl/wXgZ
	v6EzDbKrh5m361fTjIYbjSNx59H5Q1YLx312UM1tfX3O0hzgTD8LdqTAVkpbArx8
	CmirEa9Yu4WlsH8F36NOjxmi9MsDsGbr/T4WTQrJ0CgvGmoFv8UWONwM1QOTub+e
	g==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4j9ypxwcwm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:20:17 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6B3FKFQU057976
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 3 Dec 2026 10:20:15 -0500
Received: from ASHBCASHYB4.ad.analog.com (10.64.17.132) by
 ASHBMBX9.ad.analog.com (10.64.17.10) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 10:20:15 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by
 ASHBCASHYB4.ad.analog.com (10.64.17.132) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 10:20:15 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 3 Dec 2026 10:20:15 -0500
Received: from HYB-e1y2fvUQ3cx.ad.analog.com (HYB-e1y2fvUQ3cx.ad.analog.com [10.44.3.64])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6B3FJrOo030373;
	Thu, 3 Dec 2026 10:20:09 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 3 Dec 2026 16:19:45 +0100
Subject: [PATCH 05/18] iio: adc: ad4170-4: Fix out-of-bounds accesses to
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
Content-Transfer-Encoding: 7bit
Message-ID: <20261203-ad419x-release-v1-5-18578ab50524@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796311193; l=2318;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=GqFGGSMfQ/JaOpxprowjMlOFyRgnUSyJrnoxvL1khfg=;
 b=eu9XY1K7fZb1TXkATOtMDyNblY+PgMWapgF9eFvJv+pBwOKrcgEaWY+J7JJZgDrwcpKb4Gpm7
 zz61NMJwDMZBJjTYpaAAk77Pf2BOAYroj7sdUrSFLhpLZGNVTtL0wnX
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-ORIG-GUID: XhdaK36YGojy6A5yFrKLzmJBVYonRPue
X-Authority-Analysis: v=2.4 cv=ZfKIpcVA c=1 sm=1 tr=0 ts=6b1188b1 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22 a=gAnH3GRIAAAA:8
 a=auozIQLoYD_4V1nUBccA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfXyFxNeEYJ5rwN
 7p4u1RH+YUsR2vv6l2IxuA0cx8WONsAmmKYe3uY1EQU5YtwKgd7mL6k/0M/NVPy07MiDrT14DD3
 t8oeKwQuP1c1O3m2VJBIws1xehhUE5HaZzZhOr2+GVX913vskGkk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfX91HNiX6uk1wi
 fFZ7R19RlHE24yZrQYEUuljgXBuChlPaWR62w1qKpNXEbIY/UZ0E3iiLYTdgUHZmeRJQVoDlKli
 s10xaB8Ew0Yjoc01E5MDFwnZpM4wQAjODtBki8RLu7k8b6FH/PAKVdLoqu1vaVO3kCIw5DtnLXp
 Dpv3RtL2srHwujuDq8P21FZfuFvJwUuB1KJItytxOIvDlRqi9KwRWF6GsvSEdwXZOJKfb1KNNQv
 j/iSkeax4Ev9fvhxH1AnvQjal/eni7kW9NX4g3baQgvUTwwrqU+bYMdnpBjslJcS/nKMBRlBQuT
 78nYqGbfrsgwxBD9bkqLSsjaYmDfjv3qTTZh+WV0xh4KXfrelvAFwknITGPbMy6FpiDO2E0oE34
 SyNpTrGbKF+qgN8xkoyT15plo2tgVZPpqP1aXe3iSacN96lOakLZblmD5kIRRne3O8VefeBkoFN
 WsYLU0nJbTFlC25xGIA==
X-Proofpoint-GUID: XhdaK36YGojy6A5yFrKLzmJBVYonRPue
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 malwarescore=0 impostorscore=0
 clxscore=1015 adultscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030061

pins_fn[] has one entry per analog input pin, but it is indexed with
unchecked devicetree values. Special inputs such as AVSS and REFOUT are
encoded as 17 to 29, so the VBIAS tests in ad4170_get_ain_voltage_uv()
and ad4170_parse_external_sensor() read past the end of the array
whenever a channel uses one.

Bound the two VBIAS tests and reject out-of-range adi,vbias-pins.

Fixes: 6098df897d13 ("iio: adc: ad4170-4: Add support for weigh scale, thermocouple, and RTD sens")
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

