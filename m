Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606730;
	b=Df07Qcrvxfwpqz1Nj5Yvsg/OFxf96wk8ysyyRgirg/V23vdf5Maj7lTdQlcTwfwRoxpf
	 q0JxOckm+UlxWtzydCf15War01F+rFEcnASHmNUevOoaAzTqnQgEcQgYMaUevvbDWCJjP
	 1U2OfSNI77cdsyxxP2BtDxHlG101xKgLncn+xu8D3h/zF+WI2pG/tYGnpCUtaSLv3kcOr
	 MrdE7AlNB9/LZD+jsaNV9xOaULVzrfY2YbORXdVnhKLK3SqXwRUaBIraS04fGTDXmz+vB
	 THJQc9+c0pV6Cgv0nTsXth3rtiah6PAoNEDw7Wxk7Jyov34r7ZVtbxFNPmpq+ID8hTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606730;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ADIRuleOP-NewSCL:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NtW3rw1lWclbIssTcxz/k51Oca959F9N+kG20bXEe8Q=;
	b=LjxIzyFETPvMQlzb2VYo4wmAwyYYDwnFlQovZyAm10E+5mbYVMrTX4K+BBg6RgIjKlih
	 YWpu3flIW5ezOZo3shQl44/kpv3QWgAn6HSIjgNrd8HJ7ermi1nmZ9mzupCMGTOpu4Zgs
	 rPBLvmx5FwzS8GCn1uIMR8qbfl/OH+Idis1lmVqHH8Hp8vNiXH069KTKtiwa0YNDoCbTF
	 ekou38rNM1TTAOdKmCdtDs4wJj1/Ot7x6l2O0NKROoPK8Bb+2YZSmzCX05MnZAF6IHOb3
	 lsUjqOMn8SmRvzTy3VlhI8EHRlhIbcnUkmidI+MKqtU01XuIiHQTvJ30lgXU0izHCBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=nNiljbG9;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Jg2fJCbv;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC0560A262C;
	Fri, 18 Dec 2026 15:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBC0560A262C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=nNiljbG9;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Jg2fJCbv
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEetQY1355850;
	Fri, 18 Dec 2026 10:11:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=NtW3rw1lWclbIssTcxz/k51Oca959F9N+kG20bXEe8Q=; b=nNiljbG
	93JJvRddMpne0R0cEFbSvwpEwdC8Uo6Li5nwpkIVwAX6cX4y1xMPQ+uPos9iikbl
	sTMqnqFBtYOpKzsQvt7+drUQ5TXLiO5RQUJe4+ED82duf8J37jngcdGsdNvaeK3+
	F2LkG9FqgMnz8Y1KvMALTbSS/taDQmOUMnaJN18N3Ah37p3/P/sF9ifUigTJ9MGs
	dWW81yElgEUsa+vCpT53WS8nMAn5WGhcsZz0ruIrvoi6Wj3XTvJ5qsPidBro3+K4
	Ea9/5cB/MgknevsHMDWt656Kp+1BY1nYfjhXh71rtUnWzLwXWJj6utjvWYtGFMLp
	Bbq0IHgN4Dyh/FA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=NtW3r
	w1lWclbIssTcxz/k51Oca959F9N+kG20bXEe8Q=; b=Jg2fJCbvHUN90U3DSy/bF
	/NUmD5JGe00DrooNEGA8NgeUEiVB8x4DaPGGWLwUOq5QM0ddmauLGFpC4o4ur97Y
	ulmhzeUREFUVhLSuHwB1aPuyJxVdsCVSfa4uOdJg3swsgsq7JjVbZUeAKwOZr3vT
	IX55w7NXjmVryvHdkVuY3h6qoaps6q0ka+7o2MqBQsfvEUNvWfKoGXcOCBt6ObVe
	GGexHuOWf8g5RvJ222RuAOrUmwRD8w+yrs4un46b0QccPXji2XvMfYzFmVwDr699
	xVBFgGStTS1jFNS4OdlhUi1nB+ZUvEJhRogC2DpgNbn+3Smyx6ciUj23m3osE0/b
	w==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jm9amhy24-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 10:11:44 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BIFBgQB032728
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 10:11:42 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by ASHBMBX8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 10:11:42 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Fri, 18 Dec 2026 10:11:42 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.192])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BIFBSmP011085;
	Fri, 18 Dec 2026 10:11:31 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Fri, 18 Dec 2026 16:10:24 +0100
Subject: [PATCH v3 04/21] dt-bindings: iio: adc: ad4170-4: Fix the voltage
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
Message-ID: <20261218-ad419x-release-v3-4-8c0cc98464b5@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797606622; l=1241;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=XxlDqFu3NDMW7mbQpnmFkZx1BoZoFGdYZS52SXIGZJ4=;
 b=U0kXy/031OvZMtUC4TFA0wmjBuZqy7gfiW4da7ui/BYXm9KwiI1kmO6NriwLw5T23LOtoh/3p
 R+aO0pS5WhdBJTd2hcA5ORNLLKoMs/JyiHniLaCyRA2/p6jWBCEqObg
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Authority-Analysis: v=2.4 cv=c5k+0h9l c=1 sm=1 tr=0 ts=6b254d30 cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=uXIjobp8t2wMuQ0fPvqm:22 a=XYAwZIGsAAAA:8
 a=gAnH3GRIAAAA:8 a=XTAyyOPQRlgiWtAL5icA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=E8ToXWR_bxluHZ7gmE-Z:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX6Pzlga59+XDh
 IK+YtE5f1lfTZOBm1M2Kppbas0tFtYfWodlOD9uC3mTgfFoCvwECiiQpB5lxYE4HjPRgpRiUfvv
 7IKEoBchG/39uExzxnb73RA81m8akq0qYf2eud2id9aIGnpXs1pY
X-Proofpoint-ORIG-GUID: LY3umRkytM6kfuBSGUpaRSE_KhEo_gHA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfXyY1/X3lC2fqd
 5h3B2PR0OH/69xpAJHVzrdsCTd5ItsC+YWwOCzq1FOpqjOeaQZmPCl6A9CYYWLe4V3880W0K3Wg
 bv3JHLa/R/l9uPNJh0iXLFJVf6iZ08lkEVojLH8Inm6DM5hwkJ7rNfmr6jo+6S66PNSZQ5GQZrg
 txhwrXSpPv+AUjuuzr7hxC0CbJOJ4xinzaSjVVKbp136DafQQRAJYG+7H0V37pAgMOw9XAW1AIF
 4JAe9LoSmmVwV/fTMW+jaOVhUvzJWyMUQ7pXfm95mtesCD+dh5Dr1g2tvA7tWHKVQ1YSwcyPOOf
 lyx3+sV5JaZf7xM+xisvgI9wvtxxCiXLlYBx7HZ3p37pUCPHRAHD+vs4SvmhTsm/Rcr0AWkRVwe
 lLCniS6HLMQSCLbyud4NKUrB49EzPMyVFI11PfyqQyVOYTO4fEw4eq94TiaC7vKdEkN+GMJkALE
 qbu/zkwPlElL48pw3rQ==
X-Proofpoint-GUID: LY3umRkytM6kfuBSGUpaRSE_KhEo_gHA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180060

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

