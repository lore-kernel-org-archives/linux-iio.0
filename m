Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798598299;
	b=J7Jyou8wOP2QoXMhPb+plIppXXHz/UKgBD/5rcGam4tJXzLALdgJIsGJ3vzHvmjw22N+
	 ENXsv3+Lq/Hr4PdmMY1DjBZkRwuwEbnysb2NIuYsorYTbHQy0pAb1llcAG4sBGDG8r4lk
	 t19LCFt2V114HBl1NM6KIFquMntlZheCLC+8ySARmrjXmvtIIPto6gQUKZogdpsB7XYqx
	 LIcSlShIX3Qz+MTZsqatvqOyof6vqUC+o4k8EZhnNDIKjEhR90MSw3cEoNn1cFYz9tcK+
	 u0mQnwvW4xZYbp+uVJAtQkjqi4IWpE06Xj4TDOVPdNXGe6MuUrNayWenBea0LL5QHKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598299;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kTy3sC9W85JNco0bNnC/+MHM31t+JmDhZ4VjBJhTGZM=;
	b=lQ6xev8nhOp2iRrciwQMoiaNjipKe0DQQadTCR4NPDqFBu7jNxT1eLGMdD2rteVD74I/
	 MKs4toMIwgi5HEWYvwEGysJ0MkfzAY0m1ZxWO5sIm632w0QtLia4pDOvtXYQ+rZA1HJRY
	 qs5+oKqZdB8gjHoFheS18ZtTDnww/rVaysD3PcCcqv4dzzpIQHLf0+bPtFG4rUYTg0tXn
	 n5A6GIelyNcA6pNiZi/KIuIpwcvVhM5wM4X06SG02GKTz+KaekRjHl/BpCjroAgvIQiK7
	 aKRJRkvoRCfH/FAd6ets0SCKrGccm2wfnzicy1Hlt0GhDdvjLPu7Ta9zf6blCwfrygQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUahIoLW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF959606A697;
	Wed, 30 Dec 2026 02:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUahIoLW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798598299;
	b=GZbOnbi0ps7lAEOlisrrfD9jNmSRP8rbdvETMsJKurHfPWKOL8bKuFCx2pTqtpdek5y+
	 d20DC9mxLE8dIALpijEontBuKSXJDwPnqNINPRP+bQLtZylywqT1IvFm7WPsh3KJXOEYv
	 lB/YxQflpoSkW7aAgxxHl3BWI8R3VWrSyA1czY/H0j83WfrKPTmsugGklXDtnr4kMrypS
	 3ydpWG3W+Wj86y9qM3DZuF7UFCF7FYhDlPSQ8YobCi6H5yVz3J9f0p2mfTUQuW4qwq7k9
	 3sO8cj5Z6dcVj9zFqnuJaFTN+6Ik6lcwnhuxv/sJWXQiFGLfsm7BeQS9x6tgaRAAvKw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798598299;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kTy3sC9W85JNco0bNnC/+MHM31t+JmDhZ4VjBJhTGZM=;
	b=1n+gAfC0JgCS11Qsop9eZqCiJp9h1I54KIy8htmetLlbDv3lImpVvzx/TPPI7i2siezY
	 09jvREP3wNPflpHf0CR8jF8SrtFQzTA3T7HW7nFc+Lh1R/Pq7POq/sXiWX3xyGjh1r8zB
	 Gted/cY/JbD0p+c4bHpMt8RDj2svQcrHLe+5hBR83UIgaKMmO4VMxSJ9epQ0SD3bzsS6o
	 Tn5mnCN2LcZ4HdtzTbUdQl0Pw4YlVobcpEsZhKyHQ+4NXQUxbP9duCKtEVdXtGGyTNAdA
	 3o5HWVskkzK6ir4gaC1S5bywmIX1u8WEEl0g5nYpsNV6YJesqFM90xHPX2zqes0HEcQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EF4E21F000DB;
	Wed, 30 Dec 2026 02:38:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798598299;
	bh=kTy3sC9W85JNco0bNnC/+MHM31t+JmDhZ4VjBJhTGZM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OUahIoLWjAMClhydmy7h6ONRjd2Kxf742SAbSG8IdjhcOs+zyeM0px0Wr17ZrPU/p
	 6hovlzhHA6TFNLBda6VAF3/kOKSHeuATyRlJaHzEJcR6IINKe3M1qQbLDdXhK9IFHe
	 NDBM9QyqJmFkGC438fhDEMvjmpOFHzIcfJOH4XNUqyK9S0/2838abHO17gxz/GB0CQ
	 v1A9Ju+vHDKAb8kKvFARCUOhnTnG5u71SKfWRKOzdVnrlPq1M/Uj9szFzgPAG+i7y/
	 5froj/aHWIFxG3Z/Cy71EdwakHXDKJEG9FhrQ0pa5wNm4bMQAXAKn56iTraiqnl4Js
	 MRJ9wGx3qX5Ow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7BEFC58954;
	Wed, 30 Dec 2026 02:38:17 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Wed, 30 Dec 2026 10:38:34 +0800
