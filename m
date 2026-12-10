Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.217.244.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891157;
	b=wwAYMiIm1ilKtVfxM60mMIya4i2f5/N/Pi9fd9vzQ27Cqg12wdjndE6OL394pktKzxMG
	 k2k0CBlpWtzoXsi4aZ0ruWzOeOMFDyyosUhganQ/35ZcSXa6dvkm9EfYx/hyR7RuAMjqm
	 AHhc2kYyYi9kNb7vHVyghQoimCfsVF7h6F+vVxmvirH6n2Wp4iOBf9DGT1mfNu0zoQ2zn
	 3BOIZg21ooxvMX4lwi41eo4ojuGrDZlGQ6HoWf8XTesbZpHDmRmPxgeHO6ZRkZNmkzXC1
	 a8hNN4925wmqGVhvWcIIcffdD6Am8rzbEIMgFO10TQ4FkoV/KqeYBrH+61lbuX9D3hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891157;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8Wp/FTrhr6KZX914zuKbB8kXgMcZxlRQdMCcRuls+YU=;
	b=Bxq59UfHRTXkBx3F6QieNHaceK2jIYpFDVGGYxr5lxO3F/1wfyhpfXljpxbZtOsZrppt
	 9bOPxGaYmDaZvOgqqHCFEJNnlElX69iRftgBc0bikdp6nzTcDip3H/J1phl5pF9jVVinf
	 l+XxkIpuXxgKIR54AMYVCt3/x6ucunZjLZAsdHJRT37tT7OLEWUvXxNqCKqZ68u7d4ncL
	 WNNpNlHmV/z3W/V2JmLCKjJLFs/j0RWg4gpKQYAmGorW1yuf4qlwe1iA0uoAQpmdsTy/d
	 5VOzzOMISQrrtz/1J4kcH5fKL7h5Uai+SYcCfoMGgiVBrkEbu0vuJx8PQft2a7Gx2qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=true.cz;
	spf=pass smtp.mailfrom=true.cz;
	arc=none smtp.remote-ip=178.217.244.18
Received: from smtp-out.xnet.cz (smtp-out.xnet.cz [178.217.244.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA357606A327;
	Thu, 10 Dec 2026 08:25:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA357606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=true.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=true.cz
Received: from meh.true.cz (meh.true.cz [108.61.167.218])
	(Authenticated sender: petr@true.cz)
	by smtp-out.xnet.cz (Postfix) with ESMTPSA id 1AA5218F01;
	Thu, 10 Dec 2026 09:25:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=true.cz; s=xnet;
	t=1796891152; bh=KcRI/yNAgS7sn87SLVA/CC4J0neHya4tbErhMwHK3k8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L9Ji8XjkBjqZqI+v4YqHAKBpCz3hzcPRZEqTHCW5dqCAi5TE85bsFPVkyZwkuIeRJ
	 G+sE2GEqmyuDq2hMeChuPn4D8iY0G620ZJcjndEoCC7WdWfqa9KodBF6VCFZEAbrVB
	 EOSgs2kykwmkjyWUEvVATH+dtWPfJw0n3CHWeoUM=
Received: 
	by meh.true.cz (OpenSMTPD) with ESMTP id 68af780d;
	Thu, 10 Dec 2026 09:08:33 +0100 (CET)
From: =?UTF-8?q?Petr=20=C5=A0tetiar?= <ynezz@true.cz>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Petr=20=C5=A0tetiar?= <petr.stetiar@prplfoundation.org>
Subject: [PATCH v2 1/2] dt-bindings: iio: pressure: add InvenSense ICP-20100
Date: Thu, 10 Dec 2026 09:25:42 +0100
Message-ID: <20261210082543.654036-2-ynezz@true.cz>
In-Reply-To: <20261210082543.654036-1-ynezz@true.cz>
References: <20261209165318.3819642-1-ynezz@true.cz>
 <20261210082543.654036-1-ynezz@true.cz>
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
Changes in v2:
- Resend with the intended revision (v1 was sent by mistake from an older
  snapshot).
- Document supported bus interfaces (I2C, I3C, SPI) in description and
  open-drain, active-low INT pin behavior under interrupts.
- Drop Conor's v1 Acked-by due to the binding description changes.

 .../iio/pressure/invensense,icp20100.yaml     | 55 +++++++++++++++++++
 MAINTAINERS                                   |  6 ++
 2 files changed, 61 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/iio/pressure/invensense,icp20100.yaml

diff --git a/Documentation/devicetree/bindings/iio/pressure/invensense,icp20100.yaml b/Documentation/devicetree/bindings/iio/pressure/invensense,icp20100.yaml
new file mode 100644
index 000000000000..433756884012
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/pressure/invensense,icp20100.yaml
@@ -0,0 +1,55 @@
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
+  The InvenSense ICP-20100 barometric pressure and temperature sensor
+  supports I2C, I3C and SPI.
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
+    description: The INT pin is open-drain, active-low.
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
