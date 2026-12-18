Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617685;
	b=OLFJjDCQs7cmUqjeINEDYMO6Te2BMbWEzxME41HIGsjUM4tdma2DnqXirscCvDmaelKC
	 2ZI+cr4AStfR4gDO6UZ7vEGOP9BRfEn9vZRogwQMAxJUG2sRtjmwbteJN2o3+8AoddX7o
	 4cnM7eiczL4l2+HaH35UW2eE2vZJjMrZU52dKIeWZ4LeAbfunfwi7norGn2wq0l5rNweQ
	 8OJDhak9WMxfyoyEh/DAESl6U+F8QvJAz+zfEqlqlY8Vi2CdHFFqddqbw6Lex2E34iucu
	 kIQ96NK8kF+akJMzNRUcSXDHZPVMIftC88opBcEGA3vIbrzmgbv5FKszVhXw6RVncMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617685;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XFHFj5w7gtO7WyaDKRrM3DC/zBRmLpos8y3OUEAtDt4=;
	b=dybfzo84D+L/Ku5bc0FasWcgDLRuRoiJcsuXzlWM3ouJE2xw9diaHdw/5shZ2T6gY9z2
	 M5kYE3LRHnNigCqb1jWwgGivmRsWq5PNrU0xoqXKNQJdNBHkvjSf6Zva1LxUDwYJT8Mo5
	 PHbqr+Qdw6LXO42brku4rNBP3UVZajDV8Or/r7mr696o5OIO2lB5KKwJkdl2FVo9z45Q4
	 QJ20wyA1K9LIwJUHGvpohB4lUwiTCYmZQKt7+RJpHIETXRirbKMnTM7deidzgNJzbjvGo
	 EtyyoUr+TOi13Wm+qm0esoQchY6ZLEaM8EuTFlt1gb5jsCoeKBTlytKVH9kQhnNZR7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIJOWnxP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 741AC606A32F;
	Fri, 18 Dec 2026 18:14:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIJOWnxP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 956AA1F000D9;
	Fri, 18 Dec 2026 18:14:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617685;
	bh=XFHFj5w7gtO7WyaDKRrM3DC/zBRmLpos8y3OUEAtDt4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=cIJOWnxPGQEYNbLGUtygpXBuLvN1mHX3HtXL35zQn0Ra35WtILs1TEWNh1Oc8rNcV
	 sHloQf7UcVRMDpd16bH1jCaEl26by4UQaCFvsBR5FqAdnuXA3fMtC4CTYpyMuokf4d
	 3VQgMfViC5VPE1OrzA1VaNL0g5FqIY5aLGYC/CBj3LhW4r1g/29p6OPE8t4sys8D20
	 UoPwnSgx/3CoGTU1T0MsD6fOXiv1L3WXr5+5UD/B60gRv2bfdfj1a91awSda9rFV5s
	 BHDJfXyFn5E0kKhuXkgDdT1pk65P39fBU/YNvAZIRjaC/XaqNQu2Foq+QwaA3sNQbA
	 U9C34r8cx5UTg==
Date: Fri, 18 Dec 2026 18:14:33 +0000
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
Message-ID: <20261218181433.2bfbbe6f@jic23-hlaptop>
In-Reply-To: <20261216145551.c850f5dea4cb83e6@analog.com>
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

On Wed, 16 Dec 2026 14:55:51 +0000
Nuno S=C3=A1 <nuno.sa@analog.com> wrote:

> On Wed, 16 Dec 2026 14:11:05 +0000, Rodrigo Alencar wrote:
> > On 16/12/26 13:48, Nuno S=C3=A1 wrote: =20
> > > On Wed, 16 Dec 2026 12:59:12 +0000, Rodrigo Alencar wrote: =20
> > > > On 16/12/26 09:51, Rodrigo Alencar wrote: =20
> > > > > On 16/12/26 00:47, Jonathan Cameron wrote: =20
> > > > > >  =20
> > > > > > > > > > +static const struct iio_chan_spec_ext_info admv1355_lo=
_iq_ext_info[] =3D {
> > > > > > > > > > +	{
> > > > > > > > > > +		.name =3D "calibphase",   =20
> > > > > > > > >=20
> > > > > > > > > We already have calibbias and caliboffset so maybe this c=
an be supported
> > > > > > > > > though the "usual" mechanics? I can see Jonathan wanting =
at least a
> > > > > > > > > second user of it though...   =20
> > > > > > > >
> > > > > > > > admv1013 also has a calibphase attr, but in a differential =
channel.
> > > > > > > > Then, maybe I could have it documented under:
> > > > > > > >
> > > > > > > > 	Documentation/ABI/testing/sysfs-bus-iio-frequency   =20
> > > > > > >=20
> > > > > > > Also meant that maybe it's time to move it to a normal channe=
l attr
> > > > > > > mask. Up to Jonathan though. =20
> > > > > >=20
> > > > > > This one is 'natural' enough that I think that is a good idea.
> > > > > > However I think we just ran out of space.
> > > > > > So we'd need to add a new set of info_mask_* and the available
> > > > > > counter parts.
> > > > > >=20
> > > > > > I don't have a particularly clean solution for that.
> > > > > >=20
> > > > > > Can either go u64 for each of them and have to bounce
> > > > > > them through bitmap_from_u64() to use the iterators or
> > > > > > add more unsigned longs.  I guess the first 32 lasted us
> > > > > > quite a while so another 32 bits should take us through
> > > > > > a few years.  After that we'll have to just add additional
> > > > > > elements and have some.  So my preference is use u64 and
> > > > > > have slightly more complex core code and set with BIT_ULL()
> > > > > > for the upper bits.
> > > > > >=20
> > > > > > Means each iio_chan_spec on 32 bit goes up by 32bytes, but
> > > > > > no impact on 64 bit systems.
> > > > > >=20
> > > > > > Whilst I have been assuming we'd need to do that sooner or later
> > > > > > it feels a bit mean to make it Rodrigo's problem. =20
> > > > >=20
> > > > > I would not bother. However, read_raw() and write_raw() callbacks=
 use:
> > > > >=20
> > > > > 	long mask
> > > > >=20
> > > > > as parameter. That would be a massive refactoring, unless new cal=
lbacks
> > > > > are introduced and the old ones deprecated. Maybe that would requ=
ire a
> > > > > separate patch series. And I suppose it would need to be done car=
efully,
> > > > > for instance, instead of using val and val2, I would have an "uni=
on iio_val"
> > > > > to cover multiple formats in a single type, rather than having th=
is integer
> > > > > breakdown.
> > > > >=20
> > > > > With all the above, that might be too much for now. =20
> > > >
> > > > You can ignore my overthinking. =20
> > >=20
> > > Which led to my own overthinking in the previous reply :). long info =
is
> > > not really an issue =20
> >
> > That=E2=80=99s true; I led you into an error, just as I myself was led =
into error
> > by the parameter name. =20
>=20
> Yeah, I know :)

Maybe given it lead you both astray and I wince everytime I see that in a d=
river
it is time to rename it to element or something like that?  We can do it for
the callback definitions with a comment to explain to anyone confused that =
it
was named mask previously then start by having new drivers use the new name.
Doing that would be less painful than flipping to an enum (we can wait for =
c23
to become standard in kernel to do that as it brings enum x : long)


It's in there with all the things called masks that are really bitmaps as
they aren't being used to mask anything.
Naming is hard, but sometimes I made some really silly decisions!


