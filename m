Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797514364;
	b=Bq8yqjLQe9LtRqdssYpj9JCyUyp6hpBzsWScl++SRdrJXrVpoSCaSDq7tvt1Nx1/9Z2U
	 Xz8/lXjs9Fr9Xil8I/OCVqrKndKeOrHUYsZldNS/efZonnkAKameus9y2wZX5W47+0zFI
	 6l/qnYdfMrs10OogXJoBzb2GeRii9TCe5zcbuPZR0QrHs4Okl3HhKq8OK2E7uMaFoYSZw
	 L3Rgn8VvCXwxfuUTzEYHIX/bst3lEknzGwdia9e5aRT3Oy4efdLzZB2LBJTnoe+R+6FNY
	 HFezaxikQU7D7Z7uTyw5efzcdUAMS0hxY06d9XEl/SZHh2j9K0VXI+xepBSUm49/Zgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514364;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eZ6wr9iB27L6D2nj9e2YhhQbSjSeJpJDgKzKw8xCUN8=;
	b=zIRgF+a9qWGKTiu6jF5ohu7DHju3z1V1IwSFxW+oYEdT2g/BznUwA+r1wr6+tkVG2fnk
	 wtWt4Sgzrqu2eiJT6GXWLmSUOCCaxc1D/l8y1kRvA2QUmV5Htr1LNnHguDkPHmE0dEFfA
	 BFfOg5GG8irETgDQ9U/teCAc257AZMr2fO6zLErd5Xc8Tw6Oy1gcjdRjio37gHeqiFU29
	 Of5PKG3gOox3P9MNlQN9MjWRcNOmhcHuA3PTQ90ApyUN/LzamzLfCclkWNal7UAuAC3HE
	 dsbpWFlgbXvJ+I5qP0u7pgAaZKEMvez1dcdObV2Yo8ftgh1ypxYOzUgeiOUTUyrYtQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fhAa6M0c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 992F2606A331;
	Thu, 17 Dec 2026 13:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fhAa6M0c
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797514364;
	b=LFB+y88FDR/asBteS2DXaDKmwvdh805xgjCpssMX9WO5NDrhDGTcXhaqM7y0er70rrJf
	 CIIEYPZjX8jc6h8YBIUTcEbI7wa1+Px8QD9Oetz2mrtIbZQmCO6AJGJlq7N1D5m65XUOe
	 j9yOtW/Dt8U0OXzWkfNnSzExWcUVztKehOEwQoQxhDlrFONvdJYsLp6TBXn176l7Kse74
	 zJCdpG1KuJZp/Zxyn/jIVXJbfY1lg7Z/7YDDEWrsGC0MUciy29T+H0Nmm/948eYO5dK1/
	 u6ybxvxRXsyGhAd8woKQ4ik4EMQphzjy0mAII78/MjTTxFtW6KTKRIMpnZ8JYve744A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514364;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eZ6wr9iB27L6D2nj9e2YhhQbSjSeJpJDgKzKw8xCUN8=;
	b=DM9n5gp18ytoby/zgRrPBhejSt4m6xgpcK5WTIAfCD+Ikgg7MnuqJxPf2JsSC4k+k0aY
	 ngK53KksOZmqPJDiNZykjxLowBrn84DsjURfdgkxjAhiFhw3C8al4VBdp43wrtNh0wqCG
	 FMrYtvUa4/RDLcx9Vp5I31Zyg1gB5NyVou2LfJIwAAnN9GJGZhQJBaqTb1ImfqHuf93KR
	 vTXsp26OEB/82Fehv2wy0iL9nSbvQRw5/DTwmltSGpox5eBkQSl3xyUlcaCtVvSdzZKkk
	 lb2Ok/tkgeGNkMUIdFKJlsn0U4RwtVdX8EwISEJOcrGPbCsUTSDORWnWvErZgK/PYDw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B93221F01565;
	Thu, 17 Dec 2026 13:32:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514364;
	bh=eZ6wr9iB27L6D2nj9e2YhhQbSjSeJpJDgKzKw8xCUN8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fhAa6M0cxfPkaNIDybByhcB52M2t54Zan0gyWdbO9ftDCeFX3JVu3+YM2e7m/PjNK
	 KlYyORHx1Px6d+iK4QiCI+hQyqLdlCVoGbaegMMCVqRufeB+qG+FkZrdHftdJts/6R
	 mqMmm5Qh/9jN53wrDU0oxrEHRqoY3+4oe9qXVIQYjelcHIwtq/oA4PSNe4vlb3Pjgh
	 mHMM3n0OIIm6dI2QK7iHzqyMTGJx8Sm2J22BRN4yb2UahXb0bvJ3vH6RFr9chM10pN
	 EaoTpYjb/mH2Ubpq7Yilgs8gPTjMKWgKmX3pmIZKmxztmPlCBE/MhButpVpzvlHR2M
	 29T3oj1OTuTXQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4B33954CBE;
	Thu, 17 Dec 2026 13:32:43 +0000 (UTC)
