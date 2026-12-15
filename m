Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797293773;
	b=fw3mWceMNU1zdGslhCTPQftuF0c15XMgeVax/5GgOa91XoP8ArWaJutbeun5CxJIjiAg
	 ojLxdW+3KO2X0R7xqIjkeH99svwBt5WoeMgvkoYWm4TkkgnEhfdQ55tUY7WLFnG43SWbn
	 EQXjRlV9lAdk2vZhYl5foWlrs3d6aFQdRUaMXpXvQw/2gn+livD3DSZX5mSgeP03tPIbO
	 L584J1DpAaYqOV36anPCLi2mmGCFQHKEhZMtTxmMT0zdnVYXzaio3AVqQOkPdFaN4sjMh
	 nAH/ma0KCrd4mwZ2vwHhlPmlRVJYBGiVGk9JLJLfiCUeiEd/nVVVBQ2Q6TbiOl3ko2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293773;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=klyWvdeXAWx+pVkLcwc7lMQ9PJDDKzN7BkB/EacNT1w=;
	b=056rRUR5JQsahPKqASEm27/aIYyJtmAS74nwQ15qY8h9XTryAR78YujKby1ThnSV8Zk8
	 rlYrk+EzSSFDKOEgXcrFbHGw5E/T11T1JDC4N/i9VyT1ZwBOUWAA9m+MvOc9vBx/EbCIG
	 OttFzEKJiqr2uL2hE4eRJUsBye0lmGvZmvrHtvpkk20If6MVx5rORvaypU10k3A6bHs6s
	 XRTU0leFm51YCKtOv7ttshONXMYlE8hKNu4cyZAVyCMw2/jX9Ge3fihYsND/GXvBm6RyV
	 EE9T3YMCeJMy/Xas+M45BPNjoW6ReulS1D3k7E001YZ+ZFaaYn7ZFy5QdDHannv2NBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hl8Pn3a3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8246A606A329;
	Tue, 15 Dec 2026 00:16:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hl8Pn3a3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797293773;
	b=MdIV9LkW9Ao51+pluaXtAHNfb9X5HoadLpHhYBvyBd3JgPcEckOGem2tPU9/nIQW7PAX
	 hXSmT7aidqH0Fn5Y7VLQa/EFGEw8RN5tERwuMsbqbAPn2nfhttCitcpVQKHPIgZBWSTDP
	 lIUQpWRscMdpSxwFul1oLMKIgMyUDhfLVGLlBcx5Zn52+LvCqKiqveKlZID+e+bduu7CA
	 YV1vSN10g71nT4Dmd0ttehsIr7huZ3ufoy2Ihg7/AwZopBaqNEL01H9mwbD11/LnYk0Mt
	 a9wMO4pbdrPwcCo50Ep/SQ2HWXFGIBdR8fdhQolA0XEnydLzmPsrGPugXYSPnOmuqZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797293773;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=klyWvdeXAWx+pVkLcwc7lMQ9PJDDKzN7BkB/EacNT1w=;
	b=BGP6e58kvixkCyWcedfYglYJW1+K0HWMWSkC8+iELrKQJou9kCgJcC1esGsPIGIfYoYN
	 FvfVXjJTIVKAEWiCr6WHBul2u78R6OK+1sX9MDuO3Hiu0WtXFB/a16JWfTOWShRGMUVdb
	 11jLwPWDQD8w3XSLStQUF9XtqXmE1kl2fLNL1GWIgKRdtfbdYRyzr1ohyDmm3+uQxlteQ
	 e0N8wzEGLLDsTJ39L+PEVvhqpdL6SWTwnH7hLSaNdKLfetW4F9dufBDxcYeH/8dScuX+m
	 tAlcRsRX5O8UrchZUKHLCuZjUyIXWkjcjjsajGog/TfacEBy36uG2gY+c4Bguil0Mzg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 609C01F01564;
	Tue, 15 Dec 2026 00:16:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797293773;
	bh=klyWvdeXAWx+pVkLcwc7lMQ9PJDDKzN7BkB/EacNT1w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Hl8Pn3a362d9LlsLN8vLYhhX2zIWmGGwCtoKkQRxnqEhpA1qRnHFslPNb4bjzNac9
	 QbTPBE0va6rfKrhVFdzXYApQGGVIz4BI4gynFnXiBRrAFgY5wbLm/FM9tMxzKDtncP
	 1gtxqRMg60xWGT1kNv5Wy9kggFbv+8wBSJWJC+qgpheWdRBk73yS557iOKwJmu6S6y
	 zWDmMK+VxQj18jsTw7Hlei6oXcEwEx9hf37xDeC7o2lMFPBp69mn5EJLLRlwOKH87j
	 vDsSoPOdNkkRLOJ4Z/c31FVvnVd5XdOqTkhjxaLtXG7uP8nEfnwo2pPr6z4+vfC+qh
	 wF1gevb4O15NA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DA91153E3B;
	Tue, 15 Dec 2026 00:16:11 +0000 (UTC)
