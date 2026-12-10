Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918045;
	b=e0H6KlpghYAzAIxHDHerhOdD4kPQ8Nmb9g5KIVrpXs9NLi9bkKuZ5UPkd+1iR8BkE/WN
	 kxKJaMWw4bVO4B2Aotf3hn5xcrcEk5a5WN2JREgu/VGQmaL6oReClMUWxyHoFi1Kyb6ok
	 lRLG236+S2GghpWOEuV+wi2Lab7yRIitlDPvG9Elw3KlDITNarOir5ZbWVQbPirTCJxjw
	 vi0fEnNTDN3/psf221E6tx7gsQgVMcfDhpMnpCBNyt14pI7OjtXXDeRd6U1Pf9bGZj1yO
	 1gC/F7YmjPqgaz3HqObTfLD6mIhEO+VM/zhJAbRWsfu9MrkWT3Wf15cqy9rkrSA8Dmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918045;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-ADIRuleOP-NewSCL:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NtW3rw1lWclbIssTcxz/k51Oca959F9N+kG20bXEe8Q=;
	b=ITBnyOmT2CFfNTFoK4OBOKzfjCGjD7DNQIXO6GxO+/SJS2U32yolICAUa0dhLHaWgmfO
	 yFR4VU9HsAyD5MBXbGpSrqr9cqMGyvXNKbX4gBT90cP4asG0pqZjJ20UgKFia6Ijy8Rt8
	 NB+nwZavS6Znucc+aCcJoWl9/b7muGiU7tPNMVwfhDUO3DQxBoOPqhGRuqOTRO20nvdjv
	 d0Zi/QwdCdQYql+Ks60vxngxdNPabx5eyr07qzW+n+8Ja6L59CWs62GraqsZOV01/DEVS
	 0OdpGe7YqX3lrzuDx6wpYxy9mX4AT7IUu1u50xcmNHCfarRzMJSkwPvv4H7epw/tQhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=QhbwvGNW;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=qtImXWjw;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B60606A329;
	Thu, 10 Dec 2026 15:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62B60606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=QhbwvGNW;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=qtImXWjw
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEASHw2113303;
	Thu, 10 Dec 2026 10:54:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=NtW3rw1lWclbIssTcxz/k51Oca959F9N+kG20bXEe8Q=; b=QhbwvGN
	WNvTMJNkFKS3daCMlkf53IDfUzmcM9bX0HNUJfglgFDzceuqsfPFuf1Ve5qeDTgV
	2NoH/Rv3+3bH1CaQFgEArlpTyLSFi6ytLR958Z4ria08V4bMlGuXS4yY9vw0durV
	cmLvhIUHjWvvJ4A6OaKQPlTqyOHpZ7p1EqYKg5aG47k2xNNEeJp0ZCDNfSUMoqPh
	0guenGFtL0gzUGXbQ65UoilhAErIj/4y9ZRoQGRowxO7Zo+RoMtrg4WrHQw8LSpH
	IPri9f1CE/cnF78PPWkZDI77cs1WB8KED5+F0V6y9wHHPOGVLgwo5/gKnnJk7iQa
	L49Ur6V7J2r5ujg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=NtW3r
	w1lWclbIssTcxz/k51Oca959F9N+kG20bXEe8Q=; b=qtImXWjw0sIIfQs0kHlUl
	aMqGg6cAbdiBJqDPRAt//CnQjn75s/4rQkRTU/uyO7IN0NhRvfaU8v5gKT/KIcXE
	uWKjoeH+RvWo5BgKPsZ19NNp24e/fmdNod5gdIHUffixsy3fBKXGR15rAbh6zx0B
	32DLKUfIiXBsSvd2RfnY6JNJlX9hFXjbTDKIq4Z8jNScdhM0s4+YxMwgBSCay9q8
	DpxdeZnHxHFdkwJSj7CCJCjj/ObZyLRSS1eXxY9otZ8YHe88RMnsSDYY/f/I1vDd
	abdTNTgID5wFYQHjAABNUSP6Ed7yw3ICxE1aydvFEyu75jqNUN/pWQrSmLcnQADX
	g==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jeqn6ke66-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 10:54:01 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6BAFrxXP044182
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 10:53:59 -0500
Received: from ASHBCASHYB4.ad.analog.com (10.64.17.132) by
 ASHBMBX8.ad.analog.com (10.64.17.5) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 10:53:59 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by
 ASHBCASHYB4.ad.analog.com (10.64.17.132) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 10:53:59 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 10 Dec 2026 10:53:59 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.191])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BAFridj014008;
	Thu, 10 Dec 2026 10:53:46 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 10 Dec 2026 16:52:16 +0100
