Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606975;
	b=48PMnZiEZYBDYSxCcl+OPQ+ivKkpiOcvOTibu8LbGoHSscL6HbrRiIgtjFlvU+LoFpxh
	 PZaG3v+/QLBwagvLWh77JuCTaWC7BZ1vf3QrKWTMnLA4Nj1qWDpvV4KZGFPYHQgdSU5AL
	 6YDqMOSULbnBLZ00+P3gWPduyVT1x6k4qSI0FSoHmwWlAYjSWBWywTwnTatKqPVnwb4tc
	 GkGovsobLmAwHvPnP7QGl1lQOQN6FMeHn72l9nW9rv/l2XWrNHyuSnaiLMoMPDEX9FSPK
	 lfekTUQ45l5iyTXokHmIGMHSzgr/CGR9sxvispixX0nqUuYcy1S4AB8yMfKvI3Ix/3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606975;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ADIRuleOP-NewSCL:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VecfMyc9org5ANi8Ffs2VQ8Ob5vDz3CkcqZhFFMNZdc=;
	b=jYE12Gg/AZ3wIvtkl1dtvV6nu2uwRUi4pRgCF3zmZgieQVU9FKKzJyC//8MZ01uRx+v3
	 HHdhICFH22/7y1AUajZOdaZivdCDDsVKnHeO6oBUoquWtArxY6kqifnhfvjAiKaTu6TV4
	 R+wzc+LmXb83IvgFMUgmzaU8th2hiwa4vnqgrl+mdT8ayCoolmhb6tEqB4JRyhoIlT85+
	 zATjlbxrCFGp14+00Hn7BqwtxZvg/v2C8nP+knKjNsdsZBNXFjrHNAIqPNPcZ9b0J4Vbx
	 03ZCYeWr2bObHG0X9zLP+tUoYq/dIw2duYseMT8D0KGYB390jHW/I0bDYv1WfgoCHNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b="XQsnxw/8";
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=XGAVsINQ;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DF28606A6A3;
	Fri, 18 Dec 2026 15:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DF28606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=XQsnxw/8;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=XGAVsINQ
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEettR1355875;
	Fri, 18 Dec 2026 10:16:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=VecfMyc9org5ANi8Ffs2VQ8Ob5vDz3CkcqZhFFMNZdc=; b=XQsnxw/
	8V4haDPsqoOVho9PHOGSGMacU2GY2ZOv4Inu5C9iMOInF1vjvizdJhlpkvpb4Mjw
	1s9Mn/VSA5ZdqqYH2AWFSi9gqGzNFLb52tbzK3+QmznDX9ZNCXyrEhQQD6RNWLtY
	bwU9B1x9vDj0X9G9DtfzaES45FNj976oXoFXnxnk8BC7MiD6Gn8HGtziL4rvG/SU
	mk1m7mUE40QItnsOfz03DXkbkB9eFGZChC1VpH2FkpE4/skS9vrwmiZghHWKHRWK
	oaJgaWZ/+vIWm9IAmWsSpIjdobp/KgBmnkQiEt0J10QZvTc2/8Tb+q+1gg+FQ3v9
	BqX49DaYVkY/u1Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=VecfM
	yc9org5ANi8Ffs2VQ8Ob5vDz3CkcqZhFFMNZdc=; b=XGAVsINQzFp6SOTuhYSq5
	h9jpPyOU8KqGdjBizkKb4J0pVO2037/voUuXQzGLD+0o3uIk1pPtDkey7b4k8JVM
	FnWFnOpK3I7FWSX4doVd6SmwW4ppYIBa3k4ZrsR66kKGaxtFAoCJg3XKWPa5tEyT
	qIiuEBq3VD2cKYRfVe8IuQ4SzOZvqmb7O5pYuVbiRfjUhwIWHAltUbR+F+Vgqea5
	P2M4SH08PvzL6uS5g1U0DgzVc1JT445Pahjp23szh2LhPI9sVEbvECo8r8TxtZNo
	04meY9T8eYCgGuzAshE5KVjPxbW2dnxWM9ylY9LQn73Kch/S8Pzsk8PC/6GoserG
	w==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jm9amhysr-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 10:16:03 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BIFG1Sj033004
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 10:16:01 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by ASHBMBX9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 10:16:01 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Fri, 18 Dec 2026 10:16:01 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.192])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BIFFWHQ011215;
	Fri, 18 Dec 2026 10:15:35 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Fri, 18 Dec 2026 16:10:39 +0100
