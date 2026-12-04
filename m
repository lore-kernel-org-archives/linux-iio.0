Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406171;
	b=2Qal6Z5xFVSvUoCSZMLsC07PytSuOGhPDp58+X8RmPxdveYFUS6E9FJfqKnnV9H9pkLO
	 LeIim6CzjzPXj4qI/f1YEpPDT63M9ML+BPvXLk3eOwM3NQcH7ssuRRwMbT6oqWD98Qnbn
	 CiMnS8OIrnWPbIHouCQwfi5Xh/XzMdqkD1A2Nq8/XpLdjzdq1fbO7w3LYUvtXaOSR9fAf
	 UgDd3JiyO8/MiNHCkZHFxc28iZ0eVSWwJytguXABINLOII9KZ5x7tuxw/j/NsXnScB7eZ
	 kQ/3mrLfdl6HnhE++wwQS4dl2Gxzh0ocgJ0GY/clsmN7ntai+IGoT7J0Dyi5pH1u9eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406171;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZJuaz/iZjYfNXkGaFIsqZZ4222TAJisw9bPOIq+jNeQ=;
	b=By8x2PwTfUOjki/0lJiXbgKXkjd5gpcg7NrJyndZ4xhRb35DuiwZx5jgXLOmtOYZ8Hlr
	 shNfku+dWenbGnBvoR4jNddxuPwwXmQ/oO69W3K2q9LApaFESSRfvXCa/XFtinMOS+Wme
	 +sEphU+ahilzzOAE/SaguvyioVWXK2N7OWvRA5Dj5q1q8NxAxBqcqfrl5VpeJCG3KtWtc
	 os6FXAVPSoBy85f1pG18r2jqeibJBXOk6SDcyj43YLFfXVOSle5NIyQ79BGaeuNvwEpmJ
	 giAW4beivw48hhe/yBhlobFvtqHE78VvJ78uFC5DOYKszz8kIWvnAOkj7b5UrhOivGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZhYo3vmY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 935A3606A322;
	Fri,  4 Dec 2026 17:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZhYo3vmY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36A271F00936;
	Fri,  4 Dec 2026 17:42:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796406171;
	bh=ZJuaz/iZjYfNXkGaFIsqZZ4222TAJisw9bPOIq+jNeQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZhYo3vmY+YTJrZ8HciS28fFpmqdz6NgbALWfqDv+0mCyCYjkKPcaNStr2jbUkFhh2
	 xvhJT3sriPYeOOJ4+P4+yAZl+TmThTnJf5YWD1S5/WoKOpblzXFcnHhd3PrOaSJ/Es
	 xLIfpjOEI91lXO87J//ho6kAy/w3/aDaUnutmfOY3P6SIEN2mV4qvDURUEsHnVdL70
	 9KvtOf2K5FOfQ2JqaP4kvyso0Wr5CRsyUp0kXM5ErPkuHLTRbbNM7Lyypxz+TQ2aRn
	 iqdzmoBFOiQNFLhbbj2sWokLIh4K79MsF1Ae34BqUy8pdsgEtRamz+5pfNHflMiTRu
	 vkn4WhgbzDWYQ==
Date: Fri, 4 Dec 2026 17:42:46 +0000
From: Conor Dooley <conor@kernel.org>
To: Janani Sunil <janani.sunil@analog.com>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ana-Maria Cusco <ana-maria.cusco@analog.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux@analog.com, devicetree@vger.kernel.org,
	Janani Sunil <jananisunil.dev@gmail.com>
Subject: Re: [PATCH 04/18] dt-bindings: iio: adc: ad4170-4: Fix the voltage
 bias description
Message-ID: <20261204-swimmer-envoy-2d169d761d0a@spud>
References: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
 <20261203-ad419x-release-v1-4-18578ab50524@analog.com>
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
	protocol="application/pgp-signature"; boundary="GfkU5DxpzG21fdPw"
Content-Disposition: inline
In-Reply-To: <20261203-ad419x-release-v1-4-18578ab50524@analog.com>

--GfkU5DxpzG21fdPw
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--GfkU5DxpzG21fdPw
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxL7lgAKCRB4tDGHoIJi
0lnVAP0abj2L78WEgp9oUDt/W2NP0OoImukFWCJjy84s3umKPQEA9xfGKNP+e9FS
6bcqG7dfzckMunVAlK3F6LB0/LgTvwQ=
=734I
-----END PGP SIGNATURE-----

--GfkU5DxpzG21fdPw--
