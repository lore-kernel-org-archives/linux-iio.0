Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918230;
	b=vCyemqtB0Tz3Gv4uGJMe1hO4XJrc4dE5YmjrtQCUFEcYuBLzXIIz7C2ohZX0Ea2R6E+J
	 OBTZ8cKnIgtjPzFbYBguV7pobWv/KjSpscWRupBHOcLgXwGBtS6/nJv6D/gAklltIpMTX
	 bz8rhoFM8C7BKVIHvzoPqNIMJMciw5AdeyPMqLL2B2plzf/UYpDpuogRT8FxXzsiErZva
	 iBbZTU62yhmviawPdLgPd9dS9dMtRQbRZjCUejDXzo7BhZAjEzoI5Rtj7uEZ4zmcRxmTR
	 zJ8qS6U/j6/D3NoWkkQqQfQQVD3H3b+nL6FmhzRYrLQaC8CD5ucE/q3j5eFapn1yGEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918230;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-ADIRuleOP-NewSCL:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Lq7EwFefOQ8J7m7UiL+E1KchRRS85o9XKk7cb8y872s=;
	b=t3f5pvCTuHIqFZMSxTqNvonpD+HCzulCGO2grM34eDg7PdHN5+iLJUgg8tmy8RFmLD/O
	 cPazXxskd4VT+9j/akhJYD5yRJBIeqrwumJ8ssfeGKon+ozXFuwhlpCa/XVCFqmNJLc3j
	 8+uD3fZG2f98WKmD2/w/naCcL7t71OMlko35i3CJ4D9wNZmczJ+IHG1xsAFW7aZhxC+M5
	 YH6Jl6rxu6MSEODrgbsR42KhXNAaIdHawjJVzYEm0bh3bYmIYkvnkJjwLGXwCst8oO62m
	 OwmBn+PUXcangQlYoPm6PKOREgK16h25osDqFCy1ZQ6/fZkt6uuNyjqId62Gown2wFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=fPmCmU7S;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=NVleJQFC;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61FB4606A31D;
	Thu, 10 Dec 2026 15:57:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61FB4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=fPmCmU7S;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=NVleJQFC
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAE2fie2113318;
	Thu, 10 Dec 2026 10:57:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=Lq7EwFefOQ8J7m7UiL+E1KchRRS85o9XKk7cb8y872s=; b=fPmCmU7
	SEMcGbO2YvymNRHPIfLSIbtniTgBxKc/cPvm0O0JuHdX/R7HCeE27Y5RPootXLUs
	oGGq9KG84UwkMrBa4/nA4S4AnRc5sqD0Kl172ZmltxmBlaCShHanJFWoGp+ckWSk
	yhnBu5hoRqG5a0FEz8UtBu/3tjpKHkF3V0/QMHTN4nlLjWf9KqLG1iHTSw14EMtW
	/sQSh+oDTsUU/ah0E4jOskrHMlp1R7NVU0WnToe1UwIi/wmu09hx7l+naDsnncnT
	kGCmYTjm+KU5wt7GPhp24E1kdJp5Grd/gCiba147PZNt7RuoZOObs7+WwvZaM0Mp
	QuS1lIh/3aw5Nog==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=Lq7Ew
	FefOQ8J7m7UiL+E1KchRRS85o9XKk7cb8y872s=; b=NVleJQFCC1hk2XjCO1nZE
	0dx656Jw74OXGmzB7F22OKKfu3BI0/67IHn75bUWui089Z+Y1b3LGsTWg+HmLqcB
	8NG3iZfrZOg6sgyGsvQNXxpLaIKlcN1CeRvWJPpoY4pOzIYEQrL+C8Kr4ep7MXY8
	hqCB5SaPHqqvi/l5+3OLkFPeZZBelCjDRJa0NCo//9uDL4wN82V98cXP5Nsf68vh
	jnk28JJo+viNc6Iaoqy4csoss6+Bw5adY8PUnnenxY3K3A0gl9El9/4OK/55hYtK
	IbUO/03U0fR0LL7i0irPmTr7uoUIPBEdTCE8pfIPKQuXTUhgAHcOlkDRV0ShtEby
	Q==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jeqn6kekx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 10:57:03 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6BAFv2nQ044410
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 10:57:02 -0500
Received: from ASHBCASHYB4.ad.analog.com (10.64.17.132) by
 ASHBMBX8.ad.analog.com (10.64.17.5) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 10:57:02 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by
 ASHBCASHYB4.ad.analog.com (10.64.17.132) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 10:57:01 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 10 Dec 2026 10:57:01 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.191])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BAFumiV014110;
	Thu, 10 Dec 2026 10:56:51 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 10 Dec 2026 16:52:29 +0100