From: Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 19:15:50 -0500
Subject: [PATCH v2 1/2] dt-bindings: iio: accel: add the Bosch BMA530 and
 BMA580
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
Message-Id: <20261214-b4-bma530-v2-1-b309a8948973@gmail.com>
References: <20261214-b4-bma530-v2-0-b309a8948973@gmail.com>
In-Reply-To: <20261214-b4-bma530-v2-0-b309a8948973@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Haipeng Lin <jimmie.lin@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797293771; l=2852;
 i=jimmie.lin@gmail.com; s=20261011; h=from:subject:message-id;
 bh=O/wAonU+xfNBaMVnlTgtEtF96tpbgBphLWeKdymK1Xw=;
 b=rEU6mS9QiM+AEfBo04eb1cR/RWVDZulhjMA5Z7Iuosg93ixltyzCcWp0BTbNo64V7B/0dmdbM
 mcEmKR5j4lYCLZP9FmYLoP9PMiVA7corR+q/Bv9FDlExldOXKGcGkDN
X-Developer-Key: i=jimmie.lin@gmail.com; a=ed25519;
 pk=3KDRF1RQ/9A7ZUVTdRVEZnVrGltdmq1bRocsOYeXezI=
X-Endpoint-Received: by B4 Relay for jimmie.lin@gmail.com/20261011 with
 auth_id=1164
X-Original-From: Haipeng Lin <jimmie.lin@gmail.com>
Reply-To: jimmie.lin@gmail.com
Content-Transfer-Encoding: 7bit

From: Haipeng Lin <jimmie.lin@gmail.com>

The BMA5 family with BMA530/BMA580 are 16-bit triaxial accelerometers
with I2C, I3C and SPI interfaces.

Add MAINTAINERS entry for dt-binding.

Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
---
 .../bindings/iio/accel/bosch,bma530.yaml           | 66 ++++++++++++++++++++++
 MAINTAINERS                                        |  6 ++
 2 files changed, 72 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/accel/bosch,bma530.yaml b/Documentation/devicetree/bindings/iio/accel/bosch,bma530.yaml
new file mode 100644
index 000000000000..df92d6a8be4b
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/accel/bosch,bma530.yaml
@@ -0,0 +1,66 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/accel/bosch,bma530.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Bosch BMA530 and BMA580 Triaxial Acceleration Sensors
+
+maintainers:
+  - Haipeng Lin <jimmie.lin@gmail.com>
+
+description: |
+  BMA5 family of 16-bit triaxial accelerometers with I2C, I3C, and SPI
+  interfaces.
+
+  Specifications about the sensor can be found at:
+    https://www.bosch-sensortec.com/media/boschsensortec/downloads/datasheets/bst-bma530-ds000.pdf
+    https://www.bosch-sensortec.com/media/boschsensortec/downloads/datasheets/bst-bma580-ds000.pdf
+
+properties:
+  compatible:
+    enum:
+      - bosch,bma530
+      - bosch,bma580
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    minItems: 1
+    maxItems: 2
+
+  interrupt-names:
+    minItems: 1
+    items:
+      - enum: [INT1, INT2]
+      - const: INT2
+
+  vdd-supply: true
+
+  mount-matrix:
+    description: an optional 3x3 mounting rotation matrix.
+
+required:
+  - compatible
+  - reg
+  - vdd-supply
+
+additionalProperties: false
+
+examples:
+  - |
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        accelerometer@18 {
+            compatible = "bosch,bma530";
+            reg = <0x18>;
+            vdd-supply = <&vdd>;
+            mount-matrix = "-1", "0", "0",
+                           "0", "1", "0",
+                           "0", "0", "1";
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index d748974b429f..cf03b19a0a71 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4987,6 +4987,12 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/iio/accel/bosch,bma400.yaml
 F:	drivers/iio/accel/bma400*
 
+BOSCH SENSORTEC BMA530/BMA580 ACCELEROMETER IIO DRIVER
+M:	Haipeng Lin <jimmie.lin@gmail.com>
+L:	linux-iio@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/iio/accel/bosch,bma530.yaml
+
 BOSCH SENSORTEC BMI270 IMU IIO DRIVER
 M:	Alex Lanzano <lanzano.alex@gmail.com>
 L:	linux-iio@vger.kernel.org

-- 
2.56.1


