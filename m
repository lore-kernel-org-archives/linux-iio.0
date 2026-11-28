Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795898451;
	b=g0Wx2qWGhqzCtuWdNXtEQSjfSNhGHw3SSgELdC915dv0y+9AvY/3pw8gjpk/ExX0XKCj
	 6LXXB4bs7jZYov5jDEk+h75+soNIJdxPy25R/aMy0viY5L/WAK/sk9MdWgfZDdNGsyxzS
	 ucer1AAcpNoxIyinvORyPfWp3SxVp8+W8604Qii4RQVF9fGsiq+atlNL3IcxUpcNlMy+F
	 QkMtHdqE7UbmRQP60Kxbvl/dl9Jdu1wbrUKiLiwLSlYzkIy3OuMF7PiLz+QAxZg2tL8wG
	 pRWUktxNlKbjMTwyYjQNvDNQjyrea37la+bps/erBGSfxw5VZZCycewigGLBcLqEXtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795898451;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qLKgnJgpBvFyToEQaeBX9cOTxsxkneTffcnPAiTRyUU=;
	b=BBqetFY7oSbi/o2v8ducKehzGQMQzBuIok3gyVotn6m5i00ejpCJlIxif0ddFm8G2ED3
	 EvrFa4AywzFnX3ioB6UBiZwktTXEkGrDu1THUNa1XbDYJzX5b3Q2lDzUuZ9ADnFeOiXp/
	 iMdN7lLTT8Mbwl3QJEe4eLw7smvOcAPuc5qaw2nYGSaCJfz8LT0+hSVQqopkhWRehRiTa
	 snAB/adBV9kuK5M5EEG7pQoL3jR+L5Fm2wjDHsLuL35ewovP0dYqehs8InY6WnPWJAkFP
	 B5Rrkxz2479qO7Ce1Qj0NpB/KnqVtMOGBegkNZWNEa9G5fV+O8JjHs8cGZUxx8Ne42Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bw57Q5q6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF48E606A326;
	Sat, 28 Nov 2026 20:40:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bw57Q5q6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795898451;
	b=Mkjkp92mCJ9bfzqWrKD2qDdisVMKsYOkFPOO82nzrkXjujlvcxcQVrqStcBCEpPEZUvg
	 tRWgwCBpcjpJ2U9ekBI2iA9L1Kgzg3zADmzLndZhb/sN4qvrdheB7gTQ8MAoTjyYuIxCv
	 w/UQH7Cp0+FnIDacgo9jP9mDG98IzdAsHeiZ1U3b7AaVesD4qPujrVI9wDkCeupLNE1bM
	 0Ni6ZSCA3NUuILB66LYf0n/N3UbRYgrzNe/mxA7K5BzI94TQ596JQCmimW9BdG8gv7Zm6
	 k9BPsNwCGj0crIOvkcN3QTlNSUR30QihovZABE5KXxAqi1cCun5PiiUOLlxmdqkBYPQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795898451;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qLKgnJgpBvFyToEQaeBX9cOTxsxkneTffcnPAiTRyUU=;
	b=BSvYtRMd8Lt7mnLuiTtCbkr2sPlDvnWeqcQdnLwlb+hWecX3YgAA6sior5ZAtRckz6EN
	 qbJ0gidBfUdHPPxiAEKG0dNDxyQTSyhVhJiZmleUyaxo0cL2NRdezPxJma7X2yluQ1BAf
	 v/TTJglqsJAFG/odrCHDaULT0WG8TDkoWOjyyymiY/GU41+fqOm05MrPy6ZjdcZIw/dCW
	 QbfIlJAFWfPtGI8mRMQm8faEKcfop5RYCXZ91z1H1QHh8NYFOASIWSsl2vRerDZkGtkfI
	 HkKjuEI7+/JH94shGsWBZI8rG1pN2FUjUVAbg+fNAbJ2dXpGPsr8U0Rhto0vQRlSp8A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CB4481F00897;
	Sat, 28 Nov 2026 20:40:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795898451;
	bh=qLKgnJgpBvFyToEQaeBX9cOTxsxkneTffcnPAiTRyUU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Bw57Q5q6QgfU9vZxrdVxguzwM07U8bv2WYq8/8CnQqfVcBMdycp/q26+CnqeVz5ZI
	 0qrCI0awzWCjgrO664vwlUDFPae8Q5w0DVSZlMUcUJOkueIaPpOcBqmuo3Mw1SokMM
	 LAe5IOqSM5ZcHgqhDoHft07axa12g1R4gKnFlqzE2D0liMWhJ2ui6peN62J3LS9+Gu
	 pi+9wffVBmgBGszRvAJlJqZauQ4coaydW+7AOcwZXil7isQEa4lZkrjMRHXUxPQzFK
	 7IYlhHu4zAHJ7K25Z73BJ7abKko+qJOvLH6AOlKaxEifFdtqcPmH/FJBoJsM+FQ1LU
	 cEnUiWiO/XCtA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 51C524E222;
	Sat, 28 Nov 2026 20:40:50 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Sat, 28 Nov 2026 21:40:47 +0100
