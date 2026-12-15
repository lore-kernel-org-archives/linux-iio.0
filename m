Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349468;
	b=0bT6mC2XIZxzXfASYxEdHKP4YoIGFK4dy91RoiFrOPmHaWl00mxPFvYpyJHf9Bh0k0cv
	 1LcjTfdnX4OQnXH1OGuMtpyCFuIJwBc/PDx3LtGdpSYUoMmuQk95NCnWVrLAtm2cSa4z6
	 9tyyANevFdGvctT58aXg2tV0zq5ZZJgI10r+LnpMGgQT2mAEMhZeHz85duahwVeZvw3t8
	 LfmAFyAg9pbpzGP3zADkzcwF368EhqfRnSB8RG6TPzc7vy/jneu1PixiflScHe7N4feCv
	 T8GlCaSDOk9qXEVnpTzN77bwFa9sMEf1Kh+Ey93Kxj6kdE6KiKSrzcU6EsESd/hA/zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/86KGqokVkEGRJAuuu5IiW3937vHIjXg3saVH/lG5tk=;
	b=XeAW4QNCxTusjhfUu5p1edW+0bKTDrrytQ57ZCkyQ6e2QFZW2ZoROa5QiFIXhW7BiQkx
	 km5vwceiSHcpWcKWfDdkjG3rPXy4EgXdlBRhorYM2DZwaVYUCRAhZOQEqodrhaHSSIXpa
	 yWB03ifO2hsmBqEW7ok5kDpznSUZptnnq4XFvbJBBWZgaITRzG8h8YzrADBBq04NKsPBP
	 3N4wZnhqz9O6qsnMLmO/t0kiLaSiSEMQgn1UyjtsnEJIarmF+RkZUpTUTF6vDEk/RcVv1
	 /2gDPLmm2F7kVC+5G+TDOZLKnYUqcyU1epaFhHRSApgcu7a3yBuImBj3kVx2XwBPcXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=x2pUXhm4;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B0B5606A690
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 15:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B0B5606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=x2pUXhm4
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c4d28f75d62so137311166b.0
        for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 07:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349467; x=1797954267; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/86KGqokVkEGRJAuuu5IiW3937vHIjXg3saVH/lG5tk=;
        b=x2pUXhm4k4lB/nYB8OZVPGXzDPAd7e10uNjcb5ecrtKNUDi2xK1kHwSmLiU5uTY+3p
         DPLIsS5WJ1/4eVWzvHLRtl/wbHrvaGI8LfXB/ur1pVT9OeAs94Y8sGAJLnd6aWp8POpp
         gn0XsCf0pS8LaH9o4NEv22Tc4iO6rS9iu4SnIw0/EkAUgzGtc8ITU94n7MMf0NM2XDl4
         VEXIcy2vdjxidlF6AbxVnAq4BkMVWGYUX3zOcI2FbbO4bN/7bEvPu6g4oq+7dnuFa8Fb
         pLvmXAQWPtTVgiC6J6udT0bkJ+RAVzv16HGapsbEbqihMLsAJnrtYNLfR058sbAsVTTf
         1v+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349467; x=1797954267;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/86KGqokVkEGRJAuuu5IiW3937vHIjXg3saVH/lG5tk=;
        b=uOUMewgxdoVlVvROQgunC0BszN+771lVlLj7YREVUI07HlFEdIX7iq9yL20u+yZYsE
         znLd/qWXS2teL+MbXEyq6m7TQfIIw8GeNf+flwOAi0Qsh84Fsy0rWZvYCS06/8j6Is6v
         Wt8zgIyPpP9QarQVhjpX+7SUyRrr43asGHN3n3vFFJPa1tX4k/RMr9wmTqpfd6aGdx8z
         30eT7SCZufVnnc+xU1dyc0ssTSw4I5PAJdKj1JjQyxNwHarv1nbR7auHty8x2OxAd2VW
         XQPKPmWN3fz0+OJ5jmcaLn61tJLYbCHBjboJ+mpjtfKnvZsEnj1J3KCaaeRXyAU4BLFH
         byuA==
X-Forwarded-Encrypted: i=1; AL+hErEMncWUaErF6OdKCU8Bv3JhiETUzax0Kp711FO5TXAiXFC8OkjIlfe1mMO53O4O4yY2Jh48t4h6HOo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDLwmPaZxKPryn/r7rmR5y0xb8wUSZ+0Vc+qx5AHjOgQng6Ml5
	mSYKpA8eCpCbJtE9mPl2FF3Nec0mGyqXqhXvyp7VUZhgGIsffz+ZfU3WzFA68bnUDCE=
