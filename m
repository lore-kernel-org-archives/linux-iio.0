Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906853;
	b=wiRjrKaBoHule77if9HVyIa7qnq0qcp0yE/jqbMerfT33odC60xyPxsn1VX4qVW+6ACH
	 zjm9A6CNzzDYIPZoNb9B8f9jBJla3aJVt3QxzRJoq99rDNAI9JVjmga7mNGF17cmCkeVY
	 EegZxrm6vQMjHYIXkvPLTvm8/NaB4hhWufUQomXsq9Uv3xgyZkvFeH5BlsXaVK2cvVAGc
	 XGt7u+SSV+vOeDV+Hfui5oaUQK0rea0M6UgtRSm6ca3pJX1WIRtqrA1Hh8IuKf6TzbJTH
	 jjogf2C6lbO7alLDBgjgZTjc4Yaq6BYjNWbZfeBMUOfjsQF+zbR9fqAZ0/9GSuWOtGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906853;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-ADIRuleOP-NewSCL:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VzA9bKHQYiLo2/cicE2F2dCsubKnEg8spmENCuPBD5U=;
	b=3WLGzRyqKtibYzOOonm7wYkSWl2UK+caZ4ddXZ4Masahzb7Ay8QLwsHKSif7LFasdIt3
	 5jjArE+iUT4fs4T5TubBJdfhZU+ur/2eH4mYvWCkxePfGD1NeBclPMWznQDwVwqUA0HCv
	 yMjvrSIqPuIySGzq+D3DBbYiVONHNMecWIUUKrwEE8NswpX8yB4efWT9z0z60dKcH/LeI
	 sBlt4QNs3yMKJ+GWJf2wStmoEjMz/QbgqF/iJYwWaHoUxrvSfqgSk+zOWCnfLGHEd+9q9
	 VkSevtoVvt53X4pBZPOTwNjEI3+teJ8UVOWSaLIgt7gqEie6vB4ZMbUP/jO7/tDsTTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b="VdWSZD/f";
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=fiKZIv+Z;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ECED606A31A;
	Thu, 10 Dec 2026 12:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ECED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=VdWSZD/f;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=fiKZIv+Z
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA9jIlH4190417;
	Thu, 10 Dec 2026 07:47:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=DKIM; bh=VzA9bKHQYiLo2/ci
	cE2F2dCsubKnEg8spmENCuPBD5U=; b=VdWSZD/fTFrV813LlChMysonamo+FBlZ
	G2WwbRny28oolKRNWhtjmcUnkmRAviNmb+FNytEgWE1mutpv6/b6Qtdfmvit1SXz
	Vk2c6cbFz++6OpV5j/k72vmH7ax8oxeqnzSWNr9ukPodxuNq1+UByyHu7gWxGAdp
	/LRkBIQ8g0j/NZDTj8M5F5iECZU82vJgeEt0gjVOq/xxveFjjp9tlN32v3za1dSU
	3or7wmROhbg6qb0G3sNRQyoFounOotIZQ58ITyufa1OOCm8hlQAEVFG1gx9HmexR
	H5whzIYpvmYECF0YAMid45zKTkQSuvRyu88vlX7lyU0lfDOF/AifLA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=DKIM; bh=VzA9bKHQYiLo2/cicE2F2dCsubK
	nEg8spmENCuPBD5U=; b=fiKZIv+Z+9PzYNN1w2HPldBnO+OH3kYPXRfyuJpoTZ9
	H2KsKWkGIG797bCNzwqHWDRcGdXFj0xdV7k6+Oiwmmi2ntgsVhPiqJ7HhgihxAED
	tQiTXfLXoJy9m8KsRQ1x4dQqet81p4LAJjxcDTxyuQL26BjZ1LfCaa1+vbSH3Gw6
	RFqat7JRETGZgaQ7r3qztvga9QbMqsxJ+AvYRMNq9MAAfoX6n9eIc7vbipfCpCQK
	idE0q3g4+JEgNRLsNSmFFdL9xESAS19pxIk4GZ4v6wMWRfMBS/4rlZJyaMbYcbbZ
	zROAebWKceOjwu+P2XwvyTPwgXqV2uPsyoXyJuXbK5w==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jem61m2aj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:47:17 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6BAClGM1035733
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 07:47:16 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by ASHBMBX8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 07:47:16 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 10 Dec 2026 07:47:16 -0500
Received: from HYB-JRXo5UEs61B.ad.analog.com ([10.66.6.191])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BACl5me017564;
	Thu, 10 Dec 2026 07:47:07 -0500
From: Stefan Popa <stefan.popa@analog.com>
To: Jonathan Cameron <jic23@kernel.org>
CC: David Lechner <dlechner@baylibre.com>,
        =?UTF-8?q?Nuno=20S=C3=A1?=
	<nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>,
        Ciprian Hegbeli
	<ciprian.hegbeli@analog.com>,
        <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        Stefan Popa <stefan.popa@analog.com>
