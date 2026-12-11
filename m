Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002475;
	b=lynJftoasU6Esca5jf1PfLUdnsxwSn13quKDztRrJ43Z4q53rNhmwX19fwQ8KzT9lhVT
	 h6sxj/K3If/2m4qb6Wm4G/fK++sskjQ2li+qtW8QWRZb9gF0eZ3KV6gjbBfocsck2LAPd
	 VpAHTkX4MpK6EIgHsghpz/VgPV4E1jrw7ENTPB2xKIrfp8luS27eXhG9IA5bZ5veAHwu5
	 kQvVJxljabY/BbgMdsmOxFzKkd3KxMALVI35LtGezI1Te3vo8FIDBv9UhYwyfpu5dErfi
	 66kavRiP3q/RpyJ8KZN8Anbbwji3Hx/ijZe7VbPOzz1f0HiujIxk1VHaujnkjYXEvbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002475;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nq75uzWHPq8JGvJPTC/CTUN+8BdcNjv2d8oIL/mhCVY=;
	b=p0e0ejIsgZBoNsyjvtfy0A9GUkbRrCpMWk3mtAC4L84P4Cm52ULuwBOisjqa0UfnbZG6
	 O83DCFdcEZDDXf0xj5hSpDN9Tl4RfhRcq+VDcj+WyZYFl2lMrEWv76/I/G63HRbPEnh2j
	 XnK5jPdwMcJWsA+zSoBmEWWpdPYzlLFGu6Mh9MycawH0TgzXd2AANO1JZvcj4vaTBhrM/
	 RAKy3I/ria+5xpIMlyxSneDM8LN/3+msFjhR3jnCFixQOqon9OCNO8ZdvftoLnWgqarav
	 vdTNDLWwKWuW2HkyhRAey6F5kcXUZLlyA9Qg1XcFkLHit9EOKTESvtCMIU4KlJz71Tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L2T2Xfx+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E779F606A32E;
	Fri, 11 Dec 2026 15:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L2T2Xfx+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797002474;
	b=FkR4DS4vDouKI5oMKmLV2IAGVGxWztDDfXWDqjxEkgkXSXWZ1JgQNqkSo1kFU37tCA6g
	 MFvNL0GsjskdyTYbw0cZJvY00Gs33jlMaKfpNQi8KljHMt4QcgSND6N+LQiFeVqrVdLBb
	 /fx6CBH2zzdUTp9F8YsAU702T/IRP82nElbl+kP1N5zIApj6POL9iixQhjvdX9vTuVcPa
	 km+LH3VHB/HOJOfheeOxF+3SQYezMH4XIoOWTeLRDiN9N9YFqJfA+7lb8wUP9tfWckk2g
	 TR+BBDzInbhRRZmIcuvAxttgqIfJkUUtuh4Xib11kHgTuoMJMCFzDf5Q3IxaTbqf6jQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797002474;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nq75uzWHPq8JGvJPTC/CTUN+8BdcNjv2d8oIL/mhCVY=;
	b=KiEyKYDHIjJIvi7e/XhU46cUkafT7mvnLZn+Lq8k5m8aV8U1riHrMlgiZMlw7iQrYCQz
	 3GJZE11M8Mr/MIMJJnSOTDDAP3uZqIfsHuPWDS/ptfkq1mmNYJKMFteTtSn9tEoJ8gmhC
	 yqOsMnw3n9XOGfTl9yS2mOR4yY8PpYY2x89juczxD9zpvmV17JPOlwNR+1Ljba8/6IjTW
	 EW+E93AHDvaxK0koo+MombMC8y9+xKBiAFEaAw/GIfAmlCy7VaeSPlqGwOsIl3uoO0SI6
	 Hu8nqVnKWVo8d39IJ1IFQ9/dfdlIzbOPhWXxB7EWSLZaVysBym5okdHQTKZcsUr3ypQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 05C951F01562;
	Fri, 11 Dec 2026 15:21:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797002474;
	bh=nq75uzWHPq8JGvJPTC/CTUN+8BdcNjv2d8oIL/mhCVY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=L2T2Xfx+SdvqKVNSyHso8GpwNdmD9rA1f9ajSqZUIy3y0xeYr85BrqhC+GrhWuYv4
	 zG95Z+5ihB/5AMfaWzC9spfMC9K7APLq3kzOtVjbuE4mYT5T8W3ZKu783TOD31tHzH
	 7VDgVyEw4aCwtXlgfe/9PYE0Y12N/ClT44aeQSvjK1S7hRuIdDvByEmQDoyWjNdmgV
	 Lpbi72sf84feB5wvpoeinW6r5A3tgkQ/YOWCqpims5YyD0zP8BeonTAj7RCO/QMBvR
	 gXcwYCfXE7qUmCp0M6amVXxUTorsNMmy3qxpd0bEH5cTMeNQ/0ze9Ar+7dhQvZFgt7
	 bW/xzFz8hjYLQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8A0A54D865;
	Fri, 11 Dec 2026 15:21:13 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Fri, 11 Dec 2026 23:21:56 +0800
Subject: [PATCH v2 1/3] dt-bindings: iio: adc: add NXP PCF8591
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
Message-Id: <20261211-iio-pcf8591-v1-v2-1-803462724b7a@qq.com>
References: <20261211-iio-pcf8591-v1-v2-0-803462724b7a@qq.com>
In-Reply-To: <20261211-iio-pcf8591-v1-v2-0-803462724b7a@qq.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 Guenter Roeck <linux@roeck-us.net>, Aurelien Jarno <aurelien@aurel32.net>, 
 Maxwell Doose <maxwell@maxwelld.cc>, Joshua Crofts <crofts@kernel.org>, 
 Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797002519; l=2093;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=FgMExR+RDsGKHYTchXsNI/2zWUSgu0DWsJbVVhqmnQ4=;
 b=Hu1LxVmVKM1IWAx1tJwc/LluBpUJVnBQee6AYJ8FN6thDLTm8M0w7fLn1/Cq+/xGlE7vHTGJ0
 1vV5DB0yPeqDEc9DWddZbhRyhbG9arKEbwxGlKfHnLVqxApyLOSSRu9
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
as required supplies. The optional external clock input and the IIO
channel cells are documented as well.

Signed-off-by: Miao Tianzhong <3514767322@qq.com>
---
 .../devicetree/bindings/iio/adc/nxp,pcf8591.yaml   | 59 ++++++++++++++++++++++
 1 file changed, 59 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/adc/nxp,pcf8591.yaml b/Documentation/devicetree/bindings/iio/adc/nxp,pcf8591.yaml
new file mode 100644
index 000000000000..d7aa44361800
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/adc/nxp,pcf8591.yaml
@@ -0,0 +1,59 @@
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
+  clocks:
+    description: |
+      External clock connected to the OSC pin. It is only used when the EXT
+      pin is tied high.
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


