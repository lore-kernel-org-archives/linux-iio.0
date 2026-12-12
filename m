Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797082015;
	b=hT7ULuXa/VSHMyD87HnLy09AaUw6MryFnonLe5W5ypVyW0Ilb/hFY1vb/L9FsXpyJWu/
	 LRwn5LtFXwwrL8zvaXpGKPOWy6BQz2SwaJffbdsWRa8sg4ao2PUxO35JjM5WAiC9UM2TH
	 PXcQWL/PxgnGFL9r4SIGVHaRdsahjzZeXFg5eaegHD6QG6twWccBMoh1D1TmmAU28ZR2c
	 8hr9/UFlEwdg0RledGt5qtcUoP8mjtkpqbyTnEknj8owo1VZ15VLOMSfZH3OWae81b7GE
	 kOym7+XMafNKEdJxHRn/puR+v7kg2ID4uxtx2sldqmYfnW/7fUMFqIxWT8Vr7VjcmAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082015;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Tw6EbI51U3MVVK0xs4q+emwCYzwTdUElPExd4B/KArM=;
	b=3xBEiSLH+yhjQlFE2D/HmGjzPmeZrqfTeirhVNwxH7jbGL5QHVg5lHyNIalVmE/JpABr
	 0BCuWKAyT9OIBr7zg1qOg0KnXZ89htKg33OQ6WOCZ62TOY1KoPpixKJKQMEboKbSsNXI3
	 FhDt/tYiyiW5qMV9+j2/b9redP1wr3+TcTJ/y6IN5yuvE/Js9fDyowFDNeKHn6Xneyxfq
	 qxE1L486SvLA/OQUuWo0qyf+O4+Xrs/VrWdF7kw31TiZWArb0X4OSMwLOcqkVoDfnirXk
	 TyqjmJ9j+VDvu/VrNkBvgod1d9rgVSK8pk2SQM8nSbqFlxN/XCCLefQ2ERzOSE6vEvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xifm5Fpv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AECB9606A32C;
	Sat, 12 Dec 2026 13:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xifm5Fpv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797082015;
	b=2tRMsL33vnGSy48cxW+SBoTeYKzEfvxgHZrXDKjTYKn6gscrBwY5AVk9OfGPyFkw3ZU7
	 Nj96UAYHSUfvsYYWXpKSfQ/AKzWWl3wLuAs6Kd9dx9fiWsE4JFBxdHujR4S0fubJuiNZ7
	 Vm/DhrRsC8IcbFPUwF6DMYBhdKGbIcVAIb19qcjerk8KkcHe6v9KkqwgnermYOS9n228f
	 ZxQC0IWba7LiVFbk6+J3n1MeftNQ5oKfc4HcUeTa5Io1SRU8p9OQMEMwd4dnaiMmIQcYZ
	 fJnK7dFlO52E6vw8u7jN7+d1rs3SkMSwce1CuBHcbE3ROrxauWnIDyZNpzHS7ERNYDw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797082015;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Tw6EbI51U3MVVK0xs4q+emwCYzwTdUElPExd4B/KArM=;
	b=WefEWB5iQd0CdWrronf1+9fcZR2NMi9wIjsrscTihCfofUw1zH1qV/fm/KCiru3LpSnQ
	 RnIZKHNS9NehLzZ9UozC6JDFS/Io0y1I52E4ABu/glIZpBX52AFxZIefbc1oQRBUJ4wee
	 1eXf+yiRw81yclaC6Jprtf0hN4WA+GiFRSe+hNlrquzUTZHA+QHo+MBQxtxzbHLEhMrH/
	 jfI1fvr4h7ONo16Ef+/oQVbv8/L0LF2DFet0OxMolHU1vvYHMtSitU6O77i4+8o31rmg6
	 NIwULXltuyhW5u/KGvXhA7UVfimPeaAxhLC5s/pmyzNqTobf88TNj0Rthz7eFrqFc3Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C1B081F01562;
	Sat, 12 Dec 2026 13:26:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797082015;
	bh=Tw6EbI51U3MVVK0xs4q+emwCYzwTdUElPExd4B/KArM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Xifm5Fpv0bQoT+NCff0Kkaz9py8JKB//flnRZyxeA7NgxI55KI5ZEAKJrA2eFKkVU
	 y/8y8xlysb5YR68fXSgN06e0P2fBaXA3OIM2his0BP7HBeNQxzGwsI/7ekieGhEj2x
	 60iMyH+UN9vHsbcgfZYAYHyjM0QLzkwZg2icnqFffiX89WR11k50xZozoQEPAfj7JM
	 w1YS70bIfjr54IibBV4v2nDk0hYmPhRFTw4xaGzT0x6vLCI9999WDFzSpeU9R+6bPH
	 T9tUqLi7KKEkAKam11ecvXeSWimfVZu1MwZrcNRoa3Tp9EA5tQoblQbh9XgH2NLnl5
	 w9LkU9rzCGjdg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4ABB052E86;
	Sat, 12 Dec 2026 13:26:54 +0000 (UTC)
From: NanamiKite via B4 Relay <devnull+nanami.yosoro.hk@kernel.org>
Date: Sat, 12 Dec 2026 21:26:35 +0800
Subject: [PATCH v2 1/2] dt-bindings: iio: imu: Add QST QMI8658C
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
Message-Id: <20261212-qmi8658-v2-v2-1-05e7dc8d1a7d@yosoro.hk>
References: <20261212-qmi8658-v2-v2-0-05e7dc8d1a7d@yosoro.hk>
In-Reply-To: <20261212-qmi8658-v2-v2-0-05e7dc8d1a7d@yosoro.hk>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, NanamiKite <nanami@yosoro.hk>
Cc: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797082011; l=2813;
 i=nanami@yosoro.hk; h=from:subject:message-id;
 bh=kUSlLuYYSwcX7zjz/bphzUZU8GMei6q1S6UflJOcPQA=;
 b=nXQhVsjp1aQRiAwzq2U2A/vJv4JrrK6cQCjpjlg72d0F6EQkPajUTxB1mRQvsBx/eYmYHIsns
 7FHqlyyijjbAxFLImHFivx3K/XUZYMlG7el+QNiHULwTdVSdUsQ+JDm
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


