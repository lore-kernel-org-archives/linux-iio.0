Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311236;
	b=iDZLZuQSvQ8pFJAgqr0uc/EbsN764IwwkGntt4Qxdr28gkuL3JrMndv7vUlwSMaC/X4V
	 1AOOb/Djyufc3fAmKEOVN8abh7J9tIXGeAt8rIaUB+n1IwND1zMGxZy/CkRx4Fuua4mU6
	 BuyleoOmIvLgj7RK0d22XIe5tWLehs1W0nyiURT/R7XPQqiRfd6fZ2PQWmtIrGnJb1bZz
	 8LOxbMa0kgL8YnDwQ1HJefP/1mT+7Scs84/oNyJDbH+Wtre+IAZIvjFes+3ii/roepnIA
	 zS20KFBHi+jz26R7omhqgkpVufZp1cBjNRS/KAqG6vz4aryvE6r+IZR9M6GTsvZh/tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311236;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ADIRuleOP-NewSCL:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=L2cQ9pUKgRqcspP0gHwN+jzZLbqIw6LlAu98L+awuLw=;
	b=Cu/WNqCJ9xkfegram/r6x7zMifg0owmp1HVILzcU0iBT3h+Sb9JjcqNCm9VyDqviKf28
	 J+KbK8fkBJDJ9ZGIFSVaGMW/l64D0ziJ7p8QU/5p/OgDkycw5I2HpHL68KyymKXKqPsnG
	 L2vedI7eeyagcM0okTvccMYnD5VZ1QDx0CXwRaoVauDPiCAo34XsF6jAFGbHlIf6TBtIC
	 r5sBxufpJFCMj0kI7cW9l4sRJQe/kSe+FXivTxwbqfYLQQti5DMPlTc3WX8FQfpu4Xij4
	 KeM76ZLx0s8wM40gOhbwJbGX7Zj8myWtty4qWR1lG74A0PxwaKRv7RVIW878WaUcjMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=IJ+axlPY;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Y6+ZbS0C;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C333E606A6B9;
	Thu,  3 Dec 2026 15:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C333E606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=IJ+axlPY;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Y6+ZbS0C
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EtPN3010760;
	Thu, 3 Dec 2026 10:20:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=L2cQ9pUKgRqcspP0gHwN+jzZLbqIw6LlAu98L+awuLw=; b=IJ+axlP
	Ym3d4V/WpRWkDpp/tswWUdh4yuS0mB2e+FpzT8vbeq6UUZ9Yv5ZxQaFWI+5iyvG+
	ji77Hw4oqVZ+DFvUyd2iVp/gCMvH+goPqn3iOIk2r7HxKdYlO+AYDNQUyUtHfQTp
	Yamb5pmoEF9ceMhHk16oTMlJnBUFNbd/54eCHEj0UJl3Mt+9hkI7sbfT5gdYvAUW
	D5dm8OkO+l0Ti7k2vZtyGWAOx5xD0rHAa3K0y9STiWchWyP0i0jYXTfm8WlGtf2C
	Zu3gBVQ8TH8oNDOvUwarIFhrTTr2vxAYMo9KNQWmfXeq0vWm9n/I4cbKTFYFJoRP
	KCAZpXwfuUpHUdg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=L2cQ9
	pUKgRqcspP0gHwN+jzZLbqIw6LlAu98L+awuLw=; b=Y6+ZbS0CTE5X2QHHeJ36F
	yLhGDwplXxjnLCPBQZb9TgDAGVVxPsQ5uiUtfjfNOCLXNg6bApdVHrWxKJ4s7VdL
	XIRW8xv2nt+3eSEOzlTmxTb781g2Zi5kUiAyRLVeR6owrrQw2Hf7rLeuTXMevLkQ
	qXmGrBMfbrthyDZhITc3tndZBpK3ChNzYii3o9QxTP39aIJPjoIA58lzPqowNWJr
	sPzwwCMx+B6YtEj+DAQSQwS6qE8Zo7/ILNJR05a4jMJR3lzBoWehbCRSoizkRC0A
	2uerAKOEfhQ/HwJoJWcyhHz2KAeQnPALwZWdl/area4EAOn8qArW/A/xaeOPENlc
	Q==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jac7a9867-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:20:13 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6B3FKCu6057964
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 3 Dec 2026 10:20:12 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by ASHBMBX9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 10:20:12 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 3 Dec 2026 10:20:12 -0500
Received: from HYB-e1y2fvUQ3cx.ad.analog.com (HYB-e1y2fvUQ3cx.ad.analog.com [10.44.3.64])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6B3FJrOm030373;
	Thu, 3 Dec 2026 10:20:05 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 3 Dec 2026 16:19:43 +0100
