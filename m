Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796602735;
	b=zVold1W6P/fvECm4RK0coa9ADa1intl/QXf/iiToWAoOImiwRqfI95thphtc1Ar54jDi
	 EKvKieCtH6zG2tNdagvzvoj3tXe4esXJjB0RZg0Axcg02VfFUlRIlq+74cw0HbuThBnUm
	 nLEP5y7CE0o2X6o/NpcdaMMDs812SmAgJFGdkdQDaatsK63Y/bj6ZrFgyGh9fvNrPZiB9
	 3yWdOPnbfrmfVz5OdDkQadLSM9LPgWjC0xwO/b9X16lZkDJiDDoqfqzl+Wu1EnzUAtWew
	 iKBNjOuv9KZdgYW8HB10BO1DHJzheR+k+WOroFBVNjf9ejST6deBolbTHgLbqGtrSZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796602735;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kG/6p06OwcdYKfDcJSU6dAEX+axHqxV5LBixX3FXyNM=;
	b=CdVNOAzRJ9DEteeqEPkNg6KhIbtCf0CD6KOvffoLTx1MD9H9nG5ScOBbo/XtmtbO6HM+
	 2SO13rRpgqi5EDk0Cnw2j9t9vB4EBegjzRNQFTkZztCUTMMSXSJeAC7qHAzqOGzVzpF8X
	 tqSHqOrgvFNT9aooa4hzO1bWqoYQO7cl4hGZEP+OFhRtTbkEnPoC0z5GrQo/Ld6wcxOKv
	 mXUrHQF1jBL1d5HbKFfWkTykm1q57E93f2uxCALj4VTZKl1seGeIaSgLWJHjDCOH04xQ5
	 /LfndLSSNOHdHyUE9eDEtPEGzlHZp5RICmxosjHPJHE83hQf5Fbm22X3CAzfWhA7nIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jONG0l2Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0221606A31F
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 00:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jONG0l2Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 439991F00936;
	Mon,  7 Dec 2026 00:18:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796602734;
	bh=kG/6p06OwcdYKfDcJSU6dAEX+axHqxV5LBixX3FXyNM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jONG0l2YWks2Zb9iTbJyUOLL/vXdznDJB3zVRz4FH2W5xxDpohiUy9KCFu3kl74Ga
	 mt0+GRppy7D44DVQ0PlIb8ZQsNc+W6dOkaDz9Xs1h6FGuA1nWE2zXX5VkpclkgXVet
	 xxqyyS6e7JVJSy4Lh50+NS6htsD0kbuFtB67LRFWxJ15bbDr2m/yPGN9p1h3VutUIR
	 Ovr/8iwP9XhVdRLDfLHBfmG3yoktHPDluiYtw3WxCZtpUwaT07GipDsBnlJ1NAgkON
	 U2UZBoZlSTVFCxF0TPZ7nIrKR9NqLzdHxbvgwhmI98zscgFjtKy1A5ACy1Ep6h2UUh
	 hWUcC1go5D7EA==
Date: Mon, 7 Dec 2026 00:18:47 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Siratul Islam <siratul.islam@linux.dev>
Cc: Adi =?UTF-8?B?S2FkdcWhacSH?= <kadusicadi1@gmail.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, linux@analog.com, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: adc: ad7768-1: check the filter index in
 ad7768_get_filter_type_attr()
Message-ID: <20261207001847.779ba0d0@jic23-hlaptop>
In-Reply-To: <708F257B-67C1-48B6-824A-A8F3684D2309@linux.dev>
References: <20261206012842.168165-1-kadusicadi1@gmail.com>
	<708F257B-67C1-48B6-824A-A8F3684D2309@linux.dev>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Mon, 7 Dec 2026 02:48:02 +0600
Siratul Islam <siratul.islam@linux.dev> wrote:

> > On Dec 6, 2026, at 7:28=E2=80=AFAM, Adi Kadu=C5=A1i=C4=87 <kadusicadi1@=
gmail.com> wrote:
> >=20
> > ad7768_get_filter_type_attr() takes the 60 Hz rejection bit and the fil=
ter
> > type bits of the digital filter register together and uses them as an
> > index into ad7768_filter_regval_to_type[] without a check. These are bi=
ts
> > 7 to 4, so the index can be 0 to 15, but the table has only 12 entries,
> > and the values 12 to 15 read past the end of the table. The driver itse=
lf
> > writes only valid values, so this only happens if the chip or the bus
> > returns a bad value.
> >=20
> > Check the index against the size of the table and return -ERANGE.
> >=20
> > Signed-off-by: Adi Kadu=C5=A1i=C4=87 <kadusicadi1@gmail.com>
> > ---
> > ...
> > {
> > struct ad7768_state *st =3D iio_priv(dev);
> > int ret;
> > - unsigned int mode, mask;
> > + unsigned int mode, mask, idx; =20
> Move this line above "int ret;"
I tweaked that whilst applying.

> >=20
> > ret =3D regmap_read(st->regmap, AD7768_REG_DIGITAL_FILTER, &mode);
> > if (ret)
> > return ret;
> >=20
> > mask =3D AD7768_DIG_FIL_EN_60HZ_REJ | AD7768_DIG_FIL_FIL_MSK;
> > + idx =3D FIELD_GET(mask, mode);
> > + if (idx >=3D ARRAY_SIZE(ad7768_filter_regval_to_type))
> > + return -ERANGE; =20
> I'm not sure if it's possible to reach this, unless we somehow read some =
garbage.=20
> But a check for array out of bounds doesn't hurt.

Indeed, this stuff is defensive checking against bad values surfacing
somehow.  Good to have but not something I'd normally consider a fix
unless we had reports from users.

> > +
> > /* From the register value, get the corresponding filter type */
> > - return ad7768_filter_regval_to_type[FIELD_GET(mask, mode)];
> > + return ad7768_filter_regval_to_type[idx];
> > } =20
> ...
> Feel free to add my tag if you send a v2.
>=20
> Reviewed-by: Siratul Islam <siratul.islam@linux.dev>
> >  =20
>=20
I picked that up (well b4 did it for me ;)

Applied to the testing branch of iio.git.

Thanks,

Jonathan

>=20

