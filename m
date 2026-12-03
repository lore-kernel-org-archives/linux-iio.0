Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301530;
	b=nxVfhN3zzdf8ua3Ne914ClExBSDtrIsyIBznogF4e6AeYoka2Yb5XA7ov4mcZRf9LrsQ
	 9Npx8j3740diEwnn1pr93WKQ8MxrWswVZJB/2NK24bDoqXAh6l+hLUH4THW87mHCpqTFP
	 3DqfUjlhm+NvBkiNqcWxLN1fnHByQw2xHe347oOgY+nlC75Sqd/FbHONHkEJxCAwEN7z9
	 lmhzz2TVza/avPfABy2dXAFBsmr/InIPRbuvG42KfNA4q9iajmAevekKYBe1KEgEbZizW
	 nOFB0JSQHbQ44TOwUpyDHW36iyp2BaefYEXhKJdIGCuKnmsxEi2N0JChrg3rIO1esmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301530;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=gett3FceeyBR10+RxKY0tdRsRthS1U85ZKj7emW51Tg=;
	b=zgUOp7SgU79V1uCs50hjKH5G5deqWbkGHCGwsB4Y2D0XCeZb8060xpTYyg4PkFczJh4e
	 EPCps9v83+eOQZiXAVbFgmIvsopeRcvDzr2bUWYdqSv9sGnLT+sf8PiBadX63A9CsACD1
	 ifl3WvXkD2APpkSzOZpGDLk2XGXYdan++dK3jmnNsHHQx0JHZNzpstN0MeIwSjYCDUdZh
	 /9QWJBJlhhDYfzEtFkNJqugctd1xd7VUKurIaj4fmzsSdgWvKu5SPdZEX6xsSEZ0BqZoy
	 R6XRjztYJ6/uYbrkkB11gIv7c7piDRReSYZ0l2v4S/ApNBafjFslckrp/2+wRDy0qCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J8spYdg8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2CCC606A322;
	Thu,  3 Dec 2026 12:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J8spYdg8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8E5E1F00893;
	Thu,  3 Dec 2026 12:38:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796301529;
	bh=gett3FceeyBR10+RxKY0tdRsRthS1U85ZKj7emW51Tg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=J8spYdg8bqkuNYCQVdwagpiaDMoV3CAO0xoFEiy1u0dHugenO7kyTz4plXbAiN2Ng
	 uVfoG/cCwWaX6AslkmWKzbl+UY1+LpI1iCSX5K4g86MjLRSWDBTGk15eX+gLjHjdIN
	 3bSlGm1YSuv5FMe8frNzv+JINY7GCJPL/DatIibedXzpT/FabPKyU50Tcz3ql8ZTES
	 EM9ImMZnVAFAScPpFZXrhmdbEj+fmB7kYQbJHd72snodhw/qEDQX96Pl6Kqkud/GmI
	 lO4jbYs9j1j4Ku4+jtAfpZBvaocdVXrpz4QtNCikBkoDyTrG48PrpXOsAuIPkIqNDN
	 dZJfN5k7eybRQ==
Date: Thu, 3 Dec 2026 12:38:42 +0000
From: Mark Brown <broonie@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>,
	Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Igor Korotin <igor.korotin@linux.dev>,
	Danilo Krummrich <dakr@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Joshua Crofts <crofts@kernel.org>,
	Markus Probst <markus.probst@posteo.de>,
	Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org,
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v8 1/4] rust: io: add FallibleIoCapable
Message-ID: <fb7396f3-f539-4365-932c-e1e06a95b00f@sirena.org.uk>
References: <20261201165508.39336-1-muchamadcoirulanwar@gmail.com>
 <20261201165508.39336-2-muchamadcoirulanwar@gmail.com>
 <axFJKXaMzzkLcdXv@ashevche-desk.local>
 <CANiq72kgrHE1v62+Oh7=Eja67+sbpTnT83zQPey6x5UY5xmS5Q@mail.gmail.com>
 <axFUz_LkQH-VHc8N@ashevche-desk.local>
 <CANiq72kCGQvmjEBu9E9rF4FeT3n9n=5JwOAMD6XVDEYGyXNMfw@mail.gmail.com>
 <axFf0BwAZAcU1mai@ashevche-desk.local>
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
	protocol="application/pgp-signature"; boundary="Q0j/B/zcBf3iQCcd"
Content-Disposition: inline
In-Reply-To: <axFf0BwAZAcU1mai@ashevche-desk.local>
X-Cookie: Great minds run in great circles.


--Q0j/B/zcBf3iQCcd
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 03, 2026 at 02:25:52PM +0200, Andy Shevchenko wrote:

> Doesn't matter. Link tag is often added by `b4` in order to find the mail in
> the archives. That kind of Link is unreferred (as it refers to the message
> itself) and I understand all of those as this one. Which becomes especially
> confusing when there are more than a single odd Link tag...

Note that the "here's a message" links should be using patch.msgid.link
to help make it clearer what they are.

--Q0j/B/zcBf3iQCcd
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsRYtIACgkQJNaLcl1U
h9B/+wf+Klr5MgVBY8sPigwvLmiIZGj+GrPIs+kXYtWLrxmPBHzX8VnWWhubiNUS
7kAg8Q49eRp+V282G1vxFvO5r4TKgH+zPUB9ut2GxJmhD/ovcOFwMIk/xD9FG9Rt
vN7j7tkWFXdeCGNk8RZrxqmaJ6ZOnUtITyxWHQ6X/8OpZtOdwUaer/eqoNW51i6c
8/x1OVoYSch5aPOgzFGSgOJbA0GYbEL098JvTXW0dOG3dYKwStJHXY/QaUjNA6le
XfpWAoiYX372EUPcD+YD9vs0wgsBViB0Fzbs5f7EngYIeVHl5udKw0/u4zvriEcT
Ov3Rsx2yxX59neeVJ0kMNbfni1HtPw==
=3xCg
-----END PGP SIGNATURE-----

--Q0j/B/zcBf3iQCcd--
