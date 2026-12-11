Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999336;
	b=Py3aOwNI2OFMxNYWwWBt3y8Bb7sJR9XmVaBPjBOq3mNa8ra+CHcy7An/1tLyDJDvHwgl
	 2w5jOQHGDlfUsG99HoDeyGqiEWdrcmX/xvUiRqfYkpugnmbSx4z6x6dJ2EeYs23pk4hSm
	 DRcWK1pBGoTfBOVgXU7KcdD8z2diw76kwEI8YbMcDdzrxICpNhVtn6yVlmCrA8ojH06M4
	 Q6ttVkJr8jJQsRReyAzNMOdzFFN79dSYbUknl+aCBlr3v5w/wcQbMQ8tv7JMJhlAKF5S7
	 9ap6567UTJDos33e9C9U+oxub8cQ3B2ELtncrA99er+PSJluA+7DpF+VGIViC4j9jyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999336;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-ADIRuleOP-NewSCL:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Y871WPrib449xkdyj/akxaZgUw9fiInv3P6G+kzOiuE=;
	b=WjGyflVhdgjqY6CSLrcvMcdj09A12gZ9oNAnSxpXzT9uK+mGMQvNUv7K/c9d61y6IEvB
	 8/ypYzIo5BC7U9o43uTfP+ENq0EjkMfcO5k0KKb6VtglCcrv/wat4f3PucB6zL3j11RZR
	 TZSSq375IFpgt/5IVkSFFutOD4k/tO9/t0IigiD/Hcc0nzQp/iidD9UpaD10AThvFZaOP
	 uC8QItdGG1qw3uPRuYdPQ1P9oDtQVbuE+Z1yk6C23Yjw5dBqL2uOTmFF3EIyJFjkD+WIQ
	 bgPJlqkdoVXtUohZBrIGv2lQlVJdeEUr9qxrICb/jRF/qgaamWjdd22+PXnTHE/KehA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=E90LjpLr;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=WevknkiI;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67FA4606A68D;
	Fri, 11 Dec 2026 14:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67FA4606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=E90LjpLr;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=WevknkiI
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBDLVnr3476747;
	Fri, 11 Dec 2026 09:28:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=Y871WPrib449xkdyj/akxaZgUw9fiInv3P6G+kzOiuE=; b=E90LjpL
	r78tuf0eNj70l9w6sit1n3oVjvDI7XWSUd8O3QQ7NDmEYhBnCj0gZu53X+1b0Dt0
	DOBN3gC3Mt4b+qFpAVhz2+5EbZ8wSs12HcIuo168GM9VyIPqRPy5g9VJJVMCErUY
	T4Pp/SpQU+5jJPsL/Yk4/Zv09oHGWBW5bSVNzsoRFW8FHfgyMko13e/etnXOd63G
	owAlrBvFt1Xp1wp80oavnusg1Z0hhU5JBTwUrOmRtOKnRcGJWFhqUNC3+QvWU/fa
	k+Y/CfvzBhREmAtUT1c1De0eOsqa2rZ7MgQLYDKdIOvlkkNG+XqLv9Qp520NU4jB
	C9boDqXLZ4UEXuA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=Y871W
	Prib449xkdyj/akxaZgUw9fiInv3P6G+kzOiuE=; b=WevknkiIVHfuZ4E+oAiFc
	6HXYIBXxiA07mrc85gfC+d5cUrf2iQm/tGEEsSdhkgidMVdwwdi/hDvI9sj6ZNm7
	MDBC0baQyAVvg3AROZdIfXTP6546xxqRN5nzyNigXnTQPFSk/x1AZdJ00GP9JQ4h
	ml2/Dw59ZaV6XXLh3SdTo5p8sjXNbmQbdGEDmyP8IrnxCF7u7hEEgdrZE9LYzPgl
	HZgWjKI0rnnbCT62lGaJFTDURbv5Di4sZaKpF+0H24cRb72OJ8HWwfmMaP2hF2l5
	oyT6YKehKS/ZAa00ztkxzvfuv0HKwVpy7novz/zTWwb1cOw8nzDgz+jIPzggfhWN
	Q==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jg86c2s1v-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 09:28:40 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BBESdc7063984
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 11 Dec 2026 09:28:39 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by ASHBMBX9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 09:28:39 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Fri, 11 Dec 2026 09:28:39 -0500
Received: from JGERONI2-L01.ad.analog.com ([10.66.6.193])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BBESKJ3029162;
	Fri, 11 Dec 2026 09:28:32 -0500
From: John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
To: <jic23@kernel.org>
CC: <dlechner@baylibre.com>, <nuno.sa@analog.com>, <andy@kernel.org>,
        <Michael.Hennerich@analog.com>, <robh@kernel.org>,
        <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
        <songqiang1304521@gmail.com>, <linux-iio@vger.kernel.org>,
        <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <linux@analog.com>
