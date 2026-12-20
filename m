Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797755441;
	b=c2DNk+8DFSRIEqw1KpYatxqstK+hMaUY0Ea5arxlct5txAD/5rkb0gScRDWBe9i5Luqk
	 I/XqEY4WhHA+hmDCSyZaP+CEtKARFuqVD7vTnsIl1wlya3L1krULTtt8n/JUXhDuOs0gQ
	 W1oe1Cg3n6gnLlRlSug4y485F4CZ2kDqgwOin354QjjFIxl8kIhIF8owR/XY3YQs/SPi/
	 zqczXXwkAkZZWqPfvJVohVCXFrsg4LTXg90dmGQ9WSbe/rE0Wd4tuIV9Rj2bjWCd2hvK2
	 w3NKSFrTBCzWYhizuC5m0NxHdFdMU2G4GZVuFv1JzwSDC1Ws7u2qk+/IvGvK5F61eRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755441;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5UF0HlFl4YrRG8V6S6UrK4J1JaZeEEqNByemwuOIzKg=;
	b=24fRWxUnYero1Y0lHaWBjvfPeVjdqF/tODsQ1axqqYkSg1pUrL+VIM2V5DMxA9NIHM8M
	 AMlWRGMhm3wqRkCD9xhVlQsOgU6OO2UkrUdDD7Vt6lKH+srD6mjs7+kLgTJkYIbTsPnDp
	 tVP1mC860V8S4xSCU8sS1w0eBJRNnqBsU2hK5i7Od0+rnzBkCBIJTTqHIWZkrZsv27dKh
	 x+ZliqOdTUaKvAxbOUWGe2/W294W/+Iw4TkvlB8UFy85Xx49rv5MlE51R5jhiQPBrKtMB
	 hFMtxYt4nrIMeQPPdKDPexZSZN+er4dn/LT7lK9MkNkAJFl0aXU+mofTC0u7f9bp8fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7MUjnK7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33454606A325;
	Sun, 20 Dec 2026 08:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7MUjnK7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797755441;
	b=RtsSUlrUrTWqluS7kcNQhHjBybIcBRL/0HSf2LhXae/ljr0Bt1giuZKTDvW1FClUWJDU
	 wmen79vUVlW8QU0JR68Nqy3vmu0vGPHpiIEKCGvXZGNSwlSF4z767MxZJ7n484RrzY48g
	 /e+yVHdQndR9BQnT3qYFFbjYf7nA/m0bgDRP6PrM3/QpPjImT4Mwnac8tEYaoaODK5hTV
	 XpyHwZjOkPUepyvuPKwnumGfm9anOrZZHBZCZvzghMkVh1uCosKBQyposVNRu95jmpDi8
	 H7TFeQ7QXAwp9YTEDadapUDb5omBChg6YRsXXjKE+dnLRD+x8KTxY96nZvcEW87VKgw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797755441;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5UF0HlFl4YrRG8V6S6UrK4J1JaZeEEqNByemwuOIzKg=;
	b=2s3uhLop8lGddZBolGl8q2SY5jFsgaCV4ZCQmthyeIE9dgl7bQ43eT4IYK68bkM6ia/2
	 yAaKzj7VlkJM6z3FG5NYC4sOPNMC3SZLPCFBjLseJp/cD6Brh3xw3cgxnE/EbRXdldpAU
	 kB6EarotNFeT34pB1TbgCjF68VV0oLlCNKo1k7XHgekonLKUnui2VtZwAk/vCbWLSEOFI
	 l/njrFeRlJHxM9dlhYX3t39fAJstiWyEkaW6O2axX6Fo0CrVJIiMshpfdG0BVS4nzvnDs
	 RCOsRtlun2TSovzq5v27MdnqiEWwe7j98Jo7Ib+FhcgjEw/i2Aj9HS4mbDOl7tq8r2A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 758DE1F000D9;
	Sun, 20 Dec 2026 08:30:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797755441;
	bh=5UF0HlFl4YrRG8V6S6UrK4J1JaZeEEqNByemwuOIzKg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=T7MUjnK7yV6x4Tl+nux4b7GpS/bHYwFPPArWvj3EdGXHxyUaeVu2Iz6IBOgiVexig
	 aFuL0s8xl6JJLrBXeLklHGsmWcjufdiH0NsVyZv5pGBvxSoe4votHYNTIYsyfBgf+r
	 iaC7DsIQqVtqsfq1zdYZOlgTGuVx6YNBb0TKYO6sXYWnvNWJEqoO/KwOaqFEzRHJC3
	 2x0arpOhy+cWX7k/EQ7t0fZHwBzUZVgOApdHRhBCi7CsShVKQt1L9+LZZ5Dd2o0+RM
	 r6nNLalExKq1uX4Y4evN5tsLOmcqRs0mx776GzWXi8xsq8UvqTx2ZD6udQEB36YlNV
	 Uq8bqahxPcCFw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 02D2E55BB7;
	Sun, 20 Dec 2026 08:30:40 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Sun, 20 Dec 2026 16:30:45 +0800
Subject: [PATCH v4 1/3] dt-bindings: iio: adc: add NXP PCF8591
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
Message-Id: <20261220-iio-pcf8591-v1-v4-1-5be1c0a301c9@qq.com>
References: <20261220-iio-pcf8591-v1-v4-0-5be1c0a301c9@qq.com>
In-Reply-To: <20261220-iio-pcf8591-v1-v4-0-5be1c0a301c9@qq.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Guenter Roeck <linux@roeck-us.net>, Aurelien Jarno <aurelien@aurel32.net>, 
 Maxwell Doose <maxwell@maxwelld.cc>, Joshua Crofts <crofts@kernel.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797755447; l=2381;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=UPObINlIS8YtnfzTnIcKfoPesndXPQooF9ztuUwIe84=;
 b=w39Hbg7TDQF4r7m903yXzKKU6YTfVKwgef/vTLDeuPdrW+1St1HtaYnmsDpUR9ywTsZRXUfDc
 4qfMTxgojMsCarato40r0hVjlG2bIwd7wNdV+uqKHh1+gxTsA01pm22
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
2.56.1


