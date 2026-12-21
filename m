Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797880075;
	b=gw9QWNUTf1Y2mGkXpJAFa8XqF4Djny7FJ/tcf96yhwIAJ/6QiRhb16zvPcmdV6lYzjRt
	 UWAC1uaiDOQ+kJxo9gKTREG/GVakqd7viK6SLA0rH6nIdR7RRfTUJlJVrBNkPwO0+hZb9
	 /bDHsvgKY9OsGVCXCT8bx/6wn6cOtQSqRBybKvFCS3uPvDDbckkBJHcCvWGawlePyyvHt
	 Ike4nzC7dEQLUkfqBZ4fz8ZVmaQ9jvvhVUT2AbIISS/8WC0OExzAe4rOKxVry+ozA7cW5
	 zTLpJ+ZvJjSJcFJGRVcqq8MGrL+s7Kw2pvPUHiFc/QVMha4+ZZ+FMD3IxJDiRt7XlWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797880075;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=B2N8rjZ1U5crEFthDZHBFeOLvUoy/KW+9ZNF/lJBsSk=;
	b=2IZ0pn41PDGML57/D3WkBqgBknfDHVs2W7qPRq2fmb4rQIFoh3rdGA+oa8VbTGB/hsEP
	 6L59Ocpk75vHRBF+abOpIOYZG+Q/lV5UWxPKoucpmWr6meLiZVn8ene2ZYmbZaUrLY2nn
	 IuOFwHps2JoMXjUhoqByj5u9gOANulK5omlZ8CX2+uy7RYI9Zvr+kHUD+7tHiO30x6x4m
	 VOGM3kDsZt3ZF0CuJ4cpvptVNmeEb9VYpSV/rkrxt/amCpfcxKEMAgMvd2tY+7gG0TdML
	 aIuS5oRGnVhOoFHdhpcxVpZ9PTxQux7ZEdcZdyaAX5wf+RE5xXKw5yD5hRZSBsRLE3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OzZuXXhP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DAB6606A685;
	Mon, 21 Dec 2026 19:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OzZuXXhP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F0741F000DD;
	Mon, 21 Dec 2026 19:07:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797880075;
	bh=B2N8rjZ1U5crEFthDZHBFeOLvUoy/KW+9ZNF/lJBsSk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OzZuXXhPwfEXctLpxe5Di6VJ6fQPIhKqFxWSAmsr4jprizkbx9obS29RmUfLd94mW
	 3CUdZ6Rt5JWLJS3hUYcSMqUyPKMexEAN399VrbyQRpR32wSjRTDo4D1qJM6K7qXsQm
	 8fE8x8Rjb2IlUU/kkGT3ETfo/BHCCpVYuGp4OkqNpCQW7qf2gEf+R4RXSB5BpUoYZD
	 faDz9+uZ7pIMZMBWBjzZOXb/z6fSIcv/E8plL/eKaLYX5pecYL6UXdPgwGqn+G4NWQ
	 6qOIwn14zd0X16zyTh4gVdi46fjvAnC32FTl7cKTMdXBBpkc1958F3z5uR5ZUwiRF8
	 zGkjJi5DCpD6Q==
Date: Mon, 21 Dec 2026 19:07:49 +0000
From: Conor Dooley <conor@kernel.org>
To: Joshua Crofts <crofts@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, NanamiKite <nanami@yosoro.hk>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Siratul Islam <siratul.islam@linux.dev>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: iio: imu: Add QST QMI8658C
Message-ID: <20261221-umbilical-oboe-77f809496043@spud>
References: <20261221-arcane-termite-of-prestige-81caa6@quoll>
 <tencent_CE67A072AA2AC05CA13351F840EF0A802806@qq.com>
 <5f1fa5d5-f929-4825-a434-8aff0d90e2f6@kernel.org>
 <tencent_0710390C1CAF1C895E0462A5C2008015AE0A@qq.com>
 <f67e8ef4-0a97-4a36-a877-0885bb7c2beb@kernel.org>
 <tencent_2F206AAA1C8068A13B91C6C0D0CA97284606@qq.com>
 <df04ae86-f86e-4939-a9e0-41fd955c608f@kernel.org>
 <tencent_B1C0002485A14434034B2B1EA2CB819AA908@qq.com>
 <b933737b-8511-482c-ad7c-bf2fc2d3194c@kernel.org>
 <68863b28-1d39-4358-a05e-31bcfa631feb@kernel.org>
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
	protocol="application/pgp-signature"; boundary="decdVyqgn6uWmvG9"
Content-Disposition: inline
In-Reply-To: <68863b28-1d39-4358-a05e-31bcfa631feb@kernel.org>

--decdVyqgn6uWmvG9
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 05:50:07PM +0100, Joshua Crofts wrote:
> On 21-Dec-26 15:19, Krzysztof Kozlowski wrote:
> > On 21/12/2026 13:00, NanamiKite wrote:
> >> On Mon, 21 Dec 2026 12:38:44 +0100
> >> Krzysztof Kozlowski <krzk@kernel.org> wrote:
> >>=20
> >>> It is a completely standard requirement, mentioned on the lists many
> >>> times already, one of the easier ways to fulfill the known identity.
> >>=20
> >> As an alternative to a keyring signature, my public record under this
> >> handle and email is on GitHub (https://github.com/NanamiKite), with
> >> public projects and upstream contributions to Hamlib, libwacom, and
> >> the kernel.
> >=20
> > This does not solve any "known" aspect of identity (or rather
> > "unknown"), at least to me.
> >=20
> >>=20
> >> Does this suffice, or what non-PGP alternative would you accept?
> >=20
> > Whatever makes the identity known to someone from the community. PGP is
> > the easiest thus I proposed that one, but people also meet and verify
> > others identity that way.
> AFAIK this is probably the first time I'm seeing someone request a PGP key
> from someone with a "known identity" instead of a legal name in the SOB (=
then again
> I haven't been around a long time). There were a few patches in IIO that =
were
> applied only after a Google search of the user's name and their name popp=
ed up
> in other projects, github repos etc.

> If NanamiKite already has commits merged/queued for mainline, I think thi=
s point
> is moot?

I'm not willing to ack patches submitted under online handles unless
someone I think is credible has vouched for them.

--decdVyqgn6uWmvG9
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayl5AwAKCRB4tDGHoIJi
0j2RAP9YYY/V48hW7BaF7z64g00jgRdeialC1jH6sppwyCtxPAD/adtDmYGwrjYY
An3cZR2SIJUlmC0Cra4Uvo0PtEr5JQc=
=tZlJ
-----END PGP SIGNATURE-----

--decdVyqgn6uWmvG9--
