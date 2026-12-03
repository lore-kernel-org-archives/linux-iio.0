Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311230;
	b=1RDPYzSd5HD7SBL0AlzLprXhw8MmRWP1ULY8AhHLmb3t3oTiUuAVcgn/uM0x8LFpyYh8
	 nb19tSL0UsrJKeHdf+6BM9XHRvbC/O6Q9cM6mvyXwwRbXFijCtibIs1maTOK3GKXyPGgS
	 I73mKitpIXXZRdff458mZtavaq+BiXnFNdfTYQH8WGpDPmjmgXznrtnzVZ5TyJ+VvFQI5
	 GQrgvJ2H5c+ThqBdH7QiMDjoTtL1lGNc6VMwG/tpD+JDSPLyNRrmBT9o0UxKe2XXAFHxG
	 tTpYDYkKpNNw9VprP8N8kh07yhZQXWKUt/G1QVYL09WLOUMlYR+Can3XDsvTcm25e1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311230;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ADIRuleOP-NewSCL:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wZPvhpSGF2si797vxhQHiY/Y+DyJQtRWuZS0KR3RbjI=;
	b=0wWxabwNZEQ10uwusqHlOAsvS/uHOfiavD7kcCwrGDWu1vL4I8LQENkNecfuj0L/Kdul
	 4DN8XNYBbF0HSkUDKJh8ePr8d6rY0Ilqwr+uc7TRT67HD9S9LxqZIt/UQFjiCHOhukk2g
	 uWcxBap9WWCJ0T9MvfQR2CwwpDA/HdajR08whpwat85W6IAEOWC12IQAmtorGBpUjIA/a
	 o4SIgOcKYN2LqgNPr/EDbY4XtqhhCNfcimV2N/KKv9yPQMmdWu0tGnEueXN3qbQ64zDfX
	 fJlcElB/APPLr7gtnCu36gt+ZL+oncJ9G34S3QaF9IFJOoVS1xFSdkvhIVCOnKI9I/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=aiokyWJn;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Nxkx3cbg;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B98606A33D;
	Thu,  3 Dec 2026 15:20:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91B98606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=aiokyWJn;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Nxkx3cbg
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EtPN2010760;
	Thu, 3 Dec 2026 10:20:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=wZPvhpSGF2si797vxhQHiY/Y+DyJQtRWuZS0KR3RbjI=; b=aiokyWJ
	n6Oj9CzCP1UPdFN0Z7bITkU2sI/kteNZyTPMm3plpywRe2oTykH4Yf26TXxEGDtg
	rKkJUgJBWLenDGwGy1cl6hhCJH0uRr5WWQRNSxd0g7idF27NeqsuxhRUfguTZSVj
	ON5hoAeLsg37L8nGXmLHM5z//uZnnP0Sy3Df2x8etMvpb6fLdt2UHGCBLhbCOt5z
	lNgO6OtvBAvRt1oNTNYnKYT0ppujKg0QDw0o74vOKO1BRFnYPBKzwvxfPKcoxbkB
	2ZQyRba4sos+vUQHzEhvsH3KgKiNjZxBFsAyseQPxrgqUEr1W7JCWtl8uOzA8ffG
	gApxA6z445UYJwA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=wZPvh
	pSGF2si797vxhQHiY/Y+DyJQtRWuZS0KR3RbjI=; b=Nxkx3cbgUIwtYQzv4zhJc
	kz+OOfBFQEeDePLRQEZ1zrL2DOtpT45GFFLwdlCIngdLAZHnuDp7ugtiUKueKhpz
	HnqGHKxGX2vaJIdbATuiGvDLDB+z19BICW2nzioilAIcRjfWAsePbA/eqaGxKM9b
	I9tccIo5LERbRsMx6L/kamaWEFdgut/VxLWvljYZnLMMxDQWchwPEHglr09UQ23M
	7AgEfEG3WtgwAk/lNyDmN7pvGOam/F6nNJKWNzCJXbXOYdvHRqNP6zc25uOLByq/
	Eb5zo+Uc/a3By6Ha5azCvzQ9MNamcFxlPjU53Zodd9lUED//B+HKYNDAsgC3IHWh
	g==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jac7a985v-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:20:09 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6B3FK8fh057950
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 3 Dec 2026 10:20:08 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by ASHBMBX9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 10:20:08 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 3 Dec 2026 10:20:07 -0500
Received: from HYB-e1y2fvUQ3cx.ad.analog.com (HYB-e1y2fvUQ3cx.ad.analog.com [10.44.3.64])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6B3FJrOk030373;
	Thu, 3 Dec 2026 10:20:02 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 3 Dec 2026 16:19:41 +0100