Subject: [PATCH v2 04/18] dt-bindings: iio: adc: ad4170-4: Fix the voltage
 bias description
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
Content-Transfer-Encoding: 8bit
Message-ID: <20261210-ad419x-release-v2-4-f51041539ebe@analog.com>
References: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
In-Reply-To: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796917961; l=1241;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=XxlDqFu3NDMW7mbQpnmFkZx1BoZoFGdYZS52SXIGZJ4=;
 b=C2A+kTiQ4cZqF8Y//UdptprUJfHnqckS/2+ynbB5jscwKhlvWMQpCJs58Nxa5+XW/X23clXH6
 i1cweHd8A8WBirZLZSYBxvCn7iLJpBKynp0MxJCRNPMooi6F0pqSez8
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfXwbFNpz0U82hL
 un7KXecjVy1f0Lo+aIaI/VY2PFyzQQl6WwkfD3nNap5GOP7865Xa0hBrXkoUIdd9Ku7V9WtzZxM
 X23Q2Zi7ZhzIC1NwYN9VJDdu1gR105B8HtyRV20/WD76eJOL/irIGDYF8boMV9HZ/S4kTpKcpJn
 ee6AcuQ4rMN0Zt5o8PTYxIOpIyQKI+Cm5Q7nF4saeOrPLJitbP8/PzTqb2vODXsMqwK5r7pFqW9
 o0vpSL64jySRaoTFJDKv2fL85nJVvh2lrY+RCwaMr8w+sZWjhZXtbg1Qcq6qFbgwJMpCykVGWx3
 keyg7QuIyaHsrmwwyn795rC1Vt+PTBZikH610z5lTC3piZ0Olwaz7N1ALB+ja3gZRc04iZIaRXr
 IqwsKh78CsgAIq8ZFOMnWIO68BYzrTzNNJldwBOYPHFe8UjY0ZgTD83TkvfFgx46EPp54udufma
 R98qQpE3+H8rFvFdmkQ==
X-Proofpoint-ORIG-GUID: UI_YM3qBdw5I2hiKye0RYyHQt68iVzi0
X-Authority-Analysis: v=2.4 cv=aoQnmiZV c=1 sm=1 tr=0 ts=6b1acb19 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22 a=XYAwZIGsAAAA:8
 a=gAnH3GRIAAAA:8 a=XTAyyOPQRlgiWtAL5icA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=E8ToXWR_bxluHZ7gmE-Z:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX7QakjHJBwjR5
 8MjBoj3c+fXZutSaULlrFJRg5vUI7FcR+ayYV8vina1fjBVIa8xl2Cqno9vHMjBlu57V0GebQdh
 RNb6eh4mNFg028EB3vISJwJG/ck3qHbhAkmHPCiWnQuxXJmZpG95
X-Proofpoint-GUID: UI_YM3qBdw5I2hiKye0RYyHQt68iVzi0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0
 malwarescore=0 bulkscore=0 clxscore=1015 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100063

The bias voltage generator biases the selected inputs to the midpoint
of the analog supplies, (AVDD + AVSS) / 2, as stated in the datasheets.
The adi,vbias-pins description gives (AVDD - AVSS) / 2, which is only
the same voltage when AVSS is at ground and differs with split supplies.

Fixes: 1b3cee41235b ("dt-bindings: iio: adc: Add AD4170-4")
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml b/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
index cf4064b4def9..4d2d69c5bb9a 100644
--- a/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
@@ -125,7 +125,7 @@ properties:
     const: 0
 
   adi,vbias-pins:
-    description: Analog inputs to apply a voltage bias of (AVDD − AVSS) / 2 to.
+    description: Analog inputs to apply a voltage bias of (AVDD + AVSS) / 2 to.
     $ref: /schemas/types.yaml#/definitions/uint32-array
     minItems: 1
     maxItems: 9

-- 
2.43.0

