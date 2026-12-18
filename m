Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606832;
	b=ODrtVUDApxNh+NlbePJNtuguppSYSgQr+9PnrpHOhxACDQ/rycXu8G9QvZEInwriK4Gs
	 l/sMC62WM6cXbHONiTyr2GyLudT3Ip9yO6gszwth0goA5dpVkbmcDI449PbxU+haVv1Hb
	 kzCxm4sj4u3Tqyn7VelT3nqp9OVrSaj4HMyMadYCq1n0pFuMLsBll7DsAuZVlfuOVUdBE
	 H2rWTmCs4IWoqYf4o53RF//yIkDQrt+06a/9ltuFjy44bNwwtwWWuPVF9un5C8pYs3HkL
	 ZF0aUrz2dAD7BJmX8kcSKRq6oK4ZCz15ruFKt1DJQbYFR0CYxEokhkInlK7D79tbLMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606832;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ADIRuleOP-NewSCL:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RUzGWjph+Y2qpF2ElgM/1C/2Po1XFMn+2t9m389Gr+8=;
	b=jMoYtmt3azS1MzYrqM2rVPyr0Wl+ROLeUJMPILUGFU4tmxA9oYH5a9+x/f2VNqRuxhrr
	 4cuo6Q1oORffkIsmwr7TwrBPrJNWO8ndTzie6XWLHZtQYf6quCvL/QOdKCb6Vp8PticHZ
	 lQJX+LZPgSOifX4ghDjy/c3lWIZJxHVqJALlypFuOE+nwtT0qSqOLPk5AKJUwQbPKwonI
	 Qh3mUcS9VUx2QXVcjTfb8wI/l6gSl2ZPQc/NkqO7k0NyuOV9E2znoLTe8NKyTE9jvEuHc
	 gMIIAPVtYaZsfEmfvAdkNV2P8uLzxTJvwmAC0rsUj0prB76eG0AveyXjOvVmDJDquHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=IS0NblkX;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=sbcfOoLn;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B5EB60A2612;
	Fri, 18 Dec 2026 15:13:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B5EB60A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=IS0NblkX;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=sbcfOoLn
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEeuv51356050;
	Fri, 18 Dec 2026 10:13:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=RUzGWjph+Y2qpF2ElgM/1C/2Po1XFMn+2t9m389Gr+8=; b=IS0Nblk
	XtOslcEQ1QDDHTBEUdiWSovw5rPv94BY/K4ycRJYO4gIHrx4XP+mPIec2dPGNUPL
	+pcu/HWKCCElJup613NbcD0i6Cfuc6crXIAG03/ONyHbJTXxBMttXyA73Hyt6AlI
	tLpfasMbW6l7g+SoANNwz4oeO0LYdmy+Gxd9lzthO3+5hGQnd0SDqONAZel5KNnO
	v4XzAfqdwyM1uNwsPzdMs1GwFllWtifwGnJcS6SzbHJMd4yoE67jVXqx/IkzbLtF
	PuDntIHxMxs+LDWJhkP29mMnD5CAQiViJLjcFffqCQQxzExBR48942G7NMLVUzcq
	48eK5DvNQp4VIcQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=RUzGW
	jph+Y2qpF2ElgM/1C/2Po1XFMn+2t9m389Gr+8=; b=sbcfOoLnCYpn4nWexYUYs
	po9jdNB+nC7LLS4Xpdn5WSFtPu1ZQfFy1eyPlMXd7oG8LDmwqbq9YsFs+XK9Kluq
	lNWxig8XRRsRiZXTlnne1euGGS0FSvu2MQsX7tWtXBoLpsa0zmbsJi0y07WbTyMb
	NvOjFz3CneFaWu+E8vNwUuu/euJDfitfVOEwfjL5Y0UnfKbqAGIYP/fN8GAyCm6k
	qvUpShVoYlm1l6l47xLNKZrqL+wBk6eTOQykhfk2UFsjZY9oszalCcmtybVUHUbp
	AIitP9mtSVYjamqdeAqa8J+TYj5T38LwifCvBYioz7VoH2woPdb4i90V/zcf0wH5
	g==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jm9amhyea-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 10:13:45 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BIFDhUb032859
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 10:13:43 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by ASHBMBX9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 10:13:43 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Fri, 18 Dec 2026 10:13:43 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.192])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BIFDTIL011142;
	Fri, 18 Dec 2026 10:13:32 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Fri, 18 Dec 2026 16:10:32 +0100
