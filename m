Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.217.244.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835218;
	b=GbvAhsK/prWXe6gOsHS8p/U/ORg9RkaFQY9kH0JdsMqJE9Vyf1RcS9noPNdHfoeV00/O
	 CiY1Dd2918HIEkcqxXPAqvU31bC+Grmc82TA0h7Qk65zYc9yX16rkghBTgKcByW0ieXop
	 9dppl6UXw0Dq4tx390eQKFiLrk5ZjATg3FUjM3QnlKXbxOACQaxfq6BPGYpOPuyC0J7CR
	 bEgsY3eEQuYJAgTVQuiqGg6wod4N4jihzOh/cJOUYvkv/XQun8nRLACol+6MGLrE6YD8I
	 yh+K5JQm0X11oojkQAbd/04YdcThJkM36BZb0jomWc9jhAe9MxlfbQ0/neJtcLnMnig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835218;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fs0RybP6jX/qtgcYoG7Lrs4I2rxcBZx/D9C+pE3UF3s=;
	b=iZtgmkohxvidNngPoQtYEB8TX7maKWtTYki1H27ONtuOZId8DlKI8WyUqZNwd5ouycSL
	 4pCxa6beI6IgZihX/jzGkfWdr8BuBh7MC93hc901DRyWrjHqc0RgKhLefRxDm6KBZsPp2
	 dQ1611o7Ra2w2VKv9Y9tFJp9bTLgogy9oHh6aPhuHJ6yWl8+MvdHmVH3MiJIeDxqh8g97
	 n6+KXTu3THGr2/W+veMkiOE3rSp2g0qg+CGfRgnrtnctjlQeopZjKKPIfcB3BGAlNiRqQ
	 u4loOUA1WsEG9SPC7vxaXUmgmQBrDpvy03T5GEZapxE6Geyu95F7XrhxKgg3ppytPPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=true.cz;
	spf=pass smtp.mailfrom=true.cz;
	arc=none smtp.remote-ip=178.217.244.18
Received: from smtp-out.xnet.cz (smtp-out.xnet.cz [178.217.244.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A27D606A68A;
	Wed,  9 Dec 2026 16:53:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A27D606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=true.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=true.cz
Received: from meh.true.cz (meh.true.cz [108.61.167.218])
	(Authenticated sender: petr@true.cz)
	by smtp-out.xnet.cz (Postfix) with ESMTPSA id 1AE723F09;
	Wed,  9 Dec 2026 17:53:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=true.cz; s=xnet;
	t=1796835207; bh=//Qt/U9ITu88MdsR18eSnrMrals/SjvvcrdvM99lm+Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eI2eqD384bGEMmOHeD0N4FUSa4CvNKHqd2PsfGpSE/TZm8CxD1dOIG83wlIpKGjyg
	 A0q7YxA/ItzCI+ZWyUTXpHDYQzvK2ob52R8FjbbVSz7cEWOD30LTV512YoTdE8LGDv
	 V/gZDvNOUFbBMETxf8g51A911x1xzxFb+XfRqGV4=
Received: 
	by meh.true.cz (OpenSMTPD) with ESMTP id cff3b11e;
	Wed, 9 Dec 2026 17:36:09 +0100 (CET)
From: =?UTF-8?q?Petr=20=C5=A0tetiar?= <ynezz@true.cz>
To: Jonathan Cameron <jic23@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Petr=20=C5=A0tetiar?= <petr.stetiar@prplfoundation.org>
Subject: [PATCH 1/2] dt-bindings: iio: pressure: add InvenSense ICP-20100
Date: Wed,  9 Dec 2026 17:53:17 +0100
Message-ID: <20261209165318.3819642-2-ynezz@true.cz>
In-Reply-To: <20261209165318.3819642-1-ynezz@true.cz>
References: <20261209165318.3819642-1-ynezz@true.cz>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Petr Štetiar <petr.stetiar@prplfoundation.org>

The ICP-20100 measures barometric pressure and temperature. Describe
its I2C connection and optional interrupt. Require both supplies
because VDD powers the sensor core and VDDIO powers its digital
interface.

Signed-off-by: Petr Štetiar <petr.stetiar@prplfoundation.org>
---
 .../iio/pressure/invensense,icp20100.yaml     | 53 +++++++++++++++++++
 MAINTAINERS                                   |  6 +++
 2 files changed, 59 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/iio/pressure/invensense,icp20100.yaml

diff --git a/Documentation/devicetree/bindings/iio/pressure/invensense,icp20100.yaml b/Documentation/devicetree/bindings/iio/pressure/invensense,icp20100.yaml
new file mode 100644
index 000000000000..2b0f5a52413b
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/pressure/invensense,icp20100.yaml
@@ -0,0 +1,53 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/pressure/invensense,icp20100.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: InvenSense ICP-20100 Barometric Pressure Sensor
+
+maintainers:
+  - Petr Štetiar <ynezz@true.cz>
+
+description: |
+  InvenSense ICP-20100 barometric pressure and temperature sensor over I2C.
+  Datasheet:
+    https://product.tdk.com/system/files/dam/doc/product/sensor/pressure/capacitive-pressure/data_sheet/ds-000416-icp-20100.pdf
+
+properties:
+  compatible:
+    const: invensense,icp20100
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  vdd-supply:
+    description: Sensor core power supply.
+
+  vddio-supply:
+    description: Digital interface power supply.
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
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        pressure@63 {
+            compatible = "invensense,icp20100";
+            reg = <0x63>;
+            vdd-supply = <&vdd>;
+            vddio-supply = <&vddio>;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index d748974b429f..84441e8f7807 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14020,6 +14020,12 @@ W:	https://invensense.tdk.com/
 F:	Documentation/devicetree/bindings/iio/imu/invensense,icm45600.yaml
 F:	drivers/iio/imu/inv_icm45600/
 
+INVENSENSE ICP-20100 PRESSURE SENSOR DRIVER
+M:	Petr Štetiar <ynezz@true.cz>
+L:	linux-iio@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/iio/pressure/invensense,icp20100.yaml
+
 INVENSENSE MPU-3050 GYROSCOPE DRIVER
 M:	Linus Walleij <linusw@kernel.org>
 L:	linux-iio@vger.kernel.org

base-commit: b9e48c71faf371d5866a7ac3eeb7bcc2779ad95b
