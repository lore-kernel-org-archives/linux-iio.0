Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198063;
	b=woDdUH/aTkFQvBYNI4IvR5Lu5HHB4W7FIt2N6mTAtKrC+57DgA+IfJpg4auTOr75hIDq
	 vSEN5fY6L3W7tMN2uIlePAAK5o/cFnAePdNq9mwj1ZuBUaKe3ojdApFmEw9mk7kwtB131
	 B0mYgFktylGeG7kbBmgYpyToZp1p3OtRwD18uyw//hacVNA/X4fU44AoCZ9CQS8haUcpB
	 kqd8249LQ6RNRw/rHeWlQc0oKLK5Pp8leLZsffaxSo4vLwec+cOWc5M97ow4xl/wXWt3U
	 jFw1vv7evWXyRBMABnSZkJhaVOxTjFOdeEk+hX7cUJvUsa5188EGs9KaUl09MXh2pPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=XTWE59WOK2ivFhWvtOi3AAvITxQqexYJAQ43z57UXP4=;
	b=CFxqV0SSDxMEICj6eZRXT+RhLB49TgZM8ShCmKyUcP7qMDk3oLO33sa+9VBJGHg5bMqQ
	 KeCRWNAWHJPSkFTBZJQ3PSx+4AQGbXSwLT4P/Bev3WOEX/dl/EkdyKrvaN1ClXC9y7h/Y
	 Sssv89BIL8S8FUK/hQJYYZUE0rqyZDOP1KtbJD4wT+fZFI88yKcT4FI4ievGHeHO/QJyt
	 ffkuoObXEQbl3Sn1+mwodqMPHb1hrww1REgM3pKw5QlNdjw69HNabsyf68Zsm7CljPXLN
	 y4mopXnqzkv2IRHeh1onp6iq83C9JWYHz8vY43WZOfien/CzhbcoMZnw1MFnvIC/sFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="B0Jk9tG/";
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B9B606A32C
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 21:41:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0B9B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B0Jk9tG/
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so2830150a12.1
        for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 13:41:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797198061; x=1797802861; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XTWE59WOK2ivFhWvtOi3AAvITxQqexYJAQ43z57UXP4=;
        b=B0Jk9tG/+1ln8VGyS8UPgWGLYQekqZ3/cHDg/XRrzWb1dX9DE7ezwYC+zp1b6TVEiV
         uLhUZRd7KlCyXHkTozovJiWMdMrLXhKq+LeAGAnEhS+886OKUKSbPh0ppcZkG2pArarM
         XkKHsEdMK3DqZ+kgUKFt9KuYe66aBiGgdbLajAKsFWYSFTswHz4ZZjHml7tMj1xrJBE/
         UjQD1O5ytJtqsv2iVszaRdlDPW+7PhGKKj6dsDYU7Wgn4E8m/na5ZaDJGMf7u++9w3fC
         OazyegjVBI+Za+ClsJWfqu2t7gt+ZvU51TxG5tjlUGb/KdpKjZCAv9mnYfWdM5o+fdWd
         r39g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797198061; x=1797802861;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XTWE59WOK2ivFhWvtOi3AAvITxQqexYJAQ43z57UXP4=;
        b=T0AE/OBG/keU6LFX/p/He5hya3fAg1BY/8tAfcGlAl3sBiAsJ4LKn2iLfuhcyTC8G/
         xXroQR1RTWPA+tVkToJNc7tVFqON/mb1h8HwvIYLhd2Pjznm3XuZ844RfGJ9B42CEPNr
         fKkmg85A6A9F7EgB3Wagm62ZMacCi3NPfWJJ8thguo36Hr1iK4ioQ9v9cgX9Bqs00RJq
         AEL4cExbA+x2oGmH6qU9M+I4NvmcwDuzqDlstNiySNcDl7q4OeXAL5sUIFLAvwfK4snx
         LTl7HHTcQXyCjUdm8dLjCSD9DbKGPFEDUEOzmP7iJWTy02xtkRMtPGtHrWM/rYu3mv80
         d9ew==
X-Gm-Message-State: APuU4Z9om74kQ+gM5FKbp+v0iJdK8prbrs3xh07j7bBjFy43oOM7ogDz
	Yi7H3kBs3qHp/lIE4mfvfIwALNtb3y+C2FAlDP4bQnsI0I6FLx1iCfkP
X-Gm-Gg: AZFdTZf0nbC2WJerwI8e0d3PcVAxTirS+//sNq0KxW4eDz2BqHfxPGwquIjhM2z9uPm
	niflSuK7VpdsQVdw2tG4T4eoV8cABVPOBJXIhfnw055ccpmdbetkmLTTZylqT17kZmzx0cLvbbz
	WEJoH3krErq2vq5NyRWOp66hte6RNmYZqFeIqzAc641zf66GLb9iMbkMoVWvU9y5asTnZYR3N0z
	wSIz4lDQqz0oK8rxrs5eoRKU8nSSF8v2pItxoAAKFaexmmsLT+xnHGGZA2Z8BMsWxYpLfdD43hc
	SMhqGrTgDK1+W38mL+1BNqSAoDogtb4wTVGJllzaCZjKxeOZlFgN2n9h+vEpfKGlTpVu+ex8zM3
	rBtCoFxcESR83jQej0Htf5AXZeq7sEyPULZTqAwn5nG5kIToJIDRIHXhlDCcAF25dkCw1ZDpeXa
	+Lg4jkOgvbH4iXO9gue7itCtUmUqUyNiEkyzNMH6zMRPH51KvblWfbmFZPzTuoYCZVAI36SqjNj
	ir4iG+qwkMesfHsC8AaDp/sDf85jDSPOE3rx8IMupO/3/rLNT8zBUUobcDTTAyj9R1tyJgw0o2O
	LOfLEaCZb+5C+nGQt9GxUamOlrDLMDIkCw==
X-Received: by 2002:a17:906:794c:b0:c52:490d:70e0 with SMTP id a640c23a62f3a-c55edd6a9damr279409766b.37.1797198061117;
        Sun, 13 Dec 2026 13:41:01 -0800 (PST)
Received: from [127.0.1.1] ([195.155.168.196])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d04b794sm1386445a12.8.2026.12.13.13.40.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:40:59 -0800 (PST)
From: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Date: Mon, 14 Dec 2026 00:40:50 +0300
Subject: [PATCH v5 1/2] dt-bindings: iio: proximity: add Imagis ISG5320A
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
Message-Id: <20261214-isg5320a-v5-1-de5c0b012d65@gmail.com>
References: <20261214-isg5320a-v5-0-de5c0b012d65@gmail.com>
In-Reply-To: <20261214-isg5320a-v5-0-de5c0b012d65@gmail.com>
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

