Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311259;
	b=eWI13x2uo3Q3wK3CBd2JvIFGhcN88kuN3VZtznWU0cSgkfNx9WRuwNyVT22WVdlz0uz+
	 QYyY/gAPPHErENTwcWEMcFAOEF23LITpTADUcnz3hw6oXUhKFwZ2aBcn/zub49eSDxIRQ
	 Ru850TYN1rh25jPI0r6yzlBvRVm/ge+w2y96JEbOmQLPpGLLBWiDgM98aH8k5zyo4g25a
	 KPM2WoN/iXERMOMc/k8T8TyoWGkfbIh3DLpo8RHJ18Ck2vxK73MMSUgnxiaVKiaIRwFyQ
	 zU89+RBxlsoHBkiMAqnyS1najjLc73YRmF/laUHkHO/9+cylpwnAIZ6VPM0SrqnsxQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311259;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-ADIRuleOP-NewSCL:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/lxUuJ7gVGMpTVcgyDVZozVqLB+0xGUMGa2Ymbb25Os=;
	b=dIQItCVV9YajpOqXP42JjPo941HkSyVYk4hsHbOSRhlfXJYRVezIQFJ+wEGnh6O1Q+XQ
	 SxtgKNYsoX8JT786jIvEH7XB1o+H25a/tMV7wgI7EubgZ9EEOp0Fz6yYNiCxSQhr0oLVU
	 TRStKqqCZDM+R78PZ2e+0ohVjj9T6zHU0rOW6m1T3K3yevJJBcgpeodo/kovYTKg9itiV
	 zPt/KiQtlZkFPT2/DpCQOPNvB4ze8SdnLdF/RdQ3OnYknyi4FEIwY2SkyRdz6l1/HyYt9
	 9Dt+TKYiP+1IDeapLmCm1nE64CcPDOVmt/3aseeRZzye9IMOuGtekjEHfDTaB7k+f9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b="Gzp/5MZD";
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b="o/ioFiUY";
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 836C5606A683;
	Thu,  3 Dec 2026 15:20:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 836C5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=Gzp/5MZD;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=o/ioFiUY
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EtqKU1469582;
	Thu, 3 Dec 2026 10:20:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=/lxUuJ7gVGMpTVcgyDVZozVqLB+0xGUMGa2Ymbb25Os=; b=Gzp/5MZ
	DjzsxFd45Or2BU2qycu30acOFWp2QtC9bEJX+g1oNdnZn/RTTSBNICv0Jw5yX6yG
	IXroiN6+1fjA8Er3XFjArvwOhlFUoM1AuyjjXKscr5st3jg88C2PJOZgzZ6geq9A
	F1bgRryf3YRZA4YoW/GBaEQbQzbqqGuCo1EOi4RvcR6nq0Fz4/CIdI321s8ePwUe
	F/wTPP3lxj2s7+RjTZq6JVYjDJtz3HkylIhAC9hHbbYQ7h4Rd6ItmeGNktX4y1pY
	c4ZaJG2ZUFe8yhHxpuFo5xGh4R7qGlXMyJz6jUbggDHqdQNa3bXbrf47mqkf6sR5
	8wZeE4U+b7NPYcg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=/lxUu
	J7gVGMpTVcgyDVZozVqLB+0xGUMGa2Ymbb25Os=; b=o/ioFiUYUTrY6PHGsRa0l
	s5X7szH1PCOhrea8tjDLR74pvh/P7z+cgz+P4ntK/1+ZZAEI91la2d6ukHUENQmp
	kYtr21ReJupXOR6EASrtldJKt3rhiV5Q5n0fidX2SPnZCIXSHH6AbWds5pwx0n93
	U5g77lgRhz4LMl/ARrBvQDSscotiQMrPEa3cz3eVTkluqikRuBAAl9LkgEWchC0A
	X68dyyTSB5SxXFm5X8V1/fDTr83VZTheswsVkXEgXPLYspup+Bom8l5eiy1/TBAK
	W82z8MsGwqCsMZmbz8wScdprvJVbWDQRywSTflCmjR4UbFO+cfL11MLmRTwST4Gg
	g==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4j9ypxwd0k-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:20:42 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6B3FKeVK058072
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 3 Dec 2026 10:20:40 -0500
Received: from ASHBCASHYB4.ad.analog.com (10.64.17.132) by
 ASHBMBX9.ad.analog.com (10.64.17.10) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 10:20:40 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by
 ASHBCASHYB4.ad.analog.com (10.64.17.132) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 10:20:40 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 3 Dec 2026 10:20:40 -0500
Received: from HYB-e1y2fvUQ3cx.ad.analog.com (HYB-e1y2fvUQ3cx.ad.analog.com [10.44.3.64])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6B3FJrP2030373;
	Thu, 3 Dec 2026 10:20:34 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 3 Dec 2026 16:19:57 +0100
