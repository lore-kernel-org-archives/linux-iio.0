Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948367;
	b=QGWUEJFQ/QVnEW+ihFofu61gyUIuRT6Tg9V65hIhX/2phI2O3lspqx0NzWerfnk8e+Uz
	 F2dKuaj7TWKBkvv2dOgNS8TCFx+Z/asp/lsHSl6nzVg8g0SutJ1FgU4JLCLXX9s029Yuy
	 rClIb4J5fko56zPJACTL3gujPo/EY9+MIFIZMwFqnlpk04sNK9/J8kxx1ub7OeSfcVMg/
	 1AaaYAHqPmLK5q5fqFa/zj7l1WiIOWUaY2VPnQvseKPqe05cYBPC8K5KXhPTmVpg+FsOY
	 DMHnHp06McVP8RIadp6uixkfEY/IW3Q+rB2osZZ0YaSghew9mg9fUy2HdkXQnr+Wg5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948367;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=EKeHiCLONua02SZDhhKdahYmxlnzTg6yCXNYrird9Hk=;
	b=erZp7rnmbWfx2zTBav7SdIcK3dSOASO5u724oqjktmPRBNX04fkc2PW0xUJ/GEvPV6RM
	 WJd2rGq9FvAPcnR80uQ0ymuP1SGlXZHCq4QGFyzYGUN2skI95VeNLDMB3X9w3L0V9pe0W
	 ioVI02TLsyJ2z736GnLsqfmHby2oSP88T73GdUWUOqcjNrxgUAWtsvTZ3le4q/jTJNSZa
	 PGcEioL73be1JBMpAS5YsYqBiUB4pwpRbHJv1ihaNVqOQm86y/e3nFoQOhv9seI/0qv84
	 2MnKR+pf+L7mdp+vK+VIJRxc8QXQQPX4L1R7wh7pHjoiUR2Eq907hn0YySy+aE8SvrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b=YwOJlldJ;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=o5Yvr5IM;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 866A1606A334
	for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 14:06:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 866A1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b=YwOJlldJ;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=o5Yvr5IM
DKIM-Signature: a=rsa-sha256; b=YwOJlldJt85VdeWYEWfPFUyIhcyaPERG9km78w53OD7BM+eb5GRm/lG30jDf4ccSbTcQkcqsI3xNwl3uXbsBlBq1eWMdZe6K4+EmT6FxqhG6xf5gFRCyJx+MqCHj1Wq9FtavH58sOCdiWuGG9qdR3pftPxwOiLCgUMUFNgN5Knpl0f1WZGogLZ5zvYQyDblTUqABfeMqU5mTbdKhuUfYl+Z5fOROU35dRv+kfz95PYjeJjNpZ/4A9Q44vSAALbb4ltfjr0yoIT6yxJ8lH17Q2ULFxbkhP8++4zAP4aieCBu9TuM/itt98EGbd1enjUMhMBovvIX37A2HH9azgOllWw==; s=purelymail3; d=jakkapong.dev; v=1; bh=d2vRvvbU/x/vLVNzCiUw4wIa6gk06nKaksOjwSFYm/Q=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=o5Yvr5IMN0PKameUHK2Q3LRH7cL0ocs04JjZV1ug1m4mwVOPfzQm+eqZZmWYqmOsCfanjsfrVqDQ4ZdD0dP9kvVjVpz1sr1RxQF7GjFN3zTnz34FnmxLk8mOqiVkE+7f2fZhwu2dJsHuyLQz+qYr5kEmk2TUHd75qi0jUdgMvoNv72hOKNqfdGwFKAa4zmCYVRmqNCQdt7+NOw0xIiDcpLujKI9PYOIi9npRAUinDK3oMfz0ikPonWlRzrLhgkkvBhrLQXelbV2BPIQ4R3yCTxjgdhW0cKqM/Uew8TJG+tg7n2DHDKjchOMXH4Msjc9S4dcW782OtnipqJLIY0KTaA==; s=purelymail3; d=purelymail.com; v=1; bh=d2vRvvbU/x/vLVNzCiUw4wIa6gk06nKaksOjwSFYm/Q=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1372837456;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 22 Dec 2026 14:05:46 +0000 (UTC)
From: Jakkapong Saksrisuwan <me@jakkapong.dev>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	Jakkapong Saksrisuwan <me@jakkapong.dev>
Subject: [PATCH 1/2] dt-bindings: iio: magnetometer: Add Bosch BMM350
Date: Tue, 22 Dec 2026 21:04:45 +0700
Message-ID: <70715da7ca47cc7e530257effd1f0da98d715149.1797947225.git.me@jakkapong.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1797947225.git.me@jakkapong.dev>
References: <cover.1797947225.git.me@jakkapong.dev>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

