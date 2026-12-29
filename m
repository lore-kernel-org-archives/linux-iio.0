Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573517;
	b=e4WP54nTUsK7nVSfaQF4iPaCtpjmxxnjDHNqiKZtAqugwmgJOhEUuMEHKPzXvAXDCIA1
	 euFD1pzbZxzFRQVnLNnnLzoKq2XqzWUNpnjai4+D9R1xWIgxY+HHSzzHfrcmTXr+w4heS
	 Lafer+DdHZcK2+gJCEBr8RrlBZeSQHYCuGhPO3/X/c4MFpig88T5og8gzwgX/JeLbNoNY
	 N44mZsmnKc+5BwGOUK4NWaBZjLxK3QpSASkfcpWKbfLojN0Ndn4x2N1OUI66M/B2KQim1
	 TrXuHPZRO+TmzEw3VJftRUD537ZbcJ5gEELThyAPXTqoexsLHGQdC1FMVCjDBNE5/Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573517;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-ADIRuleOP-NewSCL:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EVUBxx2xTcEoRbcelEIECVOujN3MKIE6b7kx/k+c5i0=;
	b=AkUDPEhlG4QWF/I2Re6VCEgYYQNMHMbvn4D4jcpG14vu6rmRfMKSx16X379H+8mOscdJ
	 5KYMnUcaW4x6G55U7OMWG9/fDsva0bnIZpNDcUPXVXbWmrUEPS+sVM8CTmFl3u0nj0DGi
	 hzJwAtt2nFF8iM6sqbWrMdz8NdraN3TdG+HeQN0cmpM2u3fcn2+eHpU48Ag5Fdwfm5PBq
	 3hT7UiTqQytRTVWHh6lu6Gi/YsS4JBZ3FqeNLc7BXld3gDz4UtPoACPO2kiIO74P0RLAi
	 jeAazUNLfLkegf+ziM3Ti2/jDCK0x4aOOlnAm9kP2KrlanRwEXQyyLc8MBfXlQEsoTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=VKRJaQjF;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=U917Gaf5;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11DD7606A31F;
	Tue, 29 Dec 2026 19:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11DD7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=VKRJaQjF;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=U917Gaf5
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTJc0mo3482149;
	Tue, 29 Dec 2026 14:45:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=EVUBxx2xTcEoRbcelEIECVOujN3MKIE6b7kx/k+c5i0=; b=VKRJaQj
	FiruFvKsM8q1WJCPJ0njojp+RZ35Wy8pJ648jIdL20+5usAfGAKe7s2CoLtixiaF
	f2hJrnonMbL3b8/fwQYPJqBdx2f+A7DyWCGfp1iluRvd2/ovpLjoEFeLx0P0NiVu
	n4v++5XbzsothlrJu5e/HWoplxyZ4/vOAQl4SZSCnXzxeXe3aIBPxt9IE2uGHK9L
	3bxF4NJLAKDMnQpHoCxK6bl7JSX3s5qgo96r+mtQSkFETyLLk83zhgGQZK1I1Qgc
	ouXLztcjRd1IWAAd6XBO7negmTo7EoPD/5vdaw/aULq3LzgTfNPzbM+nMkgIPYGK
	jFb5m7sapqwgU+A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=EVUBx
	x2xTcEoRbcelEIECVOujN3MKIE6b7kx/k+c5i0=; b=U917Gaf5cFmfqytWUFy01
	PbBniZqbGnTW2gK/VfWBbRvZ4dcP28/e4hNU4OuXmAqxquwrGizMqJgBF0jA18/2
	O35KonDNgYCiGVdlQ/X8PF8H6U9yAM9gnQA/pqrCo+NK5agTAnG904pbrAd+FcVq
	YgJNl1GEVlkwU2ygMDFfrqxcOfzi2Jko6NU+nDvyPRevUopXTSasHgGFvjFG2A6h
	1tGtMTyO0umjMmBU74k4MBv43wff5r/7A6PODIWxqiRN6es9nlt0WkNt4PCcra0A
	gS4OW5YR9gC/CrADvPgR9AgS8w0lWYEaogAW13ecr+/CJ1SDSbhP8pz84El9s9/E
	Q==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jv52t3e3p-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 29 Dec 2026 14:45:09 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BTJj8wM010485
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 29 Dec 2026 14:45:08 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by ASHBMBX9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 29 Dec
 2026 14:45:08 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 29 Dec 2026 14:45:07 -0500
