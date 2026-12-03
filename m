Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311238;
	b=mOZ2JJIY9ckDExp1T296YKF1REPTFwmqMm1g9S60vklSanGIDAV1nAGw6ET0owu2toQE
	 lpD9+zRH/IrYwm6z6hmIyjsQLS6eubbce/E5zmw/+kNAcjeWQ4CuIuKFJwJ/JU4Xa7Bg+
	 wW1Nc1PKfN8evmaZtla/1peeGYoRUZFuC09lBadO00+HVsPdu5I7M/BXVEmgGLP7B2dyb
	 RD7yokip0jN8heMmwzkmiEdA5+KTp4u8gsFeijmAwFom7jgk1Om59m3rrMLWj11zQgATz
	 eNYKYqSqQVMh64EuiqLR2C+FR/LodNZtVdKpnphd4yhaDU6lAHvR1gDfvsMyGnBf4Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311238;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ADIRuleOP-NewSCL:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HCL8jUhFqu4GmtKUzlWzRu8sgryhd/OCEif0wnZr9cU=;
	b=drmqoZSzziWZ13Fj0wZhj8ISydBIhcMa7B93T7YczhibG/WtiFd84bgQaZnyVxaAqCyv
	 mr4OjqFGn5o3siTQGKHmld4936wHXEZfsm0VhtkdqbgdaBiW9VO2ip6RzElWG2T77XXMy
	 T4anGo4BHfb/rnanVgJGTTZJgE+XjdqL7ikB7TWTiKd0rAUN2U2t2B4H1q7zgEclUfB1D
	 3dcubDS80PAfmBIKvoG5p4muw62hHQclAk49Th4mDrysHzNIfmV9EnSiDMNZbBjmA7wqH
	 3A1YH93KqLnAIlN60O+bVQNMay/OBSisci4qhI9NerhXaj/r9CCpLiQqgaoasVAQ0nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=PaPSpuJn;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=GWljy3a8;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 112B860A261C;
	Thu,  3 Dec 2026 15:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 112B860A261C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=PaPSpuJn;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=GWljy3a8
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Etl0d137570;
	Thu, 3 Dec 2026 10:20:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=HCL8jUhFqu4GmtKUzlWzRu8sgryhd/OCEif0wnZr9cU=; b=PaPSpuJ
	neawAB2Tg0D/XIvNX/6JBK1Hoeh91FozarYZqiZfjsGa5oy6BRDA3c6ExjypTk/e
	4eubS5CUo1cr1UK6DlIk/TKwZuhxmcWi7bmDUFBcLbKTRuztiAINyakNyjPNfwWz
	SaDhQmIZePZoqOufoIEMDoOIuTF2KbdcCNSTH672c90HUbxSdTSQg7ho6pLpEg8w
	6s5VuQTmFPNUyWz44O95hBuNSMfsbvGJPzP7fTNqLPcMtZLQyR3/kKf0pvAD3Dvz
	pPZLROHDhGIJjhXwVyKzSnf9uhX5GFtLafoOwYE6KB18BAspmme2EemnauIsQ2Z8
	W3RY6pLx62ZxsGg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=HCL8j
	UhFqu4GmtKUzlWzRu8sgryhd/OCEif0wnZr9cU=; b=GWljy3a84kbrzwmmY4MIB
	RkjfWDJrDrCxQzqGzv623VDnNxg4Y+/tY533kB8Py2FdV1o2vAExzhJnKThh5F1S
	WWuWoRVF85lgU/0LAzjsvR29PZn29LuQiaV4i/SCjL9Ioj/NsLU/p99Jbpf4l9Ws
	oCHlLKoQxK+vBpgxU3YAhv99Z6tTKaDoA8rbbu3VKWH71QGVthm7C1p6P/hnOAIY
	gXr5GlV9m6NHuD7SiHttXqmVed5TO+PdDXC8SMJdRQyjQZ+A+8LY7QKF05ROGTQE
	ieVFFHNYHgJDqTx8x1HI945cW4O1TxbEzk5F8n645MO/mONv2cwDB3UrIZzq+D4z
	w==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jadyk0rxd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:20:20 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6B3FKJ2s057985
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 3 Dec 2026 10:20:19 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by ASHBMBX9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 10:20:19 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 3 Dec 2026 10:20:19 -0500
Received: from HYB-e1y2fvUQ3cx.ad.analog.com (HYB-e1y2fvUQ3cx.ad.analog.com [10.44.3.64])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6B3FJrOq030373;
	Thu, 3 Dec 2026 10:20:13 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 3 Dec 2026 16:19:47 +0100