Add a devicetree binding for the Bosch BMM350, a three-axis magnetometer
with an I2C interface. The chip needs a VDD and a VDDIO supply, and has one
interrupt pin that signals data ready.

Datasheet: https://www.bosch-sensortec.com/media/boschsensortec/downloads/d=
atasheets/bst-bmm350-ds001.pdf
Signed-off-by: Jakkapong Saksrisuwan <me@jakkapong.dev>
---

Notes:
    AI assistance: a local model (nemochonk-nano, run through the pi agent)
    wrote the first draft of the binding. Claude reviewed it, added the
    interrupts property and the supplies, and drafted the commit message.
    The author review logics and refactoring for readability.

 .../iio/magnetometer/bosch,bmm350.yaml        | 60 +++++++++++++++++++
 MAINTAINERS                                   |  7 +++
 2 files changed, 67 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/iio/magnetometer/bosc=
h,bmm350.yaml

diff --git a/Documentation/devicetree/bindings/iio/magnetometer/bosch,bmm35=
0.yaml b/Documentation/devicetree/bindings/iio/magnetometer/bosch,bmm350.ya=
ml
new file mode 100644
index 0000000000000..adec818381777
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/magnetometer/bosch,bmm350.yaml
@@ -0,0 +1,60 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/magnetometer/bosch,bmm350.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Bosch BMM350 three-axis magnetometer
+
+maintainers:
+  - Jakkapong Saksrisuwan <me@jakkapong.dev>
+
+description: |
+  The BMM350 is a three-axis magnetometer with an I2C interface and one
+  interrupt pin. The I2C address is 0x14 when the ADSEL pin is low and 0x1=
5
+  when it is high.
+  Datasheet at:
+  https://www.bosch-sensortec.com/media/boschsensortec/downloads/datasheet=
s/bst-bmm350-ds001.pdf
+
+properties:
+  compatible:
+    const: bosch,bmm350
+
+  reg:
+    enum: [0x14, 0x15]
+
+  interrupts:
+    maxItems: 1
+    description: Interrupt pin (INT), which signals that new data is ready
+
+  vdd-supply:
+    description: Main analog and digital supply (VDD)
+
+  vddio-supply:
+    description: Digital interface supply (VDDIO)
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
+        #address-cells =3D <1>;
+        #size-cells =3D <0>;
+
+        magnetometer@14 {
+            compatible =3D "bosch,bmm350";
+            reg =3D <0x14>;
+            interrupt-parent =3D <&gpio1>;
+            interrupts =3D <4 IRQ_TYPE_EDGE_RISING>;
+            vdd-supply =3D <&vdd>;
+            vddio-supply =3D <&vddio>;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index db097828036f9..ff1ab117b02ef 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4953,6 +4953,13 @@ S:=09Maintained
 F:=09Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml
 F:=09drivers/iio/imu/bmi323/
=20
+BOSCH SENSORTEC BMM350 MAGNETOMETER DRIVER
+M:=09Jakkapong Saksrisuwan <me@jakkapong.dev>
+L:=09linux-iio@vger.kernel.org
+S:=09Maintained
+F:=09Documentation/devicetree/bindings/iio/magnetometer/bosch,bmm350.yaml
+F:=09drivers/iio/magnetometer/bmm350.c
+
 BPF JIT for ARC
 M:=09Shahab Vahedi <list+bpf@vahedi.org>
 L:=09bpf@vger.kernel.org
--=20
2.47.3

