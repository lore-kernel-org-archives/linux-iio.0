Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798772914;
	b=RRe5y9rx8exNQRHJzL0od1+y5nH1rEv/QkHFdn6pHGdqWRmgRT4iWyyvgaU6KDXjxfDI
	 g4j/LHyfSx1Gd7DZjhihrd7+oW13vnHydaOvP6gz1gwYxY9x9sfHcRYAcJKbInYiau2S0
	 ywGow6i6o71Bwvu0GiyadlFk0wKmUMdF+acSkKiZ8ZpYBxa6rhVDqRN6b85KU838qD5L/
	 MKHKv32ftSkT4/PwdgjcxDIYCous0bazaw/ZbIz17ldQsouN7z4A5ifC8uTQobcKZr9i+
	 MzyGRARf37X3rD4GjZ2p+dA/VaIrJbnLFa6dC0Xb+p2YItr1ZnLtcAxtCxKxAZLzIuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798772914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=XTWE59WOK2ivFhWvtOi3AAvITxQqexYJAQ43z57UXP4=;
	b=xMJ3W71RiIKeockDA49oBRmTFdvQTml4fhYxnDFyXYF/DLRigfQQoz8CbH7l9CsBySwx
	 AukxPhsuwPwM49AEX5kPfydZPO99f8110Pm6v7C58pplQqw/v0ESxH2FCCLmREAt9e3Ib
	 sYLVIvmwEch4ASQup7RkA64KDbj012aDMQaTZ02FkhXNuUY2mlIz/6MW/jBQD+AhVZ/KQ
	 2D8GqSdoDSi/mzZwfbNG6AgEmbz599i2I7yAhgkxAz6/wUrN7CxVFOzM7RolrjytS7JaK
	 7HJx/nTsJV15MyIHpIQ4lnwr2uv/lxuTacvJmgXCcLTgPFFsxSOWjCsP+49YSM1w/8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jRtkm2Tr;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6078A606A31F
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 03:08:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6078A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jRtkm2Tr
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6d27e65e629so13514463a12.0
        for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 19:08:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798772912; x=1799377712; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XTWE59WOK2ivFhWvtOi3AAvITxQqexYJAQ43z57UXP4=;
        b=jRtkm2Tr3F3nrhxFYsfcmK+FMy36Es+Tcp1yY8k7bo3UdRIHDWkbBrkorYnW+9p7Ww
         t0yG7T2hs7PUJL8ay2Ya6YSRnfzs9wR2olONTUB267GGOQlk7fCmULO7vnEVesxOpot3
         d6UxDGBHhp+7Y6WQ4x0i5dMISODK7W1bN7nPiWtckTkNNvIyrAptaphsBKEmaXrBmXYj
         pn0cOYSUPCkEm3idZEozxX/YhaLRqnUWDnMbn04UWpxjgsf9aNUAw0Yjuw3e1oxib6Lg
         WthDGDPZFDHm9+wGvM1l9HLliyJirGAxyj3nU2EgdgkbWepqIF29r8QtUDdDfelkMo1e
         413g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798772912; x=1799377712;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XTWE59WOK2ivFhWvtOi3AAvITxQqexYJAQ43z57UXP4=;
        b=1BbykC6qSxezDbylLVLC5y1/JAZL7jDW6Vdx35s0zFWfJTCj6olJDgtm/7Umtgysay
         BGzO/WIpBpl+hfnFYDlws295QaQENvvzY60WfhnseR+wXQz6S1L9Hl4Ax71UNttuzolf
         1aK3HWSgCPsEdoQuad+PLq1ubw3Alu0nNtilhZ1sVKGKRfxDaoWLCW2BI3yL+pmKkY90
         6Lmm1QUzyopF/6++cl71Z1hhCfZmmIu5OtNFKGYxaKbWh4A+lft7ycQZgL4gPm4ReEvD
         tqXvtj9mUWMDYEPgcEFAsPDimCJirq9UXMiyqxYlngsIXffNuOwUJfmG1gAiw7eSg/Eq
         ZETQ==
X-Gm-Message-State: AB4q+uFFLe1vdZ+MbWpLMBJtCJJyWMi8ZUqJ1HdXRTQLOahhV3tiCn3E
	6NqNnV6R0GENCYhN0gU0rlAENLY6i0++LqpYG9va14VQ9VkEIX0jPZxI
