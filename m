Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.217.244.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022313;
	b=cq9YmDUdyQqdee4fCNeHYd9/WX8qi3nT35mYF3lVtQl/nLKkDRK0zCDy1vzzWu9cpjEx
	 NrVGLI0I1bqLtbKKJ5E//3IIUj5wq/AMZeWVCfWnG5dzAkuYj9r+VrLMkOnFeCFciRbHO
	 EC7XBN2cUWyHUJIpuUmy80YWrq7bdxv4dx005DsmHNTpfeF5/NJP9jWt/AEFEjFLiMXY+
	 2U3BqB0kRHkbwrbd+VtGc8QibY4aIkpVbYKLnTPoyeUV8XVUAnwEYe9YRUTskggb9uWPK
	 TQ15IjpbeBhmDPw8X8BEP4DDVhDOGhJErPPvjH5IGov/EOenwPtmZhkK2cdOfB05iCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022313;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=5C26Sz9VEyol5/37ijP5RpVulAOOEmZ4nKkBlqHeNvc=;
	b=pGRe+hL/DqnMNe5tD4YGe/l1Y2/YpKZCvZd1vZxC4FAjnGEZIFKIXA447ysqjbLGtBhW
	 Vo4SU7c7w5ijwd2BVn2rNQJzthWSLbS5c+v6sKZZi3xZ868F+htVSsXwYuiJ3MxA5EyF6
	 DnVMbad2TY8OoPE4RbhRRkdgKqYCLSzoM6JtKAPhNe+55QzLfTFyiXPWSix3R3rj+zPxi
	 CXKax6y6gSH9+MQB4HTgGUjCR/5PJLElr1RgNJtaKncj3N/s4MTHRnih7qAUgcK9x68fP
	 BGX6VIRVczGOzdBHN3jqQuq99/QFp+PbTrtoOUwZvli9P9/xakZl6yrPckgbR/9JHfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=true.cz;
	spf=pass smtp.mailfrom=true.cz;
	arc=none smtp.remote-ip=178.217.244.18
