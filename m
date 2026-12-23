Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797989671;
	b=hU9tr8ZsLe9FP501dMToQjGrtycoJtNBIAArMtx4bqmgff9TVRl+k/vDskM4BCkFnozs
	 weSFIqijC/JPcromnzmD2dpTAiUjvKogHvHgqAbRzAFuJSgCjPhvMAW1s4rYCisLJZ5ja
	 Fu7Vse994jC5wByiKQA/uZR/QDHJswvjuqyncPRbWmJWPrCW+AJobMKpGlg0iuY66AXRG
	 n1d0b7j23uHXs7iZNRPlv6UUGfqSSh83P5Id8fJPxA2yujsPBxhu3ZVcMf0AcgpRRvwEi
	 ggpgKmO/FA1ul7jX0g0yKFSSz2HV0PmK48gWSTPPCDPqT5OkwNq3GwyNuSJaXbRPjfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797989671;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-ADIRuleOP-NewSCL:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aECd7oltw2Yp3oLEnF4Bk3Tw+D4EzYv71y9ZmfeU9I0=;
	b=sMdeLR0yDCE//HGyiqyimKWEZP8o5wkmtw/IkhM27VqraJq605J0Ka/DkUGrubbDmp75
	 9zuCI6k7Uo3X0GRQ5SMbYJ5CpDGl906lyamc38IlwCBEX6SQQG0aCmBznTAhUH4P2z1pU
	 N/png+AYHJQw/COLNV6bsZzap3j5hv4x2u61TSf9FGp0BcQo+G0ckAx8QJ/bLSHvNY5TY
	 zOD3h3TXovmplXhuKIs/bvwplWsLpgMeyDLRlZ7ezebGgutL7dQexYwOeDP63K0BAsvq0
	 SglOUNxqu+RPvGh5hbixOvrMdNWxH0tWL0TaHVhIiS1LvCEZLrfitAFdtxA4gXh8Vvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=nhgcgZQZ;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=DcgoeRZT;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6244B606A31A;
	Wed, 23 Dec 2026 01:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6244B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=nhgcgZQZ;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=DcgoeRZT
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN0ibSN1252507;
	Tue, 22 Dec 2026 20:34:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=aECd7oltw2Yp3oLEnF4Bk3Tw+D4EzYv71y9ZmfeU9I0=; b=nhgcgZQ
	Z0s3XSdp/XKsykJkBAHqO0uHFzCkYJ+xSOo9i76/fkNoUznYB9qY1N6jDFApilBj
	JRJKUBAaFW6K8tVWU1/WlQmf3oaqTy5FAyyeGKoN5ptXfipMfGBu0f4/umyGV1Zu
	BedckUlN0S+52F2aAX0Otze4IF0JOPYAcZXt21/TE/jeuAlT/mJ7WgO+QBy8IUPN
	LMTOw1Ri5skMtCaIy6dSrXZLUoO49GC83GGupdTDha6BkA0QqPXgURPJstHZKWv6
	RMfpGfkM5JbuDayI5oR2UeqtcvnOywOYbfrIQh4hgrIJTaj0bs/wCZ82qSP6CTa+
	tbEEQSqvGYV79PA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=aECd7
	oltw2Yp3oLEnF4Bk3Tw+D4EzYv71y9ZmfeU9I0=; b=DcgoeRZThMZr3AksodxMX
	Tit/rYWkVgpDsGD1PznO1zIpvUY6k135O3DtwIjVTCC5jys7r14McZg3Agdui7yW
	S1s/c75inSUGeWB32vLf42UmhAgQXBTCOci5M2L/rsaE8p/ZYWHXkB61kGWRVsjp
	o6V80LbQfeEyv2qunlYl2HDFj1TXlxx/heKMDrWog0je8OnxD8gMWH7TzVKzfzw5
	wglwe1gNkE05r6dwVFnpA9UzKMkx/C11OHOp4fg1gQKXFLGc/y1u7k9jj6uvIQxm
	1IrYxaJiN/+JaB+FIGpK7yN6QlMWKuqFOzXAPjgyklVnG9eH9UOmpVza/iuRKDwL
	Q==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jpy3mhukq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 20:34:28 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BN1YRis063245
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 22 Dec 2026 20:34:27 -0500
Received: from ASHBCASHYB4.ad.analog.com (10.64.17.132) by
 ASHBMBX8.ad.analog.com (10.64.17.5) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 22 Dec 2026 20:34:26 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by
 ASHBCASHYB4.ad.analog.com (10.64.17.132) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 22 Dec 2026 20:34:26 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 22 Dec 2026 20:34:26 -0500
