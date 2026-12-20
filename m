Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797770829;
	b=IS/DX8+9i3dPQacdJaDOWVkYVqk4dOyGpcp3qJF9jizi0cjj94+iQP/S/x8hSE40qayF
	 JjJDPZ/9uQ1AHwsdXA5kgln0U5kyXk8ucHXnsDYzv291wLTFN/SsConJQboxHcikIXCox
	 unP5a9hzIj7QZBmnMuTc/UtJfFoX7XgldNn0UuDVcBwwBRjJhVr74OfO65actMbOmHNNm
	 IyBFZLXBZi/vxRsBqVgcmLoX4n549EpooJOKKfUnREoZMEvIQAxaKfCptaEYWfHWkEols
	 IfRNS9Brn8gkY9yuoYfnxxdvLenVaP+xfRplrqzUQap36GWKcx4HHgge7U6E62m0J1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797770829;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HNlBZ37TRAqG3Qbef65pZn3YRs0ggfaXtOJ7kFb6or4=;
	b=nWjscd5znVMp4byupQiaKMCCeyXTg9cx+5EtTwLBHZEjQ+W9ExzkqjF1eK7xv25Wd/qP
	 l9WU1fKmvWk9Y1XylcIanhSZcXyFWehH1zrvp2Od19GYUlgp3QXbFkz+Paua2s7VafRqg
	 qfYIouvt0q9APj+ocYWKKgwLED91gFeoq1svd+WwY4Kazl680aYpsz53ycrdZXS43v6uS
	 c74Uz5d69s8fJ/vL+eJeODdGLw38zDMhx6BTstPSFhdiH/ZPh7MNY+9xqWJ+QHDVOHMAz
	 tXes6F63u5mXRgfihEiL147oV+IJH47Pko1NJoRDXTn7hLTOTI9UdNCfSIAwGvOgSYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DPwA0pdJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEDFC606A31A;
	Sun, 20 Dec 2026 12:47:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DPwA0pdJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11FDA1F000D9;
	Sun, 20 Dec 2026 12:47:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797770829;
	bh=HNlBZ37TRAqG3Qbef65pZn3YRs0ggfaXtOJ7kFb6or4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=DPwA0pdJSPCxWHj1kqqfqII8tFXSvS1I4fgsD0dNEszfpSmLRmC30Ut65ytl0ts+i
	 gjtiPFm2e/pmB9IxFuMYnCmSl2sDZ7OzGc5eUSnMJ1ogArmf9jY62aMyltYby3p+em
	 iWy+uLTQv41adnVEzEDLLJqbhjYoTfzbgM4ldOsmCoyrDkvdCZtS9cPtA30NQiVIZS
	 CMZC8/akhcjUBQrzo/bAe1nXKesjL2jVkGn1G2KAT33h5uj2ikRdS5WXxOvCw3QgnQ
	 QEvkT4QKa1ipO01oJpk5aIhE681y28MHNm9rTVcfP7pYmB/M4fKxvyGGxTltgcXd8w
	 LAGUcarWnBWHQ==
Date: Sun, 20 Dec 2026 12:46:56 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>
Cc: Rodrigo Alencar <455.rodrigo.alencar@gmail.com>, George Mois
 <george.mois@analog.com>, linux-iio@vger.kernel.org, linux@analog.com,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, Michael Hennerich
 <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 02/11] iio: frequency: admv1355: add driver
Message-ID: <20261220124656.111803f2@jic23-hlaptop>
In-Reply-To: <20261220114735.64aeefe9d8a0fb0d@analog.com>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
	<20261207-admv1355-driver-v1-2-4d025b50725c@analog.com>
	<20261214183126.d5b222dc3a747a44@analog.com>
	<rzpqwv2p2iazrhi5eawpa4blljrus4tqemdew32mz3y2zjpa5o@kmejqjqsufr4>
	<20261215113012.50ff92155b256a65@analog.com>
	<20261216004707.59454aeb@jic23-hlaptop>
	<kgsr2qog5si72rlh3mbrv2jogfdtoabnoqabxoop42idqwxr4x@fceyrqr25xe2>
	<j2bo5hshije7vm3pom5xnipo3u2u63cswfqk3mqs4dhjdiboxm@jx42aya3puir>
	<20261216134814.48df5f564e1c8178@analog.com>
	<xp4oxvrr4cqw3oclphzvjlhnttk6nrrehx6wbylxkenoxr6mkv@fl4fnsk2hggs>
	<20261216145551.c850f5dea4cb83e6@analog.com>
	<20261218181433.2bfbbe6f@jic23-hlaptop>
	<20261220114735.64aeefe9d8a0fb0d@analog.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Sun, 20 Dec 2026 11:47:35 +0000