Subject: [PATCH 07/18] iio: adc: ad4170-4: Fix overflow in sample rate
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
Message-ID: <20261203-ad419x-release-v1-7-18578ab50524@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796311193; l=1992;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=Y9yFjQNGCGlWsBtBc/FS1g3onHYFRURez7lYbBX7Dhk=;
 b=lvFXXD6zOOnUXXckP+ONu3r5Zdh3iEm8lGGeTvDqfzdaDmzE3onnDdgQ0p50643APkOdX/10E
 e1wGP2FXpCUCQUWvChXScrmRZfstA1j9p5G8IszjEBFAOMfugmPPdnJ
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfX5h4rJ+yDqxNv
 BgwkblkCe4zSZb2A/tFd62vp9EoODX2dCNPeW2xSCwklakH/I5UDPX0onYYjBtzbgVjV0XKFyFn
 KJ4Jf8ioAnd+WNaA/FSLQnembCis38fS3K+AMxFHaEvB1CXVq14b
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfX1a0C2mkPgmBT
 qtAmXPAoTvtTdb/GLETK0MxO+XfLjQcDoi30g2CjbEQU2xzMiLJG7aCoekgFN8rnVp+r2y6NgW3
 3L23Ew5ukW44ZQCpRVESBYgfawIuhcDnzCNVUESNkvVLxD3CrE0DQRFHRySf2h/qDMfZ8fLwZf4
 6JkwcZP6YH5s1iKUL8ZpTQBWxXAqGyHZRKeis4tWnLK5VPj1s9fnB/WsVZxpFBRit8r/iFD3B7Z
 EfOlpLRdSCQ8Dq7S185FTIVfE8M7Gzv70HnJ9AaU7LiObV89hUXiXhEtR/EcFEguLgCIjiU/LIO
 eVkLfA6Gm1WJwpHZnfXojHumpaWdaUG6Dz78UOVny9Pyv93cE5PE02MfozEbm2A3iX6YoXobYEu
 FVpkIopTYt1/TY37jiWixvRQUE0eSsSd6RzOGJ9K2R5/stwpkuPvdA+x3VBXvk9XNXmsxvwL0pL
 VAPuo2jiZ4s3gHngJkg==
X-Proofpoint-GUID: ngqLlrB9sNSzrArmTu0JMn4Vcu5ENU2D
X-Proofpoint-ORIG-GUID: ngqLlrB9sNSzrArmTu0JMn4Vcu5ENU2D
X-Authority-Analysis: v=2.4 cv=P9WvFSAu c=1 sm=1 tr=0 ts=6b1188b5 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=OmVn7CZJonkx5R5zMQLL:22 a=gAnH3GRIAAAA:8
 a=dFwZVDRm2i14ZgZprooA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 clxscore=1015 adultscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030061

ad4170_fill_sps_tbl() computes the fractional part of each sample rate
with mult_frac(), which works in the type of its first argument. The
remainder times MICRO overflows unsigned int for remainders above 4294,
so the fractional part reported for FILTER_FS 65532 at the 16 MHz main
clock is 7.001085 instead of 7.629860. A slower main clock makes more
entries overflow.

Compute the fractional part with 64-bit arithmetic.

Fixes: a770f70b4f5b ("iio: adc: ad4170-4: Add digital filter and sample frequency config support")
Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 drivers/iio/adc/ad4170-4.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
index f353b630834e..575ac8d61301 100644
--- a/drivers/iio/adc/ad4170-4.c
+++ b/drivers/iio/adc/ad4170-4.c
@@ -475,7 +475,8 @@ static void ad4170_fill_sps_tbl(struct ad4170_state *st)
 	for (i = 0; i < ARRAY_SIZE(ad4170_sinc3_filt_fs_tbl); i++) {
 		tmp0 = div_u64_rem(st->mclk_hz, 32 * ad4170_sinc3_filt_fs_tbl[i],
 				   &tmp1);
-		tmp1 = mult_frac(tmp1, MICRO, 32 * ad4170_sinc3_filt_fs_tbl[i]);
+		tmp1 = div_u64((u64)tmp1 * MICRO,
+			       32 * ad4170_sinc3_filt_fs_tbl[i]);
 		/* Fill sinc5+avg filter SPS table */
 		st->sps_tbl[AD4170_SINC5_AVG][i][0] = tmp0; /* Integer part */
 		st->sps_tbl[AD4170_SINC5_AVG][i][1] = tmp1; /* Fractional part */
@@ -488,7 +489,8 @@ static void ad4170_fill_sps_tbl(struct ad4170_state *st)
 	for (i = 0; i < ARRAY_SIZE(ad4170_sinc5_filt_fs_tbl); i++) {
 		tmp0 = div_u64_rem(st->mclk_hz, 32 * ad4170_sinc5_filt_fs_tbl[i],
 				   &tmp1);
-		tmp1 = mult_frac(tmp1, MICRO, 32 * ad4170_sinc5_filt_fs_tbl[i]);
+		tmp1 = div_u64((u64)tmp1 * MICRO,
+			       32 * ad4170_sinc5_filt_fs_tbl[i]);
 		/* Fill sinc5 filter SPS table */
 		st->sps_tbl[AD4170_SINC5][i][0] = tmp0; /* Integer part */
 		st->sps_tbl[AD4170_SINC5][i][1] = tmp1; /* Fractional part */

-- 
2.43.0

