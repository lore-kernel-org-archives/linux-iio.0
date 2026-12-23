Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797993059;
	b=yax0eC0aOealGM5K7BxSTQdzHRuSBmlchIb2hVYkl7wDLus6yMff6FIJUUrtXEHzf9b3
	 Gv+nArfcqnHX2erPjIbJCMxsdMRMVE6o4STK64Ppxhr42vd8/dBZhlxqkz8+G6jsXfDxP
	 5NxFHZYLV2M6uSGLUfdhVlhrWiwvZR8UK4qi5jAWqWABLznv6Kwndb6KDYH0Z0B4fJdx6
	 /ZzioBBKY5PZPArdhDb5sNJ/lXD/VmZS3H1xQNl/VsvVI1DtHIH2z+pNtqBQSN67g2pcO
	 t8JlMN4o0CrPB90Vee4X7iPNjPDTMlV++1b2bpOlSiAe+c7krxk3GwiH5EYCh7yWOMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993059;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3Qyj8nWWnIAD9PesojZLupHN3GGh8J5T7zpIjtK6eIw=;
	b=U2g2y78zZVrNpAj77sy8QotPW1Zy8oH6ysm0jIWF3RtJGalX1UOG+Zb+MiB/EfEhH+kH
	 gfhXSK5ZNn5mrxyPwLeuVn0rNUI82RPIb0cV4eK+8PpVX6uyCDoKPx+yMEqDqn6sSOzQc
	 Fk+vH5/2uLIZtDb8Wf0JcG2Z0IjNygKIJ7U3SvmiE+mMOOhLcgIdYYpgmrQjcg4u8n4Wn
	 duBxg4G/AkPZfvZ+YkpGMXIvq3fBwrov0Q8Izhlk9uarRoSMiB/1nsdEPPsPYKJMMuzUz
	 xSmPZEvxq0JDodamnT5tsLgzCZlh5Wyos4GIk5tn8kk8m++5ENU6acMxtWjn+7MzFQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=alWCIJv8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF472606A31A;
	Wed, 23 Dec 2026 02:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=alWCIJv8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797993058;
	b=JAQNwNQYCikd3YE7g2hWF86TcLNIdZgyBo5SmoYm4TjJfA5yep5f0HcQUJOApOs2Cs4j
	 /5KMmVlLm9IEnr/cTWRKw+NEFGctZZLljuS+xz6TKKi7xP7Nv9LIv47njF73cKYRB6shk
	 6geEQiwr7ZefDB8ATaV/YVz7Mugxj+PSu6cFbOUiF+/bIn86+8Zs7rx66zmm+jdbdv82a
	 qwePqpsKPVzr9FVaage8mIC9WhtwB+O3ebi4eTVTPTrnyT0FX/yljBPV4Ou8BDQ/lnBr0
	 HWrmTX/Co2RQxoyFeZWoGcotyoZbqCd1KMGJlrgwIIGECyau1FucTV7LOzSZcCkS2JA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797993058;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3Qyj8nWWnIAD9PesojZLupHN3GGh8J5T7zpIjtK6eIw=;
	b=qaVLaqH6TFgN6k0niTlwHiFCWkXzdm/WqUwlBGijY97X/pAlD6zEFKuGplNTqmHcOGmc
	 th4c717aRm18lYCi2Ais/a2KzOj7+1fySBMqKG25fWhoWVTksKf7WrO9LGBy4QB5nxGpZ
	 17JEztbuydtexHofVjq0VzByBdl8qOjlj7Q0cHm7wt/dIBBhupu49+lOF1gasBivUe1a5
	 61ODVtIeTku6MJHK1bJ0A0b52vCezzVuQSetOxYZtJ9jeTy3qFVp+TbljIWjBdKchPZB7
	 7wzP+2ByDvG6d5koLBUVU5juEr2TbLkUAYQXvEM8oCyDU+v/dl2ksSJGSB7n4QG58Qw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D69081F000DA;
	Wed, 23 Dec 2026 02:30:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797993058;
	bh=3Qyj8nWWnIAD9PesojZLupHN3GGh8J5T7zpIjtK6eIw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=alWCIJv8oMZuj3+JI2IzlUwTl73RIbG6MiWRT4+s1gkRLB94FBd3XSLztaBXfwB5s
	 66+2Io6J9HC4rvrhI5WpEpI+9eCcvykjjKNhTg0AXrYw+SvniV7DR8OHz7xYLQhIgl
	 CQiNJLA6ULodx66xsmrHm4AQ2dhEEoy353FKM9xgr71VEhnWaPy6l0aV1NuPC7dXTg
	 XT7ySboM+gKuB8KPDOVwB+MdBUW3uTIN3bZXz6vjK+r1WhMgm/SupDNgrGqyYBL8Li
	 KD2jDfLLjc3bg/nmiWuDFY5gOizYtkiww/Xul8V9b0LlnCiBZRwAdx4e3xsKOq9SEd
	 ROaDZ0mXTLYPA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6B61C56D40;
	Wed, 23 Dec 2026 02:30:57 +0000 (UTC)