Received: from JSANTO12-L01.ad.analog.com ([10.66.6.192])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BN1YF1m001256;
	Tue, 22 Dec 2026 20:34:17 -0500
From: Jonathan Santos <jonathan.santos@analog.com>
To: <linux-iio@vger.kernel.org>, <linux@analog.com>,
        <devicetree@vger.kernel.org>
CC: Jonathan Santos <Jonathan.Santos@analog.com>, <marcelo.schmitt@analog.com>,
        <nuno.sa@analog.com>, <Michael.Hennerich@analog.com>,
        <jic23@kernel.org>, <dlechner@baylibre.com>, <andy@kernel.org>,
        <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>
Subject: [PATCH v2 2/3] iio: adc: ad4000: Use HZ_PER_KHZ and HZ_PER_MHZ for sample rates
Date: Tue, 22 Dec 2026 22:34:03 -0300
Message-ID: <ebb3b9c9e8e8854fcd356f42e1a5fc0b3900b3ad.1797985718.git.Jonathan.Santos@analog.com>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <cover.1797985718.git.Jonathan.Santos@analog.com>
References: <cover.1797985718.git.Jonathan.Santos@analog.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwNiBTYWx0ZWRfX8nidZvB7nogS
 1c3DibxC3jKKKR7T/L1IhsHFRscYC5Zw0b6ps9DLeSHs0Xf3cSE3QiJC0jZsCTx23xgiW/sAGoJ
 93m9D+1aRBGuSAR6P9jnR084kk5N+LOvRQT3hdXqEMZYy/JyLYSsnYfaofDIiN66gGCSQpPEhac
 t8hWD4hKpNwQTETIT2WMhWYYoBQBDAFKQWIK92XgEHxcYyQEyqibHK9aIeljtRAus6PQ+/dXvu7
 HtwowreS9lGrYDiZSZlcFNDAgKGEankLfXLB18FhGzCuScckK2FbrcEmBuab0A9Gd6T4qDa5EnO
 hezdBxdOETdNmoztWZl2LX3obh0pyut06MJLCE19X1rRIIoYD4TMFTJOEaO3vM77eWYjLU9jiXg
 rvDlkAjfEMhmhRICopdFUmUtOEt3uL62lY4o5kLyi8KXvsRry6OVtNQAtKghYJRBOnHKFCIAUhf
 rg038tF0IhDrmmXEiLA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwNiBTYWx0ZWRfX2iGSYClcLKsh
 SDKHabcSzllGrlQnPCixJRVqcN1wi1R7GBzlN89p5KLxTK00r2508IH7Qsa/n3zRQjGQpWXNniN
 KIt/khEq+mTpy4uGD9tJLhBK2H1qQ42ITI53tepxPXmI/yT/LTZ4
X-Proofpoint-GUID: Ky6xnaB3M8ifh2Pg8SVl4tkBTUTQNzV1
X-Authority-Analysis: v=2.4 cv=e6KT2qp/ c=1 sm=1 tr=0 ts=6b2b2524 cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=uXIjobp8t2wMuQ0fPvqm:22 a=gAnH3GRIAAAA:8 a=rZ_mdP13PCeaaeyQIBAA:9
X-Proofpoint-ORIG-GUID: Ky6xnaB3M8ifh2Pg8SVl4tkBTUTQNzV1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_01,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230006

From: Jonathan Santos <Jonathan.Santos@analog.com>

Generic MEGA and KILO macros are being used to express frequencies
throughout the driver. Replace them with unit specific HZ_PER_KHZ and
HZ_PER_MHZ macros from <linux/units.h> to make the intent clearer.

Both pairs expand to the same values, so there is no functional change.

Signed-off-by: Jonathan Santos <Jonathan.Santos@analog.com>
---
 drivers/iio/adc/ad4000.c | 62 ++++++++++++++++++++--------------------
 1 file changed, 31 insertions(+), 31 deletions(-)

