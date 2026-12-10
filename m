Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918147;
	b=qqd6KQmr1GYdyDOxR/VX+OoAb5WjGgMDWis83poVWbB2BSW2BDA+7lMyqjwTnZk8Fq/3
	 JBlQ3J2DqcaEBoyGosHZmUcrOFiac5W3qmuJ2HzfhUWj9fPBUmckMBobuCUJSlCzgNuI5
	 Pu3iVLjrpBKcngWyGDEqotc6nWvsxFPxMhmLTbpG5AmQgZtJYRLxEAOQtmkozqD6sjeeS
	 K8PpxW2RgtQrx7u00cw+PvMewVolMObfPEkqyHe4B87E0W29LSSxk1wGOb0vcHrAM/UCD
	 VR84M2gexgVDrqBO3c45Pa4dIz5cqJ2Bn8zM/RQrJIV1Y7zxuQ7chgsi+FKMGNzASHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918147;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ADIRuleOP-NewSCL:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YHs7fkHoWRpHch7k0qgdfmOn522sU/khnE4oX74bdto=;
	b=HRudj7ka9iBWKUiWcUkO3sK99VxR2QCPOhQvmdAH9gov4IV87HvpZkxdnE4FO5JIIf+T
	 4KSsm7Z4JmhCYvUmsuYVN2vGiBYnXzPr0Tu9pxHAV51JU3rjTjNTgYdQTdorT2EjEv+x7
	 5xBF8lgWhBruUNZRCYZKo7aCvGTOCuRhhtSTPtEAnQyTMN9WyxtSzvUX7ONRpTTwxwnZ8
	 bZAXub0F8m6MqEWCsOqsfHsqB1gRps1GQnHjrgA36tdgJf8ZP7e1vEkO2Cftv2VTbZBbw
	 /sylWeI96vkdZBRNfhrhmvP42P46Quc2g9wVsEvx3s6ANxp4jbPhri/Vp4mLso3kd1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b="ZHwndK/D";
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=PCT5C5Sl;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A9D606A31A;
	Thu, 10 Dec 2026 15:55:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77A9D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=ZHwndK/D;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=PCT5C5Sl
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEjmBm1973456;
	Thu, 10 Dec 2026 10:55:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=YHs7fkHoWRpHch7k0qgdfmOn522sU/khnE4oX74bdto=; b=ZHwndK/
	D3SCiVUQSC1PgZ55oMuEvhYh+tcQOWlom2qGTdDx9NfIgB77pISEYlEWTnPY/+bS
	1r3SSj21c3/23/1vc6zXQeflxh3jYaOm+MTKOtbOuGUVajyG1gYskfiX7GNYRsKS
	LzLUgxJB5RZBm+Nr6yHVuzpT9Ks5wTuhkYuS1b8EJruDktpUDxE+zx3k4DRTGv60
	7yiLvmN+a2AxICfVHN4LW9R0QDwBJH0XyTNOwttwLq+sLtwtFS3c8nUGKA8yJqki
	2Xng7MbWgJKxkV865mbuNS+3nzu0bOS2MW2TI72HG/zD2l4Rj7NWRbT2aUM+62SE
	DqvpzxGhxCp0Mtg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=YHs7f
	kHoWRpHch7k0qgdfmOn522sU/khnE4oX74bdto=; b=PCT5C5Slv3y5Xisgtr6Zp
	oXs7TRLyoZAhTsU2RcltaS3CCnug9uf41MNadqiC/rAp7PF6u4vBDdAGGAWEfUkT
	fVLIf/fxqrjBjQKW/EunpBmsYnpxMrlIC+m4/dv4Mg53TMLkiTmt8TfywXlMLlRS
	jOLaQfv0A2QnhawJgDzD3FhknNNkQ+2UWAN7EUv1h+g5/N/spo8VFXB+ORu1oWcB
	ZIPC0G/8qeW/yUMyJuIuv6bNK7aV0bUh6ZdhLcmkHeFlMXkSMWg/004lUBX5QJzq
	uoZ9DQf5BrR8X6tZYradh8hd3FkMCGyScIQDfIl6E6rMnj4JN0MTk6QtFXs8ntbc
	Q==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jev47akwc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 10:55:38 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6BAFtbb5044304
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 10:55:37 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by ASHBMBX8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 10:55:37 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 10 Dec 2026 10:55:37 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.191])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BAFtO93014078;
	Thu, 10 Dec 2026 10:55:26 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 10 Dec 2026 16:52:23 +0100
