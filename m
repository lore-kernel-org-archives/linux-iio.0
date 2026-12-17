Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797481768;
	b=jB7UqelzbN3Kn/CGAHE26kzePX3dCIqwDLTQ+oZCmVdWYVjRcGxHIy0QimP1V2fKHRW1
	 njbM8GUd0BIXoAeHFz0Q5C4tN+EHgoXuMEeO+zI8mPzqu2ZkhASvTbKXUNw54CxB674JP
	 PpCjiVjVr4PQIh9iuGc6y08KaIYH0LJUI8s5mGj904mp5Z30F3a6HczvX1T+6fU1xk2z2
	 kWQ2tEtWOk/2pAt45NHW9Ce8jiCNwF8QyvyjRje7gHi5eNQgxzU3nWSvQrbds0O++AowL
	 ZwMJb1I6X1klJDX9bf/BYu2rPXaNCDyBgxBYA+SeJAodgS6zsE6OozmMViMigT6pLaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797481768;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZL7bax4bUckBskAyCiNSd5nbVAlE7q0I8dAyhXIpJbA=;
	b=hMXnyQPKhppZoUuFpqd/M3ny8oGpXtIBFiMp0aFLjtlMbb0JOLFVeY4o/wkesW/bU5I+
	 clFSEV75qyCM1tERQ2js+uNELLR04bpKsE9OqwTDSLXt1uIe5TV2cgNTWQZ4EPZg2A+Og
	 r5kIyhI/cY99KVAiwQjwdISIuUT22K3aYm12/0uO93dKYDi4yvm6gsMLuRNJT0JY0eMC3
	 Ky+/0qwOkCIgWajpzEA5zn23oINhcaVTrGcSzhSvOWjH3LdGE022hcFeuAlyrg8H/0hlJ
	 rujkXIcs1fqENV7GEjNd1J8CMpx0slw28A/dVSKt6Zv8EyiKNEeKSUAV3vwBKPV2KSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QKA+Xvi2;
	arc=none smtp.remote-ip=91.218.175.51
Received: from mta0.migadu.com (out-51.mta0.migadu.com [91.218.175.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897F4606A320
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 04:29:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 897F4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QKA+Xvi2
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=srLFlQAIz9LqrxsYAwaAw1U6yXNIjyK1ngAiUf0d4UM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797481765; v=1; x=1798086565;
 b=QKA+Xvi2a983FLocT0SgAAmKto8V0AFWaS1m/u50LjtiKCX4v8eKoWGfZSMnYywFSr19Tiv7
 Rrs0wiFN7O9Uk9XyT1UvRSsLV5f2Sz6e4BKKax/pKcLh8JGYMcQvv7rzA7UP9n/GYtxOHJXoaDQ
 ufQsS0IbeStxzSpxAt++ECeo=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9aa643b78ecba85d;
	Thu, 17 Dec 2026 04:29:25 +0000
X-Mizu-Trace-ID: 9aa643b78ecba85d
X-Migadu-Flow: FLOW_OUT
Date: Thu, 17 Dec 2026 04:29:10 +0000
From: Akhilesh Patil <akhilesh.patil@linux.dev>
To: jic23@kernel.org, andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org,
	joshua.crofts1@gmail.com, siratul.islam@linux.dev,
	maxwell@maxwelld.cc, u.kleine-koenig@baylibre.com
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, akhileshpatilvnit@gmail.com,
	akhilesh@ee.iitb.ac.in
Subject: [PATCH v4 1/2] dt-bindings: iio: chemical: Add aosong acd10
Message-ID: <7a740caba51bce5a6015d679829b993fe5ed047c.1797475662.git.akhilesh.patil@linux.dev>
References: <cover.1797475662.git.akhilesh.patil@linux.dev>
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
In-Reply-To: <cover.1797475662.git.akhilesh.patil@linux.dev>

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
index e8f06145fb54..3c8018002a72 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3743,6 +3743,11 @@ S:	Supported
 W:	http://www.akm.com/
 F:	drivers/iio/magnetometer/ak8974.c
 
+AOSONG ACD10 CARBON DIOXIDE SENSOR DRIVER
+M:	Akhilesh Patil <akhilesh.patil@linux.dev>
+S:	Maintained
+F:	Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
+
 AOSONG AGS02MA TVOC SENSOR DRIVER
 M:	Anshul Dalal <anshulusr@gmail.com>
 L:	linux-iio@vger.kernel.org
-- 
2.47.3

