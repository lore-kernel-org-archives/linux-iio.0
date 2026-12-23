Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066900;
	b=zmT9aZf3o0BVBKfBVi1OtrTfGEW7kyAe6fZnN8exEePzi1t3ZNpWmtn3aLjHl3W41lh0
	 OOAqNE1NhXjdE9UxDnpVAs5Tc3SRF3el1LRBQ3PfrIiU6cv8zE5XPMUG35T0n8JTUo9mX
	 TVn+bIaZG/2Em1XrHR+B9MwoeNduzESpuYB1gRH706bzcOu/mYFgMa7PV0XVMqghktat6
	 a+7ZBRhso/+j0RmAIlB8X2q9AeSkI33mGFfnY1cJYUlu4bfuBAvKpgvHKMmkwQkQAyATd
	 ZTRnUaQzWSYCMrUlS6ZjK+wq+knpb5AT0qO/crhlSZUyiLMK8bzuA/QzPCShI2sIIMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066900;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6lYabqJXjuXCmGvqVCjiSySUBwU3vTiZciMRjIcVum4=;
	b=EHW3ceki9lNpWVHUdt84rjubb0Q1UE6UvY6nV5OcZyuTDlv/eBNjT/Ap9I86xvHrzzbU
	 SMOqNrgZrOcHVta5DnBxqqdT7dZ4zJTqbBTwZAWVQx9RvjXeK0lDG/z8wiacw15OXoi4J
	 Q7pDhI9rbNlLtWLOv5cXF0+dhm7lIIsVCHbYGpK2qkPLVYLKSFsk3q8ywSu1fBi53zaxc
	 RkGBwZoYImhDMAAH6IS+4WAz9IYlvHoiZd6eq4rRGFXv0CpPnUoLdpwGhxrOs8cNBCnG+
	 bjRubaTljc4ZTCOoFtG2lIT66bjaCOmN/1iEBZbG+U+JzaWT7BT8d6zRtgxlPDn83ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QWvBf6E1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 025A4606A31A;
	Wed, 23 Dec 2026 23:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QWvBf6E1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F33F21F000D9;
	Wed, 23 Dec 2026 23:01:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798066899;
	bh=6lYabqJXjuXCmGvqVCjiSySUBwU3vTiZciMRjIcVum4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QWvBf6E190Tq5idfXyeSTY0CHGDhGk8tHmKzAMO9OjoMG+cu0Kr/5s5tl4y8G0tgO
	 0jnIR3pO00e3mVMV2vOL/DIHUp8upVQcEaGqfg46X5lYCxFiPsI1jOD4Ot+FfyazV7
	 WSDQsjmSXE2eCpruooc+C5OkPDETtIb1668Qau7brvdi/BpdY815vx0DlEwRoT07wb
	 23DWc5NXdEm57RSrIATtpvJn1hcaCcoJxILpW3yiLwaMTawp5yAJbWKgKQ0Ym2c/gz
	 VYsCgTFPk9KGFFeY5gHUN+WrglajXtHCz+JIVcitSztC4NDuj8uoh8GnlcC1xqKpmp
	 dj/zAcoVjR+aA==
Date: Wed, 23 Dec 2026 23:01:34 +0000
From: Conor Dooley <conor@kernel.org>
To: nanami@yosoro.hk
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Siratul Islam <siratul.islam@linux.dev>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/2] dt-bindings: iio: imu: Add QST QMI8658C
Message-ID: <20261223-alfalfa-perm-5cb265028c2e@spud>
References: <20261223-qmi8658-v2-v4-0-906a33f141f3@yosoro.hk>
 <20261223-qmi8658-v2-v4-1-906a33f141f3@yosoro.hk>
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
	protocol="application/pgp-signature"; boundary="E6xoKy9AwswG4neB"
Content-Disposition: inline
In-Reply-To: <20261223-qmi8658-v2-v4-1-906a33f141f3@yosoro.hk>

--E6xoKy9AwswG4neB
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--E6xoKy9AwswG4neB
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayxSzgAKCRB4tDGHoIJi
0nSEAP4iGgl2d07Cpihq9a92gJBZbxLaWA+fKGft6vdbMYwAlQD+Pi6z1OR5Ak8b
v4vPx+6Uzdd4RSV81JgQr1eQOVfV/gY=
=1Y+y
-----END PGP SIGNATURE-----

--E6xoKy9AwswG4neB--
