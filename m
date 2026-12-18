Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616677;
	b=JmCncbFDXqqm3/g1cBEQQqLYpU4hkdOD5+iON/Q3QMy/1jTFHTloHl+jbDztZvOan+PA
	 jvokkyso1weUKBxePnSNsKkXtHlnh7GzHdpnBG2b+1A0JLZdoFHsHgxT2yfUlep+h8p3G
	 /y7AnURpzfBoxJEdxUGnVUMzXBzpQoe5OGh1IKeNI/CwrNLcknP9C5jCGEv4SstxbH4kz
	 gjbEw/dXfIxlWMoHnzYZz5ZPCrhwJluPnHpfVq6s7Izrl+hNenha3DJeAwF2Y27+vWYmt
	 /IN5em3CxcSNDltawMGOiqVzG8iMUjoVxmb1OhpOhq9QXeupmGxbvY3tIWWwMZ7EFKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616677;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RavcexE8r6y14o2PYrsXCGHY9Z8OztfxiIZAwAkZ8MA=;
	b=eOTxODuZflECb3SAgxetVvZOxV30uTVlK5Tb7A1AsvmvbKuZ9NCnBva7Beahz1nbwxbp
	 EnZt1hIVfb4p/GkxUiI09Q55eANhazVlv1NP9SsYZE/T1hX81HWO9aQH7aAbQTFV7lkNR
	 qv2SL9h5OAtLm9WeRwzgVVK8NGpInRFNdfwLuLTZM8L5QeUgYFdnb8DAF1VkmhkOORubw
	 TcBM/R/BXp669uLCYb4Su0m8C4T/4rKfsF0Gx+vemehg0A47VjO/xIK/VKxxB2MM4gnSW
	 fHBeFnaGD59ozAhdTMCvM1OoQSmbsH2uzaU2GlvMpGJP6bWepNCFTBd0nerrQ2RQfbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gTwjf45Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B568606A32D;
	Fri, 18 Dec 2026 17:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gTwjf45Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 611161F000DC;
	Fri, 18 Dec 2026 17:57:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616676;
	bh=RavcexE8r6y14o2PYrsXCGHY9Z8OztfxiIZAwAkZ8MA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=gTwjf45QA+Lv1Cbq2iGTsPn+75WuB4Ff8hrtBjowb0EhY7ukMhIcE4G/6wcOt7nLY
	 BvtCoAYSWFOFZEX/WgwvGcbHMGwqhu42no3WEPOt8Odo6k9XkZsh3Db644xUWDz1YA
	 5Thpx9EZaKsEUlHGQ22fcMBZ3vtZkRsn4X+xe5mgt6jxHhp52tfuC5eYeul1QeNDix
	 vzTOarUJ1JfXBmPROIlHC1raorW104K7cHnjtyA8zlQzMxie/H7DCJD99otTbyxYhL
	 QNxGhL88B6hWfpHX0Ec+gxj68uxtnSnlU3rEH4zjj/sAvnpMiX1vYcq9FtO0vDUzuR
	 nfVMt0IFl7rug==
Date: Fri, 18 Dec 2026 17:57:46 +0000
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
Message-ID: <20261218175746.190cd651@jic23-hlaptop>
In-Reply-To: <20261216135248.4eb6b42b6b3b4902@analog.com>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
	<20261207-admv1355-driver-v1-2-4d025b50725c@analog.com>
	<20261214183126.d5b222dc3a747a44@analog.com>
	<rzpqwv2p2iazrhi5eawpa4blljrus4tqemdew32mz3y2zjpa5o@kmejqjqsufr4>
	<20261215113012.50ff92155b256a65@analog.com>
	<20261216004707.59454aeb@jic23-hlaptop>
	<kgsr2qog5si72rlh3mbrv2jogfdtoabnoqabxoop42idqwxr4x@fceyrqr25xe2>
	<20261216131125.5121c628170d304f@analog.com>
	<20261216135248.4eb6b42b6b3b4902@analog.com>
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

On Wed, 16 Dec 2026 13:52:48 +0000
Nuno S=C3=A1 <nuno.sa@analog.com> wrote:

