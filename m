Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797787;
	b=M0LnVce/g58bMkZHkbuib7a/GsEN9fcOLBjh4nmG2eqzWVmR8iTdyzshK1HIADONwl/0
	 6UwITH9ZBCd6r8BDkrLv2xATrSrHIZyRheON8jsiA41CZOPY+udFJEeuMfwZbHHfBsp1f
	 F0HGoOa0xRltUrg3X7G6UApVFHed9MTxcxbR8O0ZkvnS1ZHe5J1iF4CvjCEzp7h9vUHJ0
	 5BZejYYc5Q4pIOR5u0HCsdpSEy7fumvdetcAvbWVFTNkvYFgZ0Wb+b+7DPGldwRhAZN5l
	 RxMwJO9xbU/lOR8nhX9N+ZnJ0p1bC7P6ZeB193CYlsZBNuOzWqgwpkICTmGFLJi1wDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797787;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=SG3izr7FikCsiGmGsAe2T0bcQG8yTVR4DHVN+d92oFQ=;
	b=mwm3X0Z/NkQ5UmpA3L9t8R0PzaoL8E6Me676pfh66+7dT7T9auxfOyU2VIHfAuIqNCVg
	 3wRzQ2lQDpbiXC66GIrV2gPx3urvJZSelhOZi5XIemev5UB26J2pezYYwqFxkuiJlQR7L
	 kH6vfBNFNtVpwdbVF21K+kOOYL6kZ3LEhcoMWTp30vPTMt6TADpssyPt0Xarm3OmWt+j8
	 SFFXdE816KPe82lGKAZJtQ8FeI943TsMa93OfzaokDkM0uzQ34H9toicOwmqCSDxb9fcw
	 FhOIstPa4vdsnrGVX5f4HAMrMKWz1BIrii5a69bWphOhCColAE2xomlj/HuApkkMEsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NGGt0R3I;
	arc=none smtp.remote-ip=95.215.58.28
Received: from mta1.migadu.com (out-28.mta1.migadu.com [95.215.58.28])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12866606A32D
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 06:29:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12866606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NGGt0R3I
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=DPWN1UVLlyIEFMkGaYMjcVklfVHAXM0dz27mSlopyRg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796797785; v=1; x=1797402585;
 b=NGGt0R3I7xn/eXu0HARezxRPHQE9K/iKq/3x1ZRCAPo4+1weIgFXldd1Lk4EVip9zGgwfaVO
 QyaE1jdS0pVDHDdQcOBztzVzk+ZFc9iHZfHN7aNQDrQE1Nm/djqlXn7eARIWd25qUXu4KYZ1Fns
 dP9Jp7vuxsc9VTTN6zQtnY5M=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 1b11462b8d8768e0;
	Wed, 09 Dec 2026 06:29:44 +0000
X-Mizu-Trace-ID: 1b11462b8d8768e0
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 08:29:40 +0200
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
Subject: [PATCH v3 2/5] dt-bindings: iio: rohm-bd79703: Validate vfs-supply
Message-ID: <463f8c85d52bd6e39f725a35325886672490be58.1796797097.git.mazziesaccount@gmail.com>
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
	protocol="application/pgp-signature"; boundary="1E7Zy9GLBhco0j+a"
Content-Disposition: inline
In-Reply-To: <cover.1796797097.git.mazziesaccount@gmail.com>

--1E7Zy9GLBhco0j+a
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

=46rom: Matti Vaittinen <mazziesaccount@gmail.com>

The BD79702 and BD79703 have a separate VFS pin. The voltage supplied to
this pin is used as a full-scale voltage for some of the analog outputs.
The BD79700 and BD79701 variants do not have this pin.

The binding incorrectly allows specifying vfs-supply also for those
variants which don't have the pin.

Fix this by disallowing the vfs-supply (setting it to false) for other
ICs but the ones with the VFS-pin.

Fixes: 04f0bc81d601 ("dt-bindings: Add ROHM BD7970x variants")
Signed-off-by: Matti Vaittinen <mazziesaccount@gmail.com>

---
Revision history:
v2 =3D> v3:
 - New patch
---
 Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml b/=
Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml
index 1ec44e62f50b..33203d517657 100644
--- a/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml
+++ b/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml
@@ -60,6 +60,9 @@ if:
 then:
   required:
     - vfs-supply
+else:
+  properties:
+    vfs-supply: false
=20
 allOf:
   - $ref: /schemas/spi/spi-peripheral-props.yaml#
--=20
2.56.1


--1E7Zy9GLBhco0j+a
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCgAdFiEEIx+f8wZb28fLKEhTeFA3/03aocUFAmsY9VQACgkQeFA3/03a
ocUuaQf+KshWcKj4LqNXOp7Ke+TvWUiXNC+mBR7Tp/bJeuO9bpxjQZhOSAhD0zbR
nH7JOfZDP9TnUWA0mXrjyKXKrkgC/2ytYciQY7PMn5f3SpZ2JayK9a0fHJGjhpYW
/vZjyGbUUzzIUTXqdbur6iCmdtN7DwajjbjjeLTl/YUJ5rLuwh0pjoGw+bAoXMmA
/+jIZTSe8pwpcOrKbqNO/sj5z4lvNsQp2nTwPEhSBsSSDrvadq1H1eNiUTRWQLBb
g3wGgJrB2m+qG+oITZfb3LiDb/w5bXuMrAV65wc2crAVAyQAw2qJR59DdHDrcxnl
+iYbv4qZzUcegSPmWON1cuibUMYIvw==
=lk72
-----END PGP SIGNATURE-----

--1E7Zy9GLBhco0j+a--