Received: from work.maxim-ic.internal ([10.66.6.192])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BTJiaod001884;
	Tue, 29 Dec 2026 14:44:54 -0500
From: Marcelo Schmitt <marcelo.schmitt@analog.com>
To: <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <devicetree@vger.kernel.org>, <linux@analog.com>
CC: <jic23@kernel.org>, <Michael.Hennerich@analog.com>, <nuno.sa@analog.com>,
        <eblanc@baylibre.com>, <dlechner@baylibre.com>, <andy@kernel.org>,
        <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
        <olivier.moysan@foss.st.com>, <marcelo.schmitt1@gmail.com>,
        Conor Dooley
	<conor.dooley@microchip.com>
Subject: [PATCH v4 4/5] dt-bindings: iio: adc: Add ADA4355
Date: Tue, 29 Dec 2026 16:44:28 -0300
Message-ID: <e40e8736bfedd58e07e24078a2e93ebf3c760bca.1798572990.git.marcelo.schmitt@analog.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798572990.git.marcelo.schmitt@analog.com>
References: <cover.1798572990.git.marcelo.schmitt@analog.com>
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
X-Proofpoint-ORIG-GUID: 6OH8nLGPyrMkuxmsoUMr3VhFKi3junvf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3OCBTYWx0ZWRfX5AkjNojX/tsR
 B8abtZqfYDje2kuGLJGq8QlRYSYu4N+/kv1bSVaOIXicEC2K45fQVBJEA5NECnNoX4tWcfajo5H
 NnFwfYcpEBMerpX7cNMa4j4IfwdPvGqlPsmX0suzJ1hprLe8Q934ATGD5e/OpYEmas3LqOOQsjo
 ymK6jLstj+jaVISZ7LVRlxO05sk002s4IEQT590o23WcYeL8HCmhentzJ/+J+pJxteGcqKyQNG2
 UAtCnpqpBZV9jKY1udw4RkH2C5+ZO8i7AqDFQHJwjaiZS878bZjn5zNrn0xrtJybu7hic/SEzhL
 53Q197a8ZeeC+sOPxq4TfMmmNk5Xu/mPW/D6OcLE2eFJj7ENj6HWmL2XUcqVsKq8isU/CLYgrgI
 TMxWZQSimChqEuXWD/y1KB8O/kP1vfXoF6BFgGYjerW1qCPWoNy2OPLXDp1+Tb681cNdaSjJLJY
 9vCqN23Sr+de42rnhnA==
X-Authority-Analysis: v=2.4 cv=DaiCOftW c=1 sm=1 tr=0 ts=6b340dc5 cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=OmVn7CZJonkx5R5zMQLL:22 a=gEfo2CItAAAA:8 a=gAnH3GRIAAAA:8 a=wI1k2SEZAAAA:8
 a=XYAwZIGsAAAA:8 a=Lu3cxi_TnMBPUMAntdMA:9 a=qcg49hLlgF0N60+LroqrWnV/Vu4=:19
 a=sptkURWiP4Gy88Gu7hUp:22 a=6HWbV-4b7c7AdzY24d_u:22 a=E8ToXWR_bxluHZ7gmE-Z:22
X-Proofpoint-GUID: 6OH8nLGPyrMkuxmsoUMr3VhFKi3junvf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3OCBTYWx0ZWRfX/eQV/Bi/jUIl
 HAVgx16OaWV3t0j6xUw8zYMBOeK6ab9Tm2XzMOlLZH+DxLg+y72DbpWf+1Xa/MguaF/UwzOAFFl
 7eoNqfQI6yWVC5mjfYz18A77U6ZWNN+k2g61jPWFMjdsungIydAD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_05,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290078

The ADA4355 is an integrated analog front-end and 14-bit analog-to-digital
converter with a serial LVDS data interface.

ADA4356 is similar to ADA4355 but has a different set of selectable input
configurations that leads to a different scaling factor to get to
milliampere units. A system with a ADA4356 device matching/fallingback to a
device driver only supporting ADA4355 would get the wrong _scale from the
IIO device driver, leaving users unable to accurately read data in
milliampere units. ADA4355 cannot fallback to ADA4356 for the same reason.

