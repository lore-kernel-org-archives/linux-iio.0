Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962492;
	b=obVfnU1KizF1g5udMJePeMxKcYn+lLyZg/9kNmo2WE5Xg8o0LVcwmsMOxMglASkVqmQB
	 c8FaGlOMZ2NOiAQLvLYqm+rlradkB0i/fzM8IfTPFTR9qDwqSG2IldZNHvAjxuHVXwkK3
	 u5mRIuBrnkrtV2aJujBWcSs/uKFE7f+25h9qUJSs5ovSvMD3vwZ+anqxCwcsvNB4gsjhC
	 NIoon6VYZtcaKlp8MQte1HvxSu5JR79YLEf8MCDGLtxy+lI13jKHBUKBnvSNkWrkc2W2T
	 LhVLuEMhG4YAQKdOknVxV6Qulun23JpeXHh9n1KSwYOqAMp4HKTl6eFHAHXJNBmglFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962492;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-ADIRuleOP-NewSCL:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1wnnjxXxugVfrR191cH2k4fVG2gUYZXKxXg2vK4AjQ8=;
	b=vf/cxd8Xsxs92NH8YA5UH6wK5aNVaEol8a4MNqzKJqYM+tRTpzrtwsfndNgBlSKAOG9g
	 h8ooqVd8TMnwMy2GbMvHjeA484GqMrn6rtYQWU4tVvyFAvoxuHb3inO6g5reA2PmuJEB/
	 F/hB/qjWvLdMYSjINeoUgqExv+PZVp45PqNyMWD3Qc7E9Vc8mC5UopO+AbS7orf0apwXv
	 u/51qLS+Na9ZxOPSnkgGPsUhB3pN/8OSEMAT2elBG75ZfjTG8cNu4vkaLl6z4b6XpYQU6
	 nZtt1gv24SJOjGWlh9unLqnRmi+wPbJIrwjNoTYC/5k1HugaDZfRCyXNWvmwkFv3eKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=BS3gTb1P;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=L8hem7zD;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3FD4606A334;
	Tue, 22 Dec 2026 18:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3FD4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=BS3gTb1P;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=L8hem7zD
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH6XOS370938;
	Tue, 22 Dec 2026 13:01:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=1wnnjxXxugVfrR191cH2k4fVG2gUYZXKxXg2vK4AjQ8=; b=BS3gTb1
	PV2hIf7V1qshho2qjA5O0qXRnPQKqlYo9E9V649rRiTxnTWu9bb1SQLug2LO2ZX5
	CGqSsQOkpSJ66lZQr8kolk4u/Yl9JjNyBy/sIYpIHvsl0C5Dif50NqcBJJCflkoY
	kC3Ev9MkY9gPLAg4gZVJ+sv7TtXgOc36qqdJkL7UObdSIjcG7ZecUuBD9Mqy6ZHw
	/QuYomtJn2eNKMMy16NiQNgN8018ytwzDKh2hbIk/BPUSdnIOIfL4BJyU115rTXp
	2A3GecTtLC9ST41Ww7gIZPQmHjFtOHpPoLsJz8y1bjeH8kWftEySTv5YnwgJZgqu
	y933+OmxIfZgl2Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=1wnnj
	xXxugVfrR191cH2k4fVG2gUYZXKxXg2vK4AjQ8=; b=L8hem7zDF7fElJgqUtmq2
	gqqFYVNyYeUWQN+Eb7l3k/xw6IwNmoQgU2/+LoKH+5JWlJNeW56v5sJRH9g0xJcJ
	BqYDTV2vH8x+qlMLggx2CdOgiRhwg4Iuz9cY/AhirOiUA4C/HswBVwiYIFdn5b1o
	oZ495DmaQZXrwUvE4C3+YmZLbNvKYraZgVDjSnTBBoViOygoHdHXXI6PQ8StyHB/
	cdOa54aohaad5eVo1i/Hk1YSXNuHSTQVNaKCJIzTLxCDfXNV9ySFeSC75ELzYJf+
	TF/18qm06VkfIuVLyCmsKhjhwYTZsdjtyN7lUGR7Nruv6VqNnqXr3ZoP0/7NFyHv
	A==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jpy3mgauf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:01:12 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BMI1Bt8044479
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 22 Dec 2026 13:01:11 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by ASHBMBX9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 22 Dec
 2026 13:01:11 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 22 Dec 2026 13:01:11 -0500
Received: from work.maxim-ic.internal ([10.66.6.193])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BMI0w0s019500;
	Tue, 22 Dec 2026 13:01:01 -0500
From: Marcelo Schmitt <marcelo.schmitt@analog.com>
To: <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <devicetree@vger.kernel.org>, <linux@analog.com>
CC: <jic23@kernel.org>, <Michael.Hennerich@analog.com>, <nuno.sa@analog.com>,
        <eblanc@baylibre.com>, <dlechner@baylibre.com>, <andy@kernel.org>,
        <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
        <olivier.moysan@foss.st.com>, <marcelo.schmitt1@gmail.com>
