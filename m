Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.248
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218724;
	b=vo4NJ/fvpR3tuK6NMGrbxZEovw0cCC7wDY8sqyANKADAznaEp+Lr/ISqYkT/G/E4G3Fb
	 IQrsdWjmC9J93heWl9oNSZFoG3NibXLn9WZyn68GcLp0TUnHld4jOyZ8Gc5pIXs+O08al
	 SjGTRAq8and1ANUcYX2nrzYSN53w+00OnHvLtSOgwayPOh2pwVvKB1QVLaUrFJw7Kq/h9
	 MfcKH5fgIVeOVHkBJUZ78dDZ/Ysw5GpD6SFSbaIAK62yjhnSBFcN7p18WD7NNngBY4OAU
	 lxCQDNDF86e+3ZZC/HKbGiw1vJGRJH0ASiqhb7AlJwb1y3TOHkAKfrCJdHSXkzCHfBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218724;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Z6KXEwJoZOx5TSeX4E/6h89WoizXPZyJvirDZerriAE=;
	b=kHwqLDm37dmgx9zajBIo0L8QrNxSSMPFQRsu+lIDLWQMs2OaV6/s+O1m/52819QlXxag
	 uQ3+YIvwr/dUKVE3BVSBPfB9VNclPA6FRCyJeE4+IG3uQZMmM4GzVWyL5pUAdyHlrImTT
	 WqXR4zYfMt3OW7A+/JGzBcCdQl1vecFc1PoQXjuRQYL2xMsQuk3BAf7sNJHF5RDG+FK9P
	 hPa+IuXbmgv90o7TGKE5yLTd/XunaucMmNmrKsRF16WP7gZydaWHlTzCxc6i1EMBokxw8
	 egrOfpUv8DyGRLwGcZdpk41C7Z16DyhU9wxoq74MmN5RvtN028aG3fXWjzaYHxET2sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RMpkrX6W;
	arc=none smtp.remote-ip=95.215.58.248
Received: from mta1.migadu.com (out-248.mta1.migadu.com [95.215.58.248])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBFD7606A31A
	for <linux-iio@vger.kernel.org>; Wed,  2 Dec 2026 13:38:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBFD7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RMpkrX6W
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=v04MM1a55qtRWiHGqqnLUhDaBanZDcERt7hCldcP2yo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796218722; v=1; x=1796823522;
 b=RMpkrX6Wrf5h5L9Xqa2HUkI6in91l2HcnswAH8p7cCHHU4RnTpGtlxdcMwXmXmnreSXYDfph
 Yn1uCp71Br7/xk1KR2AGn+36Ghjz9xEezSwO4OzUrJOqO6Es24gJrYNyNxZNSldHJvpfI4IOk3V
 cAHh7BHGBatuQ6fyoH3nnnBE=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 2864c72e3dff3f3d;
	Wed, 02 Dec 2026 13:38:41 +0000
X-Mizu-Trace-ID: 2864c72e3dff3f3d
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 15:38:33 +0200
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
Subject: [PATCH 1/4] dt-bindings: iio: bd79703: Fix VFS explanation
Message-ID: <97457a50360b51ec9194185a9988ad4ce9b9b093.1796049052.git.mazziesaccount@gmail.com>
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
	protocol="application/pgp-signature"; boundary="WLIoxRK3zX40VfDd"
Content-Disposition: inline
In-Reply-To: <cover.1796049052.git.mazziesaccount@gmail.com>

--WLIoxRK3zX40VfDd
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

=46rom: Matti Vaittinen <mazziesaccount@gmail.com>

The BD79702 and BD79703 have a VFS-pin, which is used as a full-scale
voltage for part of the outputs. The binding document claims that this
voltage is used as full-scale voltage for all of the outputs.

Fix the binding document by listing the exact outputs and what is used
for full-scale voltage.

Fixes: f6ed0ca1d9c3 ("dt-bindings: Add ROHM BD79703")
Signed-off-by: Matti Vaittinen <mazziesaccount@gmail.com>
---
 .../devicetree/bindings/iio/dac/rohm,bd79703.yaml         | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml b/=
Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml
index c00fa50e42e8..1ec44e62f50b 100644
--- a/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml
+++ b/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml
@@ -34,13 +34,15 @@ properties:
=20
   vfs-supply:
     description:
-      The regulator to use as a full scale voltage. The voltage should be
-      between 2.7V .. VCC. Not present on BD79700 and BD79701.
+      The regulator to use as a full scale voltage for outputs AO1 and AO2
+      on BD79702, and for AO1, AO2, and AO3 on the BD79703. The voltage
+      should be between 2.7V .. VCC. Not present on BD79700 and BD79701.
=20
   vcc-supply:
     description:
       The regulator supplying the operating voltage. Should be between
-      2.7V ... 5.5V. Is used also as a Vfs on BD79700 and BD79701.
+      2.7V ... 5.5V. Is used also as a Vfs for all outputs on BD79700 and
+      BD79701, for AO3 and AO4 on BD79702, and AO4, AO5, and AO6 on BD7970=
3.
=20
 required:
   - compatible
--=20
2.56.1


--WLIoxRK3zX40VfDd
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCgAdFiEEIx+f8wZb28fLKEhTeFA3/03aocUFAmsQH1kACgkQeFA3/03a
ocXvywf9EXzmY/ALihqbYOQVqHEwdtcFMPpPtVT88jNZlJFpsWW4eYMaLVYb7OB4
m5qDuaHfpnd14Q5zFzvSd+LiMhZwR/2wW+od+/87hmCguPBzBd260+ajfWc9qLiu
w+LUpLUHV8shh8tFIx2QrjA16roDImPOyEZlRCukTJQKE5AXxKs+y28a7sWp98Ps
04ypeCfVPQ/cO6W8LE5QRVm1FmGCLEe28uO03S3Z7JQeCe3guiHsEZ4LO5TW5LAU
aSPG0ZOQN5kdHdLJynQ5Ddk5zqQ3nsVvFD0QMp94FwrCUpPcI7SFMimmT3aUXuM/
KxHqxNmUwMOTkQeSrRw62yINNIyZZQ==
=qEX6
-----END PGP SIGNATURE-----

--WLIoxRK3zX40VfDd--
