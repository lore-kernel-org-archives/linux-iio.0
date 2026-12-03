Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311250;
	b=xhRBBklrQ1uUDZZtzXu4gvg3SKaGkD72k8gjnKEnSh8Nc5hnTMCiZaKoY6SpATqtFxQ+
	 iAUarbBQ2jRP7UKHCjLLlXvaqyXy8Twf/5RrV4PFxGmu6y/4D6gxsWf47Jt5c+WFMutWl
	 3ACD46hr5rF88lrKHM5gGK7eiJpTEcQpFnF4b7GdhovchZq7W/64AQYPW1vyOpqC5+8h1
	 3w5qgYiZH57fAa2COvWboUrUS+rReXbNVa2J1XgPljqrhgC5BBvjAbQHpYtm+j1J2Zae+
	 ImZWki/aQ/RHr0Qsg4pvFFmFH7Sx3v1ifs2Vh6am+rPuyE7xPTssW5ikhzcwgAfCHTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311250;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ADIRuleOP-NewSCL:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=R7P8YflThCgUcZNT6s4H/beZ1Z3Mjld9hJxMfEQCPGg=;
	b=PAEG3bVzFqhZjEcGh56cCW/er5YyWkcNg+bufIsdqGwOgvxGEvgvTpzF316r/r0eDF7r
	 Y5jGYDU1372fQSGmuTtBmTZ96YcoSqioFUwy+vRBMQO23eGNtUDXqXXmwgc9GHf6nmubN
	 QCBpIfo+bmh2akD6n5y6jmSVMN6i/h/FIIwfZ8ZNeQsvkffwV7ahWTp0demMPlM1VVRq7
	 JtdBsROR5Anvjnth5wENA3pnt0xlg9Zgo4Pa13chtI967hbdGS+05FdV1SWPiagI9M6mV
	 xPqA/lTX4yLYGcaljj/miOZD0eq9/6WQjL/M/BKYcGuvCzAg9JNkCpt0omRG0FGmw/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=X0G35Ldp;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=sLyvw0WT;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F2D60A263E;
	Thu,  3 Dec 2026 15:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84F2D60A263E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=X0G35Ldp;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=sLyvw0WT
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Euew22236479;
	Thu, 3 Dec 2026 10:20:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=R7P8YflThCgUcZNT6s4H/beZ1Z3Mjld9hJxMfEQCPGg=; b=X0G35Ld
	pZ0Tp63/ohBkKoRjfaIGZWu+9AiIVtTE8wKGghFcTvtYIs12gPdmxFex1haHtgNr
	yZsjexjLUI/d1njcqTx/kI2LB7wl21YHta72KSzQm28BIyfKBJEgfqllQtww+Qzr
	1XWZAMa2PA0YRthsPjMv5ChIpAVgOUIB7WkiQXfGhMJZTdWz1XYzqb859J8s4xsX
	e9ZWUWdjR1KpOdl0z2MyvcDYGsG+x2Jys76/XB1JOc4gbx22GITd5LBLK4r40znc
	LbqbJhnUGQ+hKWrzQIFbVMXhjmd0DCog5Uj6+aeeFp1vJrDU23JKsnxuaqN46Smb
	YaQeqhQgt4TGoTg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=R7P8Y
	flThCgUcZNT6s4H/beZ1Z3Mjld9hJxMfEQCPGg=; b=sLyvw0WTg3WVa6OIXQzTU
	zlQ5r2YPBy34obdtKDPG5HFJ7qYoQg7fwoROPGY7VqKMIYtV9khRem7swVwjfsdn
	izCtulpVLnUFua4SSrDxJd3FKP3R5DZUt3IKVtsAvA1zTJ2J+wnsXC3fnf1vZkBa
	2dw5XvnvfkBvlB5T6qJP7db5OlmGafqm4qvysiho6lCeEl7NFIf9RZDpCDpVHonM
	oegPXG+Hgref452ssxnWCgRZ7b9E7l+isDW10z8dofSN5qStKPt5+kE4EFJ4Mu2Q
	/uUTXcP6a0QEJY2sHdDVN6+TXI7+0p2C9Fh4/Ug1FTDQc24XjiYbWb3/lFcNK8s5
	g==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4janpc6dx1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:20:34 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6B3FKXpn058047
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 3 Dec 2026 10:20:33 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by ASHBMBX9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 10:20:32 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 3 Dec 2026 10:20:32 -0500
Received: from HYB-e1y2fvUQ3cx.ad.analog.com (HYB-e1y2fvUQ3cx.ad.analog.com [10.44.3.64])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6B3FJrOx030373;
	Thu, 3 Dec 2026 10:20:28 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 3 Dec 2026 16:19:54 +0100
