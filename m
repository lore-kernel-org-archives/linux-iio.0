Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311231;
	b=vI3HBX8kqBwLptUvo4anAwC+uO8K4jPxXue5+A+NAdW3vnnULBiaz5Zc0ROTnI6PqFpG
	 sX7KOZwTv3ehco9m/WfBIkVOf/B9KNFg9Ci3sFeB8I3U4o/PVJ/TMO4J7uqhWDIDe/1h5
	 MiFRbLOrJEoNnOWra03mPoI/ZYaBKXf1EFBLpgaVB5GgFgrvuZqBd+te/9W86rV1xEdWb
	 llaKvOP/fDtKJorzj6tYMqmMGKJ5lYxpHmqnD87eg8AD6iCYJeV5yj01+3jh6Wn3fstvn
	 HZoINBfTwlMiLYf0brZKZ+SzScLEPaGbyKaEButKaCfBaqKFYi4TDpKwWs5AVDhoD3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311231;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ADIRuleOP-NewSCL:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=A3RpSrlm0zuWNUcGhcnt3RQYmPMRXsKJm+6gnZLVmtg=;
	b=kUl7v8zpqx3J1sUw0/yZc+0SIZyeCaRfVOGv8jMS3ad47MtrSYhT8SZ3jAXqh8XSKp4S
	 hZZDI1yFcbMO+5oSJiGHaLAWtPQ3hZ0RMXkR6ij6YQtLHF61NqmV84VrGcBHGzVdmqtbi
	 K/u3U4epIYjJ8ZXEUfITRWAmki+Smjg0xBAJCc2tW3MYs/Lg29pujr6vnoyTxL0iP3QTh
	 IkEK5AhSTIkgjeMYWmfUeiOQZauU87WQkX3e/PE6PckqJ8uH+GybeWlq2HfV/r/gG1sAz
	 6shf7Bz+9a8H8tzficJXi/XxTwnknmrp1MIfkYmZdL1zt2zbo1MxWBau2spwhvDy4aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=qwcfjLyG;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=tm9HLaCP;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC0A7606A68B;
	Thu,  3 Dec 2026 15:20:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC0A7606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=qwcfjLyG;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=tm9HLaCP
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Etr9e1469592;
	Thu, 3 Dec 2026 10:20:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=A3RpSrlm0zuWNUcGhcnt3RQYmPMRXsKJm+6gnZLVmtg=; b=qwcfjLy
	Gceo5QBItxmN2I/FQipsUFJNOStEP/4oykCuM4q3gXQHJkaN49uGs7TBQAijYipa
	t5UD9o564Fzs7PAYykMnV3R3xtanksbr7mtYLLqG6kOykJtMaNKBTvMeYkvBIwPy
	c6nW7ZFwE1NsxXzGJXneVfnz+dWgZcOIZcoaPgOcMM+VUxeY9DHL1bbTRdVlSeAZ
	bz7XErxYtHqC+N5M2kfkJGyQJoESQv+ArarrPLWMalUAIKHXzOMsxjYFoxDwn727
	V3r2uVqAPCcl4o1cAJvZcMxbgME6E8evlGWug5qSt4uwv9TA9SEAOCu3oVQOCTsS
	nIdEqpiu7Aqq3AA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=A3RpS
	rlm0zuWNUcGhcnt3RQYmPMRXsKJm+6gnZLVmtg=; b=tm9HLaCPEEKNeT3hStSMW
	PsqR1rsP0IDVveRKdYONwHj7qEwVhtEH6Qt3MpFRuXZpV6kPdXYwL7zFlUEmPqLN
	Txkd5GY1CHWG2Z1c/5bw7mkkbjvCRSJFPdVLOS9ft07Ei+Zz5aRocScs3P2yjdVp
	mn6M38pYJfy88bp1KqEWueqywmaJjfZpO/TkYYrPGN8YEtWe59Z15fbooS0QL7Bb
	himgfTwbaFXZWcyfDyKElQM20yG4/b011PmoQ1FZca6YPb5X611370yBvT7GTbWr
	zEZXzUCeEpUovo9/pwNmFsLUM/DDCx1c3tSnw0WW3L3OyN3ibF4iN5Gx8vFYC208
	A==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4j9ypxwcw8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:20:14 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6B3FKDHs057967
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 3 Dec 2026 10:20:13 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by ASHBMBX9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 10:20:13 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 3 Dec 2026 10:20:13 -0500
Received: from HYB-e1y2fvUQ3cx.ad.analog.com (HYB-e1y2fvUQ3cx.ad.analog.com [10.44.3.64])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6B3FJrOn030373;
	Thu, 3 Dec 2026 10:20:07 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 3 Dec 2026 16:19:44 +0100
