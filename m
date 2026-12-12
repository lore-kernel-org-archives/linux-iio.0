Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797089038;
	b=mPsTl2ifh5W9pVKyrL3V32JhyvyPITecStslxGwQwtiydp+V6ub0OHUmdFMhZAhCbRNi
	 RCkCz+C8rrCeJBlewkfV/7BvZfMohSStH9HN2Wz78lrU43L9tw8k7bxVBndY65omIfTkv
	 mCGz3LjOzzmfWsGMTfOFvg/fUeCVQ08mv7IdHKrFYk1s7s67c7YLQm+8FuIfbfzFLkFA0
	 3w/9HUH6jxbUGdfqbctLe/hPN7hUcUsgP6uawDplHx0qTR788LeLVAAXxjZAe813gdDqB
	 brv8VbMwvwgGJSb+2q2AusNqCmJSZIfJZWb1AVJXVlcCnm5gZDM5o6Shzn65JF3MvRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089038;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Vp6GdhjHK1+SGzuXbD5OG0bKSj/FHH/8u66ooJNvOkU=;
	b=aAcrUaF0nIxI58cKYjDCO0GB4Cgp5ptqxrlH4o3xuJcRFhqp6IwNZWXHdcreSqXUqwld
	 B14NeSzGloHpo/9+OOa3DsBokHJ0vXeNCm+NYUyZyjcLqObwOAzf57VwYrokXemsPUd3n
	 v5yM8Gb6XmdYpEnm+zaYMb0312VK/+UY/dLSPtJ0sJOSqwLNXKEEq9UgBMX3Qd1pBZgRC
	 tHo/7FGZAN5YKOc7CjLCRu4zkVyLqxx3ytTw62xNFY7ACczjkAJq8atCKN3jjBomNsVzB
	 zVEjbjFTHzvfQGmvS0kCYHIrC1ox0ibD0PCe9oGWPJh2sFoKgKjpt4BY9aJlP6We3qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hxb3Yw4F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85072606A327;
	Sat, 12 Dec 2026 15:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hxb3Yw4F
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797089038;
	b=hAnx/jquzawJh3PWuliOLbqCLeoaP+QVcCJtb01uKCBInYv/tpgj/6aj/n8dSTRdPSUX
	 VEK0Q0N/RcGD8f0aemZOB+AA9J1zmeYbsCS+9RJYEqZS0+9stZvdTGm5uyqW8Ll5gWCcJ
	 u2w6iQOIC3V6C5Saks+va+EZ4yxtfBPqLfoFA0GFU3XWyPL2xzFh+Eiy3x0uDdf50O8G5
	 sMtSmPTpFnd47IY+jah088Rq+wWr3q5fNayD9k00Nse63jY9nlCO8P6bSg2hMc1MMM7Z5
	 nGv0wo1ONE20w/k33Rcolv/+apiku9ILNpjlQFiNJ+kwcewWUdVqtFMvKokZtpKpuMQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797089038;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Vp6GdhjHK1+SGzuXbD5OG0bKSj/FHH/8u66ooJNvOkU=;
	b=zKJzQa9RJohc4wZNYA7MfKgb2w+HDJS0/SofKsLJtWRE6XhN1gYMeXKRKttFkmSH2LOL
	 PNjoGltOwbRaG7xvHQP+JeKzUmkgy296gZw3Xutb5frO+5SWemhMCb7rKcX/6JAYambyw
	 78+8R/Th6nH8gzXwmWpcF3mRZV5PZ8Eh57pMTa5HI/Y5dCwGCrZYr5UhuRXG+zukpwe0u
	 bq/gaglSbdralyzUpCTKgVAite65sAYJALP4IDSkIse/CfqZVEkFG9tvJWDNTXqzvkN51
	 X4RImUeiHpAkNhHhC3PZPAVE5xRakFuF7frRTcTO020KizqkPS9JUQzx6vklOTHfyBw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BC1611F01562;
	Sat, 12 Dec 2026 15:23:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797089038;
	bh=Vp6GdhjHK1+SGzuXbD5OG0bKSj/FHH/8u66ooJNvOkU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Hxb3Yw4FgbZF3PmmOsC9cyzKWL6it1XJzhOSo6Ah2oJ0GH7Bc4B6sGvHa8YSLYT5Z
	 fI0TKakRowZLxUSayYo8fCNK0c9ZqBbBhwhwc80n8rhGCk7F/4X//KW1lmqrgQgWOD
	 ryqV7T+/1iBvMYBwhF/e9Af07wHIxVsHFTju/P6WpQJ5ZDpuT6kFvE9Kz2znL6tYET
	 CsIBZKoq3/M3T7Kk2ALRyYRlBLtJS+/SG4Krv6pMbphKKI9nepmo7aGp6573hIkbuw
	 FvkEHqGFOiwJRaxnFNUPsBKet4gUCxyWMn8C5BbYYCGqVIv22JjgGJzLBPI+EfxGVE
	 c6vYvdjLXZ3ZQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4936552F54;
	Sat, 12 Dec 2026 15:23:57 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Sat, 12 Dec 2026 23:24:43 +0800
Subject: [PATCH v3 1/3] dt-bindings: iio: adc: add NXP PCF8591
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
Message-Id: <20261212-iio-pcf8591-v1-v3-1-ea1c1e66044b@qq.com>
References: <20261212-iio-pcf8591-v1-v3-0-ea1c1e66044b@qq.com>
In-Reply-To: <20261212-iio-pcf8591-v1-v3-0-ea1c1e66044b@qq.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 Guenter Roeck <linux@roeck-us.net>, Aurelien Jarno <aurelien@aurel32.net>, 
 Maxwell Doose <maxwell@maxwelld.cc>, Joshua Crofts <crofts@kernel.org>, 
 Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797089085; l=2241;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=UCTx8Gp+5DiHp55CBnpqYxlhFk9ciiSovSlhDisfWmU=;
 b=443KNi4SRRIcnY6Cjq7Idofzqewwfx5GHka3wzPey7o0Ghkt4O+BlYpKvOYxjbeJ9jhATIdO5
 62Zi1dp093zAN9Vj8X2OWOcdDZqutlAWKF4ZgNrfKSM1/L95EMnvyYT
X-Developer-Key: i=3514767322@qq.com; a=ed25519;
 pk=VaXiL+9MRiErF9XrJB+1t1IDrfFIVne11twJP7ImNgY=
X-Endpoint-Received: by B4 Relay for 3514767322@qq.com/default with
 auth_id=1791
X-Original-From: Miao Tianzhong <3514767322@qq.com>
Reply-To: 3514767322@qq.com
Content-Transfer-Encoding: 7bit

From: Miao Tianzhong <3514767322@qq.com>

Add a devicetree binding for the NXP PCF8591 8-bit A/D and D/A
converter. VDD and VREF are required by the hardware, so describe them
as required supplies. The optional external clock input is documented
as well, together with the #io-channel-cells property.

Signed-off-by: Miao Tianzhong <3514767322@qq.com>
---
 .../devicetree/bindings/iio/adc/nxp,pcf8591.yaml   | 62 ++++++++++++++++++++++
 1 file changed, 62 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/adc/nxp,pcf8591.yaml b/Documentation/devicetree/bindings/iio/adc/nxp,pcf8591.yaml
new file mode 100644
index 000000000000..6719536a23bf
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/adc/nxp,pcf8591.yaml
@@ -0,0 +1,62 @@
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
+      The four analog inputs are channels 0 to 3 (AIN0 to AIN3). The
+      analog output is output channel 0.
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