Document how to describe ADA4355 and similar devices in device tree.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Marcelo Schmitt <marcelo.schmitt@analog.com>
---
Picked up dt mainteiner's tag.

 .../bindings/iio/adc/adi,ada4355.yaml         | 106 ++++++++++++++++++
 MAINTAINERS                                   |   6 +
 2 files changed, 112 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/iio/adc/adi,ada4355.yaml

diff --git a/Documentation/devicetree/bindings/iio/adc/adi,ada4355.yaml b/Documentation/devicetree/bindings/iio/adc/adi,ada4355.yaml
new file mode 100644
index 000000000000..fc6ebc1bfe15
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/adc/adi,ada4355.yaml
@@ -0,0 +1,106 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/adc/adi,ada4355.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Analog Devices Transimpedance Current to Bits Receiver
+
+maintainers:
+  - Marcelo Schmitt <marcelo.schmitt@analog.com>
+
+description: |
+  ADA4355 programmable transimpedance, current to bits receiver and similar data
+  converters.
+  Specifications can be found at:
+    https://www.analog.com/media/en/technical-documentation/data-sheets/ada4355.pdf
+    https://www.analog.com/media/en/technical-documentation/data-sheets/ada4356.pdf
+
+$ref: /schemas/spi/spi-peripheral-props.yaml#
+
+properties:
+  compatible:
+    enum:
+      - adi,ada4355
+      - adi,ada4356
+
+  reg:
+    maxItems: 1
+
+  spi-max-frequency:
+    maximum: 50000000
+
+  spi-3wire: true
+
+  spi-cpha: true
+
+  vcc-supply:
+    description: 3.3V power supply.
+
+  vea-supply:
+    description: 1.8V analog power supply to ADC.
+
+  ved-supply:
+    description: 1.8V digital power supply to ADC.
+
+  clocks:
+    maxItems: 1
+
+  io-backends:
+    description:
+      The AXI ADC IP block connected to the D+/- and DCO+/- lines of the
+      ADC. An example backend can be found at
+      https://analogdevicesinc.github.io/hdl/library/axi_ada4355/index.html.
+    maxItems: 1
+
+  adi,vld-en-gpios:
+    description: GPIO connected to the VLDEN pin for VLD output enable.
+    maxItems: 1
+
+  adi,gsel-gpios:
+    description:
+      GPIOs connected to the GSEL0 and GSEL1 pins, in that order, for
+      transimpedance gain selection.
+    items:
+      - description: GPIO connected to GSEL0.
+      - description: GPIO connected to GSEL1.
+
+  adi,fsel-gpios:
+    description:
+      GPIO connected to FSEL for internal low pass filter bandwidth selection.
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - vcc-supply
+  - spi-3wire
+  - spi-cpha
+  - adi,vld-en-gpios
+  - adi,gsel-gpios
+  - adi,fsel-gpios
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+    spi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        adc@0 {
+            compatible = "adi,ada4355";
+            reg = <0>;
+            clocks = <&ref_clk>;
+            spi-max-frequency = <100000>;
+            vcc-supply = <&supply_3_3V>;
+            spi-3wire;
+            spi-cpha;
+            io-backends = <&axi_adc>;
+            adi,vld-en-gpios = <&gpio0 89 GPIO_ACTIVE_HIGH>;
+            adi,gsel-gpios = <&gpio0 86 GPIO_ACTIVE_HIGH>,
+                             <&gpio0 87 GPIO_ACTIVE_HIGH>;
+            adi,fsel-gpios = <&gpio0 88 GPIO_ACTIVE_HIGH>;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index db097828036f..582f84bc6af0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1783,6 +1783,12 @@ W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/amplifiers/adi,ada4250.yaml
 F:	drivers/iio/amplifiers/ada4250.c
 
+ANALOG DEVICES INC ADA4355 DRIVER
+M:	Marcelo Schmitt <marcelo.schmitt@analog.com>
+S:	Supported
+W:	https://ez.analog.com/linux-software-drivers
+F:	Documentation/devicetree/bindings/iio/adc/adi,ada4355.yaml
+
 ANALOG DEVICES INC ADE9000 DRIVER
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
 S:	Supported
-- 
2.47.3