X-Gm-Gg: AZFdTZcOqtzrEepcrhcKqY6SHbPn/Wi8DGwUhIoLCv72CGQpcSeH2BkRvoTAbKrIyJ1
	80ENpvoWnbNpiEFeQ22BoXjWUZxlY/JDHOp+aBEqiWcpRw05oPWeWwjchgzWQqsm3sLBdbLE7D5
	6IgeZoXM6LUOopSMJwxXVo/4IhTMc2DeT0VF5ifSmaK79EnXQo4HVSylQA7lzoyXsfk8XSWQPZe
	+A8pSPxwIwVBmqTFFZ5/6q0KB6HLwmG1N8ZBvw0oMi1haUMlMluTNSz7B14tcUPhjeppRu1JvrJ
	f1O3oXMLbbNTjvOcN7REYxbyp4yunVOggNSGyx3Z7Elnm9rgUJnHqRU6XpmxmHx01rbYI7EGqd8
	K4zCAK+GCeMhVq35rOwm6aR5pKJKl63XVdaJEe5cvd0AiEFCxGtMrT/IM4BcPv9d7lismYDdsj2
	MxoJc4tVQb/0opmrsfaR4iZQ4gdx2MWqqnQ3FhQ/lNinD1TsXO2fTTOlKaCQxTF7EgJmQDUKTK0
	sc7XSpQA1S/TCpRvNfZFJf3FKjpKT4pW3Osada5cFRN4YQtbVq1gGWWhpKcFwAnYK2m7buUZnfa
	a4kzY/E5MboyHz9cjaKM4Ch4D2ERc06WEvk696Dawc3LwcLFOMBJyuE=
X-Received: by 2002:a05:6402:42c2:b0:6d6:47d9:40fb with SMTP id 4fb4d7f45d1cf-6d647d9435amr12626420a12.38.1798772912447;
        Thu, 31 Dec 2026 19:08:32 -0800 (PST)
Received: from [127.0.1.1] ([195.155.170.199])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d36e358512sm8866636a12.13.2026.12.31.19.08.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 19:08:30 -0800 (PST)
From: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Date: Fri, 01 Jan 2027 06:08:23 +0300
Subject: [PATCH v6 1/2] dt-bindings: iio: proximity: add Imagis ISG5320A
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
Message-Id: <20270101-isg5320a-v6-1-1b6733222110@gmail.com>
References: <20270101-isg5320a-v6-0-1b6733222110@gmail.com>
In-Reply-To: <20270101-isg5320a-v6-0-1b6733222110@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 Joshua Crofts <crofts@kernel.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
X-Mailer: b4 0.16.0

Add a binding for the Imagis ISG5320A capacitive SAR/grip proximity
sensor (I2C), as fitted on the Samsung Galaxy XCover5.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Adil Hüsrev Tepe <tadilhusrev@gmail.com>
---
v4:
- vdd-supply is now required; the chip does not work unpowered. On the
  XCover5 it is a PMIC LDO.
- Krzysztof's Reviewed-by on v3 is dropped because of this change.
- The example uses IRQ_TYPE_EDGE_FALLING: the chip pulls INT low on an
  event and releases it when IRQSRC is read, and the vendor kernel
  requests the interrupt as a falling edge.
- The example no longer sets wakeup-source. The property stays allowed
  as hardware description (the vendor kernel uses the INT line as a
  wake-up interrupt); the driver has no wakeup support yet.
- Drop the sentence about the phone from the description (Sashiko AI
  on v1).
---
 .../bindings/iio/proximity/imagis,isg5320a.yaml    | 54 ++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/proximity/imagis,isg5320a.yaml b/Documentation/devicetree/bindings/iio/proximity/imagis,isg5320a.yaml
new file mode 100644
index 00000000000..4671557ba58
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/proximity/imagis,isg5320a.yaml
@@ -0,0 +1,54 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/proximity/imagis,isg5320a.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Imagis ISG5320A SAR proximity (grip) sensor
+
+maintainers:
+  - Adil Hüsrev Tepe <tadilhusrev@gmail.com>
+
+description:
+  Imagis ISG5320A capacitive SAR/grip proximity sensor, connected over I2C.
+
+properties:
+  compatible:
+    const: imagis,isg5320a
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+    description: active-low data-ready / proximity interrupt
+
+  vdd-supply: true
+
+  wakeup-source: true
+
+required:
+  - compatible
+  - reg
+  - interrupts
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
+        proximity@28 {
+            compatible = "imagis,isg5320a";
+            reg = <0x28>;
+            interrupt-parent = <&gpa2>;
+            interrupts = <0 IRQ_TYPE_EDGE_FALLING>;
+            vdd-supply = <&grip_vdd>;
+        };
+    };
+...

-- 
2.53.0

