Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606944;
	b=CjbwZjnucAFj6p2dYUEXhXgPXBtAoqZWx8e3ahnLKG5iLotTnxNllvbqVtguaVK01ci0
	 EExh5TlzZAFdG2ZP6/wESHGRHe39x1D3H3Zx1QWzrGfsb0MYCuQOQqL/U4vvFLHJj5peV
	 uQvm8PIYFS1FLXvRbHwWZcec6OyWO3nehtUrwTf+z7jSg5IPqKE5eLwa3k0T+ejd2A0bo
	 PqnU9u/u171WO7GIejjmQ88H7IxR/OevUiM4cc4Cyx3TjU+U6aY16XEWsgLksw44l9Nxn
	 6yt0OZQTQQU7+1gdQiumMgTnpHJX79r9s4v5ehkJyYuetB4W8Hl1NpaQxYMLqD6BJTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606944;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ADIRuleOP-NewSCL:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oLiUnuvIIvT+uulLqoXZhgyCzVi3UlxIYTtNSoPARJs=;
	b=Z1EAdMODdFGALpGM8yYV/3YPcZxh4mnaXMeC8BJIaAjXjrfpi3KmzLYoF+G2Psuk6Kra
	 M+BRs7HWlT2+vI78sntu0RaEgxoV81egnJ+fj6uqQKdOs5OowikyMvTdK0kEim9VOX8zw
	 5HlCRtH/YZIcWjN46PxiLOVPZ/GJlDI/sRZZfb+4LkVRbbTKYlfIOUpjVQAz3foGksrD6
	 YH+n8tWZqXpJjidrQ4YQGpdy0oouwRaugaqE/epAjeEbLUMhz6Xp0QkCASRVGRCLcI1Do
	 XffCy6QwrCcSKL8YVo6knkQ+tryLUe2b3chgCbomCz3sZq32x9FHaZbM2ncmBCxNqaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=BlydjiDk;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=vJR9CdMv;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A65606A6A2;
	Fri, 18 Dec 2026 15:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66A65606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=BlydjiDk;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=vJR9CdMv
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEfEVO1374950;
	Fri, 18 Dec 2026 10:15:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=oLiUnuvIIvT+uulLqoXZhgyCzVi3UlxIYTtNSoPARJs=; b=BlydjiD
	koL444V0JHuT4ahnXQ0npzoJyAdho1D4sEdOro8s6G4NtF93JkxHIu3i2GjbwaPV
	a2qo/py7awI7McH97By67j/c00XF6cTqvbmsozLwC5an8++BryIRsDGN8NCq1VQr
	mviTZ12YQaaQvH25Gn4TxIAbbIHykWCsoBoKrKT8CD7lbEdWulRSolaKejYILIWJ
	q4eqS4Q5xY6E321ZTUzqHfUD1CEHuskpZ4utACTb61Qmu8jnrHbzMmDlWp8Z6bJ6
	E3Xn4YBX6EAjswN1wFogUvhvrTuHCC4OrU/2usQrvZbDDPKd1+pcdnCJf5060SzK
	5EHaP0YSArqtMKw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=oLiUn
	uvIIvT+uulLqoXZhgyCzVi3UlxIYTtNSoPARJs=; b=vJR9CdMvCvS6eKAuVBt2I
	92WpVwcXBBtCZuUHmWOgFUmGcpWtJi90OzRL1lr6z062ZtWSXqskLaInQ0qRuhbD
	Qx43um1kx8OwSkv7QHtzHgYclEOWQ8E7v+SmGz0J1W7gHOoEogXurCow1QxRVuRx
	b3l5vL17ysffEqvNvgR/8JBLzRQCdYaFWUhoMHkFjfCfw53xmAr+dlgO5iwBX2vx
	UCGbrYrJ1lXwT9k8Kmuk1d8kUORRkKVZEd4wrdaXwbZfarwJSv77x1v3yQEJvT1x
	hgVecPe71sCw1kSoANZX4xigV6AeDBBwtWyrXl/7+foBk2OhVrhbe9sJHGxYRGK4
	g==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jmetcyn3n-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 10:15:30 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6BIFFSWR043211
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 10:15:28 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by ASHBMBX8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 10:15:28 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Fri, 18 Dec 2026 10:15:28 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.192])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BIFF5Gj011172;
	Fri, 18 Dec 2026 10:15:08 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Fri, 18 Dec 2026 16:10:38 +0100