Subject: [PATCH 1/2] dt-bindings: iio: adc: add AD5940/AD5941
Date: Fri, 11 Dec 2026 22:28:11 +0800
Message-ID: <20261211142812.852-2-johnerasmusmari.geronimo@analog.com>
X-Mailer: git-send-email 2.44.0.windows.1
In-Reply-To: <20261211142812.852-1-johnerasmusmari.geronimo@analog.com>
References: <20261211142812.852-1-johnerasmusmari.geronimo@analog.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfXx8Ev/Ftxzg6V
 8TI2D+jF4Ebj4usTFFngtC47viwkGNseDcJgGOYuqjIWLrcnAhtb8/szBsQxgVh4lALU54TKczt
 +jZK+P2ApIgGOxCorr1/0BVFovzb+r07AN3HFOmil5pefOJSssla5vnluw/CJaGPj3P8dcwAxKd
 bvE9vohpR1aQE5yexyFZrK8tGLjHSqS/Qo1o1L/GDjcnD59GwaZZSPXiJWrn06DW+piYWojkz8L
 TMwvdl4WqqdiBYce/gw/Gys3GJ+evYdmKxWmcl+cAvettW+hPOs2EnD1ZMNYeIwdNQyx49tiOBM
 rlFJKLZtqkljq1qEaMMmBzzhqyZGfmG9gXYJ4Yxpk5yNa4KAxVYG+c5fMDFxD6PzMDH+KdsiPem
 Y06LkCyF2hWSmh+7P2/+6iu9BpVY4iO2OksoNZXKmFkeW4KTLzzd8VKTKK2XRNng3qCd7lbNdLQ
 Dge+jC82I6VmVqwEdsA==
X-Proofpoint-ORIG-GUID: e_ni1E0fZrQgwAueNh1Pu6OedxZl9xJS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfX0nTyqJfPfvGL
 nr4nVO4ToAN7wT077RXf11RyTs6HG6+r9WzGpyw/LFWs6r3oYhF+73jygaPXQ3xLzvAADwYojAs
 qbgOF3CPUPXOFYb6eLDM8A/wDIPJyWZZtGhc9UvjhahZvPMnvIfN
X-Authority-Analysis: v=2.4 cv=fqdJ914f c=1 sm=1 tr=0 ts=6b1c0898 cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=Z0pTeXoby7EwIRygza74:22 a=gAnH3GRIAAAA:8 a=gEfo2CItAAAA:8 a=pGLkceISAAAA:8
 a=VwQbUJbxAAAA:8 a=7_tsx1lj90IA8ou_jXEA:9 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: e_ni1E0fZrQgwAueNh1Pu6OedxZl9xJS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 adultscore=0 suspectscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110057

From: Song Qiang <songqiang1304521@gmail.com>

The AD5940 and AD5941 are high precision, impedance and electrochemical
analog front ends with an SPI interface. They only differ in package:
the AD5941 has 3 AFE GPIOs instead of 8 and no AIN6 input.

Add a binding for them. The ADC mux inputs of each channel are given as
numbers in diff-channels, and interrupt-names selects the AFE GPIO that
outputs the interrupt.

Link: https://www.analog.com/media/en/technical-documentation/data-sheets/ad5940-5941.pdf
Signed-off-by: Song Qiang <songqiang1304521@gmail.com>
[Jem: ported from the 4.14 GSoC branch, made the schema valid and
 aligned it with the Rev. G datasheet: 12.5 MHz maximum SPI clock,
 AVDD/DVDD/IOVDD supplies, reset-gpios, AD5941 support, standard label
 property for channels, documented the ADC mux inputs, interrupt
 names for the interrupt pin]
Signed-off-by: John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
---
 .../bindings/iio/adc/adi,ad5940.yaml          | 173 ++++++++++++++++++
 MAINTAINERS                                   |   8 +
 2 files changed, 181 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/iio/adc/adi,ad5940.yaml