Subject: [PATCH v5 1/3] dt-bindings: iio: adc: add NXP PCF8591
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
Message-Id: <20261230-iio-pcf8591-v1-v5-1-e28a37bc427b@qq.com>
References: <20261230-iio-pcf8591-v1-v5-0-e28a37bc427b@qq.com>
In-Reply-To: <20261230-iio-pcf8591-v1-v5-0-e28a37bc427b@qq.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Guenter Roeck <linux@roeck-us.net>, Aurelien Jarno <aurelien@aurel32.net>, 
 Maxwell Doose <maxwell@maxwelld.cc>, Joshua Crofts <crofts@kernel.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798598317; l=2381;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=XZXDY+FrTaRk8PBbnfmV3ucQKiuchnJzQhfm/wiwdJ0=;
 b=UO58GxAt/j1a7UnA8yGQXWtKo8omGlJL/ZoGiBb1D4HY0+T4l49+5KOnhdWS5FyrcVkn1WYdy
 FjHq6QUoxgZC4nrY3bjBmxauNr7FbLSiTzlY1vGsUjCH/A8noBJsQ+B
X-Developer-Key: i=3514767322@qq.com; a=ed25519;
 pk=VaXiL+9MRiErF9XrJB+1t1IDrfFIVne11twJP7ImNgY=
X-Endpoint-Received: by B4 Relay for 3514767322@qq.com/default with
 auth_id=1791
X-Original-From: Miao Tianzhong <3514767322@qq.com>
Reply-To: 3514767322@qq.com
Content-Transfer-Encoding: 7bit

From: Miao Tianzhong <3514767322@qq.com>

The PCF8591 is an 8-bit A/D and D/A converter with four analog inputs
(single-ended or differential), one analog output, VDD and VREF supplies,
and an optional external clock input.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Miao Tianzhong <3514767322@qq.com>
---
 .../devicetree/bindings/iio/adc/nxp,pcf8591.yaml   | 63 ++++++++++++++++++++++
 1 file changed, 63 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/adc/nxp,pcf8591.yaml b/Documentation/devicetree/bindings/iio/adc/nxp,pcf8591.yaml
new file mode 100644
index 000000000000..fa4b3a4ccd8e
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/adc/nxp,pcf8591.yaml
@@ -0,0 +1,63 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/adc/nxp,pcf8591.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: NXP PCF8591 8-bit A/D and D/A converter
+
+maintainers:
+  - Miao Tianzhong <3514767322@qq.com>
+
+description:
+  The PCF8591 is an 8-bit A/D and D/A converter with four analog inputs
+  and one analog output, controlled over I2C. The analog inputs can be
+  used as single-ended or differential inputs.
+
+properties:
+  compatible:
+    const: nxp,pcf8591
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    description:
+      External clock connected to the OSC pin. It is only used when the
+      EXT pin is tied high.
+    maxItems: 1
+
+  vdd-supply:
+    description: Supply voltage (VDD).
+
+  vref-supply:
+    description: Reference voltage (VREF) for the A/D and D/A conversion.
+
+  "#io-channel-cells":
+    const: 1
+    description:
+      Channels 0 to 3 are the single-ended inputs AIN0 to AIN3, channels
+      4 to 7 the differential inputs (AIN0-AIN1, AIN0-AIN3, AIN1-AIN3 and
+      AIN2-AIN3) and channel 8 is the analog output.
+
+required:
+  - compatible
+  - reg
+  - vdd-supply
+  - vref-supply
+
+additionalProperties: false
+
+examples:
+  - |
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        adc@48 {
+            compatible = "nxp,pcf8591";
+            reg = <0x48>;
+            vdd-supply = <&vcc_3v3>;
+            vref-supply = <&vcc_3v3>;
+        };
+    };

-- 
2.98.0


