Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918100;
	b=WQlN6Bv7jEsxZcYXiQ6cnJwmKz2/rqqem91/FYWjA+g4xaOqvIhAd6z2lU8LrLPvX9De
	 9dYYRCadSyu19RXwvXtVAGld74ulfr37Y+mI4qwJ3GwwVPJp3Nnc7iI13521U7w06Rid4
	 vZVjzJ1BmVM3vSzbVYEW+IQUMuRQwtmbmxaePzTj0yJDTTtteHUX8CMTxt+Dg/bdIV/cz
	 dVnpT15Nefyg9P94l4TXD5FQSMqAEYOlHWs2VbvKIuA80RvmdR1LLeG32gK9eWqHhf+Tn
	 qKbpiCZlj53hHGn7qQs5DLoNBi33LP1GFjuNpOcm9TrTWV+m+mVaxSW+QTRKnJGzxWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918100;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ADIRuleOP-NewSCL:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=USQRUYNVN8GisVXH+asERITouK48rVumWJs0iUnXykg=;
	b=XerkH0mk97fPHJ3si29/PGTvNRFoDYiCBIlJv5k8s7WHEjeXX7gB5nHOQpw4ChKXPwIu
	 4eyG/3BRHSfQ3Hx+SuM/f80QycXR88ELOS80xnxhqcwmaoUETl3jg7MSKV0lo+QRDcYR1
	 QFtkstJnJ+7JyBuKP1285uqX7d9I1YY0I7IlvfrAGzCyAV9GwDmVsR2Ie1K5nVw2fcKlL
	 BpxV8FULh0WF9FIb9NI5uP8985KEbGXgPA2fEG1YEA652n4cc4jQz4x5sI0a8cs4Ix+lK
	 ipZ5ooTLfS4mn1mH46YDy+J/EFEYWkvnGXBbZ4OCGbn1YfgHpJ5bX2bwVK8gR6jZ41w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=UZSk7nPo;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=KqDC3fI3;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C2C2606A31D;
	Thu, 10 Dec 2026 15:54:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C2C2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=UZSk7nPo;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=KqDC3fI3
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACSTCi071839;
	Thu, 10 Dec 2026 10:54:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=USQRUYNVN8GisVXH+asERITouK48rVumWJs0iUnXykg=; b=UZSk7nP
	oHbvedK/fV+zVBt67Yj81ZpnFmNCA4QqcXceNRhQrd3NRjM4zwUtN/fQrN8rp3BW
	CCPvmaX1/MPToP9iXxWTJC2r19RM6yIOwMoc4WoC7y7w1iaCBj+tx4PRZA35hLwp
	iQCVsiERBuImE97qeDTu8ZM/nwHFZqXwMTGu7YqlXsnpqj4DAQU2rsp4PfVNToyt
	TQXWLuUplrPMyQ6tvb1sTEpkWggKgJYUDL9AB9bU+qMv8D6nxmm7Dc1EKrf341eB
	4EQ85z6Yf7m4bvUjarrum9fRE1N0Q07vQebA4GyqIjFWqaXSVmwXvBOhrZ40ePVj
	CgmVDziW/H5yQ0g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=USQRU
	YNVN8GisVXH+asERITouK48rVumWJs0iUnXykg=; b=KqDC3fI3Zq/ZgqpHxfgk4
	Q13V6ePF5DyflCgutZa81h+3cyzyGVnYD9dW6pUx3BbIsTuuv7rYesFM7/oRtjUS
	kCKafJSar+45FEEe/eQ5CmuaG48GiwoNfYolZ9jjMp9tSOPckdv6eyZUiM2AVMQq
	fEW4RUOT5PREL4gSOKl2eB511FeOb4T4ky02s2bVl+Gnij76odVpSjVNQrKvmdMa
	rXB7ku2HYYOIvzfX2ArEu8PebEgijZT3T6BqdQqhm435lsM6jEjFDxsWSv9mlFH7
	qaoq7EP+/qPM+EaPfb0pcEdgFISCLJEyBiTkq4v249JO0ATbIUph1wKtLcPPheZZ
	A==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jew8hje2d-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 10:54:56 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6BAFssOo044237
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 10:54:55 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by ASHBMBX8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 10:54:54 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 10 Dec 2026 10:54:54 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.191])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BAFsfLo014028;
	Thu, 10 Dec 2026 10:54:43 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 10 Dec 2026 16:52:20 +0100
