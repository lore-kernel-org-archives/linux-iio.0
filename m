Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796653040;
	b=4niQkryMRtv9/Q6AYHgIkRlMYegpm57S6JcB3zqCCpybpTaKkj0N2mlYQKbL+IWYWxAv
	 Xqw8mxr4flCDi+tB01opdVhNHkkM+9F68rHEZnx4SWcw1L/WKXfQjciAANpRrW8XH0Ktv
	 3a9gBxctUAS75aZ50J4ARULbBiXU6+fhTIPM9KMR5/hJR7hWCsfdqtFoPWgWW0u3dx/M9
	 OYHYffkph8MXMiQo44sPKWce9vlidjqjb2E4zuAJeN8shYXKbvLtZnZM7ofMAfpzMLdW4
	 pmHalzZcKBwhSkdIkb2DkLKi19itI5rn2x328WQ4LNhgQOjAOaH4vSp/pRxEawPeb1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653040;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yV+57+dH7A6DXiIgUcpy02KBj6iT5yGRPGU/am3S/mQ=;
	b=MaYFvWlvS3Y4pIITOVHVrdbzLz8Adp9kJuUvAWdxzEV/IddQrVfKYCkTFaVEJWIdzcLb
	 /LGWU3zVl5edWUu2oGO8dIccgbnx7yfIbS9Cyapqrpx9heZ93iWyOAwhOzyVayrKXka3A
	 EHhInuMUyCrQq4qCphxgO4H7FB3YaQKKR39XfU17hLH+MgX9uumYw4vMrC1l79TUVaShv
	 qY2eSBscAWmYAU7ljO3BlZA5qvuQLBx8ai9dEX6mrGgsISr16fhrnCj62weY9Qrcb1bji
	 jgXMWWS9QDXm7M214RBXQITeSN9CwRdegXq/W0nxLX9iwN7p4GgvmClauD12pvCh/Ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eIvU09WL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 075B2606A332;
	Mon,  7 Dec 2026 14:17:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eIvU09WL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796653039;
	b=y6ot96J1BysOf9mzUKc6UIQQyeFRUyr1Y8PNM/xP/+dUPTK6sS5nCkK6jeSA9EJkgi8Q
	 ITRU8PTS127LGalLFlDLiFq/WkKsgb2A7PsKsrpuwfXGiP+o1Jl7K9Ri7DCEJzRN1ke0O
	 ZhzMuVjQ5ag0XDbbJKbuH5dO0VPjS6sGm8ToN6Vge4MxorQrXFyQuYvTSxGbJbq095Tyo
	 4vuLAjzV5tq2i6Bp65e3+BaQMwqFcij29jQ7gTjsDKiVcvI6xiewsrcJI3Y1s1THPndVD
	 5B+R0t+OMjZCqiQhqJT6J6JQOnPYiIe8Mvhc7a7bI3PcxJKlfPns9nGpoQA7G0ID1Tg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796653039;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yV+57+dH7A6DXiIgUcpy02KBj6iT5yGRPGU/am3S/mQ=;
	b=l9Ua/Pc95eAdNip1LIe+F/P87eaUT3O+vif5OiCvMYTmbKbksBsNBKYAt7yyYrIBlwqU
	 /zJWYrC+aXdNxDsVc0y02phkzvg4i8jTwr34Ab5UTj4YKgmD26fFLjhOowlNtUTXn7+zz
	 Y6WBkmlzHQ83UaJYzaVA0wXbH+I0r7/VIdvZQxJHym9+Y+fBKj8oWOV5Hdy1XlYhQACN/
	 hw2+nGAzYmjQHxe9pZX23O7BNJ8qO6IVIffJHeMhY0C2Yebg9KgG1uP18aihZQeLJ3xy4
	 6Cr/Rit4yaIELVqVeI2I19Y5n+mmVVZNc4b3xW53tW5Udyo3VGkz+/wndNgsnDJfNwg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0C1261F00936;
	Mon,  7 Dec 2026 14:17:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796653039;
	bh=yV+57+dH7A6DXiIgUcpy02KBj6iT5yGRPGU/am3S/mQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eIvU09WLDTqkmDkw3yBjkIGZ7gDBqh9wCnPJAi04l0ftZBN0p2KkoeFbOtLgkZCww
	 6gFA6JBnTB72I/gH67DyKrIaCib2e8XDN2vGAth0/DX9zUaFBOpYVW/joUD9iFWLPR
	 ATgp29TtcT296mM79srhN2ytPoYwpSbMl+UMTBOIu8ZeIDuoIm6By4Up3W4EVT1yWm
	 HKRTh0dsnWBEHZ5hZKkOR+DZRHd0XqISGdohpsaBvt6nCUI7fRmVU4voDBlu9aYbAN
	 xBTVx0lovHLbHYOjNlgk51BSrsWOrSP7Y8m/Kw2RgYXF/mUDc0jS1FRUlFOSAog+E3
	 uWuy7b05yf1Sw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 91A4750D7A;
	Mon,  7 Dec 2026 14:17:18 +0000 (UTC)
