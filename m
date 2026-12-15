Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362844;
	b=vSEamYY6Kgy5NLTKzs6Vc0Dwe3ltm5QsdZdCGaJ5kgxDBLQToEXiA4uWmsqFLavZnIZG
	 NFy/uCjfK6oW69prENp6Q/AVCRaBSpgIStjzXzToNN5gMbDI9T36vke90eQFP/uTjVqhR
	 2/bg51AzuiR1j2aViXOl8CjNSIcwq5KLFPKH0GnYidKe3nML+6MbvwRA+d4mPaeffA5Jn
	 J586teFsQGG15eh8Bcb1f1+3EPIpBcww/7KxGYjLOd1FdmCCMWUr30Vw1YDTT/TBw+GlQ
	 QxejzHmZ0tZL1syVV3D2F0umJb45YcI2gQU+rQ+mC4+36HKVujpKv2gzJB+VwRLE6OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362844;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7dxLy3LzKqlFLEevOIcus1OyjO6jBw97Eb39uulEZHA=;
	b=c3xLToCFIDsgeXf3VZxuym99PqSNeEDvvKnDZM7P5Gngwni5XJWt1yL/MgI8nkSR+ho5
	 QmmJQRyXkocHBULUWQXHPTwWkmFiWAJfLXyDRXCwQ7VRSScYrwlxBtYmwfL91elJ2Sl7S
	 wuJtg2puem5SHqrCo2cza5ZWDlhY8zOty2MAfxEkyta1vEMV/IcomTKxAMhOwt7TowwEH
	 az3wyjvAAsCLwT0tq/ijFiTz4LsqIRmQ+IXQwGdQlkb0IMAvBpyl/Xyp5C+lcEnKl7zNK
	 d8bGcERHGstg0QRfgqtDe+u/qJafW4WBdEQbnGkpGi6iWDfWSM+qysxZdMpXuzw/zHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YLS71QKj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58F41606A32C;
	Tue, 15 Dec 2026 19:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YLS71QKj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3480C1F00936;
	Tue, 15 Dec 2026 19:27:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362844;
	bh=7dxLy3LzKqlFLEevOIcus1OyjO6jBw97Eb39uulEZHA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YLS71QKjYqEzmpsYxa/SNP+6m2Hir12GesMHk1GkpfTTLx2t/H97CcimkLsp40Wo3
	 bLWG5d1kNaVzuUXqMscWDiP6n+GDsBbS1bMV0/lHBLPq7DwTPQEGKESaWMO4atKy3/
	 ZYDftkjY4b0AidtG6YYj1twqlXJuTPYgcNVNnFGXrMVaLQ3ofuGExg2j7OSpIR7CNO
	 P1UqlKRDwdM1M8hZJO2Lt8k7N+iWjYT0eqxUUKPgIc4hbVG1ozJQexf+EE94WtrotQ
	 B5LrD8l+XLmY+rGg3sJdOHGXAHHWDaaxcnW2jk/lgCKwxnRyyE796zXuEiY7dz4TS7
	 G4uEp8HXt6H9g==
Date: Tue, 15 Dec 2026 19:27:20 +0000
From: Conor Dooley <conor@kernel.org>
To: Gerard Marull-Paretas <gerard@teslabs.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
	andy@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: iio: imu: bosch,bmi160: Allow both
 interrupt pins
Message-ID: <20261215-gloss-zap-67ae1516dca6@spud>
References: <20261215123006.81937-1-gerard@teslabs.com>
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
	protocol="application/pgp-signature"; boundary="yY2W+K2C8V487IkG"
Content-Disposition: inline
In-Reply-To: <20261215123006.81937-1-gerard@teslabs.com>

--yY2W+K2C8V487IkG
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 01:30:06PM +0100, Gerard Marull-Paretas wrote:
> The BMI160 has two interrupt pins, INT1 and INT2, and boards may wire
> both to the host, e.g. to have the FIFO and the motion interrupts on
> separate lines. The binding allows only one interrupt, named after the
> pin it is on.
>=20
> Allow up to two interrupts, each named after its pin, as bosch,bmi088
> does. The Linux driver looks up INT1 first and falls back to INT2, so it
> keeps working when both are listed.
>=20
> This binding is also used by PebbleOS, which is where the need came
> from.

I think the binding here has a problem, in that interrupt-names isn't
required if interrupts are present, since it cannot figure out which
interrupt it has without the names..

>=20
> Signed-off-by: Gerard Marull-Paretas <gerard@teslabs.com>
> ---
>  .../bindings/iio/imu/bosch,bmi160.yaml           | 16 +++++++++-------
>  1 file changed, 9 insertions(+), 7 deletions(-)
>=20
> diff --git a/Documentation/devicetree/bindings/iio/imu/bosch,bmi160.yaml =
b/Documentation/devicetree/bindings/iio/imu/bosch,bmi160.yaml
> index 2cf8a0c7eb4c..a4a724a2bd03 100644
> --- a/Documentation/devicetree/bindings/iio/imu/bosch,bmi160.yaml
> +++ b/Documentation/devicetree/bindings/iio/imu/bosch,bmi160.yaml
> @@ -26,15 +26,17 @@ properties:
>      maxItems: 1
> =20
>    interrupts:
> -    maxItems: 1
> +    minItems: 1
> +    maxItems: 2
> =20
>    interrupt-names:
> -    enum:
> -      - INT1
> -      - INT2
> -    description: |
> -      set to "INT1" if INT1 pin should be used as interrupt input, set
> -      to "INT2" if INT2 pin should be used instead
> +    description: Specify which interrupt pins are in use.
> +    items:
> +      enum:
> +        - INT1
> +        - INT2
> +    minItems: 1
> +    maxItems: 2
> =20
>    drive-open-drain:
>      type: boolean
> --=20
> 2.45.2
>=20
>=20

--yY2W+K2C8V487IkG
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayGUmAAKCRB4tDGHoIJi
0pU2AP0ePXTlIc9WowDYMn83tAKJjnisPbIoUlcMHLmwhLXl+gD/bZAMdmCjeQjo
kQCUbc6894fjXQRNNbVVGd0HN4DdoQo=
=+6+9
-----END PGP SIGNATURE-----

--yY2W+K2C8V487IkG--
