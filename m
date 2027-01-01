Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798820006;
	b=X/WZZdrEiI7O7b1vHnzdX2FxY31o3ZSm5H8/Zer6rJiTMr/o7S/oXiVrvFoGViCB6bfO
	 1K1Pko1FBZrb3Rrv122uRFecJ4wWoGAaglle/W9PvT/mv5zLBZ384KjPrnhZ+SUL9jW5z
	 jUv7MtwZ6eaUOIrig9muZbiysQjLCJRVXf/z78SQMRV6axhR2oW+8sN/1s8aWgHYjiAhR
	 1+8UsOvwCD8AFNH50hoKnKjUg+kU1YyEtqP186ZUHcVWWBk4ctfrMi6vKhk6EN2jG37kL
	 jReVK2+mh4bpjQOIP8Kchkxk0x1bceS4EO9u56y2KDiyW/rMGiVLyMuusJ0RGULSGIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798820006;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lDj2HcgRWv0mQCkBJnqQ5fjSScHDngutbnwysBLKa8A=;
	b=5Da0RhGHhSDv461y0XAZyque25kvUrExcXK6Y/emzNQpn05HFE8MCXVexIY0DULNS3uS
	 xG3nR7fjHybdu3SbjL/aVg6g1+2jAm43g9tuEVoD+B0IvGKPkKe+GJR463xROun+MqEbP
	 EnLprX76d22rS5wmK6FA9Ltb3jNyN/tKoSWv19UHVxnSlq2ubNA3cEjyb9/nyevVIKyTk
	 N7Ev0XdtRdLkYRZXbwZLAu4K1qRfDEATfRmv6QXSDWcm/Fnn3GMbBCkph4e39C+P+gP10
	 JF9Ou277Tbp11Fzzdbhiptsuh981yAalOCT6IBbUEUJY6e6tsurAQ2rnUDjIhs4th7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5+ST2Ee;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12104606A31F
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 16:13:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5+ST2Ee
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A62071F000C4;
	Fri,  1 Jan 2027 16:13:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798820005;
	bh=lDj2HcgRWv0mQCkBJnqQ5fjSScHDngutbnwysBLKa8A=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=c5+ST2Ee4DFtJrYC2zvBO0tja8BjXsJMo98FVrZBlxvAfxj3pYghneF938+Q22V57
	 2MY3Lrw8hT+vRoqQq7PKEXk/Zj61OA4BxF7edIOaFSBwuURLT3tTn1iTtkAIab7gTM
	 I1E+a5ipVTaXQMJcV9W0w3M2YGuPls5HmAA8aDOyawv/0OUBcCOJEc4LLcTNV2MbCm
	 a/SyZQak22+XfbefBxCkl7ZKh/mVeVWXuP+u8WCj1OWKmKmA/kFUfzQV4B/TMgB/Xu
	 Emm36MMp6Z6lfe05ShYkCrsqr7bMBX+BuHRvFO7KXegWU196i6Zt9KnBDa3weghGsh
	 zTqg4efR41b0Q==
Date: Fri, 1 Jan 2027 16:13:17 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Bayram =?UTF-8?B?R8O2aw==?= <bayramgokdev@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rui Miguel Silva
 <rmfrfs@gmail.com>, Carlos Song <carlos.song@nxp.com>, Jianping Shen
 <Jianping.Shen@de.bosch.com>, linux-iio@vger.kernel.org
Subject: Re: [PATCH v2 1/6] iio: gyro: fxas21002c: Fix selection of the
 full-scale range
Message-ID: <20270101161317.1a8aebcf@jic23-hlaptop>
In-Reply-To: <20270101015632.1437-2-bayramgokdev@gmail.com>
References: <20270101015632.1437-1-bayramgokdev@gmail.com>
	<20270101015632.1437-2-bayramgokdev@gmail.com>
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

On Fri,  1 Jan 2027 04:56:27 +0300
Bayram G=C3=B6k <bayramgokdev@gmail.com> wrote:

> fxas21002c_range_value_from_fs() returns the index in the range table as
> the value of CTRL_REG0[FS]. The first entry of that table, 4000 dps, is
> only reachable with CTRL_REG3[FS_DOUBLE] set, so with FS_DOUBLE cleared
> the field value is one less than the index.
>=20
> fxas21002c_range_fs_from_value(), which does the opposite conversion on
> the read path, adds one to the field value when FS_DOUBLE is cleared.
> fxas21002c_range_value_from_fs() lacks the matching subtraction.
>=20
> As a result, asking for 2000, 1000 or 500 dps selects 1000, 500 or
> 250 dps. Asking for 250 dps writes 4 to a two bit field, which selects
> 2000 dps.
>=20
> Return the index minus one when FS_DOUBLE is not used.
>=20
> The field values are listed in table 35 (CTRL_REG0[FS]) and table 54
> (effect of FS_DOUBLE) of the FXAS21002C data sheet, rev. 2.1.
>=20
> Fixes: a0701b6263ae ("iio: gyro: add core driver for fxas21002c")
> Link: https://www.nxp.com/docs/en/data-sheet/FXAS21002.pdf
> Signed-off-by: Bayram G=C3=B6k <bayramgokdev@gmail.com>
All look good to me but I'm going to let these sit for a little while
so hopefully we get more eyes on them + anyone who is going to be
affected by the ABI nature of these fixes has an opportunity to comment.

I track this sort of series in patchwork, so should be no need to pin but
depending no how much new stuff comes in I may or may not come back to
a given series each review session.

Thanks,

Jonathan
