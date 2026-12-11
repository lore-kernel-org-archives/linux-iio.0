Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953883;
	b=XFRCn9mgty7/xetrqjz5S4Ra8v+Iep3sK8nIjj1YLwMlhTMJDNMRY+9y4Wc+hcW4jWyq
	 xc9kuu/QrgrPVifz11BTumyy2wFAz5nQBxSF9qJaFUWvjSibbjXyqDeh/ahhmVn3JBJNG
	 FB0ThsDFaTeReRx51wG9YkzqnGWqZLMhaZN7N7rtacd4MM4FLfYuBg5XbQQM9DTeNCZsB
	 2hafzqV8zIBOE1SsrJSWShnVVdIZ3MoLpuga9FOcsVJmz9zggc0afoDLHaffWGLYtj+t7
	 uB2IHN8f67z4wUth4jNxN0Ab1kCd6QLDC+C9ne2x7OXSG5SOZtnvCVmQQigXt3wFzww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953883;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=S46DKZBXYa7tacNadjus4a39BjWxkjq6E6AXeqFUliw=;
	b=hSXYBMNANTPUAlwLmXHvDvWysUiDyEb0Q2AdIF8bvIhVCfoaCAsFvy/i+5OkznQJAdUJ
	 vyqaygQ05iB9ZdM9DzBSTTKi1q5I74ynkwZGZhR9FnfPCZ7fH87tY6t/Os1uK+gAR29TN
	 zm9cP1z0FqZVJeP2Z2xXbCXvkpr3cjkluibXLqkt8T0zLmx8iQeoYTTr6ILRs//CqcP1m
	 ceLi/NXfxj2bUoMjdTi89kvn1rANbXt0TqBWh78FtHyaIVJ6sZijEmyZu9blr04JsDAWs
	 eL9FAf2xeXgsskrXVKcYYT6EVMLUGKtBB7jEQR8nicy2NPVos1jDuawNn+8xozy8EWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdvZ7vPv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C9E606A336;
	Fri, 11 Dec 2026 01:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdvZ7vPv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C4881F00A04;
	Fri, 11 Dec 2026 01:51:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796953882;
	bh=S46DKZBXYa7tacNadjus4a39BjWxkjq6E6AXeqFUliw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=DdvZ7vPvj32myoCKjuTEdWjHIyugPM+ODjh1R5z4rWrt/6Zn+QxDXKZCjqEW+lpcN
	 SXHj2qBxEVHO3hmdG66lZLucMTL5b5eCEm5BMXikWX9JvdNB5vCc+kJBpQpLAixwm6
	 NODdwSFS0epklsHdMRMrv4qHhiqgRB+gH/yce87N6R06Cptus3uplxHjo9UPXHMgk0
	 LtpE1XaKQbDq6fkV1zGHAjitK2q1BV5UxENEhkN8BkR2XnvUt9Sl2NsZZbb6iseT8G
	 EUE9y04D5RZykLwImKZlF364YV7QlTJMR545R6/TPV1JfYPYzFbiCFbWGMY2kltBNw
	 /tOIsTVhQFOug==
Date: Fri, 11 Dec 2026 01:51:17 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux@analog.com, Michael Hennerich
 <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Arnd
 Bergmann <arnd@arndb.de>
Subject: Re: [PATCH v2 11/11] iio: adc: ad7793: add firmware support
Message-ID: <20261211015117.35dcb23d@jic23-hlaptop>
In-Reply-To: <20261210125415.08176bf2ea81bd21@analog.com>
References: <20261202-iio-adi-legacy-platdata-v2-0-0fd64abe73f4@analog.com>
	<20261202-iio-adi-legacy-platdata-v2-11-0fd64abe73f4@analog.com>
	<axKuGWDVqze8JLqq@ashevche-desk.local>
	<20261207142129.4a743524a987353c@analog.com>
	<axbexYpnbjs3hhGk@ashevche-desk.local>
	<20261210125415.08176bf2ea81bd21@analog.com>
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


> > > > > +	cfg->refsel =3D AD7793_REFSEL_INTERNAL;
> > > > > +	for (unsigned int i =3D 0; i < ARRAY_SIZE(refin_names); i++) {
> > > > > +		ret =3D devm_regulator_get_enable_read_voltage(dev, refin_name=
s[i]);
> > > > > +		if (ret < 0 && ret !=3D -ENODEV)
> > > > > +			return dev_err_probe(dev, ret, "Failed to get %s voltage\n",
> > > > > +					     refin_names[i]);
> > > > > +		if (ret =3D=3D -ENODEV)
> > > > > +			continue; =20
> > > >
> > > > Deduplicate ENODEV check, we do this with if-else-if chain. =20
> > >=20
> > > If you mean:
> > >=20
> > > if (ret =3D=3D -ENODEV)
> > > 	continue;
> > > else if (ret < 0)
> > > 	return dev_err_probe();
> > >=20
> > > I really feel it's just style preference. You don't want the duplicat=
ed
> > > ENODEV while I prefer to check for errors first. So I'll prefer not to
> > > change the above unless Jonathan steps in and asks for it :) =20
> >
> > It's really harder to read when the same error code is checked twice or=
 more
> > (Why? =E2=80=94 this is the Q reader may ask). =20
>=20
> Still not convinced tbh. Still mainly feels like style preference to me. =
Also,
> a similar flavor of the above is already used throughout IIO.
>=20
> So I'll keep my original "only changing it if Jonathan feels strong about=
 it".

Both styles are fine by me.

>=20
> - Nuno S=C3=A1
>=20
> >
> > --=20
> > With Best Regards,
> > Andy Shevchenko =20
>=20

