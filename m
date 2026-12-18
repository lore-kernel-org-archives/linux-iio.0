Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797570876;
	b=KAdGjiJl2bBC7sV2Ye+PplNNqAvYGxe8/Cj/arvqbGFaELqbV4Qhnbk/rdc50DBxSVFS
	 gOoQgfAKx5VJ8ShPXesnqgKGY4C/cvhlgsJKfhxstG8lvjdXagDXUf+fIwFgDFroZGKMC
	 fZfP6NESyakhRLZQ4bUNPGg28x0/qRitt/RNSWJZpzdUNsB1g+IrUjdTRskYW3QKQLPXr
	 DterOs7Hniyb6oljPnCvtWq97sGu1kmj6kHF3eUVWmgfXCf6Dwao9mJCPzGRrrPNyZ3iF
	 HOKMdz45MK/IXusEYzgafPWUAWKPjIbncNmRgNdxwQ/572mrVE852NGtUTLCezMBQ4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570876;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Tw6EbI51U3MVVK0xs4q+emwCYzwTdUElPExd4B/KArM=;
	b=XvSXh+0zhtzmlfvvRi1OBa5UucZZt+MEajQyUPDA6xSSyGEpPu6ZKIJJCf5SWz7XDY98
	 yHPl3Ym0EBpaKK4gFMlCiyfLounEwDvseos/ofoVcdjzWGxgHRi1UeomIVuPd8636uih1
	 VJ2zfg6WfIzq7Y2wuFIh0R89/ALeSttIlTDbC+q8lMztK41RFJLaLEUKkBxMXZQX08Bqs
	 f21dMLigoE8XaN82t7A9TxHWj66kO5FH01hPrg3H9OAtPqeZ86Ih5TaMBQBQH0fck41cd
	 WvCQwdFA62m4XY5BWGoXV93496zD6PEpU5Sx0Ayt/ynAQbhUGhu3G0hG/08qCGCNtug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVxfOHkZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC2A1606A32C;
	Fri, 18 Dec 2026 05:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVxfOHkZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797570876;
	b=RDIgRuB/DuluEpH4VqX2p4h5AxT4xXgI3o3io+NvQ/DmznYz1GU4fpnYt5x9XbNM/CkB
	 NBfa/4YaTXCO+/BTal2EGcq9U5DunHXv2WwfjCKNpETfoTjPwRLMUJ2AmpHdN8dFXA2s8
	 Yzds4dzDS41Q9KTE8Ns2zOak4TYAdNm9PiRFt9wM7NSWC/SFCg5C9R5+k7BeWpeVzrhto
	 ARfFQ1g9nJjGTK8+UkShBQwUIqQSQk8jmFb6xQwUThLtigVLv2R3XRzUqiTngVLldBeTX
	 w2+ajkWQ2MEkxgeUS7Rv03r/5vZkvLUu3i7llHGGhX0B63jnp8mqWAMUYr1Idyc+cGw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797570876;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Tw6EbI51U3MVVK0xs4q+emwCYzwTdUElPExd4B/KArM=;
	b=kUwaK9YPtJa/L9uFUE+mIzq7rI6dacWmGwQv7HFLevXP+aDdpJj6/bPalmNU2140+yUm
	 CBDPPPSs4+Mj63wXLF0P7+6I6GHpVIxxDPtSHA3fbI05B45LIXEa5rUhvueCwYUQV8R0I
	 iznR3luugULdZpJc2G52qgxUSWFSddy+B7IwE5VZR47Yjco6YxizbyOfzbTfZ9uWlyh3g
	 mM9npZtc7Dl9z7qrjougXjXADPdJJ6Ru+b1WDo4nBy/aAkJBfkCwIH404MObeAeU5I0eO
	 z4gvVl20W6cBDuIcItGjU5YEVZdQQLnmqN0inQVtmzTiZal6chD11iZsBYdGtt+ZH1w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CE4F51F000DA;
	Fri, 18 Dec 2026 05:14:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797570876;
	bh=Tw6EbI51U3MVVK0xs4q+emwCYzwTdUElPExd4B/KArM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SVxfOHkZBmBObxL3W8GBJTlYehx1/CHmIGWH/DryYyRqXzjR1oNrw6rj1m9hw8pGY
	 NnZHtQpn69ggTsnrriCQ2Cu9yeBeGSJx9NVKq3E+G6gR9Kmf3iGyLucswngjwiJrPC
	 FYX2BkxFT6Lp3kzpdzOTV2COWktEvev0z2tnsBVot4SBas07sTz8N7aYxkJDc8DToL
	 oh7E1TJSEeACBvpRNznz43AbbWXp8j52u6I8zGSPho/UX/OipavvmakHxDIkO5/ZsC
	 Ty1fC3UkN1UL+nXelbxFo28Ennjq8Um3J8uTPicQrwFQwk5IkkoEkXp5/QijBnIILc
	 Jx2zeLIHZ0KWA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5FE00495F9;
	Fri, 18 Dec 2026 05:14:35 +0000 (UTC)
