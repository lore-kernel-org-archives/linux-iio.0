Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917999;
	b=U/TR8cCjHIeBnqAur5ppkCLHpsDrjwEIPH7neM73zwOXTAHslxLowPnwrqTyapZVobcm
	 kuv0XhJTkJ8tZeLgzzllD3Par3UhyUys07eZ8e9bnMGw+8ILVVGhICdv6UyBiCo5c0/CA
	 JoqWeQ2nH5hBSKJTbCisu76Ii2brZzoOrq1zFQu1XcJx1SkrrWnoUodKVFh6y5VcQ85eZ
	 sHyEg8JrsNk8MoCzQsy6K5ZyIUD3BSAaMXJAtVmYTldq2H/fWLjBTSoitcj+neJE4//25
	 iWRhTM9PeCq1okA/CXivPLnKIJNcM9i4i4OofqUTKhYftn1S0UvW60D4oPmm/Ne/FuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917999;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ADIRuleOP-NewSCL:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=woy2Anu7YR/hQvxiY2W39xE0KLz6G09Fu6FlgsL6t/4=;
	b=blv36NRYKVhf1tAF1SxGgKUm/qjmrlDC8l60nOO/53u3MaoDlYGSEmrYRGtXGLVGGa9R
	 lZtoCVDFHIZ5nz3eT1O6CaQh3bf6iYZpfJPKbiZaZj6uJHMnJxUFXpAVbXZ/yjue374v4
	 d5kv+R0SCutkEVhiSDr4ZwHvLJ9ZB290VfNtCSZ2xXT0aEC3IN1U3WPntch5X8Wx3VuK/
	 tQ8dg4LIjviH0OeCmbKYUI0J9PtyUofjuDrLhgWa8Npe+sXvaJUu+SsMh6MqBBp+vpx21
	 NjMv0MfhLYXM+PPSZKwMQnKCV+skuybiw4Fck4uStcqVm6Mn51n66v5cUGBS7VjvKZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=IbmGjWFd;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=e33H0Y2X;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AFC9606A329;
	Thu, 10 Dec 2026 15:53:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AFC9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=IbmGjWFd;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=e33H0Y2X
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAFq4KR1973766;
	Thu, 10 Dec 2026 10:53:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=woy2Anu7YR/hQvxiY2W39xE0KLz6G09Fu6FlgsL6t/4=; b=IbmGjWF
	dK+AFC7pRAQ6AJ8+f47m//nIHjR1Wtkp51ls/VuUtvhVztNSxiTeng5Y4a3aNlh6
	qEjOVnVRNpppAyKdXKTMkid2gp16J0YxuR46E3ugy8ObPAoi7SYjl4QcumneFQSq
	LZPOcVecOQUPOIr5Kr2f312h+HxiNcVU94LjXJfT1tUI4wv3aWaqZuaRd+H6PrS/
	B8T9hNPTRK4cKHP9+5Zbqj6nzVXRy3rs9nYsqOH3G6RWvvS+Ke9rvvvHO+VJy4oJ
	Uy/FLD6lXoSIBZRMvPFAe4gRq+Tn62ZlBfmoE0S5fUFT8hafz0vJtf1iTWvBTsWD
	xthD415lzVLyjkA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=woy2A
	nu7YR/hQvxiY2W39xE0KLz6G09Fu6FlgsL6t/4=; b=e33H0Y2XV6OK0kn2wvD1V
	89GZevpcDMaq+fmn1T+3VzNUBUZule6KrG5jJmFH8/5NGndaLBIU71J3f9pIDiXE
	9i+1pZRSoWPLgKSb0ZxMSqjKbapIWJAWamGEJ7BBWvvZ+829hZPACSomdPbvnTdf
	QCIpXiWKFPN/uf7/S2cjAWE2qHg+XFdHNprxHGG0TAJ6sUdVZfe3+cIZ3ZQBDXq6
	qt7l7+5W2HrRzZZGsSr0DFVJD+OCXcxX8kM/DM31mvG3kZcOJURbhKAHIAVM+Qln
	kWI9m/AWMqoXmB/gost8+c0UkQmg7ZtvatRM5+Fj+5qAbYQ09ftme0+ENnWkJ95J
	A==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jev47akjs-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 10:53:15 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6BAFrETx044155
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 10:53:14 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by ASHBMBX8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 10:53:14 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 10 Dec 2026 10:53:14 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.191])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BAFr1CM013990;
	Thu, 10 Dec 2026 10:53:03 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 10 Dec 2026 16:52:13 +0100
Subject: [PATCH v2 01/18] dt-bindings: iio: adc: ad4170-4: Restrict
 AD4170-4 only properties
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
Message-ID: <20261210-ad419x-release-v2-1-f51041539ebe@analog.com>
References: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
In-Reply-To: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796917961; l=4283;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=BDrtBdq32dRntfwfZSqvWLkK4FNoWGF7QcDPVJvJOlk=;
 b=9OrY2WalXI3AowwvH64os09ex1GBijvD2cmJ3u8yAPaoEVwf1E3YYlEnd01h+QX/+svWmBAlP
 tGEvZ3JFK4vAeMol7LNq4HN+KsIZyT1yBU+KR48/Egie740dUPJRpn9
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Authority-Analysis: v=2.4 cv=CeOdd7rl c=1 sm=1 tr=0 ts=6b1acaeb cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22 a=XYAwZIGsAAAA:8
 a=gAnH3GRIAAAA:8 a=Qyih8GyCSG-s2pXpmdYA:9 a=QEXdDO2ut3YA:10
 a=E8ToXWR_bxluHZ7gmE-Z:22
X-Proofpoint-GUID: xWujUR1wbY0TcEyE2vhlUEVpY5NJqT9H
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfX8uOGR3XusNZb
 1XhR6FCUnA52u7ywxMfW0uCb2FNBEl02EnskfEpmnL5+F5NuO559wxmLsOSXhFLjA+34KRiaKCo
 6DrhERX9zss0NWegyFeHkA8AB2Gt9icSNFLIe/jDkQh+Eltzo/2VyG7o3SeOiHrJ7xrJ0ukeBaO
 RmXVOXlblkZDcwklVZ6kO+Z6gvXsPCss4vdwAvA4WwCLLccaHUvHswPvk5Xpsh7d8cvNzCJezML
 uaH6sFIt9h86hSftzMfNF4PGp202YmHwa2pcqKcWa2hAHmeOlAd5nDUfDzo+4LJoGg/xB/a1LJm
 IemjCFOskG0zjDECmonNFYeccXMoIXHONLeWJwdKUY0GxJRGYel/WIZbGAOp59vICH7MiHbCIIF
 o8vn4bwbsaXxZB6MWmTvYkC0EdjPhcpvnHid3KjLbbJ2x71FDIt/SBSL2P+fnzCUAhuOvVVe1eM
 hdd6Uvn+u9xqwVA3izQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfX3YhGdG09mqtY
 jWItGoQ9+P6w+4U4FPXcYgSUrY3higFirkcRNrFoJdEpUlCKdjARjdwA2sCuOOfQd9iXsPL2qZJ
 E9h/ZnMgzxb7CBrRRv9n4uuhl0ZBsEvFjSI/vc/79+ylKIkQjefv
X-Proofpoint-ORIG-GUID: xWujUR1wbY0TcEyE2vhlUEVpY5NJqT9H
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 bulkscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100062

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
Acked-by: Conor Dooley <conor.dooley@microchip.com>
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