X-Gm-Gg: AZFdTZd3KHXSG9Ri8Ob3jYtY7hZemFp4J+rMYsJ9vFzqQgXudWVtBxekZLCO7Ou/gRE
	+OzLbck3D6XUsMgzQiPWEjv7VkDJNXTzVflSKKEcvwcvUPbVvhAErOqlkELsE1RuiosXC4Sg7Ov
	Vj/bxxMEZ1DbmIMnICcmzVupw0SvY5PwNgcftYSpGjbArkq4zD60BNyds3MY6b9D4ZSf6eNNzVa
	zeFTUpA+t6ZC8UYz5sgx+y+vrf8VEh6AQ8rl9aJtqK654s0eRmsKvx8gg7j2oLbr7SIW3G+VvHD
	k6DrRRxYOUislehEqF1n0vSnf+H0CsUlTTAfFnx+BaHTnb+HDpaHoikd9v8mc0TDVAUBNv95llE
	kvMpEDFiIbBgQV29/vnC1MKNSKBmd6PLfwUztbhwewo3HIixdnag6co8lItSwjUd5budpGLlzy0
	L1jBkCOUgSjBK8ju5A/W2Me0rs3LAj0QfZFAYCwckkw3BOxyWWuzYRwdlNiZCCCTPfvJn9q4vhy
	K9xuviIolGfKQHiZhe4E8SP8XABRpqukXGHC5MO5XTsl/kguIeuwT1G401fenz3/wYWDijSE+KI
	qw7TYc5YTaXbuqMid6WYjBje0F2s4XorV15qyyjoZFiumiE1p12xcUsLEDziZRRfpaj/HWarSNW
	le502TB8Hv4CUULGT4AMMtPDqdGqXb97DL8QPkbQ=
X-Received: by 2002:a17:907:2d29:b0:c2e:317e:d711 with SMTP id a640c23a62f3a-c55f3971ba4mr768620966b.27.1797349466858;
        Tue, 15 Dec 2026 07:44:26 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:26 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:13 +0000
Subject: [PATCH 03/11] dt-bindings: mfd: samsung,s2mpg10-pmic: Add meter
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
Message-Id: <20261215-s2mpg1x-odpm-v1-3-4e28d6b77caf@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
In-Reply-To: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

The Samsung S2MPG10 PMIC includes a power meter, covered by the
samsung,s2mpg10-meter binding.

Add the power-monitor child node and extend the example.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../bindings/mfd/samsung,s2mpg10-pmic.yaml         | 29 ++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml b/Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml
index 0ea1a440b983..7c1815c64063 100644
--- a/Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml
@@ -30,6 +30,16 @@ properties:
   interrupts:
     maxItems: 1
 
+  power-monitor:
+    type: object
+    $ref: /schemas/iio/adc/samsung,s2mpg10-meter.yaml
+    description:
+      Child node describing the power meter.
+
+    properties:
+      compatible:
+        const: samsung,s2mpg10-meter
+
   regulators:
     type: object
     $ref: /schemas/regulator/samsung,s2mpg10-regulator.yaml
@@ -76,6 +86,7 @@ additionalProperties: false
 examples:
   - |
     #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/iio/adc/samsung,s2mpg10-meter.h>
     #include <dt-bindings/interrupt-controller/irq.h>
     #include <dt-bindings/regulator/samsung,s2mpg10-regulator.h>
 
@@ -95,6 +106,24 @@ examples:
             clock-output-names = "rtc32k_ap", "peri32k1", "peri32k2";
         };
 
+        power-monitor {
+            compatible = "samsung,s2mpg10-meter";
+            #address-cells = <1>;
+            #size-cells = <0>;
+            #io-channel-cells = <2>;
+
+            channel@2 {
+                reg = <S2MPG10_METER_EXT2>;
+                label = "vsys_pwr_modem";
+                shunt-resistor-micro-ohms = <5000>;
+            };
+
+            channel@b {
+                reg = <S2MPG10_METER_BUCK8>;
+                label = "vdd_mif";
+            };
+        };
+
         regulators {
             buck8m {
                 regulator-name = "vdd_mif";

-- 
2.56.1.987.g2ec0ab4260-goog