From: NanamiKite via B4 Relay <devnull+nanami.yosoro.hk@kernel.org>
Date: Fri, 18 Dec 2026 13:14:22 +0800
Subject: [PATCH v3 1/2] dt-bindings: iio: imu: Add QST QMI8658C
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
Message-Id: <20261218-qmi8658-v2-v3-1-9fa5c570c5ac@yosoro.hk>
References: <20261218-qmi8658-v2-v3-0-9fa5c570c5ac@yosoro.hk>
In-Reply-To: <20261218-qmi8658-v2-v3-0-9fa5c570c5ac@yosoro.hk>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Siratul Islam <siratul.islam@linux.dev>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, NanamiKite <nanami@yosoro.hk>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797570873; l=2813;
 i=nanami@yosoro.hk; h=from:subject:message-id;
 bh=kUSlLuYYSwcX7zjz/bphzUZU8GMei6q1S6UflJOcPQA=;
 b=a7U4LiIso6AVkylnPbPqW1IDGV86MGkcJzz8fwcjIqodOLJqIZokJ8sKDUO6yczoSWZJLdg3a
 klDFahQyo47DePqbsZkvXAKJ/vicwvZvJ0IM4dcjkCx3rYc7gcK3yEI
X-Developer-Key: i=nanami@yosoro.hk; a=ed25519;
 pk=547Q2jsqEWm9bjQGtAn/OBVUeMr6sXvlFoaDP8VMPnc=
X-Endpoint-Received: by B4 Relay for nanami@yosoro.hk/default with
 auth_id=1742
X-Original-From: NanamiKite <nanami@yosoro.hk>
Reply-To: nanami@yosoro.hk
Content-Transfer-Encoding: 7bit

From: NanamiKite <nanami@yosoro.hk>

Add DT binding documentation for the QST QMI8658C 6-axis IMU over I2C.

Signed-off-by: NanamiKite <nanami@yosoro.hk>
---
 .../bindings/iio/imu/qstcorp,qmi8658c.yaml         | 71 ++++++++++++++++++++++
 MAINTAINERS                                        |  5 ++
 2 files changed, 76 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/imu/qstcorp,qmi8658c.yaml b/Documentation/devicetree/bindings/iio/imu/qstcorp,qmi8658c.yaml
new file mode 100644
index 000000000..69d4c5e0c
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/imu/qstcorp,qmi8658c.yaml
@@ -0,0 +1,71 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/imu/qstcorp,qmi8658c.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: QST QMI8658C 6-Axis Inertial Measurement Unit
+
+maintainers:
+  - NanamiKite <nanami@yosoro.hk>
+
+description:
+  QST QMI8658C is a 6-axis inertial measurement unit integrating a 3-axis
+  accelerometer, a 3-axis gyroscope, and an internal temperature sensor,
+  connected via an I2C bus.
+  https://www.qstcorp.com/upload/pdf/202210/13-52-27%20QMI8658C%20Datasheet%20Rev%20A%20%281%29.pdf
+
+properties:
+  compatible:
+    const: qstcorp,qmi8658c
+
+  reg:
+    maxItems: 1
+
+  vdd-supply: true
+  vddio-supply: true
+
+  interrupts:
+    minItems: 1
+    maxItems: 2
+
+  interrupt-names:
+    minItems: 1
+    maxItems: 2
+    items:
+      enum:
+        - int1
+        - int2
+
+  mount-matrix: true
+
+required:
+  - compatible
+  - reg
+  - vdd-supply
+  - vddio-supply
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        imu@6a {
+            compatible = "qstcorp,qmi8658c";
+            reg = <0x6a>;
+            vdd-supply = <&vdd_3v3>;
+            vddio-supply = <&vddio_1v8>;
+            interrupt-parent = <&gpio0>;
+            interrupts = <4 IRQ_TYPE_EDGE_RISING>;
+            interrupt-names = "int1";
+            mount-matrix = "1", "0", "0",
+                           "0", "1", "0",
+                           "0", "0", "1";
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index ee1adff49..99edbd648 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23143,6 +23143,11 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/iio/magnetometer/qstcorp,qmc6308.yaml
 F:	drivers/iio/magnetometer/qmc6308.c
 
+QST QMI8658C 6-AXIS IMU DRIVER
+M:	NanamiKite <nanami@yosoro.hk>
+S:	Maintained
+F:	Documentation/devicetree/bindings/iio/imu/qstcorp,qmi8658c.yaml
+
 QT1010 MEDIA DRIVER
 L:	linux-media@vger.kernel.org
 S:	Orphan

-- 
2.56.1