Subject: [PATCH 17/18] dt-bindings: iio: adc: ad4170-4: Add AD4171-8,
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
Message-ID: <20261203-ad419x-release-v1-17-18578ab50524@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796311193; l=11043;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=JMA1G7B8+nqGo5NFSv0g3+T0strAxPrxDK8LAxC1TyE=;
 b=9nlcf3f9+krVTTRQoklx+VeH9MBsz4FeiNRT76uNZWoOPuDFa4sMYsSDjoFSY+GmKFocbZoh5
 oRJQZs4PEeHDuHx799JaNygFiYBL0JUPRe+pVVPHUSTNXN79XIs7GiX
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-ORIG-GUID: jXQeihKfYZrzKmHcC5od6kpRtYL_K0pi
X-Authority-Analysis: v=2.4 cv=ZfKIpcVA c=1 sm=1 tr=0 ts=6b1188ca cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22 a=gAnH3GRIAAAA:8
 a=U1bvYKb64N9roiacZoAA:9 a=fT2Etp4C7CFdH41t:21 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfX08Qb3/hUkW3e
 KECeXpTgO9+XM1I/FII4hoqIXlVuODqMXE6rAdPZIow+xxy8Zxu1XW2AAthuxheiCAc16ktTfQn
 3TpVfQT80UmCom1JgeczbyNnAxzWXbFYWZ3WJREsV1yhAYGMlT7A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfX80IsAL0Gfyfm
 QniY/9Y+dN2e4k+mC/l1xtQNnvRSEDSHn0dgt9l2Z1smAmAQ9sa2eKaLPaMRCiOkWbUjFS+O44e
 SdE5KuJPoWjk86vrCgZAlXrocJhiZZvyzPw7md1IgNH2rdRlG4pK+3SzPSSttsfd82XkoPUflwe
 FhUAoxbb10nZv7HmvO0iLizn4k/vAHtK3G6VmHFTcw+8HyH6PVc9DNPBdeE54ybkS00RAIurK/F
 iwW4Ni9yhSOrpXGtBip7yqdxF8tUxcoMOx+Aif+11iqYFGF0lyA3248xRR7F8OvqYVKHVYvbLA9
 EGKejj6WomPqLBuY7/ebNqt5AWtp+b3vO7TAMTNiby8YXFtuUoYyS8YTnFiZCVZNlXB34ImHYm9
 DZs9ZCpUmkdLdsNFOBR+zgw33/DZl5oya18jCOkl+IB5uJ+S40mRJNyvCXoTwtt4bkyObBmV5MN
 wij+U8SL/OBvl+Ok7pQ==
X-Proofpoint-GUID: jXQeihKfYZrzKmHcC5od6kpRtYL_K0pi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 malwarescore=0 impostorscore=0
 clxscore=1015 adultscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030061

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

The new devices have sixteen analog inputs and an AINCOM pin instead of
nine analog inputs, which requires distinct chip configuration in the
driver, precluding a fallback to the four differential input devices.
The AD4195-8 only differs from the AD4190-8 in its guaranteed
specifications, but it gets its own compatible to match the AD4195-4,
which has no fallback to the AD4190-4 either.

Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 .../devicetree/bindings/iio/adc/adi,ad4170-4.yaml  | 124 ++++++++++++++++-----
 1 file changed, 97 insertions(+), 27 deletions(-)

diff --git a/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml b/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
index 4d2d69c5bb9a..d6ffe2a544fc 100644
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
 
@@ -39,8 +42,11 @@ properties:
   compatible:
     enum:
       - adi,ad4170-4
+      - adi,ad4171-8
       - adi,ad4190-4
+      - adi,ad4190-8
       - adi,ad4195-4
+      - adi,ad4195-8
 
   avss-supply:
     description:
@@ -128,20 +134,23 @@ properties:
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
@@ -162,26 +171,31 @@ allOf:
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
@@ -191,15 +205,18 @@ allOf:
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
@@ -223,6 +240,52 @@ allOf:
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
@@ -270,12 +333,15 @@ patternProperties:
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
@@ -288,22 +354,22 @@ patternProperties:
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
@@ -345,7 +411,8 @@ patternProperties:
           Analog input to apply excitation current to while the channel
           is active.
         $ref: /schemas/types.yaml#/definitions/uint32
-        enum: [0, 1, 2, 3, 4, 5, 6, 7, 8, 17, 18, 19, 20]
+        minimum: 0
+        maximum: 20
         default: 0
 
       adi,excitation-pin-1:
@@ -353,7 +420,8 @@ patternProperties:
           Analog input to apply excitation current to while the channel
           is active.
         $ref: /schemas/types.yaml#/definitions/uint32
-        enum: [0, 1, 2, 3, 4, 5, 6, 7, 8, 17, 18, 19, 20]
+        minimum: 0
+        maximum: 20
         default: 0
 
       adi,excitation-pin-2:
@@ -361,7 +429,8 @@ patternProperties:
           Analog input to apply excitation current to while the channel
           is active.
         $ref: /schemas/types.yaml#/definitions/uint32
-        enum: [0, 1, 2, 3, 4, 5, 6, 7, 8, 17, 18, 19, 20]
+        minimum: 0
+        maximum: 20
         default: 0
 
       adi,excitation-pin-3:
@@ -369,7 +438,8 @@ patternProperties:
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

