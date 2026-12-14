Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797218030;
	b=x3kzlzLomVO84YlZRQ2DbDl7ySdSaiznRgkr9tp6xMQmlkjnu9Y6OQoOmMdI13HrG+37
	 ImJOKs9AKzZCfuPVLQPyzHwM/THD52pm+bOAUZNEfmYA9rTRH5SvRiCU+WqhseZxAqnjN
	 DHof1V9q2yPHgvVU7dxryEgwlj77mAfozrDFYAMIA9xP/Vz8KC4nBX3kLH20bpf93oGpx
	 BmKDY49ztwsqGP1+Bq9qKOuKngAMEcafVwRu+7m3dqQSAIyc77j1upwXP2/7EghuZiMuQ
	 G8ZXAf+vN5nDAsxD7jGnK7vd6GT59k0VX/tBo58ZI+S+NMLGNQ7ogsSbIKX69u8V66A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218030;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VzadT75NFTEwFx0wPmCm6R+FxTKb0HZtmao4xlfwy2o=;
	b=WvaEzg/nSOi9c+sN6jU0vJhNDvXvg1L5YQ7SofgtmthwuU23kucxwLrjyCvJG5eFGkqm
	 XoohDZzmfgDWm9IJuTVkmN+ubRcaUJWHSAx3mtz+W3TY3qhCWYmjRB4VhVwKQ1TWWEdcE
	 Tjb/D3/sGzRXbmF8snYU4UcbR57EsQlOey5ZPPZOuY4w+s/Tm3KckzXNTdHTMf8xrvbsB
	 0lNzx4vTxnPf0z7fo6WgPQD/l//U6mhISIwaW7W9QrOX5UtdS29C+n5Nz3YAPKAq5w1l2
	 4YvgNSo8CYrsIYZwcpHjcYjMhlX+8gsLBLmE6c36jMhlRhvM8I0fNzcr+WN8VU2ZlWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVKOQpjo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 960A0606A31D;
	Mon, 14 Dec 2026 03:13:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVKOQpjo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797218030;
	b=nF7ViPprNx0wEAQ329aJPi+pNOslIXdZ6rtsAH07RhChGWqYP+LhSg2MOVBDCZkvxlMQ
	 OcLdX4w6YaCX1v3qkKhnktt9FjRYrZ5zkrhhmz5HMg3XCS5uMofdi4MoHXnXZJeH2IcKq
	 qaVa1WmC3ujZtG75EcdXpSnYGiYLs3d4JUg1EramkU42TKWAsT+Egv78L1ulNLwEk/ir5
	 zeYNIPE6PZkdAQzRpHZWdZQLzfJpUc83XOoGImoG1rXYEeVXYewA78ExC6Cq2wIx3ug7k
	 cXI9gBrbCS4inV4THtW5jC/cOQD3xKCJ0psozNjHqY2DrbQKJ3N+WzPdRsY/wPCtdtw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797218030;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VzadT75NFTEwFx0wPmCm6R+FxTKb0HZtmao4xlfwy2o=;
	b=kpOQvBbjmFRgV6oVsKtk0w0r2H44GiJoQsTQBapOKGw5YlmrhCwr6GhG6V3Km+FXfiR2
	 EKv3SMekxShpsulPFC036RRdwwh1T8gdKToB70f+7OKym7JWAa1YlsXWtKAbF/BU6rY2f
	 HeD9CU5QRGVzXye4ga9NqjOsA9IINvSvXOUXikGrUhJasztE14wxuqfgjzBtC/f7aMvPb
	 Xxr1zFNDLoVbmUd9QDrQBZR5R24ba/3aoSv+BVoCR4x2MjxKt7ZjIv7V+r446Fb+2P3mE
	 lP9GKIbOyQGGUusxDJ0biEshz6v1Lb9aB71JJ/GT6brQzsyG6JOiKjiUxrGRb4q4zzQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BAFEC1F01563;
	Mon, 14 Dec 2026 03:13:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797218030;
	bh=VzadT75NFTEwFx0wPmCm6R+FxTKb0HZtmao4xlfwy2o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mVKOQpjopVae1KiurMm1l/OgSG2+cbzSpuBs7ISIHkdbxocf3Nur7nPBNpp8cIm9y
	 5wzTchnSdBDfg0rWACueb+nKUf9nL/YLWHRJXJReThrfVfPqWhaMGNno3NgSFHKkLP
	 sT7XTFtHETZHjhBtLWKvErb8Dd4BJUSW/oW+vb/OhvUyg2FV6cymwvwiFBESc6PxUp
	 rik+qA068EKhifiIvk4jUPKaObLYbBdAen/UrUB3XDKk+wyaM3gY0SplzpLXIhdpE0
	 XSVFicm5tyWI6rZpFISfePuRtko+RtYzWC86zJ6Vp4i85iyke1Qxl58bY5dUkl5W8t
	 iQV/5vpCsd4Rg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4A6B4538A2;
	Mon, 14 Dec 2026 03:13:49 +0000 (UTC)
From: Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 22:13:28 -0500
Subject: [PATCH 1/2] dt-bindings: iio: accel: add the Bosch BMA530 and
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
Message-Id: <20261213-b4-bma530-v1-1-4fc743693cef@gmail.com>
References: <20261213-b4-bma530-v1-0-4fc743693cef@gmail.com>
In-Reply-To: <20261213-b4-bma530-v1-0-4fc743693cef@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Haipeng Lin <jimmie.lin@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797218028; l=2146;
 i=jimmie.lin@gmail.com; s=20261011; h=from:subject:message-id;
 bh=gHGTDIweRf9ujyPMofpmaZzqj8i+HA5FWy8QXB+evhA=;
 b=K0+frq19kDTDCJJuEZUSegZ17K2VIpaSNoA+mhqLFMTcA2OAWgYW8xsMxJ5fLrflQo4bXeiQc
 86tMjI+KDd1DPTMF2+llfMEPzfSOFHxDAqzp75r3RrlWrOIfiDkEZob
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

Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
---
 .../bindings/iio/accel/bosch,bma530.yaml           | 65 ++++++++++++++++++++++
 1 file changed, 65 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/accel/bosch,bma530.yaml b/Documentation/devicetree/bindings/iio/accel/bosch,bma530.yaml
new file mode 100644
index 000000000000..67eadc98e742
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/accel/bosch,bma530.yaml
@@ -0,0 +1,65 @@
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

-- 
2.56.1