Subject: [PATCH v2 08/18] iio: adc: ad4170-4: Fix filter_fs adjustment on
 filter type change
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
Message-ID: <20261210-ad419x-release-v2-8-f51041539ebe@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796917961; l=1485;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=Eq+cz23avuFxT3YoOUM5nLcqcvZhtSUdQmdswBSR/TM=;
 b=+7FXy8UqgQb1ClgUQiHc8Ow1vIy4Jwd+mbLQum69rovCRK0Cs85yxX4xNcmSwQjE3Vnzt7ETu
 zHAM5cvS0PHBPaNIaF7tqN1mDrUUf3IrA5gl/2B7BPvu/nMfPgZMmKG
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-GUID: Pal-egX0ZNEt4BYaxyVMJXrtnbKno5RX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX/WfE4HYAcyX8
 OzhGufCo7VEiygIF/Y9HZ8w2VC1A6N8d2nm9pJGlkFdRttpQTeA7Ubjp4CsRFfmxuAUNo/Pg/Bh
 77VtK8912ahfQVmtYgBEDItDFwhuhEwCLquxlyW3idqAdCtD4KJBp3C8MZ0PtDPgXRPaWVRsINx
 PI7qSORlrS92/idmouKwpsgk0ADFsOrMayXkjZskdzzZPQs7bNRa2891xkzebv4S6ke1875DVjV
 N9TfxnBYMyDPjCYwBkt4OjI1C4My6y0ABLSeXiElzVEuUt5sFkvSh4FWJ5FACj7V8mSdAMhFljk
 p6jBWcvlKfFsimQ1K2gyWqvyb2AP6u0RiA/uYwnzh8TCo3EKc4Ix5n0NzgJxECHf8Umaw42o5H4
 IQXRKE1YtcV1RKL+BhMYhpvE+X+A14YjewCDCFurf3xFlz696mirmO59sM5xtDXtMNAFqhsZUxd
 2XD9DMUla+pLdibAEPg==
X-Authority-Analysis: v=2.4 cv=e8GT2qp/ c=1 sm=1 tr=0 ts=6b1acb50 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=OmVn7CZJonkx5R5zMQLL:22 a=gAnH3GRIAAAA:8
 a=RXa3oqsAnmAD1AgIQ_oA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX4LgVVSt3v/Xj
 R0chT0v1cwg1cv+y96K5frs9vs991hMqouBHm0aMVOOZFISOQ08zBVY1csmgJJKpSqmwzf0NYTF
 /QcTWLDrXowv1ihuaZaCxDzMPwsIB3fXVyYm7ZXUsr2Lh2TmBUaS
X-Proofpoint-ORIG-GUID: Pal-egX0ZNEt4BYaxyVMJXrtnbKno5RX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100063

Each digital filter has its own FILTER_FS range, so filter_fs has to be
brought back into range when the filter type changes.
ad4170_set_filter_type() means to clamp filter_fs but passes val, the
requested filter type, to clamp(). Filter type values are 0 to 2, below
both minimums, so the clamp always returns the minimum and writing
filter_type discards the configured sampling frequency, setting it to
500 kSPS or 125 kSPS on AD4170-4.

Clamp filter_fs, as intended.

Fixes: a770f70b4f5b ("iio: adc: ad4170-4: Add digital filter and sample frequency config support")
Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 drivers/iio/adc/ad4170-4.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
index d4a7654bb28b..57f6a1c6a063 100644
--- a/drivers/iio/adc/ad4170-4.c
+++ b/drivers/iio/adc/ad4170-4.c
@@ -885,10 +885,12 @@ static int ad4170_set_filter_type(struct iio_dev *indio_dev,
 			return -EBUSY;
 
 		if (val == AD4170_SINC5_AVG || val == AD4170_SINC3)
-			setup->filter_fs = clamp(val, AD4170_SINC3_MIN_FS,
+			setup->filter_fs = clamp(setup->filter_fs,
+						 AD4170_SINC3_MIN_FS,
 						 AD4170_SINC3_MAX_FS);
 		else
-			setup->filter_fs = clamp(val, AD4170_SINC5_MIN_FS,
+			setup->filter_fs = clamp(setup->filter_fs,
+						 AD4170_SINC5_MIN_FS,
 						 AD4170_SINC5_MAX_FS);
 
 		setup->filter &= ~AD4170_FILTER_FILTER_TYPE_MSK;

-- 
2.43.0

