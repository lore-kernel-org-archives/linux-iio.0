Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798728356;
	b=GdhtrplaUW5miCTrrQuA6due5fL4yzrh1m+ScXfZXgDA6BYS6ZgOl4yGVggHF2qG4oJL
	 EJJNgMLVNwscu67MGmVf3VdEHF5xfuz6748EeISK8b7UFr1zKrBCcVOhMr8YO1bKvbSex
	 oDAmATHfcS4RuKSDF79ZhKonN68foCwU7dVDMpLXxy5TDY0pcFHKLk0nJ3/o/ygRqg6ki
	 5dnf0v35rZETypkTfWW6wsqBcGrKPI+Buik48RwQG+kJ6dcHRwuLfKYVVCI6MEBaM8ie7
	 jjTqcgVgLX9neFYg9dB3lRy4l0Sr7sDzzU1avS5wzqrqoGdRurQ2P35hPhEtj2+jgFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728356;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S5n/wy9Fe8JOL2Yjo+6WYu32uLGSx7uub6r6G3glAPw=;
	b=k1gdY2qPQVa7AzbMDbHnQW2Yo73ZQMuKn+kQ343unwoPvGUHHPRqGZgOjhDc26/bBb2J
	 a7OZlxawQEFz1Zsda+9ptmAxsBhwUpVeJ+bWLJx37HLAuKaGaciA8lTkfDpiCcNPIfJwx
	 zTMK/EwE+j6RvT9nKbwF06VwxZfTs0+aL0DTCC7EPmpuk+WQGNr3MhkFCG8zJ+VkTyH2K
	 /Hk1yoLxxe8FzAmZ9YLkerpl8N3UV/a1yap6wGrNAJPcutMZLF98dgN5hwOidHCEhaQzk
	 h1M1FBQplpCTO4oWnpk7LYmF9tL7OiUjedTsZBOdWpSeLR2SIv6Ftk0n2JhcUe1kYvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R27gCltI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C7D0606A683;
	Thu, 31 Dec 2026 14:45:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R27gCltI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798728355;
	b=ZNtYKxoZFcuLycFPzmyhFq/shiik2AokCIoCUiwt/E2HiSzoqQvGv4J8bOwn96Ay85o7
	 QDcRrIU125CkwYGEVA93NyoZXykau7sTyzgeoOKYT17TW+XImpMQl0pXV2wecceUzhCoU
	 /gBzWuQ386ncUdbAAM9SIumkpnwCESGVFGkza8GH3r4aOSoPSxqqydrcwdvSm+iRo6FDU
	 QCcYHJJoVQVyMf+dHwwOkOjJExpKiQz9OW7aFyHintTll3xowecQbbmTT54tySW8BSTyk
	 a4534QMFLUrdAYj6BR0WX5gR21vnJo7Ru1BkWPhT4WdSIL9w7Ww5teS03h/pF4dXmgw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798728355;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S5n/wy9Fe8JOL2Yjo+6WYu32uLGSx7uub6r6G3glAPw=;
	b=gDcRVhrnPhQHehJhFlmDUNQIjRbtimNXkxNBkaRGBb+/qT6HbpAhfeX9cjB2a/+OCE/p
	 ixIg3I2UL5rTzkNoAZu3u4sRR/0qpxcMcEsnzJLr+dWDSoBXbHiOcLKACQleksTQYnG2b
	 f4YbiuKbE6aJ/wJ8BJaiMrY0xsXLAhEu5REETN3pagcVbzazTWiCZ2IoTn+yJNtFS4C20
	 jw372epzX0GvCuyTIYJFhbAxxQTZu1OMxMlOj5hQClHniOmF3JdBbKPcMEGcIMKGfY0tN
	 nGJ43uRJ9bWdeovU7dkHiKX5ZNtIpclk9QtERnfcjc5aMKH4bKzwjY5K0RV1J6qLW1w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3D3BB1F000DB;
	Thu, 31 Dec 2026 14:45:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798728355;
	bh=S5n/wy9Fe8JOL2Yjo+6WYu32uLGSx7uub6r6G3glAPw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=R27gCltIfCV5dLg/y47mYTrds2c6T2AA/VIlk9ZBQmFhxqZ+PplLP4B3AN7qyd4WI
	 tFMlmyg9MWHIQWo2N64DTtJ6xosuq8L228K+fm/AKNKIB2NPv0tWsb3Gz2xSIq4SiF
	 GNxMXUKpUvkqYQON7YkwC4FUG9ZUcC1C2O+BXlejJ5PRq2UYaOwIVJZ9M39SZsV+MU
	 neCjuUltPL92BleznALW6gWnzvojCLjGDVkZzKw1utJL7pP0Rq/UjPfuYYpbEX3Swc
	 qFL/YGBuzGzf7Iso8m+e0nY6RD74qBeBphrP9mbxQ70nieXFJ458CCKj+zHBMAghdt
	 eMqHQTX49in+w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B870758EC3;
	Thu, 31 Dec 2026 14:45:54 +0000 (UTC)