Subject: [PATCH v3 19/21] iio: adc: ad4170-4: List supported devices in
 Kconfig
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
Message-ID: <20261218-ad419x-release-v3-19-8c0cc98464b5@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797606622; l=887;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=wj/27wlGzmJTZKlroRn6bcq7Ki1P+EoBgSva1fNf9GY=;
 b=iOhHthx1xCylk71XkEyCP4RIfsFhpaHX/DYE7NGN2Mmjv06qmhNNh8X64ZEo+srU689M8ziF3
 w7AT4uLhLZgA/TznvBh1B7eyRyH5aZD+Z8u0dMWZnTgvjwPljGhcavz
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Authority-Analysis: v=2.4 cv=c5k+0h9l c=1 sm=1 tr=0 ts=6b254e33 cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=uXIjobp8t2wMuQ0fPvqm:22 a=gAnH3GRIAAAA:8
 a=XOIJWBIoipTiJ53a9LgA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX0B1AKMt+RP/s
 EustyuGAxhtUzFzOaNESgUVz0vH02T0LtO8Gi2mSaA5UrqIgrzLGjoVsQHSA0KGUZm5KC0GXWLz
 xrIPUgqS1UHJyi9/Lr2SvQb+M5QRu2A4/At419TR+8vtAtTvGBUP
X-Proofpoint-ORIG-GUID: v5G0SYndwpSBYeJWp0D7_gYK8wGO0zDP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX9DRvyuLawWAw
 GdMLwGnzkJUM8WE13rGKyz7/XwiGhKrB8U43/QNiszGMQxl/RJNAnf5UaZpZl3n80E7v9PirjA1
 EfUJflKKBXKr39obv8VG8F+eDm+zMas1Z8o5VjMO2/1NhkS1JuYn8MS6HyiZOqbZEpyBrYVCb87
 fUGQj5uZT5xS5rehmHTor8FUlOJlCPEjB6y8OZVqWFvKhZHiOwq2IqV3J/Spm9gn5bwX8kCYwq2
 f1G8iBdWCaOXir56W/uyuoRJuieU12RBysfjw0u9V2WhqYnths/qggpoAMGue9XOYBG/wwT6ZRV
 CpswF0ckJ1ONLeb6gxs/MhihYBJlm8oxbz9Jg0G/mf2wuo4ttMYSnT06wHgFNlBb5ONPPBepV04
 67BcBLKA+8pgF9FaQj25Y/2F5MXhAut5gQ1V5JY63h9Tce2/0ZRt0t6cK35urA3h7MKfMamQdA/
 HlOpEZ+bPe3uJkOhn3g==
X-Proofpoint-GUID: v5G0SYndwpSBYeJWp0D7_gYK8wGO0zDP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180060

List the AD4170-4, AD4190-4 and AD4195-4 on separate lines in the help
text so it reflects the devices supported by the driver.

Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 drivers/iio/adc/Kconfig | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
index 82e2eb652e16..3509d4e9256c 100644
--- a/drivers/iio/adc/Kconfig
+++ b/drivers/iio/adc/Kconfig
@@ -149,8 +149,11 @@ config AD4170_4
 	depends on COMMON_CLK
 	depends on GPIOLIB
 	help
-	  Say yes here to build support for Analog Devices AD4170-4 SPI analog
-	  to digital converters (ADC).
+	  This driver supports the following Analog Devices SPI ADCs.
+
+	    - AD4170-4
+	    - AD4190-4
+	    - AD4195-4
 
 	  To compile this driver as a module, choose M here: the module will be
 	  called ad4170-4.

-- 
2.43.0

