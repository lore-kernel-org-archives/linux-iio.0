Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606869;
	b=R9k596Zx21u4IXMsLfc70K4YJ+bvpgwCwDrZT/8DnB3VjW3pHdGhxmbP1OdQx4Yah07Q
	 wtFC0ygwsvqBnY2zhgc7egIG4/4jCVmv7m72cKnS3Lcz6Lcf7naBadJOdYx7iFGYyc5Y5
	 YomwSZFIa+W1JKo8tkv9pK6GxMib1D0OzoaqQn7wKp0NDxVgVkiknIeUzhg3E8qbXD1tZ
	 b29vW3tNl9mrINAq1n9VbbPPVBoBBzTbs0PFuRPUXe6+iceU51H7JZRNPrn75hZ7Z4fNt
	 tHYGEhkw7gCk1SnPNxHiDx+ud976KH9MFeGQFwc6maKLT1fbOn9gy//GdGyko3yXP+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606869;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ADIRuleOP-NewSCL:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3dLZ5y9iZVN2pyz5vZtMVuaaeMLUIiokgNiLyjZSNR8=;
	b=dvjNFiU7Ha3V/nnYvkNoZWokOdlQZoBmvjudc39j36G0aAPMJ+WPiPBPFlxmM+e9/8MA
	 JDk/ItgkGu15rbKLSlvjVvu4yO8vCbDWAraMjUy90HtLtVmUTrh4AMN/wpvFO0nc68jeE
	 f3JKQZyVsY0cDbqBo2RzXZajI9c4p675w/w8qcPId4mmBaZnVibfuVKBWadNNSFDhVnep
	 lgrWzCoX2EHmDb9cgFO2kd10HcfHxoe+vSLx+KySCOT0nNSqMT8ECAGSfplasU+s1VXTa
	 GjZkD922NrnoYY3ElmkvfNmbkjU954SCE+Ls4neP2f/fpG/+bQvud4Xxlx6vQBRlZkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=iO02HbVc;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=rnli7flW;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82437607A92F;
	Fri, 18 Dec 2026 15:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82437607A92F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=iO02HbVc;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=rnli7flW
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEeeD82519972;
	Fri, 18 Dec 2026 10:14:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=3dLZ5y9iZVN2pyz5vZtMVuaaeMLUIiokgNiLyjZSNR8=; b=iO02HbV
	czBBtW+2uL2DbC75DbXPx/OiLDxkN5PC8oEeq7/oCNql8sIEKUiNyc05pX7M/Als
	GTX3/IfP9SedP5hgi9KjGymzxXEpNosiROFal/ClCiyhPveu0bx+BAW2dCVpP8cD
	QwFgoMsIqH0osC+19NtW7TjgmzAGQmv1pknW4xjWTXonRzzK30dWYLu85VwcrIEe
	MF0N2elVAfg4vSIPNLnmuAAHzyK4mZzWKfU/2xUTqRMF5q7x7jyVnkhINVK/Den5
	e2/V/S4zL6E30ToI8kQnWvRKeJXvx3N3bJTNUiyLx1PdlnJAvfW9aaO+MW2U9BR1
	MMpdgq58u+/fdRQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=3dLZ5
	y9iZVN2pyz5vZtMVuaaeMLUIiokgNiLyjZSNR8=; b=rnli7flWAv5gxbIHcTlvv
	I6PhjQQ6HkK4wV+Asit2Bw/qkllB3N/+mlqTTg7VJWHRvEusrIATGo5+xNHWAMXo
	IAnnSp/tC/HlAVGnYQhMuyTsL7Muub8+tIv3FlqU3U671QMRF8R8ApUl5g2ax9nr
	dvvwOGCLuQFOGTy2rs3WikNthpXyuePJ+szjO+qB06goFEhf3AAUHsPqCyPn9pLu
	DnuHZd92WyGZCVbaT5i8s+LPy+SaR3rSL7FbK+hA0J6CwrbZ2xSaz8EUu09kPsQq
	Q7p6x3AfSljXQV/4PEVIAYoOO7az5b74RvHNOxF3gaZVyWcexQdhf6lRGzRdPdB+
	w==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jmc6t0p8g-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 10:14:15 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BIFEEKS032899
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 10:14:14 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by ASHBMBX9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 10:14:14 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Fri, 18 Dec 2026 10:14:14 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.192])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BIFE0xc011151;
	Fri, 18 Dec 2026 10:14:02 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Fri, 18 Dec 2026 16:10:34 +0100