Subject: [PATCH v3 4/5] dt-bindings: iio: adc: Add ADA4355
Date: Tue, 22 Dec 2026 15:00:51 -0300
Message-ID: <9f9cb544d88da4826de9614aeebc2dd3606ba3ed.1797961545.git.marcelo.schmitt@analog.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797961545.git.marcelo.schmitt@analog.com>
References: <cover.1797961545.git.marcelo.schmitt@analog.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1NSBTYWx0ZWRfX54qopywzHmlF
 2t8WPA8yV+nYKyNch2lZo7YSa/LSQWmCTO+EzhTvQllw6hlMyaxh98KpBfISm+ndvfmSHCM/3pc
 V0QpbFNr9KSacGeyUJOK2kuyj2cuRx81orQjxIeE1esUhuCyVD1W8zUxhQ+1HCF5rJPCk5UXgcH
 cqmXaSbY2DmR2I2B75r4XN+cdfCsWBmYMfx4Bt89dn9ZUuKLsU77OzJeWRG94dIorTnmrJW1hxI
 7vJQcFfaN2LNcYin4+acA+f0Kflz2/NSBLEKCafb3Zsn9IRW1ocgXQnN3jiT/NbMg/dNJ8H57xY
 2G80wXBYEjOSKDW2/O+cXavs8ocWj1gwwbc8B/sU7gUmZ7lyOEP1Q+XA/KAbuL4pQStd3zF8XAH
 Fm65N35CyzjdNCD+byCMYYwDB20EQnvfYfgVtXtHcDW0LQVniCHwyjaqNBYAmTZA8XcZgjty4VK
 782rH0c9320MtTYSylQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1NSBTYWx0ZWRfX/o5V55jK8AkH
 hzZSlOHhnTYQTkUowbFCfWSnQOvYClI7dWaDz8DQ+pZgFqHZvnzYJq1Tzk51nlEsHfVbeucwLDp
 jsGaSnPT9bTmulgMCQWU/RwQzwjJTAqTEY1VeLhZ0YHuqNkIltT+
X-Proofpoint-GUID: 8HfCjdSv0G12EoG4GB3ouzXw-JcSI3WV
X-Authority-Analysis: v=2.4 cv=e6KT2qp/ c=1 sm=1 tr=0 ts=6b2abae9 cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=uXIjobp8t2wMuQ0fPvqm:22 a=gEfo2CItAAAA:8 a=gAnH3GRIAAAA:8 a=wI1k2SEZAAAA:8
 a=VwQbUJbxAAAA:8 a=Lu3cxi_TnMBPUMAntdMA:9 a=qcg49hLlgF0N60+LroqrWnV/Vu4=:19
 a=sptkURWiP4Gy88Gu7hUp:22 a=6HWbV-4b7c7AdzY24d_u:22
X-Proofpoint-ORIG-GUID: 8HfCjdSv0G12EoG4GB3ouzXw-JcSI3WV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220055

The ADA4355 is an integrated analog front-end and 14-bit analog-to-digital
converter with a serial LVDS data interface.

ADA4356 is similar to ADA4355 but has a different set of selectable input
configurations that leads to a different scaling factor to get to
milliampere units. A system with a ADA4356 device matching/fallingback to a
device driver only supporting ADA4355 would get the wrong _scale from the
IIO device driver, leaving users unable to accurately read data in
milliampere units. ADA4355 cannot fallback to ADA4356 for the same reason.

Document how to describe ADA4355 and similar devices in device tree.

Signed-off-by: Marcelo Schmitt <marcelo.schmitt@analog.com>
---
Change log v2 -> v3:
- Provided explanation about ADA4355 and ADA4356 fallback incompatibility within commit message.
- Set description for adi,gsel-gpios items.
- Renamed adi,lfp-gpios to adi,fsel-gpios, after chip pin name.
- Fixed HDL project page link.
- Reordered properties to follow preferred style.

 .../bindings/iio/adc/adi,ada4355.yaml         | 106 ++++++++++++++++++
 MAINTAINERS                                   |   7 ++
 2 files changed, 113 insertions(+)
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
index db097828036f..4f52c2bdc90e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1783,6 +1783,13 @@ W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/amplifiers/adi,ada4250.yaml
 F:	drivers/iio/amplifiers/ada4250.c
 
+ANALOG DEVICES INC ADA4355 DRIVER
+M:	Marcelo Schmitt <marcelo.schmitt@analog.com>
+L:	linux-iio@vger.kernel.org
+S:	Supported
+W:	https://ez.analog.com/linux-software-drivers
+F:	Documentation/devicetree/bindings/iio/adc/adi,ada4355.yaml
+
 ANALOG DEVICES INC ADE9000 DRIVER
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
 S:	Supported
-- 
2.47.3