diff --git a/drivers/iio/adc/ad4000.c b/drivers/iio/adc/ad4000.c
index a33896b2cf97..d9e759d33fbf 100644
--- a/drivers/iio/adc/ad4000.c
+++ b/drivers/iio/adc/ad4000.c
@@ -211,7 +211,7 @@ static const struct ad4000_chip_info ad4000_chip_info = {
 	.offload_chan_spec = AD4000_PSEUDO_DIFF_CHANNEL('u', 16, 0, 1),
 	.reg_access_offload_chan_spec = AD4000_PSEUDO_DIFF_CHANNEL('u', 16, 1, 1),
 	.time_spec = &ad4000_t_spec,
-	.max_rate_hz = 2 * MEGA,
+	.max_rate_hz = 2 * HZ_PER_MHZ,
 };
 
 static const struct ad4000_chip_info ad4001_chip_info = {
@@ -221,7 +221,7 @@ static const struct ad4000_chip_info ad4001_chip_info = {
 	.offload_chan_spec = AD4000_DIFF_CHANNEL('s', 16, 0, 1),
 	.reg_access_offload_chan_spec = AD4000_DIFF_CHANNEL('s', 16, 1, 1),
 	.time_spec = &ad4000_t_spec,
-	.max_rate_hz = 2 * MEGA,
+	.max_rate_hz = 2 * HZ_PER_MHZ,
 };
 
 static const struct ad4000_chip_info ad4002_chip_info = {
@@ -231,7 +231,7 @@ static const struct ad4000_chip_info ad4002_chip_info = {
 	.offload_chan_spec = AD4000_PSEUDO_DIFF_CHANNEL('u', 18, 0, 1),
 	.reg_access_offload_chan_spec = AD4000_PSEUDO_DIFF_CHANNEL('u', 18, 1, 1),
 	.time_spec = &ad4000_t_spec,
-	.max_rate_hz = 2 * MEGA,
+	.max_rate_hz = 2 * HZ_PER_MHZ,
 };
 
 static const struct ad4000_chip_info ad4003_chip_info = {
@@ -241,7 +241,7 @@ static const struct ad4000_chip_info ad4003_chip_info = {
 	.offload_chan_spec = AD4000_DIFF_CHANNEL('s', 18, 0, 1),
 	.reg_access_offload_chan_spec = AD4000_DIFF_CHANNEL('s', 18, 1, 1),
 	.time_spec = &ad4000_t_spec,
-	.max_rate_hz = 2 * MEGA,
+	.max_rate_hz = 2 * HZ_PER_MHZ,
 };
 
 static const struct ad4000_chip_info ad4004_chip_info = {
@@ -251,7 +251,7 @@ static const struct ad4000_chip_info ad4004_chip_info = {
 	.offload_chan_spec = AD4000_PSEUDO_DIFF_CHANNEL('u', 16, 0, 1),
 	.reg_access_offload_chan_spec = AD4000_PSEUDO_DIFF_CHANNEL('u', 16, 1, 1),
 	.time_spec = &ad4000_t_spec,
-	.max_rate_hz = 1 * MEGA,
+	.max_rate_hz = 1 * HZ_PER_MHZ,
 };
 
 static const struct ad4000_chip_info ad4005_chip_info = {
@@ -261,7 +261,7 @@ static const struct ad4000_chip_info ad4005_chip_info = {
 	.offload_chan_spec = AD4000_DIFF_CHANNEL('s', 16, 0, 1),
 	.reg_access_offload_chan_spec = AD4000_DIFF_CHANNEL('s', 16, 1, 1),
 	.time_spec = &ad4000_t_spec,
-	.max_rate_hz = 1 * MEGA,
+	.max_rate_hz = 1 * HZ_PER_MHZ,
 };
 
 static const struct ad4000_chip_info ad4006_chip_info = {
@@ -271,7 +271,7 @@ static const struct ad4000_chip_info ad4006_chip_info = {
 	.offload_chan_spec = AD4000_PSEUDO_DIFF_CHANNEL('u', 18, 0, 1),
 	.reg_access_offload_chan_spec = AD4000_PSEUDO_DIFF_CHANNEL('u', 18, 1, 1),
 	.time_spec = &ad4000_t_spec,
-	.max_rate_hz = 1 * MEGA,
+	.max_rate_hz = 1 * HZ_PER_MHZ,
 };
 
 static const struct ad4000_chip_info ad4007_chip_info = {
@@ -281,7 +281,7 @@ static const struct ad4000_chip_info ad4007_chip_info = {
 	.offload_chan_spec = AD4000_DIFF_CHANNEL('s', 18, 0, 1),
 	.reg_access_offload_chan_spec = AD4000_DIFF_CHANNEL('s', 18, 1, 1),
 	.time_spec = &ad4000_t_spec,
-	.max_rate_hz = 1 * MEGA,
+	.max_rate_hz = 1 * HZ_PER_MHZ,
 };
 
 static const struct ad4000_chip_info ad4008_chip_info = {
@@ -291,7 +291,7 @@ static const struct ad4000_chip_info ad4008_chip_info = {
 	.offload_chan_spec = AD4000_PSEUDO_DIFF_CHANNEL('u', 16, 0, 1),
 	.reg_access_offload_chan_spec = AD4000_PSEUDO_DIFF_CHANNEL('u', 16, 1, 1),
 	.time_spec = &ad4000_t_spec,
-	.max_rate_hz = 500 * KILO,
+	.max_rate_hz = 500 * HZ_PER_KHZ,
 };
 
 static const struct ad4000_chip_info ad4010_chip_info = {
@@ -301,7 +301,7 @@ static const struct ad4000_chip_info ad4010_chip_info = {
 	.offload_chan_spec = AD4000_PSEUDO_DIFF_CHANNEL('u', 18, 0, 1),
 	.reg_access_offload_chan_spec = AD4000_PSEUDO_DIFF_CHANNEL('u', 18, 1, 1),
 	.time_spec = &ad4000_t_spec,
-	.max_rate_hz = 500 * KILO,
+	.max_rate_hz = 500 * HZ_PER_KHZ,
 };
 
 static const struct ad4000_chip_info ad4011_chip_info = {
@@ -311,7 +311,7 @@ static const struct ad4000_chip_info ad4011_chip_info = {
 	.offload_chan_spec = AD4000_DIFF_CHANNEL('s', 18, 0, 1),
 	.reg_access_offload_chan_spec = AD4000_DIFF_CHANNEL('s', 18, 1, 1),
 	.time_spec = &ad4000_t_spec,
-	.max_rate_hz = 500 * KILO,
+	.max_rate_hz = 500 * HZ_PER_KHZ,
 };
 
 static const struct ad4000_chip_info ad4020_chip_info = {
@@ -321,7 +321,7 @@ static const struct ad4000_chip_info ad4020_chip_info = {
 	.offload_chan_spec = AD4000_DIFF_CHANNEL('s', 20, 0, 1),
 	.reg_access_offload_chan_spec = AD4000_DIFF_CHANNEL('s', 20, 1, 1),
 	.time_spec = &ad4020_t_spec,
-	.max_rate_hz = 1800 * KILO,
+	.max_rate_hz = 1800 * HZ_PER_KHZ,
 };
 
 static const struct ad4000_chip_info ad4021_chip_info = {
@@ -331,7 +331,7 @@ static const struct ad4000_chip_info ad4021_chip_info = {
 	.offload_chan_spec = AD4000_DIFF_CHANNEL('s', 20, 0, 1),
 	.reg_access_offload_chan_spec = AD4000_DIFF_CHANNEL('s', 20, 1, 1),
 	.time_spec = &ad4020_t_spec,
-	.max_rate_hz = 1 * MEGA,
+	.max_rate_hz = 1 * HZ_PER_MHZ,
 };
 
 static const struct ad4000_chip_info ad4022_chip_info = {
@@ -341,7 +341,7 @@ static const struct ad4000_chip_info ad4022_chip_info = {
 	.offload_chan_spec = AD4000_DIFF_CHANNEL('s', 20, 0, 1),
 	.reg_access_offload_chan_spec = AD4000_DIFF_CHANNEL('s', 20, 1, 1),
 	.time_spec = &ad4020_t_spec,
-	.max_rate_hz = 500 * KILO,
+	.max_rate_hz = 500 * HZ_PER_KHZ,
 };
 
 static const struct ad4000_chip_info adaq4001_chip_info = {
@@ -352,7 +352,7 @@ static const struct ad4000_chip_info adaq4001_chip_info = {
 	.reg_access_offload_chan_spec = AD4000_DIFF_CHANNEL('s', 16, 1, 1),
 	.time_spec = &ad4000_t_spec,
 	.has_hardware_gain = true,
-	.max_rate_hz = 2 * MEGA,
+	.max_rate_hz = 2 * HZ_PER_MHZ,
 };
 
 static const struct ad4000_chip_info adaq4003_chip_info = {
@@ -363,7 +363,7 @@ static const struct ad4000_chip_info adaq4003_chip_info = {
 	.reg_access_offload_chan_spec = AD4000_DIFF_CHANNEL('s', 18, 1, 1),
 	.time_spec = &ad4000_t_spec,
 	.has_hardware_gain = true,
-	.max_rate_hz = 2 * MEGA,
+	.max_rate_hz = 2 * HZ_PER_MHZ,
 };
 
 static const struct ad4000_chip_info ad7685_chip_info = {
@@ -371,7 +371,7 @@ static const struct ad4000_chip_info ad7685_chip_info = {
 	.chan_spec = AD4000_PSEUDO_DIFF_CHANNELS('u', 16, 0),
 	.offload_chan_spec = AD4000_PSEUDO_DIFF_CHANNEL('u', 16, 0, 1),
 	.time_spec = &ad7687_t_spec,
-	.max_rate_hz = 250 * KILO,
+	.max_rate_hz = 250 * HZ_PER_KHZ,
 };
 
 static const struct ad4000_chip_info ad7686_chip_info = {
@@ -379,7 +379,7 @@ static const struct ad4000_chip_info ad7686_chip_info = {
 	.chan_spec = AD4000_PSEUDO_DIFF_CHANNELS('u', 16, 0),
 	.offload_chan_spec = AD4000_PSEUDO_DIFF_CHANNEL('u', 16, 0, 1),
 	.time_spec = &ad7686_t_spec,
-	.max_rate_hz = 500 * KILO,
+	.max_rate_hz = 500 * HZ_PER_KHZ,
 };
 
 static const struct ad4000_chip_info ad7687_chip_info = {
@@ -387,7 +387,7 @@ static const struct ad4000_chip_info ad7687_chip_info = {
 	.chan_spec = AD4000_DIFF_CHANNELS('s', 16, 0),
 	.offload_chan_spec = AD4000_DIFF_CHANNEL('s', 16, 0, 1),
 	.time_spec = &ad7687_t_spec,
-	.max_rate_hz = 250 * KILO,
+	.max_rate_hz = 250 * HZ_PER_KHZ,
 };
 
 static const struct ad4000_chip_info ad7688_chip_info = {
@@ -395,7 +395,7 @@ static const struct ad4000_chip_info ad7688_chip_info = {
 	.chan_spec = AD4000_DIFF_CHANNELS('s', 16, 0),
 	.offload_chan_spec = AD4000_DIFF_CHANNEL('s', 16, 0, 1),
 	.time_spec = &ad7686_t_spec,
-	.max_rate_hz = 500 * KILO,
+	.max_rate_hz = 500 * HZ_PER_KHZ,
 };
 
 static const struct ad4000_chip_info ad7690_chip_info = {
@@ -403,7 +403,7 @@ static const struct ad4000_chip_info ad7690_chip_info = {
 	.chan_spec = AD4000_DIFF_CHANNELS('s', 18, 0),
 	.offload_chan_spec = AD4000_DIFF_CHANNEL('s', 18, 0, 1),
 	.time_spec = &ad7690_t_spec,
-	.max_rate_hz = 400 * KILO,
+	.max_rate_hz = 400 * HZ_PER_KHZ,
 };
 
 static const struct ad4000_chip_info ad7691_chip_info = {
@@ -411,7 +411,7 @@ static const struct ad4000_chip_info ad7691_chip_info = {
 	.chan_spec = AD4000_DIFF_CHANNELS('s', 18, 0),
 	.offload_chan_spec = AD4000_DIFF_CHANNEL('s', 18, 0, 1),
 	.time_spec = &ad7691_t_spec,
-	.max_rate_hz = 250 * KILO,
+	.max_rate_hz = 250 * HZ_PER_KHZ,
 };
 
 static const struct ad4000_chip_info ad7693_chip_info = {
@@ -419,7 +419,7 @@ static const struct ad4000_chip_info ad7693_chip_info = {
 	.chan_spec = AD4000_DIFF_CHANNELS('s', 16, 0),
 	.offload_chan_spec = AD4000_DIFF_CHANNEL('s', 16, 0, 1),
 	.time_spec = &ad7686_t_spec,
-	.max_rate_hz = 500 * KILO,
+	.max_rate_hz = 500 * HZ_PER_KHZ,
 };
 
 static const struct ad4000_chip_info ad7942_chip_info = {
@@ -427,7 +427,7 @@ static const struct ad4000_chip_info ad7942_chip_info = {
 	.chan_spec = AD4000_PSEUDO_DIFF_CHANNELS('u', 14, 0),
 	.offload_chan_spec = AD4000_PSEUDO_DIFF_CHANNEL('u', 14, 0, 1),
 	.time_spec = &ad7687_t_spec,
-	.max_rate_hz = 250 * KILO,
+	.max_rate_hz = 250 * HZ_PER_KHZ,
 };
 
 static const struct ad4000_chip_info ad7946_chip_info = {
@@ -435,7 +435,7 @@ static const struct ad4000_chip_info ad7946_chip_info = {
 	.chan_spec = AD4000_PSEUDO_DIFF_CHANNELS('u', 14, 0),
 	.offload_chan_spec = AD4000_PSEUDO_DIFF_CHANNEL('u', 14, 0, 1),
 	.time_spec = &ad7686_t_spec,
-	.max_rate_hz = 500 * KILO,
+	.max_rate_hz = 500 * HZ_PER_KHZ,
 };
 
 static const struct ad4000_chip_info ad7980_chip_info = {
@@ -443,7 +443,7 @@ static const struct ad4000_chip_info ad7980_chip_info = {
 	.chan_spec = AD4000_PSEUDO_DIFF_CHANNELS('u', 16, 0),
 	.offload_chan_spec = AD4000_PSEUDO_DIFF_CHANNEL('u', 16, 0, 1),
 	.time_spec = &ad7980_t_spec,
-	.max_rate_hz = 1 * MEGA,
+	.max_rate_hz = 1 * HZ_PER_MHZ,
 };
 
 static const struct ad4000_chip_info ad7982_chip_info = {
@@ -451,7 +451,7 @@ static const struct ad4000_chip_info ad7982_chip_info = {
 	.chan_spec = AD4000_DIFF_CHANNELS('s', 18, 0),
 	.offload_chan_spec = AD4000_DIFF_CHANNEL('s', 18, 0, 1),
 	.time_spec = &ad7980_t_spec,
-	.max_rate_hz = 1 * MEGA,
+	.max_rate_hz = 1 * HZ_PER_MHZ,
 };
 
 static const struct ad4000_chip_info ad7983_chip_info = {
@@ -459,7 +459,7 @@ static const struct ad4000_chip_info ad7983_chip_info = {
 	.chan_spec = AD4000_PSEUDO_DIFF_CHANNELS('u', 16, 0),
 	.offload_chan_spec = AD4000_PSEUDO_DIFF_CHANNEL('u', 16, 0, 1),
 	.time_spec = &ad7983_t_spec,
-	.max_rate_hz = 1 * MEGA + 333 * KILO + 333,
+	.max_rate_hz = 1 * HZ_PER_MHZ + 333 * HZ_PER_KHZ + 333,
 };
 
 static const struct ad4000_chip_info ad7984_chip_info = {
@@ -467,7 +467,7 @@ static const struct ad4000_chip_info ad7984_chip_info = {
 	.chan_spec = AD4000_DIFF_CHANNELS('s', 18, 0),
 	.offload_chan_spec = AD4000_DIFF_CHANNEL('s', 18, 0, 1),
 	.time_spec = &ad7983_t_spec,
-	.max_rate_hz = 1 * MEGA + 333 * KILO + 333,
+	.max_rate_hz = 1 * HZ_PER_MHZ + 333 * HZ_PER_KHZ + 333,
 };
 
 static const struct ad4000_chip_info ad7988_1_chip_info = {
@@ -475,7 +475,7 @@ static const struct ad4000_chip_info ad7988_1_chip_info = {
 	.chan_spec = AD4000_PSEUDO_DIFF_CHANNELS('u', 16, 0),
 	.offload_chan_spec = AD4000_PSEUDO_DIFF_CHANNEL('u', 16, 0, 1),
 	.time_spec = &ad7988_1_t_spec,
-	.max_rate_hz = 100 * KILO,
+	.max_rate_hz = 100 * HZ_PER_KHZ,
 };
 
 static const struct ad4000_chip_info ad7988_5_chip_info = {
@@ -483,7 +483,7 @@ static const struct ad4000_chip_info ad7988_5_chip_info = {
 	.chan_spec = AD4000_PSEUDO_DIFF_CHANNELS('u', 16, 0),
 	.offload_chan_spec = AD4000_PSEUDO_DIFF_CHANNEL('u', 16, 0, 1),
 	.time_spec = &ad7686_t_spec,
-	.max_rate_hz = 500 * KILO,
+	.max_rate_hz = 500 * HZ_PER_KHZ,
 };
 
 static const struct spi_offload_config ad4000_offload_config = {
-- 
2.34.1

