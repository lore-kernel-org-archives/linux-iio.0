Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656106;
	b=Fd/JT5OIlaFx6GGfLfqZKLK+Z9eG2hVs5PDxo890qAlG/KQVG5clyov6VLLpq0GbnGSl
	 NrQi2aWvcK3hJ4iOeIoiw4swA8HpGXKK3r/LWMhGkCVgZZwbhDwwb4W4U0KxU+Xtz//Zs
	 R+E/cNlQxJMwNloeSd7ITnhSqfQMW+2QlC0MxL2pMxr33PX6gQ4/KG6wPXLXU8PQbjuS1
	 +boZOBGssxAF0k3Uv6lmKp+Q+keBviu8JiEhvrO7pUsQdM4BY8aFnLE4Bo+4UiWmPHf2F
	 m4VBalkbfj/Pth/SxhEhbB3EvWnd2pvGeQPHjfF/89xSC6fFDWUW2CpUjtEWXTQlqVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656106;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=b/ErKq7lDPMvbd8xNW5gtb9Jms9A7y3dmL9IyLiPz84=;
	b=UR1IYEYMNQazXGAur2weBTpZcC1B7I03UgoPrPQALdzsyb67giLK0xLAYS1dgg32FGy9
	 kc1WKweaLb1YRuIO9o4d9YWji3cKokVjFUZsfrgoUUcr+PPk8zkAVQSx8Pnlj/uwxhFWH
	 KzjN1LBaRRE1U68nql9QVlsmnynCNcV9LksDfNV4RtLSfNyIXA9cbd9rSEOC1bsn7cTiI
	 syhE5bhoch/Lng6ZJUGIwecJ0WNA+TlOip9zc4JsGn62CrC1wVWCDCxyi/iz782A5U7EN
	 2waiSs1pvwlAKcHjaKCWKxpHp4ewyDOIEkPqi5g/luVWsEBmVSkbX1b4296uussY8+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FfjDp+M+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B875606A31F;
	Wed, 30 Dec 2026 18:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FfjDp+M+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 565E71F000DC;
	Wed, 30 Dec 2026 18:41:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656106;
	bh=b/ErKq7lDPMvbd8xNW5gtb9Jms9A7y3dmL9IyLiPz84=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=FfjDp+M+Se3QYJzorlRikkxiAB/P50S/0HBhp6GIKx9TZQp91Xp5ThFGIZHMhOo1T
	 QJtfHZBeOUnl6uRkSV5nGbR1HLv582ozMSNrFiBwhXKvT3EoUwnzhRvZb+oqDFuxYC
	 qV01d2mMBjFgjinTgXrEVDF9kSBcms5MyJZhPxqWnWUW1dpQRV70ysBnhlbbJhqZa/
	 kkXF/4pm+nNesPfLHCA3lRviFJtO8LMxD4AYSAdyJ9WarXzS//9QMVEfMFr0F7gVdr
	 miWwI5ewrV/6lTSkKVNSHZIANib/RPX2bwJRcmRTh6mdI6PeZ7mYRoXVee+mCxgJ6E
	 3Ge2bgUrG05Fg==
Date: Wed, 30 Dec 2026 18:41:37 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, linux@analog.com,
 Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner
 <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Subject: Re: [PATCH v3 3/9] iio: adc: ad7793: follow IWYU principle for
 includes
Message-ID: <20261230184137.25a05f8f@jic23-hlaptop>
In-Reply-To: <ayJ-pp9ZbHTpepds@ashevche-desk.local>
References: <20261216-iio-adi-legacy-platdata-v3-0-e1f7fe5e40b4@analog.com>
	<20261216-iio-adi-legacy-platdata-v3-3-e1f7fe5e40b4@analog.com>
	<ayJ-pp9ZbHTpepds@ashevche-desk.local>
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

On Wed, 16 Dec 2026 14:05:58 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Wed, Dec 16, 2026 at 11:12:33AM +0000, Nuno S=C3=A1 wrote:
> > Follow the "include what you use" (IWYU) principle: drop the kernel.h,
> > sched.h, slab.h and err.h headers and the IIO buffer and trigger
> > headers, none of which the driver uses directly, and include the
> > headers that provide what the driver actually uses.
> >=20
> > No functional change. =20
>=20
> This one is good (but needs to be rebased on modified previous one)
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
>=20

I rebased it and applied.

Too much under review at the moment so I'm having one of those
sessions where I apply as much as possible to cut that down a bit!

Jonathan

