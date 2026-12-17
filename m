Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538567;
	b=MojCJIM991e398YPzIApO2zy+k1xn4J9/5eMMvQzngssFd0mgyJYIxp/tgFjQAE21mG0
	 yRfAVDEgOQy6OmOfqmu6roOMSan24mna7YeF7jIQ7b1nVe3Njn2/KfLNbSpj6UI4R/+g5
	 L8X589BEmRwQ8I3T05qbNpGg2XpTta7W3APMKHZyUMPPHJ8YOkWkbxt/U8kk5k9UkhSvm
	 LRHsclLrLaEJm2OuVIgMaL/j5t0PQOLRGwcZtVb+nWOyFs5XfIZBU54imhB1ZIZK6LmVR
	 EHxUmfsRAHohceQGoJYWUjfzZtQ9yXSOXezsLq9uMQr+0DdUXnhoGLKEPPalMo4ixYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538567;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3335zyihfL+6H0a4CZwQlb2zomdI0R58IawbLWS0L44=;
	b=pvID+8/XscWd2cP0G4tpcxLnWZ7nKnaa1TugyiRiNKtwl199NzdzfHXbamtO/2+ZTnpX
	 4x2ODx2SVizg1z/zOpsFcvU/NU6LnwzutwdR9y9tiNqqyAc9wSYnIRMOGJEt91pMpT5Dw
	 /FVC+iS13lR2dyyE3mKfeigJkfWHe/yIp50QQZFUBEecOqWGuicalZIet+YYR8J6982hx
	 pSiXrLvZmbsR8Sx4n2HeZcJ31mgqhVmYaDntxywXOIz8BEPpuQBMIAW5qMC0bKrbAf3cX
	 z6ACTB70mQf2psuogX+VeMq5iw2Bx376s1Lr3XPbJ8fIGWzuAOscIYvW+uO2EGHyeDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CYPF75bK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D6CE606A31D;
	Thu, 17 Dec 2026 20:16:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CYPF75bK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C69FE1F000D9;
	Thu, 17 Dec 2026 20:16:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538567;
	bh=3335zyihfL+6H0a4CZwQlb2zomdI0R58IawbLWS0L44=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CYPF75bK5g1iMztWZ2t8KfMB8GUtsWAqydawjI/XB4UJ6v5H6T+zj/nfT1Y3SZeL0
	 RkWO9SglBCdPpbqCQ64756n+BK8MLI6CvE7Veth9wpfIk9HRHKSdWE/SDptKdNbzP1
	 4PlUOkzSKd/o6RMuQ6GLSqEhtgRthLlOMtbWkvtAFMyUW2AklBNvilB2+Gtvrkoqkk
	 4hPb6v/3KyRuIYaG6pDq2/6cExw3PDWaKizu8expMDgtZ0EbEctaviSFebntXi0fvT
	 mQv0aXo184rVPGCqClNmfJXDzbZZA9cPzzJGN0CZa7J/DICqF8Q64fBwt5YfHuUA36
	 fwLAR81WCjX5g==
Date: Thu, 17 Dec 2026 20:16:02 +0000
From: Conor Dooley <conor@kernel.org>
To: rva333@protonmail.com
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 2/4] dt-bindings: iio: accel: kionix,kx022a: add
 KX120-1089
Message-ID: <20261217-amendable-speller-91cda5602cf8@spud>
References: <20261217-6768-kx022-v1-0-490d0ccd4c57@protonmail.com>
 <20261217-6768-kx022-v1-2-490d0ccd4c57@protonmail.com>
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
	protocol="application/pgp-signature"; boundary="dad9OeVfzWOcWBlz"
Content-Disposition: inline
In-Reply-To: <20261217-6768-kx022-v1-2-490d0ccd4c57@protonmail.com>

--dad9OeVfzWOcWBlz
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 03:30:59PM +0200, Roman Vivchar via B4 Relay wrote:
> From: Roman Vivchar <rva333@protonmail.com>
>=20
> KX120-1089 is an accelerometer supporting +/- 2G, 4G and 8G ranges with
> 2048-byte FIFO, found in smartphones such as Realme C3. Add compatible
> string for it.

Please note in your commit message why a fallback compatible is not
suitable, or use one.
pw-bot: changes-requested

Thanks,
Conor.

>=20
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> ---
>  .../devicetree/bindings/iio/accel/kionix,kx022a.yaml          | 11 +++++=
+-----
>  1 file changed, 6 insertions(+), 5 deletions(-)
>=20
> diff --git a/Documentation/devicetree/bindings/iio/accel/kionix,kx022a.ya=
ml b/Documentation/devicetree/bindings/iio/accel/kionix,kx022a.yaml
> index 2e2b516c9e5f..76c191cda2d8 100644
> --- a/Documentation/devicetree/bindings/iio/accel/kionix,kx022a.yaml
> +++ b/Documentation/devicetree/bindings/iio/accel/kionix,kx022a.yaml
> @@ -4,22 +4,23 @@
>  $id: http://devicetree.org/schemas/iio/accel/kionix,kx022a.yaml#
>  $schema: http://devicetree.org/meta-schemas/core.yaml#
> =20
> -title: ROHM/Kionix KX022A, KX132/134-1211 and KX132/134ACR-LBZ Accelerom=
eters
> +title: ROHM/Kionix KX022A, KX120-1089, KX132/134-1211 and KX132/134ACR-L=
BZ Accelerometers
> =20
>  maintainers:
>    - Matti Vaittinen <mazziesaccount@gmail.com>
> =20
>  description: |
>    KX022A, KX132ACR-LBZ and KX132-1211 are 3-axis accelerometers supporti=
ng
> -  +/- 2G, 4G, 8G and 16G ranges. The KX134ACR-LBZ and KX134-1211 support
> -  +/- 8G, 16G, 32G and 64G. All the sensors also have variable output
> -  data-rates and a hardware-fifo buffering. These accelerometers can be
> -  accessed either via I2C or SPI.
> +  +/- 2G, 4G, 8G and 16G ranges. The KX120-1089 supports +/- 2G, 4G and =
8G,
> +  while KX134ACR-LBZ and KX134-1211 support +/- 8G, 16G, 32G and 64G. Al=
l the
> +  sensors also have variable output data-rates and a hardware-fifo buffe=
ring.
> +  These accelerometers can be accessed either via I2C or SPI.
> =20
>  properties:
>    compatible:
>      enum:
>        - kionix,kx022a
> +      - kionix,kx120-1089
>        - kionix,kx132-1211
>        - kionix,kx134-1211
>        - rohm,kx132acr-lbz
>=20
> --=20
> 2.56.1
>=20
>=20

--dad9OeVfzWOcWBlz
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayRDAgAKCRB4tDGHoIJi
0rz4AP97dGV+nu7lXvfAR/20PzxHx+Fr3gst+xzBiTrsz5MzyAD+If3pGEsA9OXj
fQZyXWZNl/1BzOhgbgzDoOjER3WZTAc=
=qxkz
-----END PGP SIGNATURE-----

--dad9OeVfzWOcWBlz--
