Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.195.150.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797806277;
	b=KqaKHvRTzMP9twXQLeC7ZqOp2rz/TajxerPsL2P5lk5jpZXNGx5BwLIqKVVmxmzHa6+e
	 EC7uvJkhUVsTbod5EwThUFNOrTPgqcTSbeOV7WvK+e23NnUbdD4AIak1lF1uHeF9KTaSb
	 y63PjvdoBzuAcRrKcLd2q+Z5/xFpWd3bw15hmAedTtIDZoz8RGo8KfemKzxQ6mWpAKFDQ
	 ZYOISBVO5Zfb8YOm4N05brpJzceSlLXm1wdj9ndT1wHOBX5lsvkl63LVWw1TWxHsojSIs
	 GMRr5XbqJBxm/ecAYVZ3O+2w/ZoKII5AzIOVfKfRX+LTiVcvyhB5bvi4SzdcxSftJ/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797806277;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Uywk/Arl3R7xa41ua4hb6gLn0147SPU/Nks1xnlefJs=;
	b=t/UczOJKsEDB9EOxHsnWZy841xDJWTdMjzQcJOvl6dMmryOQ2TMFeJUTwAjlywdtJOfz
	 vZY8JmkJaDyQ95QQuPgdnK5c4WyNldc5SBju5nQjZiE5Xsj+kodfWvK0Gg3vR2NohMIbH
	 yaJdj2mHJVE6ABZsBg9Ib8Qyf8f02Qd9EtgUOKmctzy9r6dFr0zB6RBu8NSUwAgL/8zvR
	 tbm/AGDbdfXq/lEnew+cs6WbfnCUTJA8LsES1q+K2oP5xmGAENSe7bQSupwT3ZQ2q58Er
	 ocvqpht3z8wwedtHTyTjNoFGHtgK5ggX6t0nEM9sj9nNjtXGJ88d3FJmclc6GS0cjkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tuxtab.com;
	spf=pass smtp.mailfrom=tuxtab.com;
	dkim=pass header.d=tuxtab.com header.i=@tuxtab.com header.a=rsa-sha256 header.s=2016050301 header.b=SZHmr3Uf;
	arc=none smtp.remote-ip=51.195.150.36
Received: from mx.pscan.uk (mx.pscan.uk [51.195.150.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C38B1606A32F;
	Sun, 20 Dec 2026 22:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C38B1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=tuxtab.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxtab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=tuxtab.com header.i=@tuxtab.com header.a=rsa-sha256 header.s=2016050301 header.b=SZHmr3Uf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=tuxtab.com;
	s=2016050301; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To
	:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=Uywk/Arl3R7xa41ua4hb6gLn0147SPU/Nks1xnlefJs=; b=SZHmr3Ufpxu7JHWrZ/BbjLmIuC
	b98Pm3vJsAFqGEkZ+mqera1bFl1o+UQBLxTX/xDxjik8lkZQIynswMogwtItkSbx1qqC31JWXWoB3
	CtLq93FdaixLObUGQ+kLo9RqWVwa986wGlCJx1Rdh3YkBVyE1wK2hz8rjZQQJYReHva8=;
Received: from [2a00:23c8:5aa4:901::1f6] (helo=desktop.lan)
	by mx.pscan.uk with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3 (FreeBSD))
	(envelope-from <dieselnutjob@tuxtab.com>)
	id 1xfPXE-000000008ed-0CN6;
	Sun, 20 Dec 2026 22:37:44 +0000
From: Philip <dieselnutjob@tuxtab.com>
To: Andy Shevchenko <andy@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Airlie <airlied@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Jagan Teki <jagan@edgeble.ai>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Rob Herring <robh@kernel.org>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>
Cc: devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH RESEND 5/7] dt-bindings: iio: accel: Add MEMSIC MXC4005 and MXC6655
Date: Sun, 20 Dec 2026 22:37:18 +0000
Message-Id: <20261220223720.483103-6-dieselnutjob@tuxtab.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261220223720.483103-1-dieselnutjob@tuxtab.com>
References: <20261220223720.483103-1-dieselnutjob@tuxtab.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The MXC4005 and MXC6655 are listed as trivial devices, which rules out
the mount-matrix property that the mxc4005 driver already reads and that
boards need to describe how the sensor is mounted. Move them to a
binding of their own that allows it, together with the optional
data-ready interrupt and the supply.

Both parts have a single supply pin, VDD; the I2C bus level (VIO) is
set externally by the pull-ups. The supply is optional so that existing
device trees without it stay valid.

Written with the help of an AI assistant (Claude); reviewed and tested
on the hardware by the submitter.

Signed-off-by: Philip <dieselnutjob@tuxtab.com>
---
 .../bindings/iio/accel/memsic,mxc4005.yaml    | 56 +++++++++++++++++++
 .../devicetree/bindings/trivial-devices.yaml  |  4 --
 2 files changed, 56 insertions(+), 4 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/iio/accel/memsic,mxc4005.yaml

diff --git a/Documentation/devicetree/bindings/iio/accel/memsic,mxc4005.yaml b/Documentation/devicetree/bindings/iio/accel/memsic,mxc4005.yaml
new file mode 100644
index 000000000..d652fa534
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/accel/memsic,mxc4005.yaml
@@ -0,0 +1,56 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/accel/memsic,mxc4005.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MEMSIC MXC4005 and MXC6655 3-axis accelerometers
+
+maintainers:
+  - Philip <dieselnutjob@tuxtab.com>
+
+description:
+  3-axis I2C accelerometers with selectable +-2G, +-4G and +-8G ranges and
+  an optional data-ready interrupt.
+
+properties:
+  compatible:
+    enum:
+      - memsic,mxc4005
+      - memsic,mxc6655
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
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
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        accelerometer@15 {
+            compatible = "memsic,mxc6655";
+            reg = <0x15>;
+            interrupts = <12 IRQ_TYPE_EDGE_FALLING>;
+            mount-matrix = "-1", "0", "0",
+                           "0", "1", "0",
+                           "0", "0", "1";
+        };
+    };
+...
diff --git a/Documentation/devicetree/bindings/trivial-devices.yaml b/Documentation/devicetree/bindings/trivial-devices.yaml
index a8b2b9dea..49de805f5 100644
--- a/Documentation/devicetree/bindings/trivial-devices.yaml
+++ b/Documentation/devicetree/bindings/trivial-devices.yaml
@@ -265,14 +265,10 @@ properties:
           - memsic,mmc5603
             # MEMSIC 3-axis magnetometer (Support I3C HDR)
           - memsic,mmc5633
-            # MEMSIC 3-axis accelerometer
-          - memsic,mxc4005
             # MEMSIC 2-axis 8-bit digital accelerometer
           - memsic,mxc6225
             # MEMSIC 2-axis 8-bit digital accelerometer
           - memsic,mxc6255
-            # MEMSIC 3-axis accelerometer
-          - memsic,mxc6655
             # Menlo on-board CPLD trivial SPI device
           - menlo,m53cpld
             # Microchip differential I2C ADC, 1 Channel, 18 bit
-- 
2.25.1