Subject: [PATCH v4 1/2] dt-bindings: iio: light: add ams OSRAM TCS3430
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
Message-Id: <20261128-iio-tcs3430-v4-1-14d03e411f8e@gmail.com>
References: <20261128-iio-tcs3430-v4-0-14d03e411f8e@gmail.com>
In-Reply-To: <20261128-iio-tcs3430-v4-0-14d03e411f8e@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Matti Vaittinen <mazziesaccount@gmail.com>, linux-iio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Robert Ijtsma <robertijtsma@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795898449; l=2459;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=awrvMCU4drzUcSZ7P0NEK2PfH25/y/k0YDI5G+gqa0g=;
 b=EEvS8yPe36bDrxb8+2ZcwOh4mY/RyLpXbzpjNfNN5ukYB+xnTT3OLLsB6n9NffZkbAP9tA1Wk
 7mK5uZgPcqzBflhrY6HGRKhejtj/B89/NhA8R5WgD9lu1c3Du3X/J5R
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com
Content-Transfer-Encoding: 7bit

From: Robert Ijtsma <robertijtsma@gmail.com>

Add Devicetree binding schema for the ams OSRAM TCS3430 ambient light
and CIE 1931 XYZ tristimulus color sensor.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 .../devicetree/bindings/iio/light/ams,tcs3430.yaml | 52 ++++++++++++++++++++++
 MAINTAINERS                                        |  5 +++
 2 files changed, 57 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/light/ams,tcs3430.yaml b/Documentation/devicetree/bindings/iio/light/ams,tcs3430.yaml
new file mode 100644
index 000000000000..085a70e5557b
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/light/ams,tcs3430.yaml
@@ -0,0 +1,52 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/light/ams,tcs3430.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: ams OSRAM TCS3430 XYZ Tristimulus Color and Ambient Light Sensor
+
+maintainers:
+  - Robert Ijtsma <robertijtsma@gmail.com>
+
+description: |
+  The ams OSRAM TCS3430 is an I2C ambient light and CIE 1931 XYZ tristimulus
+  color sensor with photopic Y, Z, X, and IR channels.
+
+  Datasheet: https://look.ams-osram.com/m/43d518b4cd81e3f2/original/TCS3430-DS000539.pdf
+
+properties:
+  compatible:
+    const: ams,tcs3430
+
+  reg:
+    maxItems: 1
+
+  vdd-supply: true
+
+  interrupts:
+    maxItems: 1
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
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        light-sensor@39 {
+            compatible = "ams,tcs3430";
+            reg = <0x39>;
+            vdd-supply = <&vdd_reg>;
+            interrupts = <24 IRQ_TYPE_LEVEL_LOW>;
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 44540a1eb2b8..ea8ebd8ccd84 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1489,6 +1489,11 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/iio/light/ams,as73211.yaml
 F:	drivers/iio/light/as73211.c
 
+AMS TCS3430 DRIVER
+M:	Robert Ijtsma <robertijtsma@gmail.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/iio/light/ams,tcs3430.yaml
+
 AMT (Automatic Multicast Tunneling)
 M:	Taehee Yoo <ap420073@gmail.com>
 L:	netdev@vger.kernel.org

-- 
2.56.0