Nuno S=C3=A1 <nuno.sa@analog.com> wrote:

> On Fri, 18 Dec 2026 18:14:33 +0000, Jonathan Cameron wrote:
> > On Wed, 16 Dec 2026 14:55:51 +0000
> > Nuno S=C3=A1 <nuno.sa@analog.com> wrote:
> > =20
> > > On Wed, 16 Dec 2026 14:11:05 +0000, Rodrigo Alencar wrote: =20
> > > > On 16/12/26 13:48, Nuno S=C3=A1 wrote:   =20
> > > > > On Wed, 16 Dec 2026 12:59:12 +0000, Rodrigo Alencar wrote:   =20
> > > > > > On 16/12/26 09:51, Rodrigo Alencar wrote:   =20
> > > > > > > On 16/12/26 00:47, Jonathan Cameron wrote:   =20
> > > > > > > >    =20
> > > > > > > > > > > > +static const struct iio_chan_spec_ext_info admv135=
5_lo_iq_ext_info[] =3D {
> > > > > > > > > > > > +	{
> > > > > > > > > > > > +		.name =3D "calibphase",     =20
> > > > > > > > > > >=20
> > > > > > > > > > > We already have calibbias and caliboffset so maybe th=
is can be supported
> > > > > > > > > > > though the "usual" mechanics? I can see Jonathan want=
ing at least a
> > > > > > > > > > > second user of it though...     =20
> > > > > > > > > >
> > > > > > > > > > admv1013 also has a calibphase attr, but in a different=
ial channel.
> > > > > > > > > > Then, maybe I could have it documented under:
> > > > > > > > > >
> > > > > > > > > > 	Documentation/ABI/testing/sysfs-bus-iio-frequency     =
=20
> > > > > > > > >=20
> > > > > > > > > Also meant that maybe it's time to move it to a normal ch=
annel attr
> > > > > > > > > mask. Up to Jonathan though.   =20
> > > > > > > >=20
> > > > > > > > This one is 'natural' enough that I think that is a good id=
ea.
> > > > > > > > However I think we just ran out of space.
> > > > > > > > So we'd need to add a new set of info_mask_* and the availa=
ble
> > > > > > > > counter parts.
> > > > > > > >=20
> > > > > > > > I don't have a particularly clean solution for that.
> > > > > > > >=20
> > > > > > > > Can either go u64 for each of them and have to bounce
> > > > > > > > them through bitmap_from_u64() to use the iterators or
> > > > > > > > add more unsigned longs.  I guess the first 32 lasted us
> > > > > > > > quite a while so another 32 bits should take us through
> > > > > > > > a few years.  After that we'll have to just add additional
> > > > > > > > elements and have some.  So my preference is use u64 and
> > > > > > > > have slightly more complex core code and set with BIT_ULL()
> > > > > > > > for the upper bits.
> > > > > > > >=20
> > > > > > > > Means each iio_chan_spec on 32 bit goes up by 32bytes, but
> > > > > > > > no impact on 64 bit systems.
> > > > > > > >=20
> > > > > > > > Whilst I have been assuming we'd need to do that sooner or =
later
> > > > > > > > it feels a bit mean to make it Rodrigo's problem.   =20
> > > > > > >=20
> > > > > > > I would not bother. However, read_raw() and write_raw() callb=
acks use:
> > > > > > >=20
> > > > > > > 	long mask
> > > > > > >=20
> > > > > > > as parameter. That would be a massive refactoring, unless new=
 callbacks
> > > > > > > are introduced and the old ones deprecated. Maybe that would =
require a
> > > > > > > separate patch series. And I suppose it would need to be done=
 carefully,
> > > > > > > for instance, instead of using val and val2, I would have an =
"union iio_val"
> > > > > > > to cover multiple formats in a single type, rather than havin=
g this integer
> > > > > > > breakdown.
> > > > > > >=20
> > > > > > > With all the above, that might be too much for now.   =20
> > > > > >
> > > > > > You can ignore my overthinking.   =20
> > > > >=20
> > > > > Which led to my own overthinking in the previous reply :). long i=
nfo is
> > > > > not really an issue   =20
> > > >
> > > > That=E2=80=99s true; I led you into an error, just as I myself was =
led into error
> > > > by the parameter name.   =20
> > >=20
> > > Yeah, I know :) =20
> >
> > Maybe given it lead you both astray and I wince everytime I see that in=
 a driver
