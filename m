Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311246;
	b=r9DVClZwuUvSWA5uYh1NhtX/Swp0gDBhk0e3nSDFi9lrldOn/ZqLx4HTU4tknJbNMMiN
	 8TOZDBrsYiWjGVdSKEJpoF0g1ycLzJ2cYwXiT0CkIYP3bgRMoIM0skWLoFmxhop032c/p
	 3LzXslpXyrDif0GoftPgJ85OL4WexrI0e4dRH2JAKbftBSq/pU7AhMvf4r6X6nxZPclfH
	 QdisRfpeLk4nNytA9sUcj/AVqTC31z5rYxFwwf2uUKF+juOZZFa7Wh1mMdGJ+781Ze/x1
	 gHbdsJay9orAA8v9mvYFXGSo27Zz26XeTjNHM9x8eISLTETZSK1kIIS+2J8K1gWzb1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311246;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-ADIRuleOP-NewSCL:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lcq40N/vBF7ekJclRtr8sNqmfEg83v7N0sGEy652Ros=;
	b=mubtNKLagKBbUo+UCKfUKda9G1fSuelM8oUypqIg3FRiO3rZvei3bLu2P4Eo+29qWyBz
	 fMPEMzUx+DfSOYiuLsM9eYHM4LpIzPOdPIrSccnsev2e6JH+HuqMwJfQRCTOrCCa/xXwV
	 coPscfwkmlBWuJ+J/6hit4QdArlB8/XMmkl4rXUSbQkp5OcDy/avgjKSQId0bxeYrypOv
	 ExvQROz74C9EEJTRXDrBSvR/g4S5Soq2aUjiaVWxQe5i6cRnEwAuGGNBzaKcg7SJiYP2n
	 OTv3Whsd7sq0gs4NEXm28BLffEtXoWpS459vfXy4ChhY7HTDdLdr1sJwuS2IhEcsAdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=hP271q03;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=xENle7Cv;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD8F606A332;
	Thu,  3 Dec 2026 15:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CD8F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=hP271q03;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=xENle7Cv
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EtXE1010874;
	Thu, 3 Dec 2026 10:20:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=lcq40N/vBF7ekJclRtr8sNqmfEg83v7N0sGEy652Ros=; b=hP271q0
	3sV1nS0UJzhhZGFgucQNPiF+jV9qej7UuEkT+rJjQnpv0haRAlv5WxipCURYyLwr
	7NSb6VfyuXtDCV786ULIfUfmRtXhQiaQT+9y9U2uj/ATtFARf9ICNTYODORe80Ge
	OVGoNrTXFb1TheeH99c9TUn1v982RIPdxoo7PHgIa/gO6aEQV6psJNom2OOUsOYw
	lSPi1atThqE82KD+9rPj5vl0XxgYkEABZVYnTTlirKShZMEpCbfXbK0fvr5GyRXe
	Fa+KjffvwwLU9jWkQo9oqIMX5AQhXWLrjTm2FSIpWLaJfXYBqAEXJECrn3dVAwFq
	jOHkxsjKL+JoWOQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=lcq40
	N/vBF7ekJclRtr8sNqmfEg83v7N0sGEy652Ros=; b=xENle7CvRUUptmNveLoRm
	W6LVQVIz4PfFuAbWtexXLNTblDZ+K3rv+rDr0gco9IKZPZVYtAnLmBNZB+Asg7Dt
	edxWGDbHqGZ7x0mmuAT8zbCl+uYxjTNVEVUad+A7IjC8X7wgwH6DTVMOalOwNtke
	E+ZspfXmYjMbcGsCYoqQagd0/1SUAVvrldrmn0a0k3Kd9wJiIp/ZiLGxmzr9smp+
	TLORQ0odq3qAUJSR6sZIGCvMlyzy/gXd4fpf3sfCf9zz6MW4otdCwV0MpGkl5m7b
	A6nl5rjS2TBQmQTxJ8WgBgeTAdWGEL1SbDwftFPOWp6msnugc2zyF4tuptLUracC
	w==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jac7a988j-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:20:35 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6B3FKYVV058055
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 3 Dec 2026 10:20:34 -0500
Received: from ASHBCASHYB4.ad.analog.com (10.64.17.132) by
 ASHBMBX8.ad.analog.com (10.64.17.5) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 10:20:34 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by
 ASHBCASHYB4.ad.analog.com (10.64.17.132) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 10:20:34 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 3 Dec 2026 10:20:34 -0500
Received: from HYB-e1y2fvUQ3cx.ad.analog.com (HYB-e1y2fvUQ3cx.ad.analog.com [10.44.3.64])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6B3FJrP0030373;
	Thu, 3 Dec 2026 10:20:30 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 3 Dec 2026 16:19:55 +0100
