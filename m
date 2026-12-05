Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441749;
	b=enWxJVWBWfQz4QivjQuIUu2GTWlxUZnX9UHVuXKX/jON5d/D44Yvw5ZNEiwP9q9Iejj6
	 cukcOAKZCVuSvoxI1Cd8IPED/oL2OzHjvNfIyoeLOMsieh2+817YpHm+074GWQA0XKcvp
	 Lds5ZGptfxYMJ0Uoi0cn8GinemewS+LYAzAAWlrE8VrpFLKCtkkygmHVbgd6NxOWH5tvM
	 sZ9Oe0roouu6OZj2m+CAzFz+X6TDqOskvw9l9nhN63UbFL6+ZV1nRVv/ARpPCi7HZzUER
	 NUtxK2PER4z1d4gKpFmiUEbfduK/zZ2Y2vSmQ25n7F6dCd5OMHRcx1sWq9WtcTQ1W+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=qY0/PZZQfi9/4XkkuqusHb3N1mrZ4ZpcLQk87Yz42kI=;
	b=47O0bOS+o17Rj4PaInmj6k1+QUCuotN7zWKxpXd4s8TiL5ycWYv6v7YKW7S0ecfsutvQ
	 cGa+k9tmbLg7doXw5gnJ7p0Fb/byD6LRnVx3P4meFch+Pa9g9RiPopoYjstyPrlVBiiVb
	 JSy6NbsW/bivWGxVG2/84PYNYmfCIPvGWHg8QT6d83xqD0i3hlgeWSDRcY5K9FZ2/deUP
	 voamcZJ0Ih2BWKMrCvJPGEiP26P/3kuVtcWE3NHEf/cJZGFyD5PYVFfrDb9/cvMKgd203
	 fCKFhAjgcw67meLzRVuaJ1uNdwMHwDWKk0VdQGxFlpGJmrPtLp8SMZY4RyCOv5onaQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GvaMmNAZ;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57187606A336
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 03:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57187606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GvaMmNAZ
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c523a954b36so239391566b.3
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 19:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796441748; x=1797046548; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qY0/PZZQfi9/4XkkuqusHb3N1mrZ4ZpcLQk87Yz42kI=;
        b=GvaMmNAZDS9pKPoBeLS0VwlUnesSeDHEASzmzPuP1NY++qyzP257UAFfzIaH7x/+PL
         v81PnlC7DaF0g0felDLBsIqfNAeJOBynEK0JELLQbRiv9MvS36k1FB6RmpZxxKCXhjtf
         fcl4uYL/soLuTRPLon3QnGRxFeW8DZWm2+PgOjplgXgFaZFYbOEstaQtRoYueWoegj2X
         ctEZ2SQOF2o0eXdnDcEgxWzhl6bf5U0/ELFS+7XYBwAKiTu2ZrBc4XyFekvdEQ/xkKwi
         fxGUFm2MVTyPuhYzzLnDNJqRu7RsXmdYHPhvAWetfqkINsFMIRsOFmSQuY21pWJvU8WF
         nDzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441748; x=1797046548;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qY0/PZZQfi9/4XkkuqusHb3N1mrZ4ZpcLQk87Yz42kI=;
        b=m0syfJRa4sgTK2YVBCDBC8i8CtjKpavGZD0dwHkf5rEkMBidU0CXrDQhbEO7ONK9F9
         1E4VdtamSFlq3BdkcxlOMDiAdbDuZXx2PM66V/T8y+q0rt6gPGiikmlM4UtCmtNfSqwQ
         xqN9Lz9mZjiVwvKWA6FZVysofGfjhL7bWhpoKB35D7jj2OVZRirJxorbkRHXvNzvgrXp
         ndC6T9v14vPIb4hbXWAftN2hBPSh+Ln2k4cf5InvYOCGf3mCG32PV89tUbowfA2qzCwA
         ZTUlzO3XsV4JkaX6U8KZXZBCkaIh+MO/GfceCDmrZOT0bicaHdtpZ8wKipyL9Av7p5mB
         n27Q==
X-Gm-Message-State: APuU4Z/DL19hSYa2lr2XfbVcwDAwoaxHG4WuchyrSQ1ZyD32Pj5TTeQq
	Ab+K7P9lVFDnEVABiWO/qvap3YXD47fg/xB7v3kghx74PK3WtX+ZVCkX
X-Gm-Gg: AZFdTZejKYsEs68Z2+B5LYEC8ldm2gPksVwlMs7ehvK+WHXd+I5kI+7IJnuCEchaO/d
	UgZ5M2aclvzHXK9hsM0znNrqGdDMWgL/OiBJEhtyhkr2SMJGP9oLa9hfeLRs6qsbQ3uY4hzNCgE
	KKs+YzhVWiFOxn+JZhokZeCRMY9F7P5xDBHewEsjpia+69KgOvb9/S2phdhaklLi6pFGV6yY2UL
	7D2GRWfxcW9gwBX/vKoDxYr2fqAzFJWBbABvPVnRrywiUAiZQ5uaEwNhI8lc0UEp+yzZgKfPoiR
	1aHHon01Wl8t5KIQu6Ytl4HgK0Emi2KMiqnxuKbAA3J6ZK0n2EfSsHKJ1pYgDvsZlIu6cWH5NqJ
	xK2LdayAuC1MSdzAYmHpaQCMH3nRlvyRdEabBsDUuqad7WBxg3Hw+DklfeTjrY/2vGrQprwX43l
	kHVMvJ2NtbOCQqwdtjP+92WsocNgm+1WyIbIATuYPwlmLVCO5QRfLxrbxnhBoBHkf1KXPsKsTlG
	yO9Sob0/nRTH0B/vxFPl1FTlBBo7NDeUWH2YKpVOfHIFbmLcPUcO5fKGFKRDIQiie067qXMqSP7
	bWRLTbTmby48qX1T2qxVvUY9oZrWae2aVw==
X-Received: by 2002:a17:907:60c9:b0:c50:564b:c63 with SMTP id a640c23a62f3a-c5261ecb86dmr276839866b.6.1796441747720;
        Fri, 04 Dec 2026 19:35:47 -0800 (PST)
Received: from [127.0.1.1] ([195.155.168.196])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b7568sm199708566b.2.2026.12.04.19.35.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:35:47 -0800 (PST)
From: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Date: Sat, 05 Dec 2026 06:35:40 +0300
Subject: [PATCH v4 1/2] dt-bindings: iio: proximity: add Imagis ISG5320A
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
Message-Id: <20261205-isg5320a-v4-1-a9bb8573c064@gmail.com>
References: <20261205-isg5320a-v4-0-a9bb8573c064@gmail.com>
In-Reply-To: <20261205-isg5320a-v4-0-a9bb8573c064@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 Joshua Crofts <crofts@kernel.org>, 
 =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
X-Mailer: b4 0.16.0

Add a binding for the Imagis ISG5320A capacitive SAR/grip proximity
sensor (I2C), as fitted on the Samsung Galaxy XCover5.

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