Subject: [PATCH 14/18] iio: adc: ad4170-4: Require equal chopped excitation
 currents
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
Message-ID: <20261203-ad419x-release-v1-14-18578ab50524@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796311193; l=2197;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=73AH6Tv+YCioEgzhEc69G3tkfq9I1AUmbpCEj5lo684=;
 b=drMezOiZzFGjChXiViOf6R/xJw/2CMcpMsSiV6cCTT5hfez/xKJaE2CMdQ+eJcyGcAWfsrEkK
 yYKtkw9ADsqAcVu229sR2C6WXOsmz2BOqyj7NWkjeDKxJJQXcqT1FCQ
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-GUID: DVsWRK6cBaVmWgNTYpWrGq_TkgyNc5XD
X-Proofpoint-ORIG-GUID: DVsWRK6cBaVmWgNTYpWrGq_TkgyNc5XD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfXw9iZ9ghyE3cL
 ZrmYpjDJiFiYKOK/+Ht5zpjAgZobH+34jgPzJLiJxcn2UY/mShAcAuOMi87kgJ3jWFSiQZYetvV
 O1CvL3Ltd1zAze6cbCWJWZUlrNwM2f0sXdQJeum7OWVoSeEXzrp1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfX3DOBKJb2xMUS
 3UhTQ/fBPAk8BkqumcKqLIznVIkyn4lqLbdI4WaBfzpHG4puIN3b059wXvTz+6vgWufzXzlLrY9
 3KAejs5xbNdpL4arNkQeO5O8HewBE2xdYBkb9twhJ6dkX/brHAW9gviGSsXvGq00SkBc7vOyQrz
 i3xOhGXxNoHrzPbsk6zkVU7mdnN01n7P0oF4bqRQcxxJL0LOhsyR5XGogtInd6zBjATbQEXt+H/
 otZd9nectsoZlagG+rISyYZu2l7swhT1qnurc67jvwA/KKxovWmqnQAcNsoNF0+Ue/WJBgQTKQb
 BABOeUbUkKq2BWEcKw0Vda4EydWguzLxXoJabTk2ScBL5TggWV/iLhSMOU7WGQc1E5iezfBbcpN
 q4BdlmODFtQAZMuCItsqa990bQQkydOIUDdCHBaoL6cxUjuqxWm3AMHi5Y3D5BYH4m5AbAS9cRK
 O9yPhVjR6MkTHRkWsaA==
X-Authority-Analysis: v=2.4 cv=X9fHu2Te c=1 sm=1 tr=0 ts=6b1188c2 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22 a=gAnH3GRIAAAA:8
 a=SXNi5e0LU1CtJrxljHMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 clxscore=1015
 spamscore=0 phishscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030061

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
 drivers/iio/adc/ad4170-4.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
index b96b6810e6ac..424be6fb851e 100644
--- a/drivers/iio/adc/ad4170-4.c
+++ b/drivers/iio/adc/ad4170-4.c
@@ -1948,6 +1948,20 @@ static int ad4170_setup_current_src(struct ad4170_state *st,
 	unsigned int exc_cur_pair, i, j;
 	int ret;
 
+	if (ac_excited) {
+		if ((num_exc_pins != 2 && num_exc_pins != 4) ||
+		    num_exc_pins > st->chip->num_current_src)
+			return dev_err_probe(&st->spi->dev, -EINVAL,
+					     "Invalid excitation pin count for current chopping: %d\n",
+					     num_exc_pins);
+
+		/* Chopped excitation currents are swapped in pairs of equal value. */
+		for (i = 0; i < num_exc_pins; i += 2)
+			if (!exc_curs[i] || exc_curs[i] != exc_curs[i + 1])
+				return dev_err_probe(&st->spi->dev, -EINVAL,
+						     "Chopped excitation currents must be equal and nonzero\n");
+	}
+
 	for (i = 0; i < num_exc_pins; i++) {
 		unsigned int exc_cur = exc_curs[i];
 		unsigned int pin = exc_pins[i];
@@ -1973,11 +1987,6 @@ static int ad4170_setup_current_src(struct ad4170_state *st,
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

-- 
2.43.0