diff --git a/Documentation/devicetree/bindings/iio/adc/adi,ad5940.yaml b/Documentation/devicetree/bindings/iio/adc/adi,ad5940.yaml
new file mode 100644
index 0000000000000..a6d37d42dca1b
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/adc/adi,ad5940.yaml
@@ -0,0 +1,173 @@
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (C) 2019 Song Qiang <songqiang1304521@gmail.com>
+# Copyright 2026 Analog Devices Inc.
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/adc/adi,ad5940.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Analog Devices AD5940/AD5941 High Precision, Impedance and Electrochemical Front End
+
+maintainers:
+  - John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
+
+description: |
+  Analog Devices AD5940 and AD5941 high precision, impedance and
+  electrochemical analog front ends with an SPI interface. The two parts only
+  differ in package: the AD5941 has 3 AFE GPIOs and no AIN6 input.
+
+  Datasheet:
+    https://www.analog.com/media/en/technical-documentation/data-sheets/ad5940-5941.pdf
+
+allOf:
+  - $ref: /schemas/spi/spi-peripheral-props.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: adi,ad5941
+    then:
+      properties:
+        interrupt-names:
+          items:
+            - const: gpio0
+      patternProperties:
+        "^channel@[0-9a-f]+$":
+          properties:
+            diff-channels:
+              items:
+                - not:
+                    const: 22
+                - not:
+                    const: 14
+
+properties:
+  compatible:
+    enum:
+      - adi,ad5940
+      - adi,ad5941
+
+  reg:
+    maxItems: 1
+
+  spi-max-frequency:
+    maximum: 12500000
+
+  avdd-supply:
+    description: Analog supply (AVDD), 2.8 V to 3.6 V.
+
+  dvdd-supply:
+    description:
+      Digital supply (DVDD), 2.8 V to 3.6 V. It must be driven before IOVDD.
+
+  iovdd-supply:
+    description: Digital input/output supply (IOVDD), 1.8 V or 2.8 V to 3.6 V.
+
+  interrupts:
+    maxItems: 1
+    description: Interrupt controller 0 output of the AFE.
+
+  interrupt-names:
+    items:
+      - enum: [gpio0, gpio3, gpio6]
+    description:
+      Name of the AFE GPIO that outputs the interrupt controller 0 signal.
+      Only gpio0 is available on the AD5941.
+
+  reset-gpios:
+    maxItems: 1
+    description: Active low RESET pin.
+
+  '#address-cells':
+    const: 1
+
+  '#size-cells':
+    const: 0
+
+patternProperties:
+  "^channel@[0-9a-f]+$":
+    type: object
+    $ref: adc.yaml
+    unevaluatedProperties: false
+
+    properties:
+      reg:
+        description: Index of this channel, starting from 0.
+
+      diff-channels:
+        description: |
+          Positive and negative input of the ADC mux for this channel. The
+          inputs of the temperature sensor, the high speed TIA and the
+          excitation buffer are not supported yet. The low power TIA, the
+          excitation amplifier, VBIAS0 and VZERO0 inputs only give
+          meaningful readings when the block they belong to is enabled,
+          which is not supported yet either.
+
+          Positive input: 0 floating, 4 to 7 AIN0 to AIN3, 8 AVDD/2, 9 DVDD/2,
+          10 AVDD_REG/2, 12 VBIAS_CAP, 13 DE0, 14 SE0, 16 2.5 V reference
+          divided by 2, 20 AIN4, 22 AIN6, 23 VZERO0, 24 VBIAS0, 25 VCE0, 26
+          VRE0, 31 VCE0 divided by 2, 33 low power TIA output, 35 AGND_REF.
+
+          Negative input: 0 floating, 2 low power TIA, 4 to 7 AIN0 to AIN3, 8
+          VBIAS_CAP, 12 AIN4, 14 AIN6, 16 VZERO0, 17 VBIAS0, 20 excitation
+          amplifier.
+
+          AIN6 is not available on the AD5941.
+        items:
+          - enum: [0, 4, 5, 6, 7, 8, 9, 10, 12, 13, 14, 16, 20, 22, 23, 24,
+                   25, 26, 31, 33, 35]
+          - enum: [0, 2, 4, 5, 6, 7, 8, 12, 14, 16, 17, 20]
+
+    required:
+      - reg
+      - diff-channels
+
+required:
+  - compatible
+  - reg
+  - spi-max-frequency
+  - avdd-supply
+  - dvdd-supply
+  - iovdd-supply
+  - interrupts
+  - interrupt-names
+  - '#address-cells'
+  - '#size-cells'
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    spi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        adc@0 {
+            compatible = "adi,ad5940";
+            reg = <0>;
+            spi-max-frequency = <12500000>;
+            avdd-supply = <&vdd_3v3>;
+            dvdd-supply = <&vdd_3v3>;
+            iovdd-supply = <&vdd_3v3>;
+            interrupt-parent = <&gpio>;
+            interrupts = <24 IRQ_TYPE_EDGE_FALLING>;
+            interrupt-names = "gpio0";
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            channel@0 {
+                reg = <0>;
+                diff-channels = <25 17>;
+                label = "Vce-Vbias";
+            };
+
+            channel@1 {
+                reg = <1>;
+                diff-channels = <4 17>;
+                label = "ain0-Vbias";
+            };
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 857422d8fd658..fd97aa0e27499 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -470,6 +470,14 @@ F:	drivers/iio/dac/ad5446-spi.c
 F:	drivers/iio/dac/ad5446.c
 F:	drivers/iio/dac/ad5446.h
 
+AD5940 ANALOG FRONT END DRIVER
+M:	John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
+L:	linux-iio@vger.kernel.org
+S:	Supported
+W:	https://wiki.analog.com/resources/eval/user-guides/ad5940
+W:	https://ez.analog.com/linux-software-drivers
+F:	Documentation/devicetree/bindings/iio/adc/adi,ad5940.yaml
+
 AD714X CAPACITANCE TOUCH SENSOR DRIVER (AD7142/3/7/8/7A)
 M:	Michael Hennerich <michael.hennerich@analog.com>
 S:	Supported
-- 
2.34.1

