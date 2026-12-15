Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797293844;
	b=cfOCxA7eAWmMNoHDs4SCi04VfobtueTz5dh1U+b/tdExOrTShHQahh87ZF9NyvvbpiI5
	 8XZqBFY/KYc7ycMTLIYNKMBwnz/hZ41NzJZsLmYyx/88qwQLccIa301cVGKqjM4D4lWQP
	 DoknqkzBwpDI0fOtkoYqM0pjL+WcB8yIW5U8E3WIH02gjJO3xO0X6HzHdz8mjAdTs4q6M
	 7zUnN4Z9xYAualMqGPIFyPEDM0Sq30w8JkxfsiOc2R25510HPZEngnLW9tzAXZ3ljhyXy
	 rQjE5Ew3j4oMvD8QYex2colO8cn4pXKS7mjQI0M4BgU8+iuwokrksQWfrpJIy5hKkpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293844;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ckzrMsL5qNoAy/oBLmE6KTTVmUQPa0tdx3tUlSnW/Zc=;
	b=hVwo+F6PF8N67uxqMkLYv335jmEzgVOtQHTwPMb7aDMWfbolfX+AwqyJY4VbFqcPQkfS
	 /Mkj20WX9DTX6eK5xkM8UvFpoxnOJVyo4UAjeOcOKjgpWSy+iZjZHyVRA+8zMkv41g5Fg
	 4Bn+3vsYXSJ0cLXbcrfgHDi9Iw91mitag18uuzzUssHRgsmt8ec53/4G+XVu1p4z2BF1H
	 cIDJzG+fwiP983N49RLEy2GxdH6AQO0/w08qYYeq8ElqDMKRTv52XeFsfo6DrTeiE3OfW
	 26OG+VJvdaZvTKHzlvkSJIImXtJuqfS4VdOS7zo0OU5WmFDRnP7fCg94Q5r9wM1lESw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FlVNYjVb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE131606A31D;
	Tue, 15 Dec 2026 00:17:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FlVNYjVb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F30501F01564;
	Tue, 15 Dec 2026 00:17:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797293844;
	bh=ckzrMsL5qNoAy/oBLmE6KTTVmUQPa0tdx3tUlSnW/Zc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FlVNYjVbi3jgMSAG3/iJM1raHrbNJHwVbws5PGCDZ4xZoeVKz3QEaE2slCtWYYk1A
	 hH7c/vzhLJhVErU5YkFrNq0ah/6Nwg4xebrUCnqYDmZZQwt0dgdUvs+arkGSuN0X93
	 TZi61Z32Xoeu5w7Q9VUh0OLUd0qcyYHKMQZX+dn5wP70sXcIZfiiH42KxO5osP5VCk
	 Cqoxw7Ovqj5WL1/+3KBrDJNyqBMxoRzn0FiglB3Vzl7KDXrv7WT62tVblSTNN5ayS5
	 5cn03Zgrcf829sA618aariSRAl4Kc1QVext4o3TzqE40rQH/yCPIM+KyfbKjc5xhBm
	 vglTME3LgforQ==
Date: Tue, 15 Dec 2026 00:17:20 +0000
From: Conor Dooley <conor@kernel.org>
To: 3514767322@qq.com
Cc: Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, Guenter Roeck <linux@roeck-us.net>,
	Aurelien Jarno <aurelien@aurel32.net>,
	Maxwell Doose <maxwell@maxwelld.cc>,
	Joshua Crofts <crofts@kernel.org>
Subject: Re: [PATCH v2 1/3] dt-bindings: iio: adc: add NXP PCF8591
Message-ID: <20261215-freebase-gracious-774c34943d0e@spud>
References: <20261211-iio-pcf8591-v1-v2-0-803462724b7a@qq.com>
 <20261211-iio-pcf8591-v1-v2-1-803462724b7a@qq.com>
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
	protocol="application/pgp-signature"; boundary="2xb1JNu2alcc475T"
Content-Disposition: inline
In-Reply-To: <20261211-iio-pcf8591-v1-v2-1-803462724b7a@qq.com>

--2xb1JNu2alcc475T
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--2xb1JNu2alcc475T
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayCHEAAKCRB4tDGHoIJi
0ua3AQDAc5ekwXCAxbndnqSZnlQvR3vdMzRmNzqisvXm59EqHAD9HwS2BWIoQ3ts
ys1sQ8i4k0zy1zf+Ry5R+NYLeGiD+AM=
=0BgO
-----END PGP SIGNATURE-----

--2xb1JNu2alcc475T--
