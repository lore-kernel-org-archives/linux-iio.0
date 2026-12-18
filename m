Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606955;
	b=m5DM4Hr0Sm1xuJ8de1azzywbFG+ZgSNIFFpx1MAd9Km0X0W0oFZ1vcjGamTifsl99j0w
	 XMDwhHVvbf54f2WxH3K2TlD6Qk2HVApNxyffs121FDIyO5MOECMd7d/Rcmj1jPQEqhDI2
	 ae1VlPNiD8oU/qP+P4aAstmlmZhfQpl99nAr8VoSLgLuBt2utgCTeiaHSDn0FMvCgByCR
	 64t16kj9VDkZRTIihwqGBWvXZWJU4+ibg/je0ZVEc527laC2Z+QVHAUNRCwKOLBTUMngQ
	 eiY5nVlj0kSfn0o+ckDXwGgW80rdW9jI1m8hICAps3TtA5Eq5e/MX+DqAt400xBhJSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606955;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-ADIRuleOP-NewSCL:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YaY5i9MQyspzFSrywl0w7ACRrW933W4lQ2EEHR65Z4M=;
	b=s9maV2r5mcUMYIJy4ta8tiZfTSZIcv11Q+FzWnF93nztbMO0wKvrk1hwnXkDM3dyIjPf
	 XxE2FBM4TRblf2FC7r6UM4FvS5TSTABcBMAOqOnQZsbIDyLRgAadAo9HgkBeh73nf3zpz
	 9lnuXed2faR8gjN+WECsUHVuxp+11Ft2a0XGMQ0L+unaZi3nLbLrQhxjrr6N3ilpH7qaG
	 e+xX5qVAqE5ImhdhmDqjxKE7YyVdZcL84PbKIlJ9x41DScuR5mamSaad+TMqmI9wF1w8h
	 7y5xjAvmB4H91P1zfeg1E7FTBirNR/NODgLb6HpO2QKitzRXBNTnGjO/RTf35F5N6yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=RoS9AFPl;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=UbmVdERK;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A09C5606A684;
	Fri, 18 Dec 2026 15:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A09C5606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=RoS9AFPl;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=UbmVdERK
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEelPP2520039;
	Fri, 18 Dec 2026 10:15:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=YaY5i9MQyspzFSrywl0w7ACRrW933W4lQ2EEHR65Z4M=; b=RoS9AFP
	lJlFP0oGAHK9vF1jGimNx8mnun3+5AuUZqnytPT+eMaEpA7W/5IfCo2KOLkknTt8
	B8xuVflqxXJN5a/DwyDNY7xiIT/Nd07MBuCss4lCUlNXBz8Id9MCGMs1/yD/DB/e
	2PvVfLait/iEdHTyvDCgao1kX12xtALxSyX/6Z1q9YYrGjG8rvZhp+FuKpzq5mXn
	IzH8/A4OFY+R2BJPI8VwnO55rPCTx965KmrdZ7NcLRj6FaEh7zCtDNVLnDj57HYL
	LJD53o4hfVbNoIDPyrKfN7xm/vyDSo/AKUG0T4X43qKpsYUv2eIIV+iKyMD6khqS
	eEzpsoEqcbDcrAQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=YaY5i
	9MQyspzFSrywl0w7ACRrW933W4lQ2EEHR65Z4M=; b=UbmVdERKFA4CEn5rkK6Te
	R/pFA5tMvyhl7La6Mg8rSJ1FkfbeaOH1rPhgKs/PZ/8MwxUPgJp1BQ7Fqix98rbX
	vg10Db6NaWBthuglp+wYiD+9fSz+L7UqyGBhQUgX1QZiQVaQygpSKUrZaMb8rVbQ
	CFfYvwl7LuDCwA5BXpfhVI4qRIhiY7oPpMs5sqf/yactNe+V0ULfX5pq4wClXu1F
	kWtV43USqwN3FTDQnD3lKlK4T+UzuxVSax00h5MRI6WyWTqXs+xhf/nLhaV/JaR8
	t5vlSPpupePMuEO0T58DtlsM9BI8IfS/JRyDSa1sJUZexQnlh8PGu7aSsfnsqtk4
	Q==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jmc6t0pfn-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 10:15:22 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BIFF3YY032956
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 10:15:03 -0500
Received: from ASHBCASHYB4.ad.analog.com (10.64.17.132) by
 ASHBMBX8.ad.analog.com (10.64.17.5) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 10:15:03 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by
 ASHBCASHYB4.ad.analog.com (10.64.17.132) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 10:15:03 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Fri, 18 Dec 2026 10:15:03 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.192])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BIFEk3G011167;
	Fri, 18 Dec 2026 10:14:48 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Fri, 18 Dec 2026 16:10:37 +0100
