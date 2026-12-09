Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796842538;
	b=FUFdtYBZaYluInFOeyJA3bhkm5lpHaw/OmcW1vY6NIb7i06hbC6XgIrq3yeWsO/o1MsT
	 YQZnjamCNBTbOqI0bo7GLnNGYTO3mWSMZmeBpESTQlod4l1ke2fNySn0mgp03lsrDeb6E
	 tkZAQpDXgyB4S7NroVpU9wgv3YOPGla3X+xyo/cHp/9qUqPOXlgybGyBaHSVQayCXn/vd
	 oS4ApF6lvSCr2P18XstjYMuWwO3kPhVcsMyACFUvqAUenzRBZHBKZpOhMafZnZvUlIQP4
	 kOfHs+L/4uwB+DXZOB+5HhqnzCpAdjF85NhmAL8HhYxeG0RnMJ8zG+sKunobYBv0vww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842538;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y64lPsAYEQvm0KKdikw2HJnJXBevEb/sKc6TBl0eXUw=;
	b=PaZ0GeOU0rd9xM7BvC+boKHSQCbL2d4gNJI6xPu8QSuL05GXrhXACPv0CRFjLCd4F46D
	 Nqo3o61RYeUk8eyYergSOnTDXBwR13YQifjZgMAVUSczjkQPmFhpgdp/hYOhYIdr6ykWW
	 jOvW7NqYUnL9rGy6vM5ny0+WVxCUlG34CqVgklL6QXY5uALvUPSUKXZ8SQVtlYSaKO9X4
	 6eFGeBBq4p5w04Zw+er+93m75sFhK4Bpo2/knVRWV4IDTmcsih1z++e4NHNHvF8rQVlez
	 Jk9pumns4B7t2w9ggUwaqkwHJFpeXmLt4PeNAl3ZqhIv75XOOo0Zr8IemK4rB46bycQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T41RX6ac;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64CAE606A327;
	Wed,  9 Dec 2026 18:55:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T41RX6ac
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796842538;
	b=zZX/OGQQmfgIFiiIcUGW4dghbRLD2rXc0Nd6zdLSplKqaH2G/w+vD5tXkyv/8bJVxECX
	 wlhTKnWBiBWtq2+7IU3CGyikpAusaiypg6WaZDClnnR8XWDzY0hjlgAhofm8QJx/NI0zP
	 faSwRIiaaBDbKhE9boDkabpCEmWiAl2A/pdbflMbkbotZTZI8XGQQFMPDQoXmmDRJv62m
	 apIlZCNO6HixDZmOICdlvYN0xThsxMLNTB1chwkgNunkbMzuqittc7Zpe/h6bK7Pp8Jg0
	 WyE/mS0aBgyUBFtIB9DOlm53x7BzyqbFqF45qbsY1SFMUcJ9sMzBzfyT/EhZltAglog==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796842538;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y64lPsAYEQvm0KKdikw2HJnJXBevEb/sKc6TBl0eXUw=;
	b=MIpeSIfplClmzy3uGoqGpJFs6CGmgprKoT3YPri7XeDDFDrCAmTqr8GppZ19rhNAQ7oO
	 wJJ79iIid/tx8BQdTyG3Ld7uz9wP34fZbmo9so/ooVBnrNL61iWu7YhtmHW0FVka6Lt6Q
	 zlJcAcL96gcwn8JJuT/TlWIHH89GG+nCe31UoGmxv1Q37JottJf1AVfiPwZyqPWHUBTrx
	 HEIk2k9t66Nc41IxluAXa0HV5VDeiIOyV3L3sjRHo2Mjx03a9DckJYijc9grhwTlNVkzx
	 T91phMENVqw5dRR06KDTZrjk7nKEQoy3skHA3FXaOE0xRHDFf7hqmls2zT9FYZM+lZg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 823F91F00A06;
	Wed,  9 Dec 2026 18:55:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842538;
	bh=Y64lPsAYEQvm0KKdikw2HJnJXBevEb/sKc6TBl0eXUw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=T41RX6acT8voOw81ufkG1mOHOFt7U2RmBXXVZ4XidOtwIlIMOKsg85E63mc/nIRy4
	 eVTRt1S25Ry3jSGjHdFuUM57kR8u7cPNlNI5CkqBEZKVZRj/9O8FFA8sBey3LLitqY
	 dOhINN6OJbhEX2TPLgP4wpMpSu7EoByHS4FjCUjax4tOeyo+DQGWzRk7M4vbeHaIFG
	 1tjtVPbbFb3/aXl3YjVP/nPUmxg+WWJ0foTSj5WnCklKYRPcadQ69+NjqLZhGYHchP
	 mV48dwMm99x3JgAtUKGJx3qws+wnBcq9ON3AHLGsAc7eyPANXG4mSCPqxUxXelg+NP
	 6V81KQBJ/QL6A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 10BFB51B08;
	Wed,  9 Dec 2026 18:55:37 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 19:52:41 +0100
Subject: [PATCH v7 1/2] dt-bindings: iio: light: add ams OSRAM TCS3430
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
Message-Id: <20261209-iio-tcs3430-v7-1-f38e5faac109@gmail.com>
References: <20261209-iio-tcs3430-v7-0-f38e5faac109@gmail.com>
In-Reply-To: <20261209-iio-tcs3430-v7-0-f38e5faac109@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Matti Vaittinen <mazziesaccount@gmail.com>, linux-iio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796842536; l=2459;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=q35jOuAaw6WlLoAipasQOy6RMDi0sHCIbOPMW3iKJuI=;
 b=QorRO/u6SXGHgM+cbWzy3vDb085OBJk2uN8PlwGN/TWyoEmv677srgsQ3u6xLNv+SQVCjXlI7
 js8OqV7QZAWCLuyWZ3k74U+GDDMEf8ES7ykjrXPyKuDRtckRoI1dgIC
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


