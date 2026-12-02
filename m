Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218741;
	b=kIgadyipW4hDDpchku0mkGJpSMFbW/d/q7DQ/yCmbpjJNL0YfReJ2qDbV5MO+IG4dJJY
	 mrQjCN5A5H89H3wAKYalkOiigl0fExPgg6/xCSvNZExxpzwwIA+6g/G/PJ0d+9OVQIBQE
	 Ps7HeRGlwhud4tNwplqq0H6ppYQGdTv1FaIc+VxTTonsqigjItwqBSp+QaEyaqZeyGeXx
	 2tGzwD6SRNkLNC8FIPDSWYKFjXraf5+9aqRcu1g0nXf8ugpz5JF4XPftvGStFH64UMV6n
	 CqJ01E2OMGTjNWh2gd61xjl5Cj4hV2Mn1e9/shFFOZb5QHj2i5cESMO8qzhyOVrJsvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218741;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=vzeew23gWpP4scNLKg3Hu26S3WHrDBEhynqXZAodOqA=;
	b=yGZR23xolypd4HaYGpffuZRlleiP87mJK29oMY+zi+0vLcNRl9zX23T3kJhK5ri4+8q/
	 Dxwj6VMVGcYavJcRoHE9AjYVzkGhuDVNg4kuhYVkMGzRZdnVRnY9NhQ1p+us0qFZK5uOG
	 n7RcJ4oef+HinleMJBcx5y8/nhwr5hpwTcXWuuTvbRVV5y7CC69/RfaBFz2vqxoRsoRDu
	 yuj+96Vl4dMq5PAhWSLMRNj0yFzHvBbIXySPiLOgN9PmdKeaJlxoO0zV0t/0WRUoJRii9
	 cOh2cY/GpRhMiWjcn+T1FDkyZHG8fY43UebzKOaw0p3iAgFjuQsmKK6RpG6xbEpy/KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SUzYIElz;
	arc=none smtp.remote-ip=91.218.175.112