From: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Date: Thu, 17 Dec 2026 15:30:59 +0200
Subject: [PATCH 2/4] dt-bindings: iio: accel: kionix,kx022a: add KX120-1089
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
Message-Id: <20261217-6768-kx022-v1-2-490d0ccd4c57@protonmail.com>
References: <20261217-6768-kx022-v1-0-490d0ccd4c57@protonmail.com>
In-Reply-To: <20261217-6768-kx022-v1-0-490d0ccd4c57@protonmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matti Vaittinen <mazziesaccount@gmail.com>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 Roman Vivchar <rva333@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797514361; l=1915;
 i=rva333@protonmail.com; s=20260510; h=from:subject:message-id;
 bh=NDyzDRpYMNCrX82eK+uRLuC++wR2lwuNuSvGtfyIVsk=;
 b=ipBSTQJkbYMfkW9nsapKZWeeyKgRVNWoYtzafrZXpkkl4HOV9Fkvzqoc7QS0KWkD5nm2aA6dO
 K2E0efarro4DKwZINZbDbL0u1Vbg1I+h5p5HBAtmGoIXTVdp0+O901O
X-Developer-Key: i=rva333@protonmail.com; a=ed25519;
 pk=zww/nWjBGoQ4POXCG0BV6fx2iuXK6jx77rsKPA5YK5Y=
X-Endpoint-Received: by B4 Relay for rva333@protonmail.com/20260510 with
 auth_id=777
X-Original-From: Roman Vivchar <rva333@protonmail.com>
Reply-To: rva333@protonmail.com
Content-Transfer-Encoding: 7bit

From: Roman Vivchar <rva333@protonmail.com>

KX120-1089 is an accelerometer supporting +/- 2G, 4G and 8G ranges with
2048-byte FIFO, found in smartphones such as Realme C3. Add compatible
string for it.

Signed-off-by: Roman Vivchar <rva333@protonmail.com>
---
 .../devicetree/bindings/iio/accel/kionix,kx022a.yaml          | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/iio/accel/kionix,kx022a.yaml b/Documentation/devicetree/bindings/iio/accel/kionix,kx022a.yaml
index 2e2b516c9e5f..76c191cda2d8 100644
--- a/Documentation/devicetree/bindings/iio/accel/kionix,kx022a.yaml
+++ b/Documentation/devicetree/bindings/iio/accel/kionix,kx022a.yaml
@@ -4,22 +4,23 @@
 $id: http://devicetree.org/schemas/iio/accel/kionix,kx022a.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: ROHM/Kionix KX022A, KX132/134-1211 and KX132/134ACR-LBZ Accelerometers
+title: ROHM/Kionix KX022A, KX120-1089, KX132/134-1211 and KX132/134ACR-LBZ Accelerometers
 
 maintainers:
   - Matti Vaittinen <mazziesaccount@gmail.com>
 
 description: |
   KX022A, KX132ACR-LBZ and KX132-1211 are 3-axis accelerometers supporting
-  +/- 2G, 4G, 8G and 16G ranges. The KX134ACR-LBZ and KX134-1211 support
-  +/- 8G, 16G, 32G and 64G. All the sensors also have variable output
-  data-rates and a hardware-fifo buffering. These accelerometers can be
-  accessed either via I2C or SPI.
+  +/- 2G, 4G, 8G and 16G ranges. The KX120-1089 supports +/- 2G, 4G and 8G,
+  while KX134ACR-LBZ and KX134-1211 support +/- 8G, 16G, 32G and 64G. All the
+  sensors also have variable output data-rates and a hardware-fifo buffering.
+  These accelerometers can be accessed either via I2C or SPI.
 
 properties:
   compatible:
     enum:
       - kionix,kx022a
+      - kionix,kx120-1089
       - kionix,kx132-1211
       - kionix,kx134-1211
       - rohm,kx132acr-lbz

-- 
2.56.1