Subject: [PATCH 03/18] dt-bindings: iio: adc: ad4170-4: Allow running from
 the internal oscillator only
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
Message-ID: <20261203-ad419x-release-v1-3-18578ab50524@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796311193; l=1664;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=YAgAx6LPt/qL4j6FCpfirviaUPDeiQqSQH3AJhSY4gs=;
 b=sDyCgxdW4SjG8ExGb2GrsEesiKAg6NOehA+jIm0xBSnYap/SCsyKHzQO8uziqONto48dPw6pz
 OaEoRXUCV1iBVIHvdrXoHmr3OmDvrBnsJ4vhqkAVh/HcJatsNooRhPp
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Authority-Analysis: v=2.4 cv=EvJHPicA c=1 sm=1 tr=0 ts=6b1188ad cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=uXIjobp8t2wMuQ0fPvqm:22 a=gAnH3GRIAAAA:8
 a=tP_uV4iHDK584_8jcbgA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfX52VE3BU85HFt
 oDo8/qjK8I5ePEBVrFbEhIpXMkqZYgrxs3LDn4VyQ5D78HGd7OfI4s9o9tbv/+aQJ7IdjfW2ct/
 wS0eAb1Y/fe7OMWTQzRX/k7JLMZTCLqhrcj8uCUrI/zXFhf0ip44oXLkvPxzKt+3dJzrxIFoxF7
 xxh+wj1Gttr4lr3nh6AQQ+sbKMdCyaxkHwzwN+4hFSd+hMRV0DBOCruSyw8yIvjfubXIppxsmtT
 c+HvC4xjUEB5XFb4p0ToxV4yZjBIbF4znK2pB8xUt8ocpdqx+ErR2w4WT36wYNIGjy0M30m7+/V
 Gjg2NmhPwLgTlgZkspwjTuhTH/BceuRJeve0YHVs+xF/9NNxScyd7vVyZ4EHGG3EeTrgRk47888
 sBc55xvAo0pwmV8IccGdF1MSkpbotqHbJ2sKkkYWkhw/EKQsG5lpgtuVF003xH/ZV2aCY7V14o3
 6BMqWbKWSKRd90z19dw==
X-Proofpoint-ORIG-GUID: umeeyD2Ucuir-Yz9eFT3tg7lpR9bhbwo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfX7660r6/e7m14
 VKSf/z+oD99BdQcO8O2lN48EN4LUdGapauezyK3QkYvWPdrVBippumsW33ZhCv38VbhWS7EfGyA
 NSjU0eBmFHMT+78/AG4QnpMbbE/CTBth8WIKLgaswOYCiHUQA5YD
X-Proofpoint-GUID: umeeyD2Ucuir-Yz9eFT3tg7lpR9bhbwo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 malwarescore=0 impostorscore=0 phishscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030061

The binding requires exactly one of clocks and #clock-cells, so a node
that neither takes an external clock nor provides the internal clock
output is rejected, although the driver supports running from the
internal oscillator without exposing it.

Keep the two properties mutually exclusive, since the external clock
input and the internal clock output share the same pin, but allow both
to be absent.

Fixes: 1b3cee41235b ("dt-bindings: iio: adc: Add AD4170-4")
Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 .../devicetree/bindings/iio/adc/adi,ad4170-4.yaml        | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml b/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
index 90ca4e39c216..cf4064b4def9 100644
--- a/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
@@ -231,14 +231,14 @@ allOf:
       required:
         - interrupt-names
 
-  # If an external clock is set, the internal clock cannot go out and vice versa
-  - oneOf:
-      - required: [clocks]
-        properties:
-          '#clock-cells': false
-      - required: ['#clock-cells']
-        properties:
-          clocks: false
+  # An external clock input and the internal clock output share the same
+  # pin, so they cannot be used at the same time. Neither is needed when
+  # running from the internal oscillator.
+  - if:
+      required: [clocks]
+    then:
+      properties:
+        '#clock-cells': false
 
 required:
   - compatible

-- 
2.43.0