From: Albert Wong via B4 Relay <devnull+nanami.yosoro.hk@kernel.org>
Date: Wed, 23 Dec 2026 18:28:15 +0800
Subject: [PATCH v4 1/2] dt-bindings: iio: imu: Add QST QMI8658C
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
Message-Id: <20261223-qmi8658-v2-v4-1-906a33f141f3@yosoro.hk>
References: <20261223-qmi8658-v2-v4-0-906a33f141f3@yosoro.hk>
In-Reply-To: <20261223-qmi8658-v2-v4-0-906a33f141f3@yosoro.hk>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Siratul Islam <siratul.islam@linux.dev>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Albert Wong <nanami@yosoro.hk>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798021697; l=2816;
 i=nanami@yosoro.hk; h=from:subject:message-id;
 bh=/MEPpJ2q+0/98efyc29H/tYkIWbUb6bqdtNvYHNQlbc=;
 b=5zbCamE7mE7QFDxhTR0MV2qQ/dmG68tDNktYnPdJTnxFESHq3dYzSyAHV4tjB0k0bx9QjFGqY
 +4TvcNbhGfvCHZxr6T6qKUFO8/Tda7dQhzsK1vfmoAGEL/b074NWsYU
X-Developer-Key: i=nanami@yosoro.hk; a=ed25519;
 pk=547Q2jsqEWm9bjQGtAn/OBVUeMr6sXvlFoaDP8VMPnc=
X-Endpoint-Received: by B4 Relay for nanami@yosoro.hk/default with
 auth_id=1742
X-Original-From: Albert Wong <nanami@yosoro.hk>
Reply-To: nanami@yosoro.hk
Content-Transfer-Encoding: 7bit

From: Albert Wong <nanami@yosoro.hk>

Add DT binding documentation for the QST QMI8658C 6-axis IMU over I2C.

Signed-off-by: Albert Wong <nanami@yosoro.hk>
---
 .../bindings/iio/imu/qstcorp,qmi8658c.yaml         | 71 ++++++++++++++++++++++
 MAINTAINERS                                        |  5 ++
 2 files changed, 76 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/imu/qstcorp,qmi8658c.yaml b/Documentation/devicetree/bindings/iio/imu/qstcorp,qmi8658c.yaml
new file mode 100644
index 000000000..abbd62510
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
+  - Albert Wong <nanami@yosoro.hk>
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
index ee1adff49..5a6b17bb7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23143,6 +23143,11 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/iio/magnetometer/qstcorp,qmc6308.yaml
 F:	drivers/iio/magnetometer/qmc6308.c
 
+QST QMI8658C 6-AXIS IMU DRIVER
+M:	Albert Wong <nanami@yosoro.hk>
+S:	Maintained
+F:	Documentation/devicetree/bindings/iio/imu/qstcorp,qmi8658c.yaml
+
 QT1010 MEDIA DRIVER
 L:	linux-media@vger.kernel.org
 S:	Orphan

-- 
2.56.1


