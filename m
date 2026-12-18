Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606816;
	b=WI3zc3JgPe15HgKZ6Ny0YV4s4HDUIRSJDigz6wN8ceq6sYZK1jfl259zAS3pijFnIYBt
	 pbKJ2e1qQGqSpkjx+1rUTju+oLmpyZEhNWdP4tbzZMu7OWu4tUe5jUQWfK5vjVPHCACQb
	 5hfKNYwmu6YmNlkfLbbkWJK/ctkf5rt0JA1x2j91CjdJ3+Cyh3UfEYSwDlUJTW+MtSwEh
	 flCI7xQn05M2tXz6fAkSR9zkk/Dahg9cMd+LR1JjKpF1IussUvyzX5Sdd0boYdgMKL7qF
	 yEwbRXiWT6+pk5Qe/OJSFuvOjI2oulc/CHsG9aPQUB+hXPJPJAPtUCPTiB6bmO8AxEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606816;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-ADIRuleOP-NewSCL:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YHs7fkHoWRpHch7k0qgdfmOn522sU/khnE4oX74bdto=;
	b=2VWXdMWtksWSeXrXncSEVgNSj3lYq0xVMr2YDJeRRO2L2w+CmWe47tTze1VVck7m+odn
	 39hm5vmpFBDKoU5LWInutKgzFmJT5HFL1CPYoPThpsJS3AOdwGZ+5pSQwMEIn0FopiAVL
	 Hg7gn/AeFAzODTOea3S01fjQqma5ljWQGoa4ycEuhdU8VpdTNMnrUp/gCLip/M8dn7tQM
	 VdL+HXgYncOj7PsQRMZdE5H3fly2Kbn0CwTQtyN6nh8/so9RLGC9TqkqBdrsssBDtu9CO
	 c/zXWZdi7dr5vJcujq0lG3BUyMaUSCPebwKSc00bzDiaoo2BBESoVKpQj9wV40N9gHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=XEY8pgFH;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=rZNRMnGF;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A5BA606B12F;
	Fri, 18 Dec 2026 15:13:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A5BA606B12F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=XEY8pgFH;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=rZNRMnGF
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEfc0K3322535;
	Fri, 18 Dec 2026 10:13:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=YHs7fkHoWRpHch7k0qgdfmOn522sU/khnE4oX74bdto=; b=XEY8pgF
	HMkR8Vutq2vtc1R8GZJaKLRI071E9NSGnMoXVIisGwBV3PxanZ3PV9pzl1wOYtud
	0Zv+BiNTt2fg3fhH5xBDrt7Rd58lse863oEyfZLaxGQyXhAmgSNjfbgJlGEXjjml
	4BcpbtQMsPiIWyj61hZyBXUts1oGca67nas+1Hsjb0Es9IU77SAc/f1UBQ70c6Xs
	g/a/llvRHllyDi4un9nnSJKqYDFP/tuqUNsAa9AdYXfYX3MWThhaDulGfxmASci5
	M42irwxUEUweje4cSRFv0txf2EU+nc5XnVfZ84Gk5whTKUtlEbA4t6bGZ+nhOkw1
	yuWpfEJ4BhdfODQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=YHs7f
	kHoWRpHch7k0qgdfmOn522sU/khnE4oX74bdto=; b=rZNRMnGFrE+ip5Jc4UbrH
	Q/g4eTZ9GIIJzIB591Km8FbF3Ai5f5VVpmRQckXNUfKSYKYt8xAhPxP/WSU7x896
	T0J9USrZgvj+kpjhgxj5F25efFWMvELlsgX87f4r5ZrV/YNdEaKIp/b7LgNcTbma
	0PIxSlgQnov7xDaI5N0bwUvdVB0EOOQ3BpzYMob1/mDrDdPv3spgfWtR0StiyoEe
	np48OLKS9Qx9MCqnYelqCG3QNkcRLLPa0eqi4ZEPhcr76o6nTTBCTYrmDUAC/A7o
	oJlB5MSIs4HOHqY+0YNIy1+Ji16UiY/2STjrCXC9co6a574M5wdvRZ50oJEuX5LG
	w==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jm5pp2gfs-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 10:13:31 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BIFDTEj032835
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 10:13:30 -0500
Received: from ASHBCASHYB4.ad.analog.com (10.64.17.132) by
 ASHBMBX8.ad.analog.com (10.64.17.5) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 10:13:29 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by
 ASHBCASHYB4.ad.analog.com (10.64.17.132) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 10:13:28 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Fri, 18 Dec 2026 10:13:28 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.192])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BIFDEW5011135;
	Fri, 18 Dec 2026 10:13:17 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Fri, 18 Dec 2026 16:10:31 +0100
Subject: [PATCH v3 11/21] iio: adc: ad4170-4: Fix overflow in sample rate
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
Message-ID: <20261218-ad419x-release-v3-11-8c0cc98464b5@analog.com>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
In-Reply-To: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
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
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797606622; l=2002;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=cdII2Yqwnx0/adx0ixzAgKqcdI1rEURs82Tk2Zfjuyg=;
 b=YKMqCfASkqELpc9TFRzzBpNYYrz2QaK+RYOwsCmTpBMneLu75z1R7WjcWF8lCfidINZXzE61s
 DnX5DoiOWi7Drv+ZuFebXs8zJZZqPp96ZQip9KkLUVgbtN5zWWtEVw5
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX8FkGxfCEl0zu
 U/v/sbu3LctcZRWcBPg3lyAYRn0BlbcOhXkJj+Y/vuPibElQOLmX6w+CgK2kw2wDhhM7NzsyAep
 wFw8a5UAAgOcmAsDxVsAg2L4MIE6fM5qTB0du2R5ZcQQpy1VQoAg
X-Authority-Analysis: v=2.4 cv=BsYIUoX5 c=1 sm=1 tr=0 ts=6b254d9b cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22 a=gAnH3GRIAAAA:8
 a=5RUI1PEf0YgR6Tk9f0kA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: A1eZ-vwl9vHfWpb-c_xLoCzP_Zbu32JR
X-Proofpoint-ORIG-GUID: A1eZ-vwl9vHfWpb-c_xLoCzP_Zbu32JR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfXxIKNA306CwS/
 kFpLQ9u6Nzn8BqzKwS1urdvUUfVUfgyvFr/Fu7w6hlhaGQ7Lipia22l6acktsvJExZI3c1xAgTJ
 vmCroWp9/OhfLa6ey1/xsta0HN15mKNVtJMQa8VwmARFPVVJcO9RgzyLUwivm6SNSKXrRsbGbMW
 OnDQaHBKPSbhYp8whDuPczkwXYlVKMQDSnK7+dDiHF5shpCpWght1WChjiQb4MZ9S/QICLeV6qH
 /Sare9gRvP0XJ4DmTKXxDrDO3gzWynHE2soCJNSu3khSdp44sNihvCPqmcjET+5olAXZJLeHsi4
 CIl/2f5UTc4Trt975qD0uyRqg7MvaB/dyQp01C+Xfro0DQ//8+3YM84slWsTG+3D1aV7LQCAWcu
 IKl4Bm0uCX6GgjgdVto3KnZejkmwWR+NqK99LHzbcN2izPJabgBuqF5WHEJXfo9dmO7muyi5zFB
 waZ0/l8uH2neQPZ1DbA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 priorityscore=1501 phishscore=0
 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180060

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

