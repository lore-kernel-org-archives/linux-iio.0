Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796649493;
	b=ETJYm66lVlNdh6OwF0ZFXeHXmCgNK0OcLqBdfCdITD0mlIXxc2+/O/OqWhmTJPqs1YVS
	 NlqcQu1PkE79z0lH8aDNi0wKYzKANyp2FhUFtwlp5vSm0AQ+aq9EBAGuYIBHlmf++f2WK
	 56yeCudNvzJTWmD70t/57jw+NN6zFFm7iiRO9RWgYh5wztrpJWti4yn7ytkvHX96k4ILC
	 N8adO9bBAc1FCPLpwxFKAQvBrXZoC9ZngkGVz0A06pv4S8Jo9XA8MfK+ZbOiR0oMfqS4o
	 E5nyqVYk5ywq18Y6rKuNkqG+LUK6oqcVKnRHHD5gYW1ujnMYGrLDrN5UgjRd7wvKtsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649493;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y64lPsAYEQvm0KKdikw2HJnJXBevEb/sKc6TBl0eXUw=;
	b=I3IbSR/NrBAEl3uQzSe4fsRQ+2dtxHKZzyX4gXh/0Ddcj4z/Qb0hOSQcEKTEcudLhPYv
	 9mUX/WTkvutWXZQV7l3QWDhUrsSu75kHSK8sYJfRNRL+JvIs58p3Z3iCdMo1aKAVcEuNC
	 wg7csmftLL6TCit5w/3EbFDXQ6iSh9+jt9MS0cWxKU14Pm8byURRr4Q56La0WOpvw4/os
	 U8c/Gm/iDf9dFGfhyh4J6K7DFnTHgeGLRNNQsvr+eIWn68orhOn0rmgxY1dTFdGbb8XxZ
	 rCcqXmF6WLEFGVz/JlbtsHiP4kDidg6IMSBdeKwtp6dqF6JzCNdP46GRa4SI6VHtkhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oiMjpgOo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC84606A32F;
	Mon,  7 Dec 2026 13:18:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oiMjpgOo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796649492;
	b=0vKEq4dJ9TtF4udBAgxAAFT+DsieHGcX7IvwSKlqZgMvvq3oFazzCra1yk8+xL7cDRgT
	 kKR9PpVDwaQRi41KQixchScMPQYBgb+4IaSXn1b0+gIjbIi5GNDtPz3zrXBr0a3cKdM/d
	 kSF4HzbZMDxhb1j/t6ACXHWqzVccbJVATGFjFzK+0qXoVlamitrguuXfDEOPh8MAnlsPS
	 fhpXe832QPCdKJ9lLCNnm9klCepB3AfwK78ypbaFnEZwx1cF+7OL5FjW3h7Y2eo+2G624
	 abcMvNW2pfIhzFUczns9ZFkYzxNzBNWXqxofCxwhCd5nH3DVL92XjY5PJWWGUlsHB+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649492;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y64lPsAYEQvm0KKdikw2HJnJXBevEb/sKc6TBl0eXUw=;
	b=EJsbrJKNqPxXYKkW4Ov3eR7KhE5hxp4jbIgrKUkVhyfso3vqrEtBdNuVXndOYYS4HRJq
	 AajupoMPQoDA5rY5LsuJR1hl+f7RKSNsH/Ol0UcBmZrifUp5KFxqRd/KIDE+oXOgLcQRS
	 Q+64/49h86/wGvX+RGKN05Khu5LFcGXTcHwDlWMRY6rre3cfivuvVY8Wq7RuXNK52qd79
	 5QJAppxQq14Xa0EIMz2Id0yd6we6YIDM3ez7OXY57nec0Pfm/grfqfdnqXfKUF22hObuQ
	 RFHwVCZHc1wTxnPxgKkHdf8KmUkTisO9VuLi1KSRgK4dGgAwM0viMHT7MNchkaEbyxA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E13601F00A13;
	Mon,  7 Dec 2026 13:18:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649492;
	bh=Y64lPsAYEQvm0KKdikw2HJnJXBevEb/sKc6TBl0eXUw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oiMjpgOo+GED+dXQj03uuOr1jJbFfwM5HoiDqnFbqZLONUKsrhHoNCNxZKgwGTE2Z
	 onH2J/VVge6NjsV53NF8Ui9AUknW9qT3NKuwwE5+NTCaq4Dsb2jGdq+OybTX0IvyWF
	 wPiAarWZZx3i7t1D2Z6GTv6H8+9nfqL1MZiOWl4noOO0Zo66ajEgr/k3YHge5jRXVI
	 kt5oJZqQo3p4fWzpB+RWhoVMxvx9SstfOg2FNCi/zbmR1gCuMJj1057FKmmHLz6fzz
	 5ZlN63h7Qm6cVm3JQF1EkxXkDT3kAXTXOG01mUos72ZlGfhFG76/Kn/nlk9WSt4tqp
	 m4QoXeECSevMA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6D62A50D1E;
	Mon,  7 Dec 2026 13:18:11 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 14:18:08 +0100
Subject: [PATCH v6 1/2] dt-bindings: iio: light: add ams OSRAM TCS3430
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
Message-Id: <20261207-iio-tcs3430-v6-1-85274d6e0baa@gmail.com>
References: <20261207-iio-tcs3430-v6-0-85274d6e0baa@gmail.com>
In-Reply-To: <20261207-iio-tcs3430-v6-0-85274d6e0baa@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Matti Vaittinen <mazziesaccount@gmail.com>, linux-iio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Robert Ijtsma <robertijtsma@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796649490; l=2459;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=q35jOuAaw6WlLoAipasQOy6RMDi0sHCIbOPMW3iKJuI=;
 b=A+nwnAM8lnYUeFacfftzxhDgR/byD1qCPPV+4tpM0NupYZ2Og7Ug3DGj+Khiajkx7xLw3SRsz
 nq3ObvYd7cHB9VUFA9wCsncfBaF08oJhGzwvzXTHkrW93rqGgarkD9G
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
2.56.1


