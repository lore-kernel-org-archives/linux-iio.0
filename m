Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537724;
	b=zDLHHf1UxdoqBqULdsuYSUihudVdkzhxaq7FLcw7F7FSH7hlE1Z19grwjggTpuAalGjN
	 lpcZjlHg68l6RVAaVmGiqKCIF8IngmovfSQOi/KVzqiT64YLclMLooJCl44khjBnOv/lr
	 89enANEvkOgtOfU2fF1oqH0/GxfFedNYyZvfgKsL8tZYLyZu8R/fvdEMCAP5hvE4PRZyJ
	 10CdEQ2pXwkNoiItYf8+ieTbjIBTkx+Mt4zA7YPrp87Hs0cJT13e38cH/BRUPTF48Y7B/
	 B+ITW7+PvrpeGvlKitcn9oNB0IdwbCQJ0e7Jjg1DfJGHITV1X8Og6yEjjn6EWvobQhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W7eyx/TMXTOlRuxd8mQgPbjYwmYYZth6JGtZsabVx7Q=;
	b=q9BAy9lBz40ujMcdKHxVMj/ROU3rRCeIKHUaG2ieTBBWv3oe+xdBlho5c8u6Wzs13c3N
	 LF6YPMt3yBXjX8/dQ2c3/ZUzyv2T0pu2lLrt61HOyjzJNHCmMVDWRNoIlRH7W+teDpFzF
	 4gr+Td0wjYf5PPSDN0/cJMfwEIrJBsgvmWRDZMlSvTYH4bIiCuXNI4UztD4Qko8J7fG9x
	 CUbxFzp3KWRizKqlCYTTVZLUv06GkC1XcRvJM6K2NTaHn1Iion7TwHarpZYhGhtsH/UMt
	 Dy7ko4x2TX66klkJ2sSbTy1VZ6oxdJqZ4K8rhl2unclr2oVBdkbvzpLUEGjasytOY1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tewcey6Z;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD4D0606A330
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 09:48:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD4D0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tewcey6Z
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d60183f9so4744918c88.1
        for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 01:48:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798537723; x=1799142523; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W7eyx/TMXTOlRuxd8mQgPbjYwmYYZth6JGtZsabVx7Q=;
        b=Tewcey6ZykZ2R3/QJoQO7MdTQRxGm2aKamQymc+LwIe/QTB1Tr8etz3PBwwXL1R76d
         ++jpqmUg+ugsbNAReIxrp6oUDrx89L2gKNqeGRLRE1SxH/Q5RT/pbCt4aPTJZN9A4cuN
         FKxVzW41D7ARUyPTqQv0sVD/7KDu5mpxmgTHccKIG9HNLVMthPscXqVMvTw7tWtpZsjO
         e8sx/MsVAeH+auURXttWLl+HKgs+AWmn9n7TuyE/sLMPFta6BpJywb0sj6PxXMVdEhfC
         eUTn7dSwakL02MoKbCyPL7E20TUktKWXTxuuzyaCir9LGuumh0musfg2cc4O3QQJK37p
         Cj5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537723; x=1799142523;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W7eyx/TMXTOlRuxd8mQgPbjYwmYYZth6JGtZsabVx7Q=;
        b=vo2A4OzCph1f5TD5eBR1KbHpHBubUYpPwRyP0NoenoPNVAdMh91B2g0wy/Fgb1PiuS
         +6r9tSnaihdLabMAed36J5dn3SxrvdBBHVYeYAWL/u8r0VTT/ANT0ufKuN64W7iaIgYt
         AlzYC8MfWZ8ydsHTSrCJ4iXRV/+Zk7aIAql0Bymuj9iqmgbddy5i3OeLVxfpZ+JW1nTA
         jkjlahmqOIisUcGStNOJKE26zylha6g1VR1W7o6SBiRAQTeqY6q2z74ihchGVDAty4Fx
         ONiNbBaj1Zl18zwRcTBP3DYjbMY6ZMs9pcK8nvnIMFDTxPqmcPsXf91HLj1uPw2XdHOf
         N3UQ==
X-Forwarded-Encrypted: i=1; AL+hErHmEU1ZwW5Vv6VEDixXx592fCZRJyJnjyq8zINRC+XmOlGvjnJ0mkf/bEaFGc/+d2sDpVtM8cfcWSM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH45RZOxbmbvI3pzVmwrs69qmhW+KSwBtu2dFZeGUCSP8N4NtPC
	al00DMCqStn0MA7PFHV0pQr8fWsrbjXp6rr00MHmzsAE1iPP8rkmQ7pe
