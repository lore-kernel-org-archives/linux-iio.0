Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797884536;
	b=f1APJVzL0homjS+o4U4UsmlZ2X/4j5oUEMc1a6TsDCDW2bgBGrfFjrANa0JMmvz5KpzX
	 TfsuRInhKFGz2A/WY6eSMTCw8vXZcy2osykMFprIL0uqLj8wQsqzZhDSoNhfQYY6/QeCu
	 RsiEBnWJ0LsItDvahrrrToxs2X9yMJ+8P2XDvUeP3Sexecz/1CP8ZRbrKHHuvSzBRUdjY
	 dgI3YkmxGZyM5fWjD+A+2pudQZALhf12VHAuDP34ejdTOXNc2T5eg5GN4nwCHM34Luxsc
	 pKF+GG3qZ4FBonsI9sWK16XfIQOcRn8iF4ozdY8cG+bum0YWYAhAtnmqKptnOnxGXpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797884536;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3wV+jD4/OA0rw0OcPmCvVC52veP0Z96c2MPNzt6gg14=;
	b=of8VicVOv4xwHMdMhugx31L4nWiiujI2XocLlXp4MWhbFL+GwqeYHrkHAVroGoccRkHv
	 +gxA27B4bX1sTOq+XwQc1yoGhr/C3+RGjI0Yd/dt0gD3YcitaSpBg9je+Mij5/D5awWwd
	 XvfpodG3C2HSsi27EDkKzazFBwurODqlIl97JHq1pPS2NkR7S+FcqEHulPHjOmvXZlCfb
	 8bj90TsFNm8Fy59fZBvrZQwTLbclXGD9SSXr+cxRTk4v6/jpN+ZnLodveHlBU9T0uMfRE
	 6cnnjSfxdFL1TlScaRWbpY1Jsbt7SavSuvorPxGnNfiIrzA9B8ki7r9UrtM+XFrFYoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kcqqKUvF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 086A5606A31A;
	Mon, 21 Dec 2026 20:22:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kcqqKUvF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7A221F000D9;
	Mon, 21 Dec 2026 20:22:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797884535;
	bh=3wV+jD4/OA0rw0OcPmCvVC52veP0Z96c2MPNzt6gg14=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kcqqKUvFioBqTxwy4r2uLXm22ko+ej8w+wvjdasXOzbmJTP+h/l5mkxm8+fdWJb6I
	 66tTXac+vDWebau1YZPpWtVJ1XTNYG/xcL9/hdBL1pPoM3rd133C10yNUUPLFLhyEd
	 NESgznvgDtfiNwgjf5K8anfcK4aNhlxj3eb8RM79fRxTt5mmgpdOdXEC/kmmWjXB5W
	 4FabcF8KtEaGN3PwI0XcYDXRKuGA6VmduHEQFfx+wTRK3ionEUwTWyOa+iS7KcRjrM
	 22yB7EbUiRU8183aKlziDIFn0hHgmS3eHagHlTIBZ9LFIlzwnZWOCTZEdeRh/UCrtz
	 Z0UoiB4tN2SDg==
Date: Mon, 21 Dec 2026 20:22:10 +0000
From: Conor Dooley <conor@kernel.org>
To: rva333@protonmail.com
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Zhiyong Tao <zhiyong.tao@mediatek.com>, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 2/4] dt-bindings: iio: adc: mediatek,mt2701-auxadc: add
 mt6768
Message-ID: <20261221-water-external-01e7a3b84df7@spud>
References: <20261219-6768-adc-v1-0-6f05e5eb6d37@protonmail.com>
 <20261219-6768-adc-v1-2-6f05e5eb6d37@protonmail.com>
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
	protocol="application/pgp-signature"; boundary="pGLN+oSS05qOrjUc"
Content-Disposition: inline
In-Reply-To: <20261219-6768-adc-v1-2-6f05e5eb6d37@protonmail.com>

--pGLN+oSS05qOrjUc
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--pGLN+oSS05qOrjUc
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaymKcgAKCRB4tDGHoIJi
0on8AP9f7gh34moOjDjgSO/7Q9GnwP+fgq+173Kk1mCSRJ3GUAD8DcFqTqhwCjhG
YaNxEOVzc5J2sWrgfHiDJ2JmOnYCxwE=
=PC/r
-----END PGP SIGNATURE-----

--pGLN+oSS05qOrjUc--