Subject: [PATCH v3 14/21] iio: adc: ad4170-4: Require equal chopped
 excitation currents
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
Message-ID: <20261218-ad419x-release-v3-14-8c0cc98464b5@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797606622; l=3388;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=vz58wztwjKwN2ESoZO8wgigRuz6OIi3zInbrs3Gy6K8=;
 b=bUGCKvnPU04i7mfaLfYNONwCfiR0F3yNpJn18vKTkW5LMx86oM/QUgpoIjcY5q0v91G+ZNCGf
 N5kffWdu7sBBlzI5/gK5kExEf1gyQXwr9JHysL5qIuFBmEIGSMPBXyA
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-GUID: Wo-tv-n3HxecL8uqH0JHJI_3uaEmaVaQ
X-Authority-Analysis: v=2.4 cv=QKD91QLL c=1 sm=1 tr=0 ts=6b254dc7 cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22 a=gAnH3GRIAAAA:8
 a=xf-yDyeQHVmS4GpfMt0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfXx8I4UfrM+tlZ
 DMiPtWZE8m3FYWaxCfdgcXgyV9tu/Za4tWYTjm42z97YRt78pU8+dRkdK9BWJn6FzGGQOCWxdGh
 7BKEU2dokEsfFZBYVcGz4f4A5ZUPCXqp86dhFFRsRZBQsioTfX6KLcCDSfMaF3CB1WMohYmLp7P
 uVV2sJ1ufGsctuuDU86MQFER4egIHPtD9o2mbDTKpSdK+aTILUWV8e2QhhNRknU9sAjqu73hhSI
 4hiRzbU8l5WglZXS3dKPNStgafIXIZQCOiatpCLJM81AxnGFLTk+jsCN5ISLmeyqtKwILtP+IYU
 PgbojkK4nUjcF5m1H11MlRjdbdyoJFnb0ZubwYfee2LOG/VSFVkou1KnJX4ogm/DmdytTsZ1Tnl
 ljXo5RSaiLS1MRdcl44AS6xOVJ7AI86dwCrI2F6/RZreFS5cj+o6cCG7gV4jK7oogy2IU3Wk/a6
 9mHyD3mEmWFmbm06B8g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX4QtKUuG56gRh
 AwK2JG0Zmz23d3e5ZNFMjzC5219HziebM+bIBqi/NS2NQJaJGDM4+lK5wpbvScfs0K52WqlfEip
 H35EjVRswd9UerCp6t5kmi2aJXupmJxeE4wh/9sPAQFCTw4DkU4i
X-Proofpoint-ORIG-GUID: Wo-tv-n3HxecL8uqH0JHJI_3uaEmaVaQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 phishscore=0 adultscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180060

Excitation current chopping periodically swaps the output pins of a
pair of current sources, which the datasheets state requires both
currents to have the same value. The driver enables chopping without
checking the currents, so a pair with an omitted, zero, or different
current is accepted and chopped. It also accepts three excitation
sources, of which only the first pair can be chopped.

Reject current chopping unless it uses two or four excitation sources
and both currents of each chopped pair are nonzero and equal.

Fixes: 6098df897d13 ("iio: adc: ad4170-4: Add support for weigh scale, thermocouple, and RTD sens")
Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 drivers/iio/adc/ad4170-4.c | 26 ++++++++++++++++++--------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
index bd4f70cbf7cc..803084723e35 100644
--- a/drivers/iio/adc/ad4170-4.c
+++ b/drivers/iio/adc/ad4170-4.c
@@ -1933,9 +1933,24 @@ static int ad4170_setup_current_src(struct ad4170_state *st,
 				    unsigned int *exc_curs, int num_exc_pins,
 				    bool ac_excited)
 {
+	struct device *dev = &st->spi->dev;
 	unsigned int exc_cur_pair, i, j;
 	int ret;
 
+	if (ac_excited) {
+		if ((num_exc_pins != 2 && num_exc_pins != 4) ||
+		    num_exc_pins > st->chip->num_current_src)
+			return dev_err_probe(dev, -EINVAL,
+					     "Invalid excitation pin count for current chopping: %d\n",
+					     num_exc_pins);
+
+		/* Chopped excitation currents are swapped in pairs of equal value. */
+		for (i = 0; i < num_exc_pins; i += 2)
+			if (!exc_curs[i] || exc_curs[i] != exc_curs[i + 1])
+				return dev_err_probe(dev, -EINVAL,
+						     "Chopped excitation currents must be equal and nonzero\n");
+	}
+
 	for (i = 0; i < num_exc_pins; i++) {
 		unsigned int exc_cur = exc_curs[i];
 		unsigned int pin = exc_pins[i];
@@ -1946,7 +1961,7 @@ static int ad4170_setup_current_src(struct ad4170_state *st,
 				break;
 
 		if (j == st->chip->num_current_src)
-			return dev_err_probe(&st->spi->dev, -EINVAL,
+			return dev_err_probe(dev, -EINVAL,
 					     "Too many excitation current sources\n");
 
 		current_src |= FIELD_PREP(AD4170_CURRENT_SRC_I_OUT_PIN_MSK, pin);
@@ -1961,11 +1976,6 @@ static int ad4170_setup_current_src(struct ad4170_state *st,
 	if (!ac_excited)
 		return 0;
 
-	if (num_exc_pins < 2)
-		return dev_err_probe(&st->spi->dev, -EINVAL,
-			"Current chopping requested but only one pin provided: %u\n",
-			exc_pins[0]);
-
 	/*
 	 * Two use cases to handle here:
 	 * - 2 pairs of excitation currents;
@@ -1974,7 +1984,7 @@ static int ad4170_setup_current_src(struct ad4170_state *st,
 	if (num_exc_pins == 4) {
 		for (i = 0; i < AD4170_NUM_CURRENT_SRC; i++)
 			if (st->cur_src_pins[i] != exc_pins[i])
-				return dev_err_probe(&st->spi->dev, -EINVAL,
+				return dev_err_probe(dev, -EINVAL,
 						     "Unable to use 4 exc pins\n");
 	} else {
 		/*
@@ -1989,7 +1999,7 @@ static int ad4170_setup_current_src(struct ad4170_state *st,
 
 		if (st->cur_src_pins[i] != exc_pins[0] ||
 		    st->cur_src_pins[i + 1] != exc_pins[1])
-			return dev_err_probe(&st->spi->dev, -EINVAL,
+			return dev_err_probe(dev, -EINVAL,
 					     "Failed to setup current chopping\n");
 
 		st->cur_src_pins[i] = exc_pins[0];

-- 
2.43.0

