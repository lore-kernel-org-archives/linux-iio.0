Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798435396;
	b=HLNS5/9yz08fN7GMUnWpWAfRU/wHbZ3b3xRcWBPecTEDkcGFWnJMtDb+Xd4P/NYId7kn
	 X370fQ/5Y0Bv7BAiTrQwWm7f6vE0lDn5rch5dvDAzLCfy4scsClyVp2HTsMQcwJoYyp9/
	 s4y+Dp5NzSQF9wZA/OvKVHUq9Ais9Ka+SeXayFSAuOWHHjnfbCsB+CHiG3xHTo31SLH0N
	 fwiOF44nekWSBEZrSE6a31fZ19203SabhR5x1Z5LlR87e3vEKzJKTOHrmC7xNuB6kRhS7
	 jssJnf3129laBtQKdiKAYe28QjWAgg8tJLqhN9zhEfXtq7jIu8dcdUWrApx1id6RfCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798435396;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Yfb8fc269aAHPRoq4DDbdvGtlLL69BxtBbtb4k23VVU=;
	b=XY2do5KH3WCTzfUf/mfn8cc+0XA6KkNZZGgU6E+HBnHJL4+DylJMOQ4E1Vp0G/0/swUn
	 vepLK49jwfnGgC2UVfv/ae0Wi4H9h/XQfDIZAPWGPxeWypF0lz+HZTDogIZCuegb1p7gp
	 NpczZfak4l//B2TEK7NGJkIeenn01dObkVrTYR5J28Lbw3q5/b9GJCi6Taylf470V1abZ
	 KF9I2vZyzdm6ZsUSEmOdIevWI+sfoj8tYCnQSG07I1P1bl+q6bZJ7mombyK71PjIC5feu
	 +8L7gKUh9SnN8jQKEiuqOIklqMIqzcQZXapIhR5PyEidbRA0LKj98lHxGeJM/z8Dx2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="vdQC7u/7";
	arc=none smtp.remote-ip=95.215.58.171
Received: from out-171.mta1.migadu.com (out-171.mta1.migadu.com [95.215.58.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B9F3606A682
	for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 05:23:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B9F3606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vdQC7u/7
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=wVd6+kV4/plDQqjIpaNoRC/EQYwszpt5B/VlhtlnvlY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798435393; v=1; x=1799040193;
 b=vdQC7u/7Uw4Oq3/0dycoBcoqxCRBG90EB9/wU8g8hTctjd+8PzRx1ix7ZkyEPKQmVsGgE0z8
 QhqCtDEpCELM7moRykut+uAGpc8FUAkLiHFxOF6Amnxos7zNbN3sPMVUS3KkO/ODkfL3SZ8Yrnj
 9EYlSf+qt2V5RCVz5CHRPhUA=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e023e707460565b5;
	Mon, 28 Dec 2026 05:23:13 +0000
X-Mizu-Trace-ID: e023e707460565b5
X-Migadu-Flow: FLOW_OUT
Date: Mon, 28 Dec 2026 05:23:08 +0000
From: Akhilesh Patil <akhilesh.patil@linux.dev>
To: jic23@kernel.org, andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org,
	joshua.crofts1@gmail.com, u.kleine-koenig@baylibre.com,
	siratul.islam@linux.dev, maxwell@maxwelld.cc
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, akhileshpatilvnit@gmail.com,
	akhilesh@ee.iitb.ac.in
Subject: [PATCH v6 1/2] dt-bindings: iio: chemical: Add aosong acd10
Message-ID: <da0b28ef023c6b69af95af0b7cb7f8bf45734017.1798434146.git.akhilesh.patil@linux.dev>
References: <cover.1798434146.git.akhilesh.patil@linux.dev>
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
In-Reply-To: <cover.1798434146.git.akhilesh.patil@linux.dev>

Add bindings for acd10 CO2 sensor. This sensor has UART serial interface
with 1200 baudrate and can measure CO2 concentrations in the range of 400
to 5000 ppm.

Signed-off-by: Akhilesh Patil <akhilesh.patil@linux.dev>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 .../bindings/iio/chemical/aosong,acd10.yaml   | 37 +++++++++++++++++++
 MAINTAINERS                                   |  5 +++
 2 files changed, 42 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml

diff --git a/Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml b/Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
new file mode 100644
index 000000000000..ae80ef1ee3c8
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
@@ -0,0 +1,37 @@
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
+  It provides serial interface over UART communication with fixed baud rate
+  of 1200.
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
index e8f06145fb54..831f503f06f6 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1837,6 +1837,11 @@ L:	linux-sound@vger.kernel.org
 S:	Maintained
 F:	sound/aoa/
 
+AOSONG ACD10 CARBON DIOXIDE SENSOR DRIVER
+M:	Akhilesh Patil <akhilesh.patil@linux.dev>
+S:	Maintained
+F:	Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
+
 APEX EMBEDDED SYSTEMS STX104 IIO DRIVER
 M:	William Breathitt Gray <wbg@kernel.org>
 L:	linux-iio@vger.kernel.org
-- 
2.47.3