Subject: [PATCH v3 17/21] dt-bindings: iio: adc: ad4170-4: Add AD4171-8,
 AD4190-8 and AD4195-8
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
Message-ID: <20261218-ad419x-release-v3-17-8c0cc98464b5@analog.com>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
In-Reply-To: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797606622; l=11038;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=BejOC3zddvQfpBFBX1lGwchAryNP3eZUF1g6hlugWXg=;
 b=E9n9YJuubbMHIks5D0JbqqWfgFybTOH7SZZtAVsvx2q4Gl92RgMr/NrWfZBD4m7AgmJZflERv
 sB3FT36LuuuBJFRHmcH9yIX5fZ3ZLDbdiadMw9W/aJ3gaLEA7IHMKIc
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-GUID: TPN8ZvDy0NpIHB7P0VrxC8ZI2PRYHQMu
X-Authority-Analysis: v=2.4 cv=QKD91QLL c=1 sm=1 tr=0 ts=6b254e0a cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22 a=gAnH3GRIAAAA:8
 a=U1bvYKb64N9roiacZoAA:9 a=LtmQdXgD5CV22QCe:21 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfXwla6ryKu2R+x
 CRYGhndeHSlGqA3yMocBOqcSyYKVeRJTZZTa/4PQP0NMVmj6gLHBvzZ+9EfDAhc3tsnnrEXpjdy
 IhdFIsbs3W9KXlhToiJV+KkrC7I/U5JAj8uT9k3Xr3S+7Tes6Hu3ei3l9Pj5GRbHhOMSia6yUm7
 hTFTxqjxmWA1JbrXveiea1HW6YBh+f5LJy1zTYXGihptFWqWg2I7g1gL9iJhmmik02G5di3MIAY
 QTb6+1BuJK0ITxP4nGGzNZsWQCFSbin7RoIGgsIyTJkESVV3wPqC4io/OQlFSNlpOijsMPAE7uI
 3O9Jhrm4P6vu23s1Y7M2ENa0inxFXnxuEnU2jaILpPOUxRga3kRqzgwveJtCRgm7q0dCM5sx2a5
 wU2n7NgaiWWUWPsqLLH1jvHMNWHGl8WbrcfZvKAZNhshEzUnzAvXS0G0hZe7jSqpjvpChOb6UPJ
 oR49FGivPFQBoyLGWKQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX2iPOOTPApZU2
 xhZfag47yJAy180waqlvigMKY3MFxXEOxuKaIQCc9eSXWDHDMPmMGmIH69CNUcvuqe6jBICncC2
 vvOluQ46akCspigP/Mpvb0OFG/DugW+2qcB7QZlPpia97Hi5nqpJ
X-Proofpoint-ORIG-GUID: TPN8ZvDy0NpIHB7P0VrxC8ZI2PRYHQMu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 phishscore=0 adultscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180060

The AD4171-8, AD4190-8, and AD4195-8 double the analog front end of the
four differential input devices. They have 16 analog input pins, AIN0 to
AIN15, plus a dedicated AINCOM pin, which CHANNEL_MAPn AINP_N/AINM_N
decodes as codes 01001 to 01111 and 10000. Those codes are reserved on
the four input devices, and V_BIAS and CURRENT_SOURCEn I_OUT_PIN follow
the same pattern.

The common diff-channels, single-channel and common-mode-channel
constraints list the valid inputs of the four differential input
devices, leaving out AIN9 to AIN15 and AINCOM, and the excitation pin
constraints likewise leave out AIN9 to AIN15. Relax them to the full mux
input and I_OUT_PIN ranges and move the four input restrictions into a
conditional on those compatibles.

The AD4190-8 and AD4195-8 share the AD4190-4 feature set, while the
AD4171-8 keeps that of the AD4170-4: an integrated DAC routed to mux
input 20, XTAL1 and XTAL2 pins, and four excitation current sources.

The AD4195-8 uses the same programming interface as the AD4190-8 and
specifies guaranteed limits for parameters such as integral nonlinearity.
Use adi,ad4190-8 as the fallback for adi,ad4195-8.

Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 .../devicetree/bindings/iio/adc/adi,ad4170-4.yaml  | 135 ++++++++++++++++-----
 1 file changed, 104 insertions(+), 31 deletions(-)

diff --git a/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml b/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
index 4d2d69c5bb9a..869606bbe99e 100644
--- a/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
@@ -13,8 +13,11 @@ description: |
   Analog Devices AD4170-4 series of Sigma-delta Analog to Digital Converters.
   Specifications can be found at:
     https://www.analog.com/media/en/technical-documentation/data-sheets/ad4170-4.pdf
