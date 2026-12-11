Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796968438;
	b=dRR5PW9/zVil6gOaLAVqVQF9DVn22wpsIyp8GnIs9KZaBYXKHQKotxnuPmjlnf9SQmgk
	 Xo+R8Y48dsVCxQSOwKGwfV4UXX7DhzcccCWx0BT4jssP5eRWDUYzPqnpjS3R79PckZIHL
	 hFgq8Quw2+Kj3177SzFrZZa8Tg3EIN+UuA+aoKJfqSJbPH8FvjV/OGb/2h1g+6Wkc0UtP
	 apQTCohtJfy5h87SR/FKk3j/c8FLAVSH/Cqy5MCtjqiWX4g5ZNm2C26mhW7hg56xezCzX
	 NUzoSILFDdVjQSpgG9pt/6Z0t0IMqMZ0U7EcDKvD7iC/N3R0GKlHzpwRdZYFciM4TDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968438;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GqOqf/IYc0b20A8vZ84M9oF3gqdzqLi4zsP5W1U1rII=;
	b=K2HN8Xjv2CYJhMOZUPKG2CSBrvsPXmMQPsYOLQ1B9tw8lWx5ggBZRVHzH8kI/5j1WoJV
	 5YjlsqUoFW6wsScVmRJQ+E2lEdG+rN3nzOgLO2kgLRhXULjHrNtyqQ9sv/1jJR3MEMmL+
	 hbMFmbIgeCq/kZ+DnbOUK3Vbs/IiiEWqgoCXiBuVNofqvdhKrwmXuP31h5T661cmIOBXm
	 tco76CjtwX2rBgd1qr54r1qqtLFLVr3FaE5Kv6gSNmgxNSNiVqB0JLGC9MRBZCAnydFoA
	 qxg87z6pGGuCrumKvS9zwbE8GQFXmcHk+Wy7OMbt/RznZ1YVoq382qtXe5S5GmuTi0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Da4dDKAQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB2E606A327;
	Fri, 11 Dec 2026 05:53:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Da4dDKAQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796968438;
	b=pKt84v4ka0/HJvkwd3qQU2H0ZhtCM4v3VLnsuDoyr/LQaFoof9F0/zqfo114itVH+ZGs
	 o1sXJfH5MuWuReAHLuHd0s5d2d+7PhSMdLM/ZjCpx6rqz5sW75IGQrQs112MOEAf0D5pC
	 p5M6u0t15W+Cvx2j27ENQxgLpkfjSrIYpoZ9xfcWPZWiG1Ik2vxkATELjPpccJNA6Rcj1
	 LWjixJdeZMn62VdD53b6m0spyo3pxLIng88ono9qL71RFFefeia+120nX2T0JLr4pHs+f
	 JdlAwZPKYLMaUffxa/Fx+oifNCJSEdv/eQeKILSVShXN6jh5adcq539ei5POyO3K/eQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796968438;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GqOqf/IYc0b20A8vZ84M9oF3gqdzqLi4zsP5W1U1rII=;
	b=Amdi8GfXsBwva39i3ImhvXaejOehwQDFr5MIh+QNUbQ527rlJBmSMIjpfpTQAlt/1sEb
	 /Lge9gs12QiCCV98Pv386KRnXCYIo7dbsOg/qcA9Q+XELpMbAte6g9JURKjM5NwgYR3gL
	 aXBc88q3fvMzabHGhVFlZUXA72F+hvM7vcgaCdJPHlm31TIYJTdUNWDerZ4Xkxhk+P3+B
	 xrvTC/vTJJPkP03htP+XnupQzMBTdzACI1zs0kfI+jR7YMADKfy2MOZvXSJLTgeU38mXr
	 OfvDJMrsnrEwMpcrMWP5QGpponh1r03SrQMWwEoBAM//SgOkgqBe4orXh7fKBbKEJfQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C1CA61F0093B;
	Fri, 11 Dec 2026 05:53:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796968438;
	bh=GqOqf/IYc0b20A8vZ84M9oF3gqdzqLi4zsP5W1U1rII=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Da4dDKAQWxqjlfa0+11a04xcm/USf7wb6H2H9fZVwzc3D+FkdWjxWnpEUriUp/spv
	 U/uFtElNO3WUeK031gFTGWbxt91m1DkXojEYUjCNLMukoKVGFH0zKXkvAXkq/1TWY9
	 fxZThOiBQzXsPP4Qfy+OacC2GX4cRGsrLgUuf0j3BZj8DKH1fpiGBQu+yibJ20PZpI
	 RBqtZxrYugocVf7V9NTaukm8sQA6uuayW+oUfQFRveJuKSTy3tYo5mfkl/vvHI7D5V
	 4xIODzpzOKgB4zr3goorQDRUuEtZVFT3ct/MuH3mgzHUberBagNG1hLJXe5DWZPqvr
	 D+iWsYL368Grg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4AFA552526;
	Fri, 11 Dec 2026 05:53:57 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Fri, 11 Dec 2026 13:54:27 +0800