From: Bruce Tsao via B4 Relay <devnull+bruce.tsao.analog.com@kernel.org>
Date: Thu, 31 Dec 2026 22:45:37 +0800
Subject: [PATCH v3 1/9] dt-bindings: iio: dac: adi,ad5758: add the supplies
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
Message-Id: <20261231-ad5413-upstream-v3-1-cdb880ce3280@analog.com>
References: <20261231-ad5413-upstream-v3-0-cdb880ce3280@analog.com>
In-Reply-To: <20261231-ad5413-upstream-v3-0-cdb880ce3280@analog.com>
To: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux@analog.com, linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Bruce Tsao <bruce.tsao@analog.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798728353; l=2845;
 i=bruce.tsao@analog.com; s=20261017; h=from:subject:message-id;
 bh=aPSlDlKCX17XslBfUYVIH2Lo21K3La+IIMzyCS3kJPo=;
 b=cWRjL31ZHdBE8JyI+iOWcuYaODFoHNQiNfXxM2M0V2hCD+s/npzvi3Rrb6S9KqDOGOr+Iy3Hk
 NYTEQFrgTaWBQWsuMznTqVvH7F85M+dq9nQiO6VFbFpJ66aqQbAK4Ly
X-Developer-Key: i=bruce.tsao@analog.com; a=ed25519;
 pk=dT7qI1i91oYvnYmY2ljmdZ0ZQoCZIzrQ8hnsyjuBedg=
X-Endpoint-Received: by B4 Relay for bruce.tsao@analog.com/20261017 with
 auth_id=1215
X-Original-From: Bruce Tsao <bruce.tsao@analog.com>
Reply-To: bruce.tsao@analog.com
Content-Transfer-Encoding: 7bit

From: Bruce Tsao <bruce.tsao@analog.com>

The AD5758 has four supply pins, AVDD1, AVDD2, AVSS and VLOGIC, but
the binding describes none of them. Add them.

AVDD1, AVDD2 and VLOGIC are needed for the device to work. AVDD2 may
share the supply of AVDD1, and VLOGIC may be driven by the VLDO
output. AVSS can be tied to AGND only for a unipolar current output;
the data sheet gives a negative maximum for a unipolar voltage output
and the bipolar ranges need a negative AVSS. Require avss-supply for
the voltage output and for the current ranges whose lower limit is not
0 or 4000 uA.

Devicetrees that do not describe the supplies now get a warning from
dtbs_check. I found no users in the tree.

Signed-off-by: Bruce Tsao <bruce.tsao@analog.com>
---
 .../devicetree/bindings/iio/dac/adi,ad5758.yaml    | 39 ++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml b/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml
index a0f2649129e0..a9b040ac3dee 100644
--- a/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml
+++ b/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml
@@ -18,6 +18,20 @@ properties:
 
   spi-cpha: true
 
+  avdd1-supply:
+    description: Positive analog supply on the AVDD1 pin.
+
+  avdd2-supply:
+    description: Positive low voltage analog supply on the AVDD2 pin.
+
+  avss-supply:
+    description:
+      Negative analog supply on the AVSS pin. Optional only for unipolar
+      current output, where AVSS may be tied to AGND.
+
+  vlogic-supply:
+    description: Digital supply on the VLOGIC pin.
+
   adi,dc-dc-mode:
     $ref: /schemas/types.yaml#/definitions/uint32
     enum: [1, 2, 3]
@@ -97,6 +111,9 @@ required:
   - reg
   - spi-cpha
   - adi,dc-dc-mode
+  - avdd1-supply
+  - avdd2-supply
+  - vlogic-supply
 
 allOf:
   - $ref: /schemas/spi/spi-peripheral-props.yaml#
@@ -114,6 +131,24 @@ allOf:
         adi,range-microamp: false
       required:
         - adi,range-microvolt
+  - if:
+      anyOf:
+        - properties:
+            adi,dc-dc-mode:
+              const: 2
+          required:
+            - adi,dc-dc-mode
+        - properties:
+            adi,range-microamp:
+              items:
+                - not:
+                    enum: [0, 4000]
+                - {}
+          required:
+            - adi,range-microamp
+    then:
+      required:
+        - avss-supply
 
 unevaluatedProperties: false
 
@@ -128,6 +163,10 @@ examples:
             reg = <0>;
             spi-max-frequency = <1000000>;
             spi-cpha;
+            avdd1-supply = <&avdd1>;
+            avdd2-supply = <&avdd2>;
+            avss-supply = <&avss>;
+            vlogic-supply = <&vlogic>;
 
             reset-gpios = <&gpio 22 0>;
 

-- 
2.53.0