+    https://www.analog.com/media/en/technical-documentation/data-sheets/ad4171-8.pdf
     https://www.analog.com/media/en/technical-documentation/data-sheets/ad4190-4.pdf
     https://www.analog.com/media/en/technical-documentation/data-sheets/ad4195-4.pdf
+    https://www.analog.com/media/en/technical-documentation/data-sheets/ad4190-8.pdf
+    https://www.analog.com/media/en/technical-documentation/data-sheets/ad4195-8.pdf
 
 $ref: /schemas/spi/spi-peripheral-props.yaml#
 
@@ -37,10 +40,16 @@ $defs:
 
 properties:
   compatible:
-    enum:
-      - adi,ad4170-4
-      - adi,ad4190-4
-      - adi,ad4195-4
+    oneOf:
+      - enum:
+          - adi,ad4170-4
+          - adi,ad4171-8
+          - adi,ad4190-4
+          - adi,ad4190-8
+          - adi,ad4195-4
+      - items:
+          - const: adi,ad4195-8
+          - const: adi,ad4190-8
 
   avss-supply:
     description:
@@ -128,20 +137,23 @@ properties:
     description: Analog inputs to apply a voltage bias of (AVDD + AVSS) / 2 to.
     $ref: /schemas/types.yaml#/definitions/uint32-array
     minItems: 1
-    maxItems: 9
+    maxItems: 16
     items:
       minimum: 0
-      maximum: 8
+      maximum: 15
 
 allOf:
-  # Only AD4170-4 has an integrated DAC. On the other devices, the DAC output is
-  # not routed to the multiplexer either, making mux input number 20 reserved.
+  # Only AD4170-4 and AD4171-8 have an integrated DAC. On the other devices, the
+  # DAC output is not routed to the multiplexer either, making mux input number
+  # 20 reserved.
   - if:
       properties:
         compatible:
           not:
             contains:
-              const: adi,ad4170-4
+              enum:
+                - adi,ad4170-4
+                - adi,ad4171-8
     then:
       properties:
         ldac-gpios: false
@@ -162,26 +174,31 @@ allOf:
                 - maximum: 19
                 - minimum: 21
 
-  # Only AD4170-4 can be clocked by an external crystal. The other devices
-  # have no XTAL1 and XTAL2 pins.
+  # Only AD4170-4 and AD4171-8 can be clocked by an external crystal. The other
+  # devices have no XTAL1 and XTAL2 pins.
   - if:
       properties:
         compatible:
           not:
             contains:
-              const: adi,ad4170-4
+              enum:
+                - adi,ad4170-4
+                - adi,ad4171-8
     then:
       properties:
         clock-names:
           const: ext-clk
 
-  # AD4170-4 has four excitation current sources. The other devices have two.
+  # AD4170-4 and AD4171-8 have four excitation current sources. The other
+  # devices have two.
   - if:
       properties:
         compatible:
           not:
             contains:
-              const: adi,ad4170-4
+              enum:
+                - adi,ad4170-4
+                - adi,ad4171-8
     then:
       patternProperties:
         "^channel@[0-9a-f]$":
@@ -191,15 +208,18 @@ allOf:
             adi,excitation-current-2-microamp: false
             adi,excitation-current-3-microamp: false
 
-  # Only AD4170-4 can AC excite a bridge with its GPIO outputs. On the other
-  # devices, an AC excited bridge needs chopped excitation currents on IOUT0
-  # and IOUT1, which must be nonzero. The driver also requires them to be equal.
+  # Only AD4170-4 and AD4171-8 can AC excite a bridge with their GPIO outputs.
+  # On the other devices, an AC excited bridge needs chopped excitation currents
+  # on IOUT0 and IOUT1, which must be nonzero. The driver also requires them to
+  # be equal.
   - if:
       properties:
         compatible:
           not:
             contains:
-              const: adi,ad4170-4
+              enum:
+                - adi,ad4170-4
+                - adi,ad4171-8
     then:
       patternProperties:
         "^channel@[0-9a-f]$":
@@ -223,6 +243,52 @@ allOf:
               adi,excitation-current-1-microamp:
                 minimum: 1
 