Subject: [PATCH] iio: adc: max40080: disable the unused alert sources
Date: Thu, 10 Dec 2026 14:46:56 +0200
Message-ID: <20261210124656.451705-1-stefan.popa@analog.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MCBTYWx0ZWRfXz4G8iJxTdClU
 YJCpUMuicivctrVm57LQLlhd2LDI1lTEXKCDnpaIseoHD3qh2E43sp1xHDL+0/lodK9xKP7tNMe
 ZzYDgYEBu7Dj4xO6nLF5bhjIv5FF/ZLZiciqBQVxPUcBhTaO56k6
X-Proofpoint-ORIG-GUID: AX23h3b9-WFc7Wv_sryW7Il30YtCB2Ip
X-Authority-Analysis: v=2.4 cv=NZlzRGD4 c=1 sm=1 tr=0 ts=6b1a9f55 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=uXIjobp8t2wMuQ0fPvqm:22 a=gAnH3GRIAAAA:8 a=rQYCVlb5t7r8cgSixpkA:9
X-Proofpoint-GUID: AX23h3b9-WFc7Wv_sryW7Il30YtCB2Ip
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MCBTYWx0ZWRfX5DuW1t76RpDC
 noyu0/dZTT6ZjMGKkEz/j20x2oNFL+vzUGyjKmb1Coyu6nKXRyw6yfkcz73jcfj3fTPt9wcu7+Q
 fx5r+Jm1GpJqMxErI97NOfE9HZZ7/hG6dkcG7zyGjpVG869Oh/syevW85lMdLnV/BU1QLGFc8NY
 Ls3NtY5IqWoppFnX2UTGLgfhRT3xWPhB+ATwz25M9mzn1jcS2bwHSXP5NPidUIAUq4LT4VTnU4V
 l4Z0FKzUOfw/jW0Ob4kDgPm5YMLnOrJJzB1IGs/KiTC3V/DUMJ3HKfp3HASIbx0Lwc8q/SGL1R/
 oySvxEtQRToM+rZDSDDO4js77tdBb63mHLbXt3npsu+oVX7EdNfxsIjaFN/2VkUMPc4sL7l0sgQ
 nQ7vXw7/SRBXi67YIxXAZ0E/m3HagL57euow37GSCZ+wr1Lptb6mG0LUh41VXJoy45IqzIEOxRq
 S3zz1Rkm9BiekYnYkjQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 malwarescore=0 suspectscore=0
 phishscore=0 spamscore=0 adultscore=0 impostorscore=0 clxscore=1011
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100050

The driver does not use the ALERT_ output, but it leaves the interrupt
enable register at its power-on value, which enables every alert source.
According to the datasheet these include the conversion ready flag of
the single-measurement mode the driver uses, and ALERT_ stays asserted
until the flag is cleared by a write to the status register, which the
driver never does.

This matters in two cases:

- A chip with ALERT_ asserted acknowledges the SMBus Alert Response
  Address (0x0c). If another device on the bus has that address,
  transfers to that device can fail.

- If ALERT_ is wired to a shared SMBALERT# line or to an interrupt
  input, the line stays asserted.

Write 0 to the interrupt enable register at init, which also covers
resume.

Fixes: 309bd0104163 ("iio: adc: add MAX40080 current-sense amplifier driver")
Signed-off-by: Stefan Popa <stefan.popa@analog.com>
---
 drivers/iio/adc/max40080.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/iio/adc/max40080.c b/drivers/iio/adc/max40080.c
index c6946eb6ff5b..509dcc12c6a5 100644
--- a/drivers/iio/adc/max40080.c
+++ b/drivers/iio/adc/max40080.c
@@ -41,6 +41,8 @@
 #define  MAX40080_IV_V_MAG_MSK		GENMASK(27, 16)
 #define  MAX40080_IV_VALID_MSK		BIT(31)
 
+#define MAX40080_REG_INT_EN		0x14
+
 /* CFG.mode field values. */
 #define MAX40080_CFG_MODE_STDBY		0x00
 #define MAX40080_CFG_MODE_SINGLE	0x02
@@ -473,6 +475,16 @@ static int max40080_init(struct max40080_state *st)
 	if (ret)
 		return ret;
 
+	/*
+	 * The driver does not use the ALERT_ output. Mask every alert source
+	 * (they are enabled at power-on): a chip with ALERT_ asserted answers
+	 * the SMBus Alert Response Address (0x0c), which can be another
+	 * device's address on the same bus.
+	 */
+	ret = i2c_smbus_write_byte_data(st->client, MAX40080_REG_INT_EN, 0);
+	if (ret)
+		return ret;
+
 	/*
 	 * Use single-measurement mode: the device stays idle and converts once
 	 * per SMBus Quick Command (see max40080_trigger_measurement()), so each

base-commit: 23c47e17ad8c18057f17be2a5beeccde9b5ca112
-- 
2.53.0