Subject: [PATCH 04/18] dt-bindings: iio: adc: ad4170-4: Fix the voltage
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
Message-ID: <20261203-ad419x-release-v1-4-18578ab50524@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796311193; l=1188;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=NvYItDGSCeC0kFhnwQdixYlzSmb6KM7oMq+/8o1cseU=;
 b=rZGBGrj5sLbpOuiDfeRCeXLfIVoKzCM29DiCUSD14TCqi9Ex2ZzB2lqQn0NeeihUjsYAZaW90
 RlEAk8gxhcsD9KvTW4+zTktOLqAoZPtPhWBkoPvRofAgTGIcYCjmGVj
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-ORIG-GUID: IgRUGsTeMwvrHlmpCUN7gBFjXWu3sZ-8
X-Authority-Analysis: v=2.4 cv=ZfKIpcVA c=1 sm=1 tr=0 ts=6b1188af cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22 a=gAnH3GRIAAAA:8
 a=XTAyyOPQRlgiWtAL5icA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfX/ZM8f/TSgPtj
 2PS8dHhaz913ywUXzmtr0A4wLazlGEN6ZCpZ6uKEDd96yYuTuETuaBgiZytcLcSkRCAuEns8BWo
 Ier1j/vWPYxg9mja87HvJRBeywqLjWa48noLIQ9SAnE2EM2MkAqG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfX27T7/3EpGbaQ
 iJ4pwrw/txPpjnZnJ5mDVl/kbYV/2YJPD8pyxB2rRfb+7c131FzfmGTtStFVbq8wR5ZYN29b/tU
 ePfQYxGaw88AY0QIYKGDum8nLfx35EbXX71NwJ8RwVjwTmuTzfAF0MxLX/5SS/jvYOYhxLrIFUQ
 VPcQ/AAcwyiVziB4za/hOPOPu3rBxff17wGkRQAIqMP3qDrOKt8ocRPsnKn34hnWuDtsIKJUqBt
 4GzgOR/GQpGsMjYJOfaPT9yOPndjY82DohnFuRjMqKOVYn9jY/b39MEdmX/mZp+Q3h1WOowJxV1
 lblQp0BrZx5zy6gzbzx6HR0qwgjPmtoHC/zNpV4pKkm6d0324jn3NlOFq+HV+M3F/oaHW1n2De3
 gKluRx9EWmvAGVucDkwLLNnQ+YmIxwGck2UMRlLXSprbpVw+pDC/EKgiechdNin5W9gHbZIo5Mq
 t66PdDYP9W1fl9nUmog==
X-Proofpoint-GUID: IgRUGsTeMwvrHlmpCUN7gBFjXWu3sZ-8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 malwarescore=0 impostorscore=0
 clxscore=1011 adultscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030061

The bias voltage generator biases the selected inputs to the midpoint
of the analog supplies, (AVDD + AVSS) / 2, as stated in the datasheets.
The adi,vbias-pins description gives (AVDD - AVSS) / 2, which is only
the same voltage when AVSS is at ground and differs with split supplies.

Fixes: 1b3cee41235b ("dt-bindings: iio: adc: Add AD4170-4")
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