+  # Devices with four differential inputs have analog input pins AIN0 to AIN8
+  # only. They have neither AIN9 to AIN15 nor an AINCOM pin.
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - adi,ad4170-4
+              - adi,ad4190-4
+              - adi,ad4195-4
+    then:
+      properties:
+        adi,vbias-pins:
+          maxItems: 9
+          items:
+            maximum: 8
+      patternProperties:
+        "^channel@[0-9a-f]$":
+          properties:
+            diff-channels:
+              items:
+                enum: [0, 1, 2, 3, 4, 5, 6, 7, 8, 17, 18, 19, 20, 21, 22, 23,
+                       24, 25, 26, 27, 28, 29]
+            single-channel:
+              enum: [0, 1, 2, 3, 4, 5, 6, 7, 8, 17, 18, 19, 20, 21, 22, 23, 24,
+                     25, 26, 27, 28, 29]
+            common-mode-channel:
+              enum: [0, 1, 2, 3, 4, 5, 6, 7, 8, 17, 18, 19, 20, 21, 22, 23, 24,
+                     25, 26, 27, 28, 29]
+            adi,excitation-pin-0:
+              anyOf:
+                - maximum: 8
+                - minimum: 17
+            adi,excitation-pin-1:
+              anyOf:
+                - maximum: 8
+                - minimum: 17
+            adi,excitation-pin-2:
+              anyOf:
+                - maximum: 8
+                - minimum: 17
+            adi,excitation-pin-3:
+              anyOf:
+                - maximum: 8
+                - minimum: 17
+
   # Require to specify the interrupt pin when using interrupts
   - if:
       required:
@@ -270,12 +336,15 @@ patternProperties:
           voltage channel. The first value is the positive input and the second
           value is the negative input of the channel.
 
-          Besides the analog input pins AIN0 to AIN8, there are special inputs
-          that can be selected with the following values:
+          The analog input pins are AIN0 to AIN8 on AD4170-4, AD4190-4, and
+          AD4195-4, selected with values 0 to 8. AD4171-8, AD4190-8, and
+          AD4195-8 have AIN0 to AIN15 plus an AINCOM pin, selected with values
+          0 to 15 and 16, respectively. Besides the analog input pins, there
+          are special inputs that can be selected with the following values:
           17: Internal temperature sensor
           18: (AVDD-AVSS)/5
           19: (IOVDD-DGND)/5
-          20: DAC output (AD4170-4 only)
+          20: DAC output (devices with an integrated DAC only)
           21: ALDO
           22: DLDO
           23: AVSS
@@ -288,22 +357,22 @@ patternProperties:
           For the internal temperature sensor, use the input number for both
           inputs (i.e. diff-channels = <17 17>).
         items:
-          enum: [0, 1, 2, 3, 4, 5, 6, 7, 8, 17, 18, 19, 20, 21, 22, 23, 24, 25,
-                 26, 27, 28, 29]
+          minimum: 0
+          maximum: 29
 
       single-channel:
         description:
           Positive input of a pseudo-differential channel. Uses the same input
           numbers as diff-channels.
-        enum: [0, 1, 2, 3, 4, 5, 6, 7, 8, 17, 18, 19, 20, 21, 22, 23, 24, 25,
-               26, 27, 28, 29]
+        minimum: 0
+        maximum: 29
 
       common-mode-channel:
         description:
           Negative input of a pseudo-differential channel. Uses the same input
           numbers as diff-channels.
-        enum: [0, 1, 2, 3, 4, 5, 6, 7, 8, 17, 18, 19, 20, 21, 22, 23, 24, 25,
-               26, 27, 28, 29]
+        minimum: 0
+        maximum: 29
 
       adi,reference-select:
         description: |
@@ -345,7 +414,8 @@ patternProperties:
           Analog input to apply excitation current to while the channel
           is active.
         $ref: /schemas/types.yaml#/definitions/uint32
-        enum: [0, 1, 2, 3, 4, 5, 6, 7, 8, 17, 18, 19, 20]
+        minimum: 0
+        maximum: 20
         default: 0
 
       adi,excitation-pin-1:
@@ -353,7 +423,8 @@ patternProperties:
           Analog input to apply excitation current to while the channel
           is active.
         $ref: /schemas/types.yaml#/definitions/uint32
-        enum: [0, 1, 2, 3, 4, 5, 6, 7, 8, 17, 18, 19, 20]
+        minimum: 0
+        maximum: 20
         default: 0
 
       adi,excitation-pin-2:
@@ -361,7 +432,8 @@ patternProperties:
           Analog input to apply excitation current to while the channel
           is active.
         $ref: /schemas/types.yaml#/definitions/uint32
-        enum: [0, 1, 2, 3, 4, 5, 6, 7, 8, 17, 18, 19, 20]
+        minimum: 0
+        maximum: 20
         default: 0
 
       adi,excitation-pin-3:
@@ -369,7 +441,8 @@ patternProperties:
           Analog input to apply excitation current to while the channel
           is active.
         $ref: /schemas/types.yaml#/definitions/uint32
-        enum: [0, 1, 2, 3, 4, 5, 6, 7, 8, 17, 18, 19, 20]
+        minimum: 0
+        maximum: 20
         default: 0
 
       adi,excitation-current-0-microamp:

-- 
2.43.0

