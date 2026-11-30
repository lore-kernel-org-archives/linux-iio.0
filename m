Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026860;
	b=RTPWUjBrFmioCLxeV4WHgNNnF6PJvT4FHH4yTTSgwiTaSd8MnZKuVTTD0dWK/SmKP/9i
	 fVM43RKJfF0Qr3rvWzowmoNwip4YsmRpNqdIgnQbz8vzDs1/Dhy2yKn997d7+ubKqoQCG
	 KK2SBMpSf26+l9ZXAN4YEESNc2Jjf0r4rEuKonUNSY7tDJDnSXAQbb8erGeOMiW53Nu84
	 x+TRrhp6Eq9ecV72utgTCz70uAqQTn6G+cHAalgGuyXZh954IC1AMSMDCebMLaADbCM9c
	 9zRpFWKUfB1nfN1iIIJKHnNOPe0Lx5FzF9uLHSu6t2bXrpSEWhd3niSkmFfZWA5KCRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026860;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0NuMY3etdYr920d0o/P5h5sgPyVW61LzRnOF3POk4oE=;
	b=bOCBzTl6yM9dv+zdJTRqDtTz3TUvwXB8q76eo2HBLF9sbSjz3SGuiNTwmpjrnHQz7+HR
	 eb8vspQUbJSpLOXfOfWOPfdmEe54BYKTeP9OfCrkDNBsxlGXkFy3G3x0z+nNHIoq7WVBI
	 Sq78e3q8pYi37dvRPZJsdfQSVR96uLu0VS1i0kKnI8zo2oOT+sRVJMyJwq034FhuHYvP9
	 kZ9RLMUAo1vhnHpsYoXuczTZIODizi+KO5XA88ZwoddrtFWsJGJlsSLcDRuHWpcK7TTdB
	 0S7c1eTiUr1K9CYTGYa4HBDRxMiMb7LICQYTCJWdOiwGXTSF2Z1q5UJrpQEoF0uQPug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jF5v0SE3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99ABA606A31C
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 08:21:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jF5v0SE3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D81D01F000C1;
	Mon, 30 Nov 2026 08:20:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796026860;
	bh=0NuMY3etdYr920d0o/P5h5sgPyVW61LzRnOF3POk4oE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jF5v0SE35ReorViSuApYVEYIAj3Rx8KiTdvKy9iXenV38h5Y7k36le99CYk/VtPcw
	 Q7nVCPuSU6hnVc7qEGUFNQB/GBXX/6a9ILWrgHiNmVbPYci1SxaoGrBGfsTkfkSAvj
	 j/n8eYuG2ipkI+e7o7YV5bHeVfnobF6tY5kAQb9UTr+N0tpCMX43LcaWLPcsQlQ2Y5
	 qPHjo4mnOykhnhURHimKuzNaBPvTDiTuXSQzqe5TMYN9RHSxIp2jIYWL5Ljg1xR0Z+
	 rdhkMOfi9nQakGOW7SzLBCoOMhi/A8HtI4tde9l7/tqlUg6nkXgRY9iub7CwajN0QP
	 U/CwUKUWkC0Qw==
Date: Mon, 30 Nov 2026 09:20:58 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org, linux@analog.com,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Radu Sabau <radu.sabau@analog.com>,
	Song Qiang <songqiang1304521@gmail.com>,
	Siratul Islam <siratul.islam@linux.dev>,
	Alisa-Dariana Roman <alisa.roman@analog.com>,
	Ramona Bolboaca <ramona.bolboaca@analog.com>,
	Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: Re: [PATCH 08/15] iio: humidity: hts221: use iio_dev->trig in
 iio_trigger_notify_done()
Message-ID: <aw0x6mvJKxvAmqYC@lore-desk>
References: <20261130-messing-immutable3323-v1-0-f44aa3082603@oss.qualcomm.com>
 <20261130-messing-immutable3323-v1-8-f44aa3082603@oss.qualcomm.com>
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
	protocol="application/pgp-signature"; boundary="nnReMctJQz1YFaDH"
Content-Disposition: inline
In-Reply-To: <20261130-messing-immutable3323-v1-8-f44aa3082603@oss.qualcomm.com>

--nnReMctJQz1YFaDH
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Nov 30, Jonathan Cameron wrote:
> From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
>=20
> The trigger handler should notify the trigger that is currently in use
> by the device, which is iio_dev->trig. As the driver only accepts its
> own trigger, this is always the same as hw->trig, but using
> iio_dev->trig is more obviously correct and matches other IIO drivers.
> It will also remove one confusing difference in a rework series that
> will follow shortly.
>=20
> Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
>  drivers/iio/humidity/hts221_buffer.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/iio/humidity/hts221_buffer.c b/drivers/iio/humidity/=
hts221_buffer.c
> index 25e7eff0436d..ee81d5e73ab5 100644
> --- a/drivers/iio/humidity/hts221_buffer.c
> +++ b/drivers/iio/humidity/hts221_buffer.c
> @@ -183,7 +183,7 @@ static irqreturn_t hts221_buffer_handler_thread(int i=
rq, void *p)
>  				    iio_get_time_ns(iio_dev));
> =20
>  out:
> -	iio_trigger_notify_done(hw->trig);
> +	iio_trigger_notify_done(iio_dev->trig);
> =20
>  	return IRQ_HANDLED;
>  }
>=20
> --=20
> 2.56.1
>=20

--nnReMctJQz1YFaDH
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaw0x6gAKCRA6cBh0uS2t
rDgVAQCC0oCN/QPQKXFXUejshK8WT5pEJNbLu9p+kBIvijhciwD/figmjqcNZNzn
RVznV2+VxOKPIHZiBA2x2o7xySIvkg0=
=x0oi
-----END PGP SIGNATURE-----

--nnReMctJQz1YFaDH--