> On Wed, 16 Dec 2026 13:11:25 +0000, Nuno S=C3=A1 wrote:
> > On Wed, 16 Dec 2026 09:51:25 +0000, Rodrigo Alencar wrote: =20
> > > On 16/12/26 00:47, Jonathan Cameron wrote: =20
> > > >  =20
> > > > > > > > +static const struct iio_chan_spec_ext_info admv1355_lo_iq_=
ext_info[] =3D {
> > > > > > > > +	{
> > > > > > > > +		.name =3D "calibphase",   =20
> > > > > > >=20
> > > > > > > We already have calibbias and caliboffset so maybe this can b=
e supported
> > > > > > > though the "usual" mechanics? I can see Jonathan wanting at l=
east a
> > > > > > > second user of it though...   =20
> > > > > >
> > > > > > admv1013 also has a calibphase attr, but in a differential chan=
nel.
> > > > > > Then, maybe I could have it documented under:
> > > > > >
> > > > > > 	Documentation/ABI/testing/sysfs-bus-iio-frequency   =20
> > > > >=20
> > > > > Also meant that maybe it's time to move it to a normal channel at=
tr
> > > > > mask. Up to Jonathan though. =20
> > > >=20
> > > > This one is 'natural' enough that I think that is a good idea.
> > > > However I think we just ran out of space.
> > > > So we'd need to add a new set of info_mask_* and the available
> > > > counter parts.
> > > >=20
> > > > I don't have a particularly clean solution for that.
> > > >=20
> > > > Can either go u64 for each of them and have to bounce
> > > > them through bitmap_from_u64() to use the iterators or
> > > > add more unsigned longs.  I guess the first 32 lasted us
> > > > quite a while so another 32 bits should take us through
> > > > a few years.  After that we'll have to just add additional
> > > > elements and have some.  So my preference is use u64 and
> > > > have slightly more complex core code and set with BIT_ULL()
> > > > for the upper bits.
> > > >=20
> > > > Means each iio_chan_spec on 32 bit goes up by 32bytes, but
> > > > no impact on 64 bit systems.
> > > >=20
> > > > Whilst I have been assuming we'd need to do that sooner or later
> > > > it feels a bit mean to make it Rodrigo's problem. =20
> > >
> > > I would not bother. However, read_raw() and write_raw() callbacks use:
> > >
> > > 	long mask =20
> >
> > Indeed that's a problem. Not the first time we get hit by something like
> > this. I know it's not very encouraged (new typedefs) but for things like
> > this I really think having a specific type would make sense. Then we
> > could change this one place. =20
>=20
> Ok, not the same problem in here! long mask is not BIT(mask) :). Still ha=
ving our
> own type and helpers to handle masks could still make sense.

It was a mask a very very long time ago which is why it is rather stupidly
still called mask :(  I should have fixed it then - not sure why I didn't
given every bit of coding using it changed.   Hindsight is a wonderful
thing and all that.

That was on my long list of things to one day 'fix', but not a priority
given the churn if we pushed the renaming out to all the call backs rather
than just changing the definitions.

Jonathan=20
>=20
> >
> > Since your series also touches this, It is the same story with clock ra=
tes. If
> > we had it like
> >
> > typedef unsigned_long clkrate_hz (name does not matter much)
> >
> > Moving unsigned long to long long would be much easier without having to
> > care with all the providers callbacks.
> >
> > Something that would be future proof would be:
> >
> > typedef struct {
> > 	DECLARE_BITMAP(bits, IIO_CHAN_INFO_MAX);
> > } iio_info_mask_t;
> >
> > But bitmap would not go well with how we normally statically define our=
 masks
> > (I think it could be done with some nasty/tricky helper macros though).
> >
> > But,
> >
> > typedef u64 iio_info_mask_t
> >
> > could still be reasonable, even more if with time we have
> > helpers/accessors in core so drivers don't directly mess with it. That
> > way, it would give us more freedom to change things again if we need
> > (without having to care with a ton of users - assuming we do things
> > right of course :)).=20
> > =20
> > >
> > > as parameter. That would be a massive refactoring, unless new callbac=
ks
> > > are introduced and the old ones deprecated. Maybe that would require a
> > > separate patch series. And I suppose it would need to be done careful=
ly,
> > > for instance, instead of using val and val2, I would have an "union i=
io_val"
> > > to cover multiple formats in a single type, rather than having this i=
nteger
> > > breakdown. =20
> >
> > I mean, I don't see any other way right? Either we do something
> > incremental with new callbacks for a new info type (even if "raw" u64)
> > or just one massive patch converting all users to u64 followed by
> > Jonathan's suggestion.
> >
> > What seems to be clear is that this is something we'll have to handle
> > sooner or later.
> >
> > And FWIW, if we end up in the "big conversion" train, I can help with
> > some of them.
> >
> > - Nuno S=C3=A1
> > =20
> > > With all the above, that might be too much for now.
> > > =20
> > > >=20
> > > > Of course, maybe I can't count and we aren't there yet.
> > > >=20
> > > > Jonathan
> > > >  =20
> > >
> > > --=20
> > > Kind regards,
> > >
> > > Rodrigo Alencar =20
>=20