Subject: [PATCH v3 18/21] iio: adc: ad4170-4: Allow voltage bias on all
 nine analog inputs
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
Message-ID: <20261218-ad419x-release-v3-18-8c0cc98464b5@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797606622; l=1499;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=Qo9OPzC0RnTuNGmpiDUEycJmx2PyMS6jsDSUL5rTKv8=;
 b=E2Y22qdeHY+D4vHLV7Asle6TjTEGCCf0BghEg6lubQaTD9288ayuD+dbr+E/awgY0mMn6UXL4
 6YJXva2OTSCAwPxuD+go1ykL+W/Y3l16QQXnHLnH/k3GyFOfIFMuE/0
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX9sxcP265ajXd
 1uZjtT3M9eAKeY+c7gNNj8enYvQWj31wWgCYO6TCJI5Ftf//hwAEACokyAI5BOobrYLUQI/Yl6c
 Ixdmx75dm9mq6IBvUOFtUSqQvdLqFsjSf3oHDNkDsKH3MCnFqqEb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX58qwnzwKThPI
 9i5jQKymfaKkili6Rbrk/2s9+lyZqDBzfHfPsnEUvNIDfexbACV76FAU0VW0Owjq9hBz/n7rqqT
 hb/HzdGKDz6YKTt4ZLUbynNd8BLYCovhkeB3FSBZrX2Ptq2yWEfTjPnsXE5WijyllAi4ZhPLSB8
 6dzu0Zq/yriIcwQqV7bWMkq81GhkxrAU1zYp+vJGO9x1DazVg4wHpLxCZXZRYo+p0JlnyympYNO
 LT6ZDKscusaeeGUJLvOcV3dKzyNXUgtuppWLIrrX/ezNttJ4/lZ5vj2XNxTCgYtu5Cvbw5PQSEm
 DT9n3XQj7A5mmgSkp2WCFz1ZnqXxVuxoAHzDxC0fT+s0taT5mmHK4gTuLKjpZyc5YSwWjNxEQIj
 weaaeXhNQ34MtVowKBDcTIMY2yJkZzsgE+kaZenbxnIfuO+4DiGsUShkEr4G+dKSp2bQyZtdYHm
 VnWBx/3RkKPM1xPY/Qw==
X-Authority-Analysis: v=2.4 cv=JJOuIMKb c=1 sm=1 tr=0 ts=6b254e12 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=OmVn7CZJonkx5R5zMQLL:22 a=gAnH3GRIAAAA:8
 a=5RUI1PEf0YgR6Tk9f0kA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 2blLzgg_7Tw1jNPL0naOGA9J0Q6VIY_C
X-Proofpoint-GUID: 2blLzgg_7Tw1jNPL0naOGA9J0Q6VIY_C
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 impostorscore=0
 bulkscore=0 clxscore=1015 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180060

The four-input parts expose AIN0 through AIN8, and the binding allows
nine adi,vbias-pins entries. The driver uses the highest pin number
as the array length and count limit, so probe rejects a list that
applies bias to all nine pins.

Size the array by the number of analog pins and use its size to check
the property count.

Fixes: 6098df897d13 ("iio: adc: ad4170-4: Add support for weigh scale, thermocouple, and RTD sens")
Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 drivers/iio/adc/ad4170-4.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
index aea4e74b9e53..7c4a0c40fb61 100644
--- a/drivers/iio/adc/ad4170-4.c
+++ b/drivers/iio/adc/ad4170-4.c
@@ -2515,7 +2515,7 @@ static int ad4170_clock_select(struct iio_dev *indio_dev)
 
 static int ad4170_parse_firmware(struct iio_dev *indio_dev)
 {
-	unsigned int vbias_pins[AD4170_MAX_ANALOG_PINS];
+	unsigned int vbias_pins[AD4170_NUM_ANALOG_PINS];
 	struct ad4170_state *st = iio_priv(indio_dev);
 	unsigned int num_vbias_pins, vbias_mask = 0;
 	struct device *dev = &st->spi->dev;
@@ -2554,7 +2554,7 @@ static int ad4170_parse_firmware(struct iio_dev *indio_dev)
 
 	ret = device_property_count_u32(dev, "adi,vbias-pins");
 	if (ret > 0) {
-		if (ret > AD4170_MAX_ANALOG_PINS)
+		if (ret > ARRAY_SIZE(vbias_pins))
 			return dev_err_probe(dev, -EINVAL,
 					     "Too many vbias pins %u\n", ret);
 

-- 
2.43.0

