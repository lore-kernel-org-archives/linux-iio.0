Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.253
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636031;
	b=wGwL6lA/T625GUfcosQRrWycf/hxs4QIG7x53S2wobjQg91ib7jH/EbWSZSqeU5kazgZ
	 a7TXCgx9Tca7B2Atu+mg9XXt7fv2sZgkt18GjBoySXIV55KAaDLX6vkQPqovYMui+mcXu
	 bBfqLWJ8vkJ+v8Ex7Q4Xq70Q53CWJZ6rxmPOtsvzI69cqXfiYOdkQtyzlZ+DN0niwi8er
	 YT7d8NSGvGPQZRFhAV3MuiEYsZoaXgRBsFKlXtJHPxErcvXlZLWXqtiVuDk4B71Y/D1Z5
	 3WlxBWKc64eLFhzNSlMcTilXbyNLIeOVtYveePJjWifz5JZ+DpO7FnMBydSsiBjo0og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636031;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=GbGyxpxUzfE37dRRijS45DTVVrXOXtXNuVSUuEgKWaE=;
	b=ek9czfjQCG6x2OjY4hZqciU9j6EdzaIYbNE5PbTAhK8mXXmPPggf8kkf9JVkbMtZU55X
	 scEcDQG31azCceomjJwWELQSDrpOXeCmLphEY9Ei9qHcIzbwBciyW2XvFAJ4LIOSfy2J2
	 m4xrf9ayNW2w1MF9R/dlWX8s3KiLulBLWIGdQimzRcaRS+IoaruU3QNDE+2BXVE3+ZRCY
	 PWNNICxONDh+JD42+3uwhceMNUsXVqI7/RB71nQ0OLi6eiCKd/1d2wxtXrKeFrz9cL9zm
	 DSN91FUlAsyrF2tU04RPeVKsFAelNbaQN6Fo80+4A1yTGuxXNUeYgK/LkNWtd2sMYJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PMDbFPJj;
	arc=none smtp.remote-ip=91.218.175.253
Received: from mta0.migadu.com (out-253.mta0.migadu.com [91.218.175.253])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D461C606A31F
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 09:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D461C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PMDbFPJj
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=R6ABuJ+gG0ON1vEq54+LxFZy2DsgnWhD7/3sRKMZeV8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796636028; v=1; x=1797240828;
 b=PMDbFPJjhnRgo0X4h/NwkxNId0YYnCr/PsQS2xX5v0EvGbGumvu+UFcB9nLOTRKJeicCTsHO
 uDnTb7K70J/q9WsxFePkRqGzbjukmupx+Dy5Pnv3ei4XoxTZiwLOk68rLpjWlqrIM/SEz+jeWou
 k4GTUSLJ0eXvbCrgQ9f62Sj8=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 1050582d43edb48d;
	Mon, 07 Dec 2026 09:33:48 +0000
X-Mizu-Trace-ID: 1050582d43edb48d
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 11:33:40 +0200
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
	Kim Seer Paller <kimseer.paller@analog.com>,
	Ariana Lazar <ariana.lazar@microchip.com>,
	Rodrigo Alencar <rodrigo.alencar@analog.com>,
	Joshua Crofts <joshua.crofts1@gmail.com>,
	Janani Sunil <janani.sunil@analog.com>,
	Alexis Czezar Torreno <alexisczezar.torreno@analog.com>,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/4] dt-bindings: iio: dac: Add ROHM BD7971x
Message-ID: <f1269fd5a90b6b826210cf2f05e62cbf3ac44da9.1796635514.git.mazziesaccount@gmail.com>
Reply-To: Matti Vaittinen <mazziesaccount@gmail.com>
References: <cover.1796635514.git.mazziesaccount@gmail.com>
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
	protocol="application/pgp-signature"; boundary="3qf1aLYsgB7/vBPU"
Content-Disposition: inline
In-Reply-To: <cover.1796635514.git.mazziesaccount@gmail.com>

--3qf1aLYsgB7/vBPU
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


--3qf1aLYsgB7/vBPU
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCgAdFiEEIx+f8wZb28fLKEhTeFA3/03aocUFAmsWfXMACgkQeFA3/03a
ocUz+Qf/Q9ccB88zzqTGALZszUqeYAFRXFEUeevOE9x1dDmtbj8EChgUqGsXD8ps
A0f1sgmyg8z4lHOCXRgguf+R5jz3TbPUzHfkJE2UnF6FkC9bHUGJxHunRoWLgw9C
j/zdWNlOgRTq/9Qrldl7TOVlxaemEZ0WDmjmbwMLXdlB9z8bGJ9kJqjiQiFCT16N
6wiUnRNP/l7dPsdaSYi3s5M+8Ay1CGDPyoMblfZ4Cuoh9beTpaENGdCwSnAiwq2R
UNyrgZfUzE9EoRF+ZakX8Uyb59875T9DcViSFiA9yNYtQwvRMH9Q94JJsxAz9/YQ
L+IvrCA+8gBXmYSTUDTFs3qH4ZjpXQ==
=gF/q
-----END PGP SIGNATURE-----

--3qf1aLYsgB7/vBPU--
