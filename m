Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796585466;
	b=F2qYds6aD3GXwffC2AGCDs7uRDXUMomhBv01g/GC6gf71J8WMNzAeUWDlEmzXiINf8Dd
	 EOVoYToOlupD3G/EwwA7avWwFAftiBCoAChNT7nXEI52RgjmjQPBegZGxlM3m7ltrB1ph
	 kcB0BlIe8cv2IV9aJMUVt+U/c+8JhlfuSMIy5puTX8/t9D/iCbwR5Wpm+o0XQ8uZICgCg
	 zifhY2/z2Vwho29KEoYOoZAG4tvn41d+R/gemWvQpk4VOxuHVBZJuosBnPrFKrnQrY0+n
	 3y9YXa0qoyB0sRTEOKSNVar8JGKeGOInrKVzHG6TBEkBalaUlBysKdQ8uWVZEIOA+tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585466;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y64lPsAYEQvm0KKdikw2HJnJXBevEb/sKc6TBl0eXUw=;
	b=jspLADaWvtmyGHb3LXwOd7iVAnnIUPk8qcMqQaGp6T7xkAVroAaDl25+yzMtNv6dXSf5
	 YAp90dELPfxRTiWHTra+DFmcQKvSIrAYklhwKgBYXLmJC2/jrotV1P3MclOCUhUA0wcpb
	 U3+Mh7s6qMM7LeDiOBeocXRJfT3gF9ftpTOsZYIDdbTsY9gsytUMuHYeAAlqlrG4KK2QJ
	 nICnd7u+svHmx+xUs4QqsSSJAHwrmldI9eUO48V1xfT4hSBR8r6hQTyd0r1Q5g7vmEWLW
	 smafNuyrD7b2ZeJuofZ1r5xU18uHdy1trWHcymTUbDvse8lUEVPPxfgklX0wE4flVBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kA3QQ0YQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C15606A336;
	Sun,  6 Dec 2026 19:31:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kA3QQ0YQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796585465;
	b=oRIU+PLcY66kjXYbA8GfnG8WTdhoPdtcR3AwMw6id0rJzcoful/onTavAeSH82i5IuNn
	 dGYaex4fkpqKNX+M2v+m+q0LFNjo1cB5aZgjn/MO1mpejVDtLiFLlS1FiyjwulrLx1jg6
	 Rz7VF1XwsH/c63Hpfm4KYopNcAdH4SUULhYwmq4RvEwa9wh8B/+BAX+44MnAJ9Kde1efs
	 VcSGH3TSMSrnIYPpy8ZKxD9/bkMx7TxHVm3WxFHz/M+WbnI58o+S6ha3+pHs1XYJT4MXr
	 l9SW65gKsuPocuKRp9jOo6EL3/rAWeJ8Ussm9imwUPhG0YUbyzl+kZTlZQ/gpUI0fbw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796585465;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y64lPsAYEQvm0KKdikw2HJnJXBevEb/sKc6TBl0eXUw=;
	b=A8AmWSHH6ooUvzxwHJSqFi0jqKctYxEQJ26Q0h4b1BHeM5uK47/Hpvhe0BHawzVyHwSF
	 GJ1izOMmd9wuXrwH/yZPjJeNUzW+GHoBsME5TtnzcGIFbZxCi5zw+nszW8xAeS05iO46F
	 6rjOBGrvoAzmb4UqTC/IFJWYLbFrWg+GOFW2l2/1olWdJAPXYb+uP3mKV0O6g77lMi21K
	 dEvv5uzdfDlLuFWtM0jVGAmLYbAw2idEDMjJjJizVUUEX8//7OdpGudA/Ueswt+uTOTll
	 ALfvOUZVNTlG5Kmr8huGWYFog3+0UPJ8OVS3V62jzgB8+ewZNz0bseDrcTseZjZMoXQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E06881F00A14;
	Sun,  6 Dec 2026 19:31:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585465;
	bh=Y64lPsAYEQvm0KKdikw2HJnJXBevEb/sKc6TBl0eXUw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kA3QQ0YQP55rYkUSbdTnGDk53xeySUHAhJ0CIhslEcfqfhoUeN/SYrudEdcYlvpb2
	 qlO8uCGeOreD1hnBbJqcaCKlmDhQcxURK8ha8oAVvsx2CL14FNtbt+eUNqZE5Me95r
	 by0u0WIZMgbiqGK7aGaeRyRtsnUt1X1SAw4JfKYsFu1B+EVm9g6oBy9PcvsVE946RF
	 1+mf2kiPv+HzN5BxuGkGcxHipC6QuWhWCgd7IInnpC0Y1zoJZa8aDuZ21tqTvbth5U
	 qt4wpjufB+LUS42tFfFWGRevS7U3bKItRYrT5v4xRGlrroxSSQf/WRaqf8h83WlXQ8
	 5dJ/BJc939AJg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 75F50508C2;
	Sun,  6 Dec 2026 19:31:04 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 20:31:02 +0100
Subject: [PATCH v5 1/2] dt-bindings: iio: light: add ams OSRAM TCS3430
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
Message-Id: <20261206-iio-tcs3430-v5-1-2b7a3318913a@gmail.com>
References: <20261206-iio-tcs3430-v5-0-2b7a3318913a@gmail.com>
In-Reply-To: <20261206-iio-tcs3430-v5-0-2b7a3318913a@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796585463; l=2459;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=q35jOuAaw6WlLoAipasQOy6RMDi0sHCIbOPMW3iKJuI=;
 b=tb/BLcfV11af58pqDCf8SjbU6ZQ36kqcVckRWEgkGD8Cr4Zl1wFx9BQFp4MX1+NSuBDTr2wRQ
 +Fp54diLrVbDQapdR8XlXwCbdALJWitM0AtaCTryIyhznxB5JZ+gQyu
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