> > it is time to rename it to element or something like that?  We can do i=
t for
> > the callback definitions with a comment to explain to anyone confused t=
hat it
> > was named mask previously then start by having new drivers use the new =
name.
> > Doing that would be less painful than flipping to an enum (we can wait =
for c23
> > to become standard in kernel to do that as it brings enum x : long)
> >
> >
> > It's in there with all the things called masks that are really bitmaps =
as
> > they aren't being used to mask anything.
> > Naming is hard, but sometimes I made some really silly decisions!
> >
> > =20
> > >  =20
> > > >   =20
> > > > >    =20
> > > > > >
> > > > > > I could not help but give it a thought. I suppose that the foll=
owing scales
> > > > > > better:
> > > > > >
> > > > > > /*
> > > > > >  * struct that covers both standard and extended attrs
> > > > > >  * (we dont need read/write func pointers for each attr)
> > > > > >  */
> > > > > > struct iio_chan_attr_info {
> > > > > > 	const char *name; // NULL for standard IIO_CHAN_INFO_* attr, n=
ot NULL for ext_info=20
> > > > > > 	unsigned int id; // IIO_CHAN_INFO_* could go beyond 64, or ext=
_info private value   =20
> > > > >=20
> > > > > If I'm not missing nothing the above could be a bit tricky. We wo=
uld
> > > > > need to make sure ext_info private value to not clash with typica=
l INFO
> > > > > stuff. Or do you mean having combined_attr_info making the distin=
ction?
> > > > > If so, not sure it's much better than the dedicated callbacks for
> > > > > ext_info attrs.   =20
> > > >
> > > > In fact, 'name' would indicate if it is an extend attr or not.
> > > > That might not look nice indeed.
> > > >   =20
> > > > > > 	unsigned int format; // write format, e.g. IIO_VAL_INT, IIO_VA=
L_INT_PLUS_MICRO, IIO_VAL_DECIMAL64_PICO, ...
> > > > > > 	enum iio_shared_by shared;
> > > > > > 	enum iio_available_type; // IIO_AVAIL_* (include IIO_AVAIL_NON=
E =3D 0 to skip available attr)
> > > > > > };
> > > > > >
> > > > > > struct iio_chan_spec {
> > > > > > 	/* ... */
> > > > > > 	union {
> > > > > > 	        const struct iio_chan_attr_info *attr_info; // new poi=
nter    =20
> > > > > > 	        const struct iio_chan_spec_ext_info *ext_info;
> > > > > > 	}
> > > > > > 	/* ... */
> > > > > > 	unsigned int combined_attr_info:1; // choose between attr_info=
 or ext_info
> > > > > > };
> > > > > >
> > > > > > union iio_val {
> > > > > > 	s64 integer64;
> > > > > > 	s64 decimal64;
> > > > > > 	struct {
> > > > > > 		s32 integer;
> > > > > > 		s32 fract;
> > > > > > 	};
> > > > > > 	struct {
> > > > > > 		s32 numerator;
> > > > > > 		s32 denominator;
> > > > > > 	} fractional;
> > > > > > 	struct {
> > > > > > 		s32 numerator;
> > > > > > 		s32 exponent;
> > > > > > 	} fractional_log2;
> > > > > > 	char character;
> > > > > > };   =20
> > > > >=20
> > > > > I do like the above union. But this is kind of a big refactor tha=
t is
> > > > > not strictly needed for having >=3D 32 masks so not sure if it sh=
ould
> > > > > depend on it.   =20
> > > >
> > > > You're right, I only went into it because I told myself new read/wr=
ite
> > > > callbacks were needed. =3D(   =20
> > >=20
> > > FWIW I'm not that convinced on the struct iio_chan_attr_info stuff bu=
t the
> > > above representation of an iio val seems interesting to me. Naturally
> > > that sill means a conversion of the existing callbacks which can
> > > definitely be done progressively. But it does require someone with the
> > > will (and time) to do it :) =20
> >
> > The problem wouldn't be doing it (llm and a few dolars) but the review
> > that there wasn't something subtle going on + the folk who would moan
> > at conferences for the pain it is causing them for backports!
> >
> > + the pain it would cause those with out of tree drivers. =20
>=20
> True! And I would be one of those suffering with all ADI out of tree
> stuff :)

Thinking a bit more on this, we could do it the slow way.
So new callbacks that we slowly transition drivers over to. Then deprecate
and remove the old interface maybe a year later (it'll take us about that
long to review all the per driver patches).

Jonathan

>=20
> - Nuno S=C3=A1
>=20