Subject: [PATCH 01/18] dt-bindings: iio: adc: ad4170-4: Restrict AD4170-4
 only properties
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
Message-ID: <20261203-ad419x-release-v1-1-18578ab50524@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796311193; l=4230;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=RsE1/MkGCgpCo6a53IXsGiVjsak/hvI2CpbCiNHhj84=;
 b=X0PKvFTuOef30LZkVV9m6IvlWKZbdtLThK+gQsQQN2+m8fo7nsNi5mw49gZ7xqvn4naQkzE10
 XdUrDpaKaFPCgYWf3yCErsn+wlP0zZPdqNS1O/XN5GZITUG+Y4ns5Nu
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Authority-Analysis: v=2.4 cv=EvJHPicA c=1 sm=1 tr=0 ts=6b1188a9 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=uXIjobp8t2wMuQ0fPvqm:22 a=gAnH3GRIAAAA:8
 a=Qyih8GyCSG-s2pXpmdYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfX+7ibmTAqCYIS
 OfriH67O7jsKzLjRxRk7KzlaXssy4Yqs6T+23GslpKW3yWiYsfCC0C/K0ZZZvNylG9pbByACBtk
 0p506RPA+LhZEoRyHanvAmTmuj/H03STz5Q92JvxaoZdh0Ad661dXdOA9VEtwPbVzlWC2yjispK
 kXPPkhynPL8l4qDQmHMQlGacZk+xLjsKEYplTYbVw/yNUNPjcAfunydDxcARNvBGW4YJyODnN11
 PKFBNwhJjI0xXYttyHoUwdHT6HI9or6wkJXR3Azf0+jQPWCG+e41iDW+vPyAk3TEaZZhf2pGzXc
 h/PqTToNi6+qMrxkDMezb5hfdqCJiIneko4qV5g6lnrmljflBRdi/+W1T+DNnfv2o7/YPw33N5V
 /n880YqfYMcOzhSWr/GyWRJ9iclbF3PzsherSg/0N1YS3hIJDUmVKTuspORepvwHLjgQvSBOQr4
 bJl13GWH7b0nUsKANSQ==
X-Proofpoint-ORIG-GUID: VQSuu79qJzSlPXEnSajbPMdnB7jpSxhM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfXxrHz5/pV/iOm
 YtY5xcMkz2SNvYjLSb8CrsllWNrblNGglpb6MpahdkfKCrLNNSrxd90vIETR58Zqpsc5un32iCN
 fqMqIHjLfBWgTVBl29Qf8afyzJDLRlt8UMhcgbmpLcJ20GHx1JiQ
X-Proofpoint-GUID: VQSuu79qJzSlPXEnSajbPMdnB7jpSxhM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 malwarescore=0 impostorscore=0 phishscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030061

The binding also covers AD4190-4 and AD4195-4, which lack the integrated
DAC, the XTAL1/XTAL2 pins and the third and fourth excitation current
sources of AD4170-4. Gate all three on the compatible so only AD4170-4
can select them.

AD4190-4 and AD4195-4 also cannot AC excite a bridge through their GPIO
outputs, their CHOP_ADC AC excitation codes being reserved. Require both
excitation pins and both nonzero excitation currents for AC excited
bridges on those devices, so that chopping of the IOUT0 and IOUT1
excitation currents remains the only AC excitation mode.

Fixes: 1b3cee41235b ("dt-bindings: iio: adc: Add AD4170-4")
Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 .../devicetree/bindings/iio/adc/adi,ad4170-4.yaml  | 81 ++++++++++++++++++++--
 1 file changed, 75 insertions(+), 6 deletions(-)

diff --git a/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml b/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
index da93213d12d4..ef5ca2ed8210 100644
--- a/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
@@ -134,17 +134,86 @@ properties:
       maximum: 8
 
 allOf:
-  # Some devices don't have integrated DAC
+  # Only AD4170-4 has an integrated DAC. On the other devices, the DAC output is
+  # not routed to the multiplexer either, making mux input number 20 reserved.
   - if:
       properties:
         compatible:
-          contains:
-            enum:
-              - adi,ad4190-4
-              - adi,ad4195-4
+          not:
+            contains:
+              const: adi,ad4170-4
     then:
       properties:
         ldac-gpios: false
+      patternProperties:
+        "^channel@[0-9a-f]$":
+          properties:
+            diff-channels:
+              items:
+                anyOf:
+                  - maximum: 19
+                  - minimum: 21
+
+  # Only AD4170-4 can be clocked by an external crystal. The other devices
+  # have no XTAL1 and XTAL2 pins.
+  - if:
+      properties:
+        compatible:
+          not:
+            contains:
+              const: adi,ad4170-4
+    then:
+      properties:
+        clock-names:
+          const: ext-clk
+
+  # AD4170-4 has four excitation current sources. The other devices have two.
+  - if:
+      properties:
+        compatible:
+          not:
+            contains:
+              const: adi,ad4170-4
+    then:
+      patternProperties:
+        "^channel@[0-9a-f]$":
+          properties:
+            adi,excitation-pin-2: false
+            adi,excitation-pin-3: false
+            adi,excitation-current-2-microamp: false
+            adi,excitation-current-3-microamp: false
+
+  # Only AD4170-4 can AC excite a bridge with its GPIO outputs. On the other
+  # devices, an AC excited bridge needs chopped excitation currents on IOUT0
+  # and IOUT1, which must be nonzero. The driver also requires them to be equal.
+  - if:
+      properties:
+        compatible:
+          not:
+            contains:
+              const: adi,ad4170-4
+    then:
+      patternProperties:
+        "^channel@[0-9a-f]$":
+          if:
+            properties:
+              adi,sensor-type:
+                contains:
+                  const: weighscale
+            required:
+              - adi,sensor-type
+              - adi,excitation-ac
+          then:
+            required:
+              - adi,excitation-pin-0
+              - adi,excitation-pin-1
+              - adi,excitation-current-0-microamp
+              - adi,excitation-current-1-microamp
+            properties:
+              adi,excitation-current-0-microamp:
+                minimum: 1
+              adi,excitation-current-1-microamp:
+                minimum: 1
 
   # Require to specify the interrupt pin when using interrupts
   - if:
@@ -198,7 +267,7 @@ patternProperties:
           17: Internal temperature sensor
           18: (AVDD-AVSS)/5
           19: (IOVDD-DGND)/5
-          20: DAC output
+          20: DAC output (AD4170-4 only)
           21: ALDO
           22: DLDO
           23: AVSS

-- 
2.43.0

