Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769815;
	b=Rh5vGuiPECL3Olb3/8aVUtJRmt01XiQZECYxNgUM2Kro5k89cndhIou6y/du0kLjwE05
	 95GVmSSbMt5mSi169iDq0nb6cdKl9urX3AK/vc4y+Pu0mwGilejL66jS8L1ty0a9XoONJ
	 F7pUc7V0QDTsy4F7eUo/c41rbz5aZQy4bnkf7SjINr3MGyje4PXOMKRZQsCed1P4yYw4e
	 h0tt78tewteD8vuC1NTdunZx8l3Daiq3PWUVHA5icHNPY6Ap2Dp6oMcjOfEJMVa914ogE
	 DNdENriJX+74P3Tpaw2L3LflwB4yGdOOKCIGcUb6mgT/ptnq1E55XuHglcLIdQsSH4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769815;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=6xmX4A7dRT0DGxbCjZ3mpbZwhpWd4wuZapD2eNJCvhQ=;
	b=Ut7JOaChnpcJKhAHYiFBCwBqIDBwKZa/9fe3uMCWuSzekcD4Fe7xUS7b+6nSNLEZb/xn
	 LI2yZF3m6kcfPHFPC/sreCGztirnMPZUGEiZ/V6h3F1MqH/9s+P0HXOUqejA9UESQ3/7k
	 rszSqEZhMR1p3BJRo9yCd90Qe/JGKx6r/bLA9QKyxqJoQbt9iJv76/DJaOezgb09IIB5u
	 4uxnsvmulnxlXAmCZpveKJyQFLzHiwB3HrBXldPn9KMdJQY+Hscz05MNp8NL/M7Y95BrS
	 1QOYb7SaweQcoDIFrgIphif2MXeVWHodXMQtI4m2o5Y/frkM1W2PaR+sTWQ5N6q2hJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IOj46cWI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A88606A325;
	Sun, 20 Dec 2026 12:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IOj46cWI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1724F1F000D9;
	Sun, 20 Dec 2026 12:30:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797769815;
	bh=6xmX4A7dRT0DGxbCjZ3mpbZwhpWd4wuZapD2eNJCvhQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IOj46cWI5ZnGdlj6twMeXg4NYK3ObWyXb66OdMMVN2j3goFyYDfKUHbj/VNucjA73
	 wQqDK5yd9nvG4uci5vgL8Fr2+TxIxVAHncMm4KHUoKcFSKLUDdGAdxqx+MXUaCKGzE
	 BJbXyqgwul71w2V4/cWSiV5R45z6NRJ8O/wsPAdQP9VNtxe9lSk0KczeO2QOptTFUl
	 1pp56zFx15CmnO1fiBc0xeYPE1mYsqwJqC6lBaX5uZkBuWeZe3ptXtO3Vx7pA6aCZe
	 FKyZ03qNuXQAa95V7Etz2VKRZUL3lGDak0jD294NVNqTvv9z1bz7imVBL23qfiTlEO
	 n6iDoKsF0/Q1w==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 40C903993A06; Sun, 20 Dec 2026 12:30:13 +0000 (GMT)
Date: Sun, 20 Dec 2026 12:30:13 +0000
From: Mark Brown <broonie@kernel.org>
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: Guenter Roeck <linux@roeck-us.net>, Liam Girdwood <lgirdwood@gmail.com>,
	Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	Alistair Francis <alistair@alistair23.me>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	mfd@lists.linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 1/3] dt-bindings: regulator: move silergy,sy7636a
 from mfd
Message-ID: <bf9b1ca1-2263-4599-9a6f-4185d384e7c5@sirena.org.uk>
References: <20261219162102.25791-1-pmazzini@gmail.com>
 <20261219162102.25791-2-pmazzini@gmail.com>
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
	protocol="application/pgp-signature"; boundary="tqNafrnc/dIF1BrX"
Content-Disposition: inline
In-Reply-To: <20261219162102.25791-2-pmazzini@gmail.com>
X-Cookie: Phasers locked on target, Captain.


--tqNafrnc/dIF1BrX
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sat, Dec 19, 2026 at 04:21:00PM +0000, Pablo Mazzini wrote:
> The SY7636A is bound by its regulator driver now, like the TPS65185 and
> FP9931, whose bindings are under regulator.

Please submit patches using subject lines reflecting the style for the
subsystem, this makes it easier for people to identify relevant patches.
Look at what existing commits in the area you're changing are doing and
make sure your subject lines visually resemble what they're doing.
There's no need to resubmit to fix this alone.

--tqNafrnc/dIF1BrX
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCayfKVAAKCRAv73Ows9A4
ic8IAQDPFk5+NYdxcrEeE1jQJ7E1tdEewEjPOeg7CgF3AY408gD+JbJAL3Zttrlj
aipETP6DUODXR3qrlM4FMxy+0WkeRgM=
=v5t9
-----END PGP SIGNATURE-----

--tqNafrnc/dIF1BrX--