>=20
> > =20
> > >  =20
> > > >
> > > > I could not help but give it a thought. I suppose that the followin=
g scales
> > > > better:
> > > >
> > > > /*
> > > >  * struct that covers both standard and extended attrs
> > > >  * (we dont need read/write func pointers for each attr)
> > > >  */
> > > > struct iio_chan_attr_info {
> > > > 	const char *name; // NULL for standard IIO_CHAN_INFO_* attr, not N=
ULL for ext_info=20
> > > > 	unsigned int id; // IIO_CHAN_INFO_* could go beyond 64, or ext_inf=
o private value =20
> > >=20
> > > If I'm not missing nothing the above could be a bit tricky. We would
> > > need to make sure ext_info private value to not clash with typical IN=
FO
> > > stuff. Or do you mean having combined_attr_info making the distinctio=
n?
> > > If so, not sure it's much better than the dedicated callbacks for
> > > ext_info attrs. =20
> >
> > In fact, 'name' would indicate if it is an extend attr or not.
> > That might not look nice indeed.
> > =20
> > > > 	unsigned int format; // write format, e.g. IIO_VAL_INT, IIO_VAL_IN=
T_PLUS_MICRO, IIO_VAL_DECIMAL64_PICO, ...
> > > > 	enum iio_shared_by shared;
> > > > 	enum iio_available_type; // IIO_AVAIL_* (include IIO_AVAIL_NONE =
=3D 0 to skip available attr)
> > > > };
> > > >
> > > > struct iio_chan_spec {
> > > > 	/* ... */
> > > > 	union {
> > > > 	        const struct iio_chan_attr_info *attr_info; // new pointer=
    =20
> > > > 	        const struct iio_chan_spec_ext_info *ext_info;
> > > > 	}
> > > > 	/* ... */
> > > > 	unsigned int combined_attr_info:1; // choose between attr_info or =
ext_info
> > > > };
> > > >
> > > > union iio_val {
> > > > 	s64 integer64;
> > > > 	s64 decimal64;
> > > > 	struct {
> > > > 		s32 integer;
> > > > 		s32 fract;
> > > > 	};
> > > > 	struct {
> > > > 		s32 numerator;
> > > > 		s32 denominator;
> > > > 	} fractional;
> > > > 	struct {
> > > > 		s32 numerator;
> > > > 		s32 exponent;
> > > > 	} fractional_log2;
> > > > 	char character;
> > > > }; =20
> > >=20
> > > I do like the above union. But this is kind of a big refactor that is
> > > not strictly needed for having >=3D 32 masks so not sure if it should
> > > depend on it. =20
> >
> > You're right, I only went into it because I told myself new read/write
> > callbacks were needed. =3D( =20
>=20
> FWIW I'm not that convinced on the struct iio_chan_attr_info stuff but the
> above representation of an iio val seems interesting to me. Naturally
> that sill means a conversion of the existing callbacks which can
> definitely be done progressively. But it does require someone with the
> will (and time) to do it :)

The problem wouldn't be doing it (llm and a few dolars) but the review
that there wasn't something subtle going on + the folk who would moan
at conferences for the pain it is causing them for backports!

+ the pain it would cause those with out of tree drivers.

So I think we should perhaps go there, but not necessarily now.
+ separate from today's problem!

Jonathan



>=20
> - Nuno S=C3=A1
>=20
> >
> > That makes Jonathan's proposal the easiest option forward to support =20
> > >=3D 32 masks. =20
> > =20
> > > - Nuno S=C3=A1
> > >  =20
> > > >
> > > > struct iio_info {
> > > > 	/* ... */
> > > > 	int (*read_chan_attr)(struct iio_dev *indio_dev,
> > > > 			      struct iio_chan_spec const *chan,
> > > > 			      struct iio_chan_attr_info const *info,
> > > > 			      union iio_val *val);
> > > >         int (*read_chan_attr_avail)(struct iio_dev *indio_dev,
> > > > 				    struct iio_chan_spec const *chan,
> > > > 				    struct iio_chan_attr_info const *info,
> > > > 				    const union iio_val **vals,
> > > > 				    size_t *length);
> > > > 	int (*write_chan_attr)(struct iio_dev *indio_dev,
> > > > 			       struct iio_chan_spec const *chan,
> > > > 			       struct iio_chan_attr_info const *info,
> > > > 			       union iio_val const *val);
> > > > 	/* ... */
> > > > };
> > > >
> > > > There are trade-offs involved, but all of that should cover every a=
ttribute
> > > > we may have at the moment, plus, it works as an extension without d=
river
> > > > refactoring. =20
> >
> > --=20
> > Kind regards,
> >
> > Rodrigo Alencar =20
>=20

