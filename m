Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797811;
	b=4iBGj8AhTtazLPL3Msk/HrH5LjHkIY1+AKyJdqkJ8PEdoYfaMirJt8UM0vTNQnAxPW6P
	 rLoFwauKV6Tu8NkIyhrppNFE4dh1VCam6V56iMW6z6RjWJRDyH5wn1kDlNaFdmyfNIR+r
	 glF9D2rrlz/wvx7eDjaXGxyAFD0six8yiwDyviowQKSXaxNUBg9S4Qo3DQzqF1PpYCJiN
	 /lsJL7HgdAmLfGhg0hzrFZ8vgJNBEcZbcVVOHtlgUdFjU/7z3QhKTUT7+otd+0Je0rGMc
	 tblDP1VdrtrDS7m8wdyTrUU0YAmxkudHx6qFwDxuCCS/tiToWOVMVSpCkwQobv4Ghzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797811;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=j4xButlILa8xdIrR4jbeVFeO99xcZ05sMLnvGld2VYg=;
	b=xEz4ScA/9Oj5OGf2eT+pUG4VcWvj52JnqfIEI9Fbo5N/LpQ0GrEI178sE/mn6WQ0LF4Z
	 tkKJm0GNBUwyKOMVlxDpjHwbZ+m9qmKv4MnPKDb4b9A+mVSzl/HJYzqJW2I8hQfUf/uNe
	 d+4KZ5YWp7U2EIZU+KJcJUpGCoXcUBaD3LdKWuPrmnXcEZyH4zOaJK1J4GCuyjxvwxG1b
	 voF6GwWQetdIezlw1yJJ88iJLq5YCUJnLmMA/8ORpsrWOeu+pKa7oIcE5aOSKDfyuVo0B
	 5eHrswdtkOqFgZGhevzfZoVKUi9g+3uFF9sPjLsXWKttG8bXezXqAOxRAteX9wVlMvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UVAMfj0G;
	arc=none smtp.remote-ip=91.218.175.239
Received: from mta0.migadu.com (out-239.mta0.migadu.com [91.218.175.239])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB6E606A32F
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 06:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FB6E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UVAMfj0G
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=JCgjjeWwMLPoL35GrTAworfJqHiOYnWqWMQ4s2QSvpk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796797808; v=1; x=1797402608;
 b=UVAMfj0GwJ9W6WTYOnV15xVdZHiP8pHxpnXxYwM0SisfA1T0aEHCAaEIeDY7mLlpVD/YUdu+
 QcLIfewTyT0nq2iUMX1frdhCi7y+bTB/85VKKUJ6N4b4bqvtnvaXWe8dvEYLfh/L7fdKUxodnf6
 Yukb9hf/NeoFzoFbdNTD4LdU=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 4fabe6ad5e8d9545;
	Wed, 09 Dec 2026 06:30:06 +0000
X-Mizu-Trace-ID: 4fabe6ad5e8d9545
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 08:29:56 +0200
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
	Rodrigo Alencar <rodrigo.alencar@analog.com>,
	Joshua Crofts <joshua.crofts1@gmail.com>,
	Kim Seer Paller <kimseer.paller@analog.com>,
	Ariana Lazar <ariana.lazar@microchip.com>,
	Janani Sunil <janani.sunil@analog.com>,
	Angelo Dureghello <adureghello@baylibre.com>,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 3/5] dt-bindings: iio: dac: Add ROHM BD7971x
Message-ID: <6193e2f60abd661cd5e53fb2fc197c3bb7dcb266.1796797097.git.mazziesaccount@gmail.com>
Reply-To: Matti Vaittinen <mazziesaccount@gmail.com>
References: <cover.1796797097.git.mazziesaccount@gmail.com>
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
	protocol="application/pgp-signature"; boundary="PNYAJwe8r9Uti4CU"
Content-Disposition: inline
In-Reply-To: <cover.1796797097.git.mazziesaccount@gmail.com>

--PNYAJwe8r9Uti4CU
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

=46rom: Matti Vaittinen <mazziesaccount@gmail.com>

The ROHM BD7971[0-3] are very similar to the ROHM BD7970[0-3]. Main
difference is the amount of bits in the DAC word, BD7970x having 8-bit
DAC and BD7971x having 10-bit DAC.

As with the BD7970x, the BD7971x differentiates the channel-count based
on the compatible and does not require all the channels to be explicitly
described.

Support BD7971x by adding compatibles:
 - rohm,bd79710 (2 channel, 10-bit)
 - rohm,bd79711 (3 channel, 10-bit)
 - rohm,bd79712 (4 channel, 10-bit)
 - rohm,bd79713 (6 channel, 10-bit)

Signed-off-by: Matti Vaittinen <mazziesaccount@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>

---
Revision history:
 v2 =3D> :
 - No changes

 v1 =3D> v2:
 - Explain that main difference for ICs "inside a family" is the channel
   count, and that this is the reason why devices have own compatibles
   instead of relying on fallbacks. (Furthermore, and as far as I
   remember, The module loading for the SPI devices on Linux don't really
   work well with the fallback-compatibles.
   I think that only the first compatible was used for the SPI modalias.
   While I've forgotten the dirty and complex (to me) details, I remember
   a phrase: "Due to some Very Good historical reasons" though. :)
   Interested persons may find a pointer here:
   https://lore.kernel.org/all/f8ec547a-5924-4563-aa1d-dde8227844fa@gmail.c=
om/
---
 .../bindings/iio/dac/rohm,bd79703.yaml        | 34 +++++++++++++------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml b/=
Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml
index 33203d517657..9e5fa85fbf5a 100644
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


--PNYAJwe8r9Uti4CU
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCgAdFiEEIx+f8wZb28fLKEhTeFA3/03aocUFAmsY9WQACgkQeFA3/03a
ocUppgf/XPRvZu5omNufnCLcmbZLZZ6NzXsMhqz9fh9L/CggLL7nvyz85+9t0z+e
KhHkztiG9GpUi+P2lz3TYQX5DrNW3jQxuaPW/6BuDk0U5n64b4QhmDdSpfSsA/J8
GS3woNIfMeJJNnvZD2MLBSXfOX2+o6mh8XzJvjh1YBTEVZdMEjdmWdoJGOi2cyiK
ECeOO7NGX/l+9pwKfN2tOkux3/mvg0QBrB0AfJDk8y5Xxwwmb+CTtCwlT+SzGmYM
UTvpVCc1tQrDHqT1VCpjVWGjm+s+Xw6fllr9E8BD5hbFK+lIgCccHl/OzYGLBbKZ
yT2pjB7y+1j9z8VDKh2Mxf2s0T/+9w==
=uzJy
-----END PGP SIGNATURE-----

--PNYAJwe8r9Uti4CU--
