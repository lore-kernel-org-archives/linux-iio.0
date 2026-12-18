Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606675;
	b=ivq31Xa/+dSSx4uzaMOlEBqOYc/eL61GZl8t3VLfHGPzmh4l6w89PbhqFrs/GLD72t6E
	 fHwoXS/KZ/YJ3viZvjL1dNifrbO59T2kWHpux4amRRVX6Vl5Bcw5zxMDVIwQyFSOwlSPi
	 39Fll2hvWBfP+Xs1NuDZHdj0HEi3LaLo1NGzv45c68NCy+EXPSQ6by080v5gNPQRBCRtj
	 /aiC+lpsEv1dMw3PRiUcpsPeaWnAY9cq0nEUHO97FTv4Kc4F/AX2NUetKWcOW/JabT3lU
	 PrEXY3yb15vgwx1mqj0HbKJ1MpV2VhpM9V4UnuaO1ruan7jba3hwlb7spLemlWbJR3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606675;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-ADIRuleOP-NewSCL:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=woy2Anu7YR/hQvxiY2W39xE0KLz6G09Fu6FlgsL6t/4=;
	b=w//qTtMVW/UcCImo3hPxsjEFIwTZY6AqXSFJxDF+4An0IFyQOsfeQ3DJsMHNC0B4DT9c
	 iiBytbQ6YONkHUWI6iMQgdRAgtEoi1nSYUo8F7Y2DLPfx82a1DsWpKxW2sij3+cCfF1vu
	 ttmKnNbsr7EaORwMwXi3LEut07BK0HJqdKSspWn7z1UtKdZgLsqwxuE6o3REmw8r/7U4K
	 HtXr3omSSO3Zr+Gs5lwaoTZi22X8CPlaWoCacCMUVCYAHHwqa0E6Qp/MADM0rfvauNAez
	 jNTScHPLV0cOJAP/34eSIdrAYa+jl0U5JP8ozOOPfM0do3Yi+rsG/+uh6MLqm5Nf93A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=IBHzCEyX;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=kLXk1ptJ;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8654C606A680;
	Fri, 18 Dec 2026 15:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8654C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=IBHzCEyX;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=kLXk1ptJ
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEeh9m2520022;
	Fri, 18 Dec 2026 10:11:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=woy2Anu7YR/hQvxiY2W39xE0KLz6G09Fu6FlgsL6t/4=; b=IBHzCEy
	XID23rgJUFy3xaWf8478Oe8Ft/gwOJSCKBM4qdFcy9eAiM4GqS0MZOYlNUaBXsuP
	zZfsrG3wQtTBWJthD6vFg7J0kIDKxq9s7U8uxmBYYcSCFSe3jk6GmOBuVDjOpYR+
	tEY+MLuUvwHh1DjhQXqFQ0b5bNoN/jj33y2rH4B7NYnbgvKkVfT4LG10i1/MAH22
	zJv1SZk5To4oGh4qvyh3nd5h1KNP4fxZZ42Fu2bb56eogSbn/gGbwsTIUyHkPS28
	TJlvtHk8C84Wk8BaI/WN1YmHsNkg44p4dRWYzZCgo3/h1qy+uJsnu63EF74C9vim
	6QbQZq1dhUuWw0A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=woy2A
	nu7YR/hQvxiY2W39xE0KLz6G09Fu6FlgsL6t/4=; b=kLXk1ptJoEG6HEOspJRJP
	zSBi1w5d96GT3otjH/bwACNd/FlMYvZku8XicmmVH2M3vANX1V3RIkRHwWdKfqYI
	PQyL8uPy0/s1ad3lP2dli3CcqHWmtQ/Mf9X1YFCEODgxmtWydQuSmxbjts+bVXOT
	8p78ZxAUOTQ54ubItCtn/u3eaBKkfKabSxo/JCrUn2a21Y+IEzbjegPDwTYpq2DN
	84ZCCkkYeNqnpHLamJ4ve5XuJ8WDa4UrvF1ZTZ/TysAtftjIqZt8soMZiHTsuMW7
	WtkzOhH4byw05cDLPOx4thgsh0RAKaqh06bosJiLM/kqJyl/c4TSGc6ASTPInk0o
	g==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jmc6t0nsr-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 10:11:00 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BIFAxP4032683
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 10:10:59 -0500
Received: from ASHBCASHYB4.ad.analog.com (10.64.17.132) by
 ASHBMBX9.ad.analog.com (10.64.17.10) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 10:10:59 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by
 ASHBCASHYB4.ad.analog.com (10.64.17.132) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 10:10:59 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Fri, 18 Dec 2026 10:10:58 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.192])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BIFAhNf011065;
	Fri, 18 Dec 2026 10:10:45 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Fri, 18 Dec 2026 16:10:21 +0100
Subject: [PATCH v3 01/21] dt-bindings: iio: adc: ad4170-4: Restrict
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
Message-ID: <20261218-ad419x-release-v3-1-8c0cc98464b5@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797606622; l=4283;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=BDrtBdq32dRntfwfZSqvWLkK4FNoWGF7QcDPVJvJOlk=;
 b=vBFROkktqza/IIufITyWj6VMTiYlG8TanxDntzhYOUiaS27042SzsHkcIsGXwWyL8059xDTNV
 g4B9eWnfUsADq4IxXx4MqX45EBZQ2cG6s8UrmjlQ5W+zDCgzKQVi4Pv
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-GUID: kCd6ZErBhSiHwGC_v326R93wJiNqjXPA
X-Authority-Analysis: v=2.4 cv=QKD91QLL c=1 sm=1 tr=0 ts=6b254d04 cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22 a=XYAwZIGsAAAA:8
 a=gAnH3GRIAAAA:8 a=Qyih8GyCSG-s2pXpmdYA:9 a=QEXdDO2ut3YA:10
 a=E8ToXWR_bxluHZ7gmE-Z:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfXwb3RmdcQ8xEm
 ClA1JJVVIkxEyVPkVhRugH5QHrwU1rQWMsr2DAFfiRHQ3HHuiCCvRQt+Zuhf11AtrI4Sg/j2Wr3
 IxnHT+uyuw14Sv5n6N1MvKv/lguuU2Tw7tuRRgjXG+vH3BdKc9MZ8iAwmrvuOROnHgjQPW4YB63
 3jIL2dw3W3YoSyLY4Dl7mHaN1b9HHLuG2XEsqzqqvgG+bdEWQnBwzYyGssiiGYZe+3ZIdEpIWxC
 qmJAZPXDSg9awnxUEPfDekPWKYxVBUTNu5qoJ+3xH3Vud4Wini2tEkFyI/IaJTdl5/QgArSUG9P
 rIPQNtNdbxTdKZQnP59QGBawSnuf7v4nzrMuzxQCyEA6/ZsoeM6Vtt2GXj3OJ7gRlUIGvnb0Dy8
 HplMeUK+yZpAqkNicTP4bNkCGPC+7M3SvGT7jshrS3A7dqndz9P9cJmv/2tYh+MVL8ONxhAFtwo
 KN1yEktok2F+uvcCzMg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX1uWKafwbCVPT
 86+R+cwVJepc9RUn2KpfFeu5S7Iky7OQrZ/PaPgCeydBNO3MjGksKH7A/TbzhbQv2R+T4E9sCgX
 uqHzTFvq0fOdHWH0Dm013jc5/HFAZhlC+FfZ8XdRyDRlYyKw7PAe
X-Proofpoint-ORIG-GUID: kCd6ZErBhSiHwGC_v326R93wJiNqjXPA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 phishscore=0 adultscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180060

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

