Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797293058;
	b=zzfZC3XiXOtEBFp27T4yVzj2pK8P5yQqotgmxLCIjDm5Nkk1rmfcIPMY0Xux6K55GBSu
	 44/MzoWwmG0Uyb+5Pkv5Zyop6xFGYMrimhk1eSF4ykIehLFbMGSHaHVccrFcZkrdpxOYF
	 fzdHKI1KpJVaENxM9bkrEaEMS3JI4ZGAbbqUMmFCBJu7vkJkHMPe9UOR+H62EfqJGxOIa
	 rjeYWY6yVGmLzD9MZKbn/jpGjGRpL0HOeh5QR6TPXKqLcog7GBj25KKuxl4RKXxDAGfGz
	 XyGlflapILXjziqHV5ww4ZYIJWlbVXVfW1OPymzh96Emo0zCehE6LxL0lsacvQ2OWmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293058;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MA/i5iGWoAuxPbNYa3IvxxlFhDbmeY9s7aEVNug0Rgs=;
	b=I1cR9gtzED6W2aN9qHby4jGEOj/MXMMQmWEHgq72vY6ZuVAmc40wid3GpeTzd+PhYiEF
	 OJX+jcVp//tKB+uyx/9V3FCa7qkN07O7V3qxxwyJS2npb3GSDRL+pdhk+pa0F162TZWpp
	 wn76ZQr1Gk2Crem1d49hLXsUqZN3KMZ0LKsrzq8GZXcdlhGRZMOz3UAC8eoT+6AvGn9qb
	 2/E7MW/GXxgRqu5lQXJIOlm0jFW7F05hKVVuxecJObrz/DG/baFP4uAWhBTaQs64znjVa
	 mVskIpgcsemGgNx7YZh5YXiG70OeMgZj1m8zecTvvVUkyXIEG0Nrq1/37XCLsAiGlFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LD41h3AR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D00C5606A31D;
	Tue, 15 Dec 2026 00:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LD41h3AR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 819221F00936;
	Tue, 15 Dec 2026 00:04:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797293058;
	bh=MA/i5iGWoAuxPbNYa3IvxxlFhDbmeY9s7aEVNug0Rgs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LD41h3ARcRYADlMEgwT818CdC031TD1S6skCiXUzp+ndyo8kjHv9YwUULytMuqIVS
	 ly1ZBNoFvyCmg+s27IJpX0xOXBeKlUPFjvu9/nsGKGDVM2awVRJUHSqnwrjLhTlRe9
	 0w//ovp+gkhYdc3ee6hoUAPOHiKHRlE//FPzJWYb+yL+XuZGylzCkTJ0Cc3QTQ3WOA
	 COE518/TRMaAAq6yR2OwRYLI3Tk3lxyIro3gXH4GFrSExiZvWwDSnsLkyi7aHpbKPi
	 HWmxUqp/r+PICRO5FualsEYxbu5ggpx5hfOWqO3sVmajr3xIapuHHTOiZaknFo5yEh
	 zw4FntEUuoeYA==
Date: Tue, 15 Dec 2026 00:04:13 +0000
From: Conor Dooley <conor@kernel.org>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Janani Sunil <janani.sunil@analog.com>,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ana-Maria Cusco <ana-maria.cusco@analog.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux@analog.com, devicetree@vger.kernel.org,
	Janani Sunil <jananisunil.dev@gmail.com>
Subject: Re: [PATCH v2 17/18] dt-bindings: iio: adc: ad4170-4: Add AD4171-8,
 AD4190-8 and AD4195-8
Message-ID: <20261215-shudder-cavity-fb19062c9fa5@spud>
References: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
 <20261210-ad419x-release-v2-17-f51041539ebe@analog.com>
 <20261210-playlist-skewer-cc13c4c91d42@spud>
 <20261213192540.420685ac@jic23-hlaptop>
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
	protocol="application/pgp-signature"; boundary="rD9iNw9+cEnPcoQS"
Content-Disposition: inline
In-Reply-To: <20261213192540.420685ac@jic23-hlaptop>

--rD9iNw9+cEnPcoQS
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 07:25:40PM +0000, Jonathan Cameron wrote:
> On Thu, 10 Dec 2026 18:35:50 +0000
> Conor Dooley <conor@kernel.org> wrote:
>=20
> > On Thu, Dec 10, 2026 at 04:52:29PM +0100, Janani Sunil wrote:
> > > The AD4171-8, AD4190-8, and AD4195-8 double the analog front end of t=
he
> > > four differential input devices. They have 16 analog input pins, AIN0=
 to
> > > AIN15, plus a dedicated AINCOM pin, which CHANNEL_MAPn AINP_N/AINM_N
> > > decodes as codes 01001 to 01111 and 10000. Those codes are reserved on
> > > the four input devices, and V_BIAS and CURRENT_SOURCEn I_OUT_PIN foll=
ow
> > > the same pattern.
> > >=20
> > > The common diff-channels, single-channel and common-mode-channel
> > > constraints list the valid inputs of the four differential input
> > > devices, leaving out AIN9 to AIN15 and AINCOM, and the excitation pin
> > > constraints likewise leave out AIN9 to AIN15. Relax them to the full =
mux
> > > input and I_OUT_PIN ranges and move the four input restrictions into a
> > > conditional on those compatibles.
> > >=20
> > > The AD4190-8 and AD4195-8 share the AD4190-4 feature set, while the
> > > AD4171-8 keeps that of the AD4170-4: an integrated DAC routed to mux
> > > input 20, XTAL1 and XTAL2 pins, and four excitation current sources.
> > >=20
> > > The AD4195-4 and AD4195-8 use the same programming interface as the
> > > AD4190-4 and AD4190-8, respectively, and specify guaranteed limits for
> > > parameters such as integral nonlinearity. Give each AD4195 its AD4190
> > > counterpart as a fallback. Deprecate the standalone adi,ad4195-4
> > > compatible while keeping it valid for existing device trees. =20
> >=20
> > Hmm, I don't think that should be done at the same time. This patch
> > should just add new devices, redoing the compatibles for the existing
> > device should be a standalone patch.
>=20
> Do we care about breaking validation on out of tree dt?

If it's just validation, no.

> The driver will still work, it is just a case of getting a different
> error / warning message from the one you'd get for using a deprecated
> binding.

Is there a deprecated binding warning?

> So my gut feeling is just fix it with out keeping the deprecated entry
> in DT.  Separate patch though.

In this case, since the change is a bit gratuitous, I don't mind keeping
it. I'd only encourage dropping the current compatible setup if it is
actively broken for some reason.

--rD9iNw9+cEnPcoQS
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayCD/QAKCRB4tDGHoIJi
0i2LAQC/LpWJS1FHFVJD+jfeTBHOFH+viBbFnKlVtISNHiyuewD/V2l2nB0OkgED
mvS21/alNzQaAHkKU9x2hnP+doDHRgs=
=ihu2
-----END PGP SIGNATURE-----

--rD9iNw9+cEnPcoQS--