Subject: [PATCH v3 12/21] iio: adc: ad4170-4: Do not drive XTAL2 when using
 the internal clock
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
Message-ID: <20261218-ad419x-release-v3-12-8c0cc98464b5@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797606622; l=1432;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=sOD6aNoZvUUMuHLsOtJKyc/wL51vN0Ih4HH/eEP0qyE=;
 b=qpGaggx+aRNdowNSXlyF5XPfUh8reQR6Ubkb/oKHO6rJc2xvEfh3mnySw6zPtSPyUwRE3TLI6
 hB5ky7+O93/BCju6+betpCUaVFJAgDjedCwn4Gr02KNnpv5LI3ognaw
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Authority-Analysis: v=2.4 cv=c5k+0h9l c=1 sm=1 tr=0 ts=6b254da9 cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=uXIjobp8t2wMuQ0fPvqm:22 a=gAnH3GRIAAAA:8
 a=u7QjEaPfkj0rgrjpyIwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX1mm2lS/D1g4S
 9AbZ5ux+Ekh0iKzAt7p9yV/TkS1jBux2PVmyiFza2fofH+h9nBtyLzbFBfNjdI2M5+1xj735JVu
 Yx125gqIfVTGgvZwhvDjJc/JrmeIfLqBlXCcsnbb1dNosLcmQZOF
X-Proofpoint-ORIG-GUID: Sk4qexdFbT9ILTT4xyq_etbBnfurQp8w
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfXzccNtYYic+Ft
 +LwZDb/FusRGFh9IyvMoTdXHjuszQigAJFW4xqZBPvNeUYSnc0yE6naqpNzAHThPzoZHiDp6X6A
 H3qDTrZa9r6IfWl+1VCPeExl+SN6CIOSJ2E24a/7aMWUC0whdAcMRcT+x3jG1570jba52h1kU4z
 tJjTMFeyZFj/HD4AfPjWPoV1ODeXfg2qq6NVjHTZmc0oU48OQ+ioFxybd2YOHfc6vSUTXkf8uU4
 ysrGvVcXVpTsMazvvRWUWnYInQ+K/+zUU/rbCPWvY9l9/NY8+ucKrniFNn5NCCWPQZ45c45hrq3
 0Me3C+iKWv2mn4pNuRTF6+fTkcARgeT87/KnaaVkVlZocs9ydvyefaKi0KaImmKw9SJVMFc7sWP
 KO9bNswIlfDlp39O1OCzTQ+Kwklil72s4hxMg5cvVlje+Qv/AVu1bJO4mOKM+FKEOKQn9ZUnb6A
 i1XZFVCNcdH5fAm8DvA==
X-Proofpoint-GUID: Sk4qexdFbT9ILTT4xyq_etbBnfurQp8w
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180060

When no external clock is supplied through the clocks property,
ad4170_clock_select() selects CLOCKSEL = 01, which is the internal
oscillator with the clock output routed to the XTAL2 pin on AD4170-4, or
to the CLK pin on AD4190-4 and AD4195-4. That drives the pin at IOVDD
logic level even though nothing requested the clock output, and on
AD4170-4 conflicts with boards that populate a crystal across XTAL1 and
XTAL2 so that either clock source can be selected.

Select CLOCKSEL = 00, internal oscillator with no output, and leave
enabling the clock output to the clock provider.

Fixes: 4e5fde667782 ("iio: adc: ad4170-4: Add clock provider support")
Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 drivers/iio/adc/ad4170-4.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
index 7d2b77c904d7..7188850ab462 100644
--- a/drivers/iio/adc/ad4170-4.c
+++ b/drivers/iio/adc/ad4170-4.c
@@ -2490,7 +2490,7 @@ static int ad4170_clock_select(struct iio_dev *indio_dev)
 		/* Use internal clock reference */
 		st->mclk_hz = AD4170_INT_CLOCK_16MHZ / st->chip->clock_div;
 		st->clock_ctrl |= FIELD_PREP(AD4170_CLOCK_CTRL_CLOCKSEL_MSK,
-					     AD4170_CLOCK_CTRL_CLOCKSEL_INT_OUT);
+					     AD4170_CLOCK_CTRL_CLOCKSEL_INT);
 
 		if (!device_property_present(&st->spi->dev, "#clock-cells"))
 			return 0;

-- 
2.43.0

