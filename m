Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962361;
	b=UngUjsCAYw7YoXM9Nafcg2o9F6h+0YMiwm+pJYFcmkOuUe+79aQnXUKa7/OsAeRUwUMT
	 VmQWrhXzIUlKogO1hFK4GXUR4JXPuyhwu24wrKbrIVv0afrkiEoWnKPTkwYC31DHvOZXs
	 gIJvfemITISzE8E91+dsT2QTO92LlpXP78fxmEBRkzC+h+CU8UmJZ8fy/dioVLYmoqEW1
	 DNcziJ2VMhJVzYjyhY9zuoMviS+85cJgN5UfRVp8UZw2G+LcDPIRWskJJuxp9lmiz1VLX
	 GzeW/R5OfHX3qbbu8t9FQbv6fRlakHfVpqCN379OjjVNNn/LeZtB/Wtr0jQ6I9y6lDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962361;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MpwOjC9SSUz6ZrSgQQ5i3lvfuhIiIUK1VzUQV5iV+cc=;
	b=kkIFtSM/1pqYnIN16Vfh7nxjYVxRFSWucAPx2B3dHIVn8Pl0lFlfiXEDfxudwPzu2kLy
	 NnRvC6L9noNTSHnoUgbXHQFE4ypmZ0K+oR5bF5rWFEg/zvPPR0FTR6Oftzlrlxngqjc0H
	 EpJOFemvT+wRn7mydM17wBQuFj5LrPFw7CTIDEheyL3ASWk0g8nrTB8GLIUiL4UBr/j2R
	 dXO0Gu0m6so49TpfuBP0S7Mvk8gHa8ZaJSsq0Fnx71lNjam2G11MxLPHxyNh5XKYHIhra
	 PxUiSJDpZK6r7CU6nMRk1i0dqAu74IMVQ9y4WEzqFIFWfRF/YXET7vnjcc7G+Gq8z9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X5lHPbR+;
	arc=none smtp.remote-ip=91.218.175.15
Received: from mta0.migadu.com (out-15.mta0.migadu.com [91.218.175.15])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22E1A606A685
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 04:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22E1A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X5lHPbR+
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PTXvNexmXR2LULLL6kn29zqAoFHmhdB3a5Hn+zHr4p4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796962359; v=1; x=1797567159;
 b=X5lHPbR+QR3hj77SrCi3Gc6x93jyLXgRaTOeBeWh94uiIN/ptYKSftTrVJlGOtAMjUR+LfPd
 Bg6hmtvM3NHegzgRMDlyjflZ+X8ReVq1IA91EzvZ/nOPr0Vg+FWqNGdBfJJ0Xs4rXfXjX8BTU7f
 A5/GEWFP+qX6VK7hSPEdrENs=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c1ef477e848f9c91;
	Fri, 11 Dec 2026 04:12:39 +0000
X-Mizu-Trace-ID: c1ef477e848f9c91
X-Migadu-Flow: FLOW_OUT
Date: Fri, 11 Dec 2026 04:12:31 +0000
From: Akhilesh Patil <akhilesh.patil@linux.dev>
To: jic23@kernel.org, andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org,
	joshua.crofts1@gmail.com, siratul.islam@linux.dev,
	maxwell@maxwelld.cc, u.kleine-koenig@baylibre.com
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, akhileshpatilvnit@gmail.com,
	akhilesh@ee.iitb.ac.in
Subject: [PATCH v3 1/2] dt-bindings: iio: chemical: Add aosong acd10
Message-ID: <aacf4b0bcbf9aa91dc6b7348dead329503052c6b.1796958812.git.akhilesh.patil@linux.dev>
References: <cover.1796958811.git.akhilesh.patil@linux.dev>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1796958811.git.akhilesh.patil@linux.dev>

Add bindings for acd10 CO2 sensor. This sensor has UART serial interface
with 1200 baudrate and can measure CO2 concentrations in the range of 400
to 5000 ppm.

Signed-off-by: Akhilesh Patil <akhilesh.patil@linux.dev>
---
 .../bindings/iio/chemical/aosong,acd10.yaml   | 36 +++++++++++++++++++
 MAINTAINERS                                   |  6 ++++
 2 files changed, 42 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml

diff --git a/Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml b/Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
new file mode 100644
index 000000000000..fd7b762cbb0d
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
@@ -0,0 +1,36 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/chemical/aosong,acd10.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: aosong acd10 carbon dioxide sensor
+
+maintainers:
+  - Akhilesh Patil <akhilesh.patil@linux.dev>
+
+description:
+  aosong acd10 is NDIR CO2 sensor with measurement range of 400 to 5000 ppm.
+  It provides serial interface over UART communication with fixed baud rate of 1200.
+
+properties:
+  compatible:
+    const: aosong,acd10
+
+  vcc-supply: true
+
+required:
+  - compatible
+  - vcc-supply
+
+additionalProperties: false
+
+examples:
+  - |
+    serial {
+        co2-sensor {
+            compatible = "aosong,acd10";
+            vcc-supply = <&vcc_5v0>;
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index e8f06145fb54..18da72d2064b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3743,6 +3743,12 @@ S:	Supported
 W:	http://www.akm.com/
 F:	drivers/iio/magnetometer/ak8974.c
 
+AOSONG ACD10 CARBON DIOXIDE SENSOR DRIVER
+M:	Akhilesh Patil <akhilesh.patil@linux.dev>
+L:	linux-iio@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
+
 AOSONG AGS02MA TVOC SENSOR DRIVER
 M:	Anshul Dalal <anshulusr@gmail.com>
 L:	linux-iio@vger.kernel.org
-- 
2.47.3

