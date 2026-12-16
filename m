Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382033;
	b=dUw3Bz9hZokd+i28BZlw1KUHwHDx2Cg3X2Su2x8f9F398LXdjPFk2wR/AsjN1d13Zrfs
	 KrJSJQZT4ZmJy1TUZJkGxYhPn/K540Pr4yR96dw/oETtIKxtWXRtIbEFZ004iPFfiHk5K
	 lLHXIS5S8611w7B7GCU7MbJ46KAwarJAz8K6RInglCBPnNlJIXmRHpX56+aNirS1oxppr
	 c3leQ53Hjpm4EDyVte77l5G9mQxGyusUGOT3h0ZdwqndTW19P6ckw2rhsI/CEMEQbvTh4
	 pApOi7fm2VpfKy/C4mXqCEGO0+9PP5UfSzU7yAFozFVieLSW5OTcsoKaFqrC0LjD9Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382033;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fSY3HipEcnmTh9FWgEoGCtrOTJ4jZ5Mp6cbVXRa+w5A=;
	b=ZFdJoiNxsjwCl/hkE22UUB8BU0c1CVSR51pwXWwvMECFDVxfCrx4aFp6p1vTMNiwAiMB
	 PMETFmU8oskaoOCmDFxB0Nae8N/uneeXamtCQVvok6RuhxPUyHm0VrCTXsiRWpafiXdvz
	 bHL59zSVBNbl2iLAvrBFIXp33+LWCMbEb2GH+FtO0HrBh5Zl5N3gxacYfuenQA37393AD
	 FRSvILNnIMUxG2xTVaeiilhtMhPk7LUL25lW5WOsJ7IgGpg9s8sd3tZzqvlUvboVlacQt
	 6GxR0KPG+gHLmM6PjoGWWyy7YSsVWM8raZ6C/bIQXGuNPZKP6Pq8liBXaden9q8fIYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F3LrB9Xh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B64E4606A31D;
	Wed, 16 Dec 2026 00:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F3LrB9Xh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 365181F00936;
	Wed, 16 Dec 2026 00:47:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797382033;
	bh=fSY3HipEcnmTh9FWgEoGCtrOTJ4jZ5Mp6cbVXRa+w5A=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=F3LrB9Xh13G6ZCRUGdjB09Z3IEX+gcT1rS+h64DaMcOy64nw6UqtYH5jU6JYseeIs
	 i+h3hiAExbbYWFkjxPpbbHE/EGpOm/1RflcIZKzSxxZD/aKihS7eadnBAXThnytuh9
	 bipi760BU7eP3vEaiXrCvajTZ5XppzpgaLp4tONzFeAe/UdEoLhAgi5do8Tbjs8d/B
	 sX9rQProce9MB3sHSUo3nVBFY/hEW1xoHFuAVeOsytuWOU4Sc0qvvXA6zYUBv9MBm4
	 bfIdVkeVtHieEIEi5pyBo161Hk2QtidS4bMmlbWgwmUdxc+ebbjAPjUdNJJudwub2l
	 LFxfNlAPoRw4Q==
Date: Wed, 16 Dec 2026 00:47:07 +0000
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
Message-ID: <20261216004707.59454aeb@jic23-hlaptop>
In-Reply-To: <20261215113012.50ff92155b256a65@analog.com>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
	<20261207-admv1355-driver-v1-2-4d025b50725c@analog.com>
	<20261214183126.d5b222dc3a747a44@analog.com>
	<rzpqwv2p2iazrhi5eawpa4blljrus4tqemdew32mz3y2zjpa5o@kmejqjqsufr4>
	<20261215113012.50ff92155b256a65@analog.com>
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit


> > > > +static const struct iio_chan_spec_ext_info admv1355_lo_iq_ext_info[] = {
> > > > +	{
> > > > +		.name = "calibphase",  
> > > 
> > > We already have calibbias and caliboffset so maybe this can be supported
> > > though the "usual" mechanics? I can see Jonathan wanting at least a
> > > second user of it though...  
> >
> > admv1013 also has a calibphase attr, but in a differential channel.
> > Then, maybe I could have it documented under:
> >
> > 	Documentation/ABI/testing/sysfs-bus-iio-frequency  
> 
> Also meant that maybe it's time to move it to a normal channel attr
> mask. Up to Jonathan though.

This one is 'natural' enough that I think that is a good idea.
However I think we just ran out of space.
So we'd need to add a new set of info_mask_* and the available
counter parts.

I don't have a particularly clean solution for that.

Can either go u64 for each of them and have to bounce
them through bitmap_from_u64() to use the iterators or
add more unsigned longs.  I guess the first 32 lasted us
quite a while so another 32 bits should take us through
a few years.  After that we'll have to just add additional
elements and have some.  So my preference is use u64 and
have slightly more complex core code and set with BIT_ULL()
for the upper bits.

Means each iio_chan_spec on 32 bit goes up by 32bytes, but
no impact on 64 bit systems.

Whilst I have been assuming we'd need to do that sooner or later
it feels a bit mean to make it Rodrigo's problem.

Of course, maybe I can't count and we aren't there yet.

Jonathan