Received: from mta0.migadu.com (out-112.mta0.migadu.com [91.218.175.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FFFD606A33A
	for <linux-iio@vger.kernel.org>; Wed,  2 Dec 2026 13:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FFFD606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SUzYIElz
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=UmeqaZo6lfXJ/EEOW5DSy/5e3XPzlogdk3neuHMTWUg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796218738; v=1; x=1796823538;
 b=SUzYIElzpsTolPybPtUwbof7ap99MeHNaJrNGZQbE1sQHH9xuUDXM+X3SmasWgYsVXn4SXEz
 PQJSQ8EYnPkMPzhf7uo028iXN4EO476P8g5REigURpOhYo96C42VgWNBUjvZiFzB1tAwQvKlkha
 mZ7/fkkN4iuTSpRyh7kbl4Nk=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 9e66cf86e1a14c8b;
	Wed, 02 Dec 2026 13:38:58 +0000
X-Mizu-Trace-ID: 9e66cf86e1a14c8b
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 15:38:53 +0200
From: Matti Vaittinen <matti.vaittinen@linux.dev>
To: Matti Vaittinen <mazziesaccount@gmail.com>,
	Matti Vaittinen <matti.vaittinen@fi.rohmeurope.com>,
	Matti Vaittinen <matti.vaittinen@linux.dev>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/4] dt-bindings: iio: dac: Add ROHM BD7971x
Message-ID: <003d2b6ccbf816cee396698808555a62cb3068bc.1796049052.git.mazziesaccount@gmail.com>
Reply-To: Matti Vaittinen <mazziesaccount@gmail.com>
References: <cover.1796049052.git.mazziesaccount@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="PofR3NGkfqj6DgMg"
Content-Disposition: inline
In-Reply-To: <cover.1796049052.git.mazziesaccount@gmail.com>

--PofR3NGkfqj6DgMg
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

=46rom: Matti Vaittinen <mazziesaccount@gmail.com>

The ROHM BD7971[0-3] are very similar to the ROHM BD7970[0-3]. Main
difference is the amount of bits in the DAC word, BD7970x having 8-bit
DAC and BD7971x having 10-bit DAC.

Support BD7971x by adding compatibles:
 - rohm,bd79710
 - rohm,bd79711
 - rohm,bd79712
 - rohm,bd79713

Signed-off-by: Matti Vaittinen <mazziesaccount@gmail.com>
---
 .../bindings/iio/dac/rohm,bd79703.yaml        | 34 +++++++++++++------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml b/=
Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml
index 1ec44e62f50b..4a37c7c39789 100644
--- a/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml
+++ b/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml
@@ -5,18 +5,24 @@
 $id: http://devicetree.org/schemas/iio/dac/rohm,bd79703.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
=20
-title: ROHM BD79700, BD79701, BD79702 and BD79703 DACs
+title: ROHM BD7970x, and BD7971x DACs
=20
 maintainers:
   - Matti Vaittinen <mazziesaccount@gmail.com>
=20
 description: |
-  The ROHM BD7970[0,1,2,3] are 8-bit DACs. The BD79700 has 2 channels,
-  BD79701 3 channels, BD79702 4 channels and BD79703 has 6 channels.
-  Datasheets for BD79702 and BD79703 can be found from
-  https://fscdn.rohm.com/en/products/databook/datasheet/ic/data_converter/=
dac/bd79702fv-lb_bd79703fv-lb-e.pdf
-  and for the BD79700 and the BD79701 from
-  https://fscdn.rohm.com/en/products/databook/datasheet/ic/data_converter/=
dac/bd79700fvm-lb_bd79701fvm-lb-e.pdf
+  The ROHM BD7970[0-3] are 8-bit DACs and BD7971[0-3] are 10-bit DACs. The
+  BD797x0 has 2 channels, BD797x1 3 channels, BD797x2 4 channels and BD797=
x3
+  has 6 channels.
+  Datasheets:
+   - BD79702 and BD79703
+     https://fscdn.rohm.com/en/products/databook/datasheet/ic/data_convert=
er/dac/bd79702fv-lb_bd79703fv-lb-e.pdf
+   - BD79700 and BD79701
+     https://fscdn.rohm.com/en/products/databook/datasheet/ic/data_convert=
er/dac/bd79700fvm-lb_bd79701fvm-lb-e.pdf
+   - BD79710 and BD79711
+     https://fscdn.rohm.com/en/products/databook/datasheet/ic/data_convert=
er/dac/bd7971xfvm-lb-e.pdf
+   - BD79712 and BD79713
+     https://fscdn.rohm.com/en/products/databook/datasheet/ic/data_convert=
er/dac/bd7971xfv-lb-e.pdf
=20
 properties:
   compatible:
@@ -25,6 +31,10 @@ properties:
       - rohm,bd79701
       - rohm,bd79702
       - rohm,bd79703
+      - rohm,bd79710
+      - rohm,bd79711
+      - rohm,bd79712
+      - rohm,bd79713
=20
   reg:
     maxItems: 1
@@ -35,14 +45,14 @@ properties:
   vfs-supply:
     description:
       The regulator to use as a full scale voltage for outputs AO1 and AO2
-      on BD79702, and for AO1, AO2, and AO3 on the BD79703. The voltage
-      should be between 2.7V .. VCC. Not present on BD79700 and BD79701.
+      on BD797x2, and for AO1, AO2, and AO3 on the BD797x3. The voltage
+      should be between 2.7V .. VCC. Not present on BD797x0 and BD797x1.
=20
   vcc-supply:
     description:
       The regulator supplying the operating voltage. Should be between
-      2.7V ... 5.5V. Is used also as a Vfs for all outputs on BD79700 and
-      BD79701, for AO3 and AO4 on BD79702, and AO4, AO5, and AO6 on BD7970=
3.
+      2.7V ... 5.5V. Is used also as a Vfs for all outputs on BD797x0 and
+      BD797x1, for AO3 and AO4 on BD797x2, and AO4, AO5, and AO6 on BD797x=
3.
=20
 required:
   - compatible
@@ -57,6 +67,8 @@ if:
         enum:
           - rohm,bd79702
           - rohm,bd79703
+          - rohm,bd79712
+          - rohm,bd79713
 then:
   required:
     - vfs-supply
--=20
2.56.1


--PofR3NGkfqj6DgMg
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCgAdFiEEIx+f8wZb28fLKEhTeFA3/03aocUFAmsQH20ACgkQeFA3/03a
ocVhEQf+O3qDq3a7xVYWOBhD/Z7kpWBG72A15Eo44NZW2UZjBZ6UtSWvaAB1nP3F
+T05ZuDiv6QgJQJYGERbfFiZJcwCyMPuORxhAUmAiYsKmVIZJjgpK8KE8NwuoTjf
Y15P65BBF9Ie/CfLTj8rtSiOFNgYPHGAKwCnb55MS1Z5hGmy3KYpm/DxcFeSS/Gr
5RzisAVh+PImavlsRRGM7pP489+4rHirGFKJGqmjcmFqOC1J3Pr/pFSd7l2O0upF
wRZd34MCT9nO9PvHl3gmMJCMRxYz78kNHjbgLD8SWWFlB+JTC6RZoYlS88ux6y0u
u26Bb+a24d0dh+ZOHLI6KGenNl5AIg==
=6lwg
-----END PGP SIGNATURE-----

--PofR3NGkfqj6DgMg--