Subject: [PATCH 15/18] iio: adc: ad4170-4: Fix channel count with 15
 external channels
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
Message-ID: <20261203-ad419x-release-v1-15-18578ab50524@analog.com>
References: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
In-Reply-To: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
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
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796311193; l=2170;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=4igra2SWF/fuIrumxCEQRa68RpTHSklyrN9xEmOp508=;
 b=U87/QQTYn8ZcN+yzayi5sn/YsuXGYr128ulmV360SG7dS/NDCNxGyHWR1DbP6usp8rx0rMTHB
 CsjlkI0d6YqC/GMLzz6xWjzSWj9VbTQmqdzv1TzRHhCPKGJoieMVylx
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Authority-Analysis: v=2.4 cv=EvJHPicA c=1 sm=1 tr=0 ts=6b1188c3 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=uXIjobp8t2wMuQ0fPvqm:22 a=gAnH3GRIAAAA:8
 a=x1__GVx5WxJTVGQS6gUA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfXxHJhwvX0RfxR
 EY84jDNsqpOgvcp2+2aGBVGmq0SdC7sz8KobE1Hyh+Kl51M1eZmgEzMyIHEngtkWrNQ2XuDvgmO
 20EhlLI1Y1gE5OWm/C48IcdxTIKKxhUakrDYKL587C6r0JfSnf+t4iPk5ov844Fr+KxXtSZnxqe
 bA8bJSvEdKT1K9qZcFa51P1n1HRsHdjVRpZ10SLfYPuyI4PmdWuxTWoOxNCr8W5+6eoBY1Q/NbI
 3nZFhmMAzASM3qT8cCxcrMA2h3rJQqLoyWztKwPgErmxd5OEk3Hfkc3Ne+ZbB/wOaNftwlhxsFs
 nePwzAiqmk/HbGho1RYDn3x/8CvGj0WUPHnUN4ywb+pQx/eGDKud/afn9DjZgHA01KcMCYu6ZKu
 7+PWdFx/E5hdSoEiTOuVDI9n++8CevJ2bALi1I9Ikc4sUbdmYLmzXz6dYAxemEuLOlinKT7xGz6
 qTQnxIUHjdTRlw/2iSg==
X-Proofpoint-ORIG-GUID: o6-vM0xca8DPintiJbkaiptaN02ywXKV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfX5ILgKBQUpVaH
 deIT1v7wdv/WYoM/ZX16XZ/lMe2FDUzWLOFTMem8jnTjjcklXGJVBzBOUM9lUQcajRu6oBe4HXU
 DzD4zFKcSxxag2ZqHJ6mbPtNBoJbEdIQgdCsFMGBYxFbf44e3OJa
X-Proofpoint-GUID: o6-vM0xca8DPintiJbkaiptaN02ywXKV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 malwarescore=0 impostorscore=0 phishscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030061

ad4170_parse_channels() decides whether to append the temperature
channel from the child count already incremented for it. With 15
channel nodes the count reaches the 16 channel limit, so the
temperature channel is skipped while num_channels still accounts for
it. The timestamp lands in slot 15 and the advertised slot 16 is left
zeroed, which duplicates scan index 0 and makes probe fail.

Decide on the temperature channel from the number of channels actually
populated and derive num_channels from it.

Fixes: 03223844b8f2 ("iio: adc: ad4170-4: Add support for internal temperature sensor")
Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 drivers/iio/adc/ad4170-4.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
index 424be6fb851e..7062ef306f58 100644
--- a/drivers/iio/adc/ad4170-4.c
+++ b/drivers/iio/adc/ad4170-4.c
@@ -2383,9 +2383,6 @@ static int ad4170_parse_channels(struct iio_dev *indio_dev)
 	if (num_channels > AD4170_MAX_ADC_CHANNELS)
 		return dev_err_probe(dev, -EINVAL, "Too many channels\n");
 
-	/* Add one for temperature */
-	num_channels = min(num_channels + 1, AD4170_MAX_ADC_CHANNELS);
-
 	chan_num = 0;
 	device_for_each_child_node_scoped(dev, child) {
 		ret = ad4170_parse_channel_node(indio_dev, child, chan_num++);
@@ -2397,7 +2394,7 @@ static int ad4170_parse_channels(struct iio_dev *indio_dev)
 	 * Add internal temperature sensor channel if the maximum number of
 	 * channels has not been reached.
 	 */
-	if (num_channels < AD4170_MAX_ADC_CHANNELS) {
+	if (chan_num < AD4170_MAX_ADC_CHANNELS) {
 		struct ad4170_setup *setup = &st->chan_infos[chan_num].setup;
 
 		st->chans[chan_num] = ad4170_temp_channel_template;
@@ -2423,9 +2420,8 @@ static int ad4170_parse_channels(struct iio_dev *indio_dev)
 	struct iio_chan_spec ts_chan = IIO_CHAN_SOFT_TIMESTAMP(chan_num);
 
 	st->chans[chan_num] = ts_chan;
-	num_channels = num_channels + 1;
 
-	indio_dev->num_channels = num_channels;
+	indio_dev->num_channels = chan_num + 1;
 	indio_dev->channels = st->chans;
 
 	return 0;

-- 
2.43.0