From: Aurelie Fontaine via B4 Relay <devnull+aurelie.fontaine.tdk.com@kernel.org>
Date: Mon, 07 Dec 2026 15:17:09 +0100
Subject: [PATCH 1/6] dt-bindings: iio: magnetometer: add TDK-Invensense
 ICT-1531x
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
Message-Id: <20261207-iio-mag-ict1531x-v1-1-e64942d73e49@tdk.com>
References: <20261207-iio-mag-ict1531x-v1-0-e64942d73e49@tdk.com>
In-Reply-To: <20261207-iio-mag-ict1531x-v1-0-e64942d73e49@tdk.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Aurelie Fontaine <aurelie.fontaine@tdk.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796653037; l=2911;
 i=aurelie.fontaine@tdk.com; s=20261207; h=from:subject:message-id;
 bh=sXr6GtEKCW9Lf79j/dNvHzdj4z7sLq/aVo0G3+/icy8=;
 b=o68UfTkBYP5l+xcaPEzoC6pH9v3UjYvUVZSvmEGy8MXotZBVOMHv2ggT7ZhI4P4mtqEi/jupI
 x58s2p+OGW5A/CjqYEMaytd5bA8d6KhaOLd+qm6Ajcu+axYnP86QkOf
X-Developer-Key: i=aurelie.fontaine@tdk.com; a=ed25519;
 pk=pv0WyxZm5hYkO8AL1UtIgOYL7E6rg8MOBfqHD+5ItyM=
X-Endpoint-Received: by B4 Relay for aurelie.fontaine@tdk.com/20261207 with
 auth_id=1776
X-Original-From: Aurelie Fontaine <aurelie.fontaine@tdk.com>
Reply-To: aurelie.fontaine@tdk.com
Content-Transfer-Encoding: 7bit

From: Aurelie Fontaine <aurelie.fontaine@tdk.com>

Add the device tree bindings for TDK Invensense ICT-15318 and ICT-15312
3-axis magnetometer sensors.

Signed-off-by: Aurelie Fontaine <aurelie.fontaine@tdk.com>
---
 .../iio/magnetometer/invensense,ict15318.yaml      | 58 ++++++++++++++++++++++
 MAINTAINERS                                        |  9 ++++
 2 files changed, 67 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/magnetometer/invensense,ict15318.yaml b/Documentation/devicetree/bindings/iio/magnetometer/invensense,ict15318.yaml
new file mode 100644
index 000000000000..52bd75bd9921
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/magnetometer/invensense,ict15318.yaml
@@ -0,0 +1,58 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/imu/invensense,ict15318.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: InvenSense ICT-1531x Magnetometer Unit
+
+maintainers:
+  - Aurelie Fontaine <aurelie.fontaine@tdk.com>
+
+description: |
+  High Precision 3-axis TMR magnetometer sensor.
+
+  It has a configurable host interface that supports I3C and I2C serial
+  communication.
+
+  Hardware-based reset coil mechanism reduces and stabilizes offset shift
+  in challenging external magnetic environments, while maintaining the lowest
+  power consumption.
+
+properties:
+  compatible:
+    enum:
+      - invensense,ict15312
+      - invensense,ict15318
+
+  reg:
+    maxItems: 1
+
+  vdd-supply:
+    description: Regulator that provides power to the sensor
+
+  mount-matrix:
+    description: 3x3 mounting rotation matrix.
+
+required:
+  - compatible
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        ict15318@1e {
+            compatible = "invensense,ict15318";
+            reg = <0x1e>;
+            vdd-supply = <&vdd>;
+            mount-matrix = "1", "0", "0",
+                           "0", "1", "0",
+                           "0", "0", "1";
+
+        };
+    };
\ No newline at end of file
diff --git a/MAINTAINERS b/MAINTAINERS
index 02015eaec312..cb392c312ec6 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -13995,6 +13995,15 @@ W:	https://invensense.tdk.com/
 F:	Documentation/devicetree/bindings/iio/imu/invensense,icm45600.yaml
 F:	drivers/iio/imu/inv_icm45600/
 
+INVENSENSE ICT-1531x MAGNETOMETER DRIVER
+M:	Aurelie Fontaine <aurelie.fontaine@tdk.com>
+L:	linux-iio@vger.kernel.org
+S:	Maintained
+W:	https://invensense.tdk.com/
+F:	Documentation/ABI/testing/sysfs-bus-iio-ict1531x
+F:	Documentation/devicetree/bindings/iio/magnetometer/invensense,ict1531x.yaml
+F:	drivers/iio/magnetometer/ict1531x/
+
 INVENSENSE MPU-3050 GYROSCOPE DRIVER
 M:	Linus Walleij <linusw@kernel.org>
 L:	linux-iio@vger.kernel.org

-- 
2.34.1