X-Gm-Gg: AZFdTZcdrwLecNssbaMNYWMkgWAiKDX9D7eq/EjIGnfkgImj6FcdTAIeN0wNsqWMCeY
	na5mvQpRPVpirwUCtu5eP5jYXVHiRoMN8EB7ul8zWB2xwAG6/19D2NNgqcbfujMxZIF6KmESejS
	o050vMJomewuPdj+h9ql87kb6hlyt2tLBPrBqtk3GnLWnd8VjF38hjknhdnnJsdl2dLzMv0O1sv
	eNJIJ+EpVPi/eIcwCZ5Uet+ecyswwPFQythfROPXs7ShbGRO4lzKULUbTh3t6G1UsI2M0x4JmyX
	8Es8Udfkn1uhkGZBgWsB5/iP3dY2FINyws1+AvzLXUouynWQRfaru4VP+CWJxZywg3/8v9b12sv
	ZThuPsp9NETRULv/lVDmt/IQZLqTUQPZjbbGBsJtdm77cgh6kdV/oiROasXGCBZev6vasR/2qCZ
	va07TXFtEqL5T7wVGwAF4zR7ZdCDPPgr3amT1usi7qq2NFLllm/WxQaEEbDA5/jJkE3eWOxearl
	RZS++KU6pwyZ/bqo/NqAKgtwF5TuufiyupaySPDA2+LbSUuFh10iEo7T00Rt/qPoMFpxLpsfmjU
	ZBahmiL1Gbwh/0Bku5JOD79IQqK+Az1ghcesOwgnTeb5sYTWh5w7ybHwfhlefTHCeZOiRyfwI/C
	kGkBPM/oYsx0xQeiA/hZjQw==
X-Received: by 2002:a05:701a:6954:20b0:1c4:eeca:e052 with SMTP id a92af1059eb24-1c9b76f9530mr22189049c88.8.1798537722744;
        Tue, 29 Dec 2026 01:48:42 -0800 (PST)
Received: from not-op-Victus-by-HP-Gaming-Laptop-15-fb3xxx ([2409:40d2:54:87a2:b8ce:da1f:a9b0:f8c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm102560134c88.11.2026.12.29.01.48.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:48:42 -0800 (PST)
From: Akshat Chandra <notmissinge@gmail.com>
To: jic23@kernel.org,
	linux-iio@vger.kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	Akshat Chandra <notmissinge@gmail.com>
Subject: [PATCH v3 1/3] dt-bindings: iio: chemical: Add Sensirion SGP41
Date: Tue, 29 Dec 2026 15:17:54 +0530
Message-ID: <20261229094756.105166-2-notmissinge@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229094756.105166-1-notmissinge@gmail.com>
References: <20261229094756.105166-1-notmissinge@gmail.com>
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

Add a Device Tree binding for the Sensirion SGP41 VOC and NOx gas
sensor. Document its compatible string, I2C address, optional VDD
supply, and an example node.

Signed-off-by: Akshat Chandra <notmissinge@gmail.com>
---
 .../iio/chemical/sensirion,sgp41.yaml         | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/iio/chemical/sensirion,sgp41.yaml

diff --git a/Documentation/devicetree/bindings/iio/chemical/sensirion,sgp41.yaml b/Documentation/devicetree/bindings/iio/chemical/sensirion,sgp41.yaml
new file mode 100644
index 000000000000..ce1ee75ca566
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/chemical/sensirion,sgp41.yaml
@@ -0,0 +1,48 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/chemical/sensirion,sgp41.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Sensirion SGP41 VOC and NOx gas sensor
+
+maintainers:
+  - Akshat Chandra <notmissinge@gmail.com>
+
+description:
+  Sensirion SGP41 indoor air quality sensor measuring raw VOC and NOx
+  signals over I2C.
+
+  The VDD and VDDH pins must be connected to the same power supply.
+
+  Datasheet: https://sensirion.com/products/catalog/SGP41
+
+properties:
+  compatible:
+    const: sensirion,sgp41
+
+  reg:
+    maxItems: 1
+
+  vdd-supply:
+    description: Supply voltage for the sensor.
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        gas-sensor@59 {
+            compatible = "sensirion,sgp41";
+            reg = <0x59>;
+            vdd-supply = <&vdd>;
+        };
+    };
+...
-- 
2.53.0