Subject: [PATCH v2 11/18] iio: adc: ad4170-4: Fix overflow in sample rate
 fractional part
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
Message-ID: <20261210-ad419x-release-v2-11-f51041539ebe@analog.com>
References: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
In-Reply-To: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796917961; l=2002;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=cdII2Yqwnx0/adx0ixzAgKqcdI1rEURs82Tk2Zfjuyg=;
 b=/Lmus+sGgy24KySfJB4Me3d02MbaDlxRyk/8DTIsqV6V0k8d7e/Gmx+aMFmPlVY72m3GXC9sG
 yhjX+ogi7k8D0WCA9RvFrAgtoMTCfphkNIc3PspWoJbOpliGP2bQpxh
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Authority-Analysis: v=2.4 cv=CeOdd7rl c=1 sm=1 tr=0 ts=6b1acb7a cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22 a=gAnH3GRIAAAA:8
 a=5RUI1PEf0YgR6Tk9f0kA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: j5RXADVUuw-psS_bJW4ButWeirhvaoue
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX/J9KLX9rIf9X
 wSC0hfw5UI0BmRI89une5DxJzZktCRGdCHuHOfu5xZsEMupGGq0NFdRU5EfXTQFRF9TTa08EYnV
 cj48PY1melZ29jS5yGTQkkrb+qF3e/PB9vns+quP9R3ZlN7ZI2nyP0pC3mGQO6Ezgm81EWkHx3S
 Te7hT4XTkxmAO2WmX+I4jSEulEQ8K22Vqt0DMyDmD/OqA4mMsV2lzfeFQ26uVMXQyLWyUHIFVCp
 0G4uRCpluhcczdAs2DelrWwaDMfu/oj6z65NfurD5n0nXQEW5UVpwaQIw5jNgsG5sU09XtFIW5X
 1LOWRu7EZloNUYibUu2Xm2hz0BS7CwEJYsq9urNMun1rpVl+kdNmu6P8CotoZC2RZvXkT1iEQDK
 9l1wiNM7vj8Thv1VMpmE6P12YLC44g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX4YIbaQUNPUkN
 A/LTMTlK9OJJWJKhtmGc0Yq4JWpvDQQbczgMVVs7811XcmM0/8v0ogp0O9l8CAgMf8FUIkiGwq8
 hYjJw3fpC/9FYjLp27SqFtoT+3vN03FK311r+yZKeiqebvSmsRIm
X-Proofpoint-ORIG-GUID: j5RXADVUuw-psS_bJW4ButWeirhvaoue
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0
 phishscore=0 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100063

ad4170_fill_sps_tbl() uses mult_frac() to convert the division
remainder to millionths of a sample per second. MICRO is 1000000UL,
so the multiplication takes place in unsigned long. On 32-bit kernels
the product wraps when the remainder exceeds 4294. With a 16 MHz clock
and FILTER_FS set to 65532, the driver reports 7.001085 Hz instead of
7.629860 Hz.

Widen the remainder to u64 before multiplying by MICRO and use
div_u64() to divide by the 32-bit filter divisor.

Fixes: a770f70b4f5b ("iio: adc: ad4170-4: Add digital filter and sample frequency config support")
Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 drivers/iio/adc/ad4170-4.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
index 7a8009da2b99..7d2b77c904d7 100644
--- a/drivers/iio/adc/ad4170-4.c
+++ b/drivers/iio/adc/ad4170-4.c
@@ -492,7 +492,7 @@ static void ad4170_fill_sps_tbl(struct ad4170_state *st)
 	for (i = 0; i < ARRAY_SIZE(ad4170_sinc3_filt_fs_tbl); i++) {
 		tmp0 = div_u64_rem(st->mclk_hz, 32 * ad4170_sinc3_filt_fs_tbl[i],
 				   &tmp1);
-		tmp1 = mult_frac(tmp1, MICRO, 32 * ad4170_sinc3_filt_fs_tbl[i]);
+		tmp1 = div_u64((u64)tmp1 * MICRO, 32 * ad4170_sinc3_filt_fs_tbl[i]);
 		/* Fill sinc5+avg filter SPS table */
 		st->sps_tbl[AD4170_SINC5_AVG][i][0] = tmp0; /* Integer part */
 		st->sps_tbl[AD4170_SINC5_AVG][i][1] = tmp1; /* Fractional part */
@@ -504,7 +504,7 @@ static void ad4170_fill_sps_tbl(struct ad4170_state *st)
 	/* Sinc5 filter ODR doesn't use all FILTER_FS bits */
 	for (i = 0; i < st->chip->sinc5_filt_fs_tbl_size; i++) {
 		tmp0 = div_u64_rem(st->mclk_hz, 32 * fs_tbl[i], &tmp1);
-		tmp1 = mult_frac(tmp1, MICRO, 32 * fs_tbl[i]);
+		tmp1 = div_u64((u64)tmp1 * MICRO, 32 * fs_tbl[i]);
 		/* Fill sinc5 filter SPS table */
 		st->sps_tbl[AD4170_SINC5][i][0] = tmp0; /* Integer part */
 		st->sps_tbl[AD4170_SINC5][i][1] = tmp1; /* Fractional part */

-- 
2.43.0