Received: from smtp-out.xnet.cz (smtp-out.xnet.cz [178.217.244.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D75606A31D;
	Fri, 11 Dec 2026 20:51:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51D75606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=true.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=true.cz
Received: from meh.true.cz (meh.true.cz [108.61.167.218])
	(Authenticated sender: petr@true.cz)
	by smtp-out.xnet.cz (Postfix) with ESMTPSA id 93B4B18344;
	Fri, 11 Dec 2026 21:51:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=true.cz; s=xnet;
	t=1797022302; bh=sGlhWk4gJF9aY+l/69S8dZU3Ij5XzWOAbSjKSq/eccM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=IqNNRUURFfnJ7Sy9JE5A6KomAsFdEGqfKHbvDlfY1JpZmGhWFCqOVsVhhxtHKImrf
	 +es3RCIRX28icHj1F+nZRajitAo7B0Ri7NhDtVHmSZwpwMNOIS/533nb0QZbWu2lz2
	 nJyiy7PGN2vswDHNclr+WSpeil6MiYQXefvREKuI=
Received: 
	by meh.true.cz (OpenSMTPD) with ESMTP id 83348a3c;
	Fri, 11 Dec 2026 21:34:23 +0100 (CET)
From: =?utf-8?q?Petr_=C5=A0tetiar?= <ynezz@true.cz>
Date: Fri, 11 Dec 2026 21:51:36 +0100
Subject: [PATCH v3 1/2] dt-bindings: iio: pressure: add InvenSense
 ICP-20100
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261211-submit-iio-testing-icp20100-v3-1-c4491aab3628@true.cz>
References: <20261211-submit-iio-testing-icp20100-v3-0-c4491aab3628@true.cz>
In-Reply-To: <20261211-submit-iio-testing-icp20100-v3-0-c4491aab3628@true.cz>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Petr_=C5=A0tetiar?= <petr.stetiar@prplfoundation.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3354; i=ynezz@true.cz;
 h=from:subject:message-id; bh=pnvakhim9eeOCs52IJRK4fpnLeqeYdTujolZdj+e24U=;
 b=owJ4nAFtApL9kA0DAAoBWO4SDzDMAtMByyZiAGscYlrlGuw6DKhsPJnt9bYnt3rbkqUKAJMN1
 373AmjUMdt3HYkCMwQAAQoAHRYhBDwHo9tHpGGQibaN9ljuEg8wzALTBQJrHGJaAAoJEFjuEg8w
 zALTv6EP/25zu98huu6NPy6n5jwo/1FKQ9Rnpv9Lv+XcqNO+9NgayqeaYRJTIdMV9bylQASRyXt
 5SkGKavl0LMWEsgirZ5sMU1CTNvRTwpN0aqpUSkkovf+s6Gl82itgpYlrPgUEkVk8y18ajV2sV9
 PI3NvpL2FgIe/jYq5wUZQ+fiOB3yZIt/4C4rmWARZeUoMSSd/D5LLlmaV07TfNQ7NYh+4eyy2b6
 aQrdc9f1S1BFEiKpzrfobplJ0ywQ1+daF0lk8kQqhZOsoNEeX7IOfn0+H3JHWDFbA9q9gNJOO9t
 z+vckK8I9fJL5Ui5PpvPhcgpHkaTUCf/AHrjXuq4Yf4kKotLWa0rIxnMpAKXZ9iS6ZYhu2maLb7
 7q7Y58K79PqqQuV7xz6sOGgH3d1TuzYzDzALprhNBHx7tPIcYKk7z/ZFU7lGBMGbNal0ZKWnAA/
 dsLrEiqNrZLjIP6y6mnJY5WPd4sNYdc+/aWw2YdeBQNP6IoBUwO4VPJzDJ9pf/hgNHmQ4OKvzG2
 A8UJP+WwPGETazkopH/fwJ3oTRXHll1neF1Py7EE+AXy7LxlVuLpgRJarubFcgcMHN2XU4CT+RV
 WlmT/edFR9rG98bj2pYBtjAqkMfh5d3uJoMtHVROONqqHM5GJ/GW2+T3eEZLTDjoNt03PdVriBL
 XqHnBWW1/HPmeZAoCLUEqrQ==
X-Developer-Key: i=ynezz@true.cz; a=openpgp;
 fpr=78B6D91CC0955D007EC740AC1F2152094BA2692F

From: Petr Štetiar <petr.stetiar@prplfoundation.org>

The ICP-20100 measures barometric pressure and temperature. Describe
its I2C and SPI connections, SPI peripheral properties, and optional
interrupt. Require both supplies because VDD powers the sensor core
and VDDIO powers its digital interface.

Signed-off-by: Petr Štetiar <petr.stetiar@prplfoundation.org>
---
 .../bindings/iio/pressure/invensense,icp20100.yaml | 84 ++++++++++++++++++++++
 MAINTAINERS                                        |  6 ++
 2 files changed, 90 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/pressure/invensense,icp20100.yaml b/Documentation/devicetree/bindings/iio/pressure/invensense,icp20100.yaml
new file mode 100644
index 000000000000..2f42b6028a38
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/pressure/invensense,icp20100.yaml
@@ -0,0 +1,84 @@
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
+  spi-max-frequency:
+    maximum: 12000000
+
+  spi-3wire: true
+
+  spi-cpol: true
+
+  spi-cpha: true
+
+required:
+  - compatible
+  - reg
+  - vdd-supply
+  - vddio-supply
+
+dependencies:
+  spi-cpol: [ spi-cpha ]
+  spi-cpha: [ spi-cpol ]
+
+allOf:
+  - $ref: /schemas/spi/spi-peripheral-props.yaml#
+
+unevaluatedProperties: false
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
+  - |
+    spi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        pressure@0 {
+            compatible = "invensense,icp20100";
+            reg = <0>;
+            vdd-supply = <&vdd>;
+            vddio-supply = <&vddio>;
+            spi-max-frequency = <12000000>;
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

-- 
2.56.1