Subject: [PATCH 1/2] dt-bindings: iio: adc: add NXP PCF8591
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
Message-Id: <20261211-iio-pcf8591-v1-v1-1-916dc73e6190@qq.com>
References: <20261211-iio-pcf8591-v1-v1-0-916dc73e6190@qq.com>
In-Reply-To: <20261211-iio-pcf8591-v1-v1-0-916dc73e6190@qq.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 Guenter Roeck <linux@roeck-us.net>, Aurelien Jarno <aurelien@aurel32.net>, 
 Maxwell Doose <maxwell@maxwelld.cc>, Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796968485; l=2000;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=Da9TN5ZVHTlGRwnwo02A1FN23+tvN6HhwBPGPSJyaL0=;
 b=h9ujYaFs/gLzarMRd+15UMrzeyNyRWPqqgRgXgLLjkPu0bpcjTB6T6SZMEwzxnahEA55CihAr
 zwfFntvSEaqAFRI7ZvOGbDidagMUn1X4zemIyXIFkti2aHofxDOKPps
X-Developer-Key: i=3514767322@qq.com; a=ed25519;
 pk=VaXiL+9MRiErF9XrJB+1t1IDrfFIVne11twJP7ImNgY=
X-Endpoint-Received: by B4 Relay for 3514767322@qq.com/default with
 auth_id=1791
X-Original-From: Miao Tianzhong <3514767322@qq.com>
Reply-To: 3514767322@qq.com
Content-Transfer-Encoding: 7bit

From: Miao Tianzhong <3514767322@qq.com>

Add a devicetree binding for the NXP PCF8591 8-bit A/D and D/A
converter. The optional vdd-supply describes the supply voltage of the
chip, and the optional vref-supply the reference voltage used for the
A/D and D/A conversion.

Signed-off-by: Miao Tianzhong <3514767322@qq.com>
---
 .../devicetree/bindings/iio/adc/nxp,pcf8591.yaml   | 52 ++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/adc/nxp,pcf8591.yaml b/Documentation/devicetree/bindings/iio/adc/nxp,pcf8591.yaml
new file mode 100644
index 000000000000..488d2f55012e
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/adc/nxp,pcf8591.yaml
@@ -0,0 +1,52 @@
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
+description: |
+  The PCF8591 is an 8-bit A/D and D/A converter with four analog inputs and
+  one analog output, controlled over I2C. The analog inputs can be used as
+  single-ended or differential inputs.
+
+properties:
+  compatible:
+    const: nxp,pcf8591
+
+  reg:
+    maxItems: 1
+
+  vdd-supply:
+    description: |
+      Supply voltage for the chip. When present, the driver enables it
+      during probe.
+
+  vref-supply:
+    description: |
+      Reference voltage for the A/D and D/A conversion. When present, the
+      driver reports the scale for the exposed channels.
+
+required:
+  - compatible
+  - reg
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