Subject: [PATCH v2 17/18] dt-bindings: iio: adc: ad4170-4: Add AD4171-8,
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
Message-ID: <20261210-ad419x-release-v2-17-f51041539ebe@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796917961; l=11296;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=wb0Natd2IYYCpq051te23VE2aM/29kOsFOAo+F8Kl0I=;
 b=01HoytBHRAiT4aFFJbpmZAKNqs6JPX9B+xdJWhW69q0bEwvK4r4+kzQ0qCTT5D+hFOpoJvtNG
 U+839BdecNsAMse1w/7fAoUJCuIUI4CdLWUTzn9lKpr3BCn2OHbLPGZ
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX31LUzZH/KhMo
 DxHrMkje43FYIuprFTnA5KULj3DntEUiLa76IcWW8i4Df4XwcQx1apfzWhHyOvky2aldJHMGWMx
 VaMETFTvaarJP2v2jAC8tG6ibsGVhtcyai/y++rJMl4T4MTfiuANvpHgP0BwEtmCsbe/kCdLYIT
 VFswwrXfX1FwwbetVPjrsxC/G8aV8LO1mg0pLg5d0w8v52ExsMnZT87FubsKTvHwKNlvJ4f/52K
 kI2rbFrKgn0ED7xQCLq4w3Ihq8fO19bwh2HtRMZHkFDXbWkjU24SJZoY62rbDvLcXlo0Sm0kPuK
 QWgPq+jzGQG6O2sV+pi4EOtjCrSUG19/DJ3HYWcAnN2QFrn+AiFTdbdAO4IqfFSPz50i8biJ5fd
 aq6McQeNfpolHolAgqx7GfdsMUn197i7IFkQvC/VjMFHmh28OY80PPLmOF05hIy+TAGEFZf1UuA
 Mid1IvW/i1eJczcOnug==
X-Proofpoint-ORIG-GUID: PKgzBiuF3cqyzvwxTf9TrfI3dQD6JXTQ
X-Authority-Analysis: v=2.4 cv=aoQnmiZV c=1 sm=1 tr=0 ts=6b1acbcf cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22 a=gAnH3GRIAAAA:8
 a=U1bvYKb64N9roiacZoAA:9 a=LtmQdXgD5CV22QCe:21 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX0AUG4wXbAwXR
 Kz/vzkJ4GlIL91HEqVKyk1wAMBY4iWDyJqwbqDVbMHYgprLJFOvUvdjqMg0kSW7L7qV2d/1M6/i
 NAt2+GCN2n7oIOlPnHg3gq95/DWCg9g2KYXKJEKw5uShqa/DKOFa
X-Proofpoint-GUID: PKgzBiuF3cqyzvwxTf9TrfI3dQD6JXTQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0
 malwarescore=0 bulkscore=0 clxscore=1015 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100063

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

The AD4195-4 and AD4195-8 use the same programming interface as the
AD4190-4 and AD4190-8, respectively, and specify guaranteed limits for
parameters such as integral nonlinearity. Give each AD4195 its AD4190
counterpart as a fallback. Deprecate the standalone adi,ad4195-4
compatible while keeping it valid for existing device trees.

Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 .../devicetree/bindings/iio/adc/adi,ad4170-4.yaml  | 139 ++++++++++++++++-----
 1 file changed, 108 insertions(+), 31 deletions(-)

diff --git a/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml b/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
index 4d2d69c5bb9a..99fbec526316 100644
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
 
@@ -37,10 +40,20 @@ $defs:
 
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
+      - const: adi,ad4195-4
+        deprecated: true
+      - items:
+          - const: adi,ad4195-4
+          - const: adi,ad4190-4
+      - items:
+          - const: adi,ad4195-8
+          - const: adi,ad4190-8
 
   avss-supply:
     description:
@@ -128,20 +141,23 @@ properties:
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
@@ -162,26 +178,31 @@ allOf:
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
@@ -191,15 +212,18 @@ allOf:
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
@@ -223,6 +247,52 @@ allOf:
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
@@ -270,12 +340,15 @@ patternProperties:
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
@@ -288,22 +361,22 @@ patternProperties:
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
@@ -345,7 +418,8 @@ patternProperties:
           Analog input to apply excitation current to while the channel
           is active.
         $ref: /schemas/types.yaml#/definitions/uint32
-        enum: [0, 1, 2, 3, 4, 5, 6, 7, 8, 17, 18, 19, 20]
+        minimum: 0
+        maximum: 20
         default: 0
 
       adi,excitation-pin-1:
@@ -353,7 +427,8 @@ patternProperties:
           Analog input to apply excitation current to while the channel
           is active.
         $ref: /schemas/types.yaml#/definitions/uint32
-        enum: [0, 1, 2, 3, 4, 5, 6, 7, 8, 17, 18, 19, 20]
+        minimum: 0
+        maximum: 20
         default: 0
 
       adi,excitation-pin-2:
@@ -361,7 +436,8 @@ patternProperties:
           Analog input to apply excitation current to while the channel
           is active.
         $ref: /schemas/types.yaml#/definitions/uint32
-        enum: [0, 1, 2, 3, 4, 5, 6, 7, 8, 17, 18, 19, 20]
+        minimum: 0
+        maximum: 20
         default: 0
 
       adi,excitation-pin-3:
@@ -369,7 +445,8 @@ patternProperties:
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

