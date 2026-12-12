Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036171;
	b=cG6atxOPENQ3YJxLk8h5p53BodSp112T8WPONc2OY69yml6C2gZSA18V4B/2BRHNpYjh
	 i9c8RlBBAW3Wo+qt6X2C9jXSuAj6oDwZU+5legp6VF+PM5UXdQ2ncVC/RaPzhItiLBWk2
	 EAsBgkhy78jL7Q1W7N7j2+MMZ+oDmWUDlhwZDBbRHcsIHUkKJBI6FdTYSUlbvPHPZXujD
	 6LK7BXT3ev/ic9Ms5iLPMWM4G/+92r2E0Lb4gOCH24PSL7iG3LLUPoLXihF/X3zhiQx0m
	 j1++4loN3zqZPMBNYcm/bdSEHd+hsDIPycD4t35nWcvr3bYApQy+3+uxdPCaJtC1UTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036171;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Rgh0TYbAtMRIRMqhKy4mtSiCA7fnqXUV5gLgBtVzZTY=;
	b=2eszywLnw6sE7F0neYwTlsN59cPncIVaOwMITQqDPi8Z7Sve7E0W1tGaQcqwZrWWaNrS
	 6A+3bCasHDgnNenSGYKT2CIxOfAxe/V9+g81Dbk8xrXKQjUTm4RHnxURSH5P6JIivqtSm
	 TYAJGfWsyPL5NIjx55kVvRjRnLis89o5nekb1WCqpeJ8I2tgwsmxHkZwrvBN8MZb5v1yo
	 69umsGWbDj9hgUo4PNC5Oo7Gan/y7zBEqXvvdTrRyOJuV3+QoGI4NnmiBl7LgblZWdDu0
	 +nfImkkAOUnxcFMT9/N60JUOZaExTfA46gq/Us+jY3g4M3/KbpyrMxn2p4HbRPVIInQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OkXYDFzj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67442606A31A;
	Sat, 12 Dec 2026 00:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OkXYDFzj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E4C91F00936;
	Sat, 12 Dec 2026 00:42:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797036171;
	bh=Rgh0TYbAtMRIRMqhKy4mtSiCA7fnqXUV5gLgBtVzZTY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=OkXYDFzj9eE4YljWBXVALKfXolzFab9SQD2C1lnuB6Uuzh7V93Vd1v/TqdQxQCnf9
	 SMJsVGCaosR+XMZA0yEv6z6r3fFnCC4mQFLgcv0nQ/YsmmzW0l4WEtsKoAWXH/JCDh
	 HRThloVt8WY7S01hyZrQOtzxXdALi9Lmkw5J+U9kAeKZu/5Jil9vx1eTTj40VvLfMX
	 ILjD3n4QcYfihTshgHJyQjQoe5VddnuE0Ddne1jN406v2dSaRC7Vi2ZeFucR7ZfI4H
	 Kgf3wALwZQRCLyLhOI9SMRcumQ1KDYMaH97J3eOrFv/FFQlqwkwrirljietcQkGERC
	 zNLDMEaE+I6yg==
Date: Sat, 12 Dec 2026 00:42:45 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>
Cc: Lee Jones <lee@kernel.org>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Yasin Lee <yasin.lee.x@gmail.com>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH 02/12] iio: proximity: hx9023s: Wait for async firmware
 callback on probe failure or remove
Message-ID: <20261212004245.05765c2c@jic23-hlaptop>
In-Reply-To: <20261211165911.dac15802e7026937@analog.com>
References: <20261211153035.4095032-1-lee@kernel.org>
	<20261211153035.4095032-3-lee@kernel.org>
	<20261211165911.dac15802e7026937@analog.com>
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

On Fri, 11 Dec 2026 16:59:11 +0000
Nuno S=C3=A1 <nuno.sa@analog.com> wrote:

> On Fri, 11 Dec 2026 15:29:16 +0000, Lee Jones wrote:
> > hx9023s_probe() passes devm-managed data to request_firmware_nowait()
> > without synchronising with hx9023s_cfg_update() on subsequent probe
> > failures or device removal.  If probe fails or the device unbinds while
> > firmware loading is still pending, hx9023s_cfg_update() dereferences
> > freed data and regmap.
> >
> > Add a completion signalled on every exit path of hx9023s_cfg_update()
> > and wait on it via devm_add_action_or_reset().
> >
> > Fixes: e9ed97be4fcc ("iio: proximity: hx9023s: Added firmware file pars=
ing functionality")
> > Closes: https://sashiko.dev/#/bug/linux-fab76b8c-543d-4995-a9b2-515c1cc=
b942b
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> > --- =20
>=20
> Reviewed-by: Nuno S=C3=A1 <nuno.sa@analog.com>
Same as for previous. I'm queuing this up now on basis it looks fine
to me as well.  But I'll be rebasing on rc1 anyway before sending these
out so happy to get additional feedback in the meantime.

Thanks,
Jonathan
