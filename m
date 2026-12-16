Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413563;
	b=H8QTNyZfc5d9qGLXJ4jaRfWbBGRq/efQDBTMmjhTLrI6sC+MJu7AYGZyVVdcBnuhAFE8
	 uT5GJfiiG2fTHN4hZpLDsePheAsVHMUqVnlQFrF7/Ts3dpRUO6dZjRIwf1OA7l+Mmat/D
	 loMMonnrLJ5McjbhFyUTIEbEkdRxvSRC7kIyv2Xe6lW8P1vhh7wP2lOtxPRh1jqxm3s0O
	 zMKvV4jx5CZUUybZ9Pmaan/DmcQNy5PSKUeVmTUTLSzalnYItmUU8QT2nbcWfiANccRNr
	 ZtWSiX2PKTzc9AmN6tMreukiAYVFy9Pru64WOPoP95jMwFEzDVwRA9OOoGw728si8fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+ShuwF9JVsR7l+jUyAEu+1G9xjSEZuPaK4iycqCUrXU=;
	b=hjzbNogiUR08FgdHBxhzxvF/kbMazyUOvzsSFNP9XIaTtXGu0BpNFSFED2UVYDO186e8
	 BtoloA2crDxakpJPGCwD6nT4GmX8pno1lmz7JA+6qscAZjAJFkOJIKG9CGFQKt9xLYpzy
	 QtTi9M7UnxIP1+heUobMVE1xKD9vDO+0kGlenNY2A0y/lDXh6k622cpXDfwGY+pux3BBx
	 eHrc5EdkU/eAbz+uZUbp9ETM9mcS3HqQzUd5Z06A+dawUYbUP9VlNjaPC7wQkFKJyjlaZ
	 76LeI6k7pNGakZF2KyHvGgXWsY/B0x/PLc8nYsZIoqXE8tu2QJsVRyms9PEjpgdbu0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="lr/dqUBj";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11549606A321
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 09:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11549606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lr/dqUBj
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so17070875e9.1
        for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 01:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797413560; x=1798018360; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+ShuwF9JVsR7l+jUyAEu+1G9xjSEZuPaK4iycqCUrXU=;
        b=lr/dqUBjYrsILFOSEJWTun4V/4AGjLLVh46Sxh8kweliujYGQYVXVmwviSYk9xYhGp
         ESUNCDeznZm5KTKilqD4H96Xru7UoaZ/+GsfKMvnU3vrLX0dZGck+TrsOCcs5PlajWDY
         E7eRH8vZw5B2DXZpDe7ZAZ/ffT11Y9ntE2a49PPdruvfujKYKv8xIbTuUcGUl2lg1VtN
         /UBmos3irHIJh6fGAScej6z8uK3QBS5X42uK5j9C9WuCx2DrMbgvM7z3kwOPkrt7PG6J
         xHeRfg+7gRej3ycoTv/TH+AmKR4i6Ha0rGys6Bs4a4Ub9HoM3UF+kNpbRPNNa6f6D6nV
         YpaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413560; x=1798018360;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ShuwF9JVsR7l+jUyAEu+1G9xjSEZuPaK4iycqCUrXU=;
        b=cZFaEH4CPjLGALWVI26mMgkPC5ywOXlwN1seHszxtxPPAuuMb+MFjYBBKcQrPjsraW
         KT8DUzkaFBUuF0PLzGFrfEkoVzfaKxp+CLnqfJFHZnwb7jOpkJKCRebc/iI64nAgmdoa
         il0Fj/+nM938Z6P6xtnGEigGUKYFeK1ttWjDq5A+aVkDWnASx/Q1ORwz9jyZnIF1DLTU
         T0r6azgAldXDLhR9n4c7pdUNHIVaEhPDw+OIyY1fB3KuMA2pyEUn3LM8rRifuX9d7HF2
         FLCw5wj45ksk4B/zTRc2uSSzW9VbFhGETLlB4rmXau/vyUzMUFvaQ8j/9azsOxGGjNcy
         cYrg==
X-Forwarded-Encrypted: i=1; AL+hErHRyHqrh1BYj1aD/kFK4/2kpZ8TmlcqDgR7jrytcMuBjk8P9s0L6D1V/2wj3eOP3ip3xvJGGQn+XrQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYxpDdPuD/BnNCotF8Msft+OM4I4Owv+1OFT0MYrBocMLsCR9d
	zrwvzCFW3SrDz7Wm23TvUvkbPCTV9hZz+XGdCNetvuMw/ieLbfKb9zKQi3aA9Pw7xbo=
X-Gm-Gg: AZFdTZcnYyve4FLZ+OG2eZ8+ZFye6ctE4w/DMBiofCxtBa52eUbR+NTgkBtS69tAmXg
	zO6qM/d1UUCwNGKBPVlqVB0WU9GUz7RlFg9ub0uDHR0XH2zal603izddDdU1eYdgUW+ihSvHi1t
	fF2rUCmHn9G5QXJiOxYVn+BFlbSa86GgHcFCxr3uMuAhkMcwnsEjoOxsZX2ge5OkZcoegRHnK9B
	WbNMwkBxmKTmFLNVx05Jz/m9DMvvVeMe0aIK03x+k+vtl0KC65ECAL7hm+xK5qMGnEgf4YuSXOe
	9zDFXd9n2FKqImLE4+gVDTSfmcNZ4fSJzYdcvkrjjQP5q7VXLeS9QQytuy65jn+uFOZfmUJDGGc
	BZQ8AgvVV9Zr4DkjE85tkjLON/6sjrGtwgO8w1Tpup6UaBAXTOszFmnBFIUYjs/SF+b8luM4qXs
	otiUEZo8/Cn81ZPc3sN3jhAN/fTpAxsG6ULSmDWtlScVgQvmGEN8/YK1tbt9easlEm8AIC6SRzL
	+qHbo+asXU6t/vwG4G3Q+4C8kvkq/EL4mhw6wHV3sxllc7ARkLnef643CHmCDJJhN2IYb85fOh3
	vjZJP5wRN531PW8+bZyQtpi8qM7sr56WhlMQDGqP0gLwavjw1C2pCkf/TAEjPDu/o3nE9/wmunz
	Y5j8DBXhE1adIw2868zFLLkHdb8KvVuqM+cWHCQ==
X-Received: by 2002:a05:600c:468f:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bd934885e2mr33149805e9.1.1797413560359;
        Wed, 16 Dec 2026 01:32:40 -0800 (PST)
Received: from localhost (p200300f65f125a0899534a4ad1e99e51.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:9953:4a4a:d1e9:9e51])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm146525035e9.8.2026.12.16.01.32.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:32:38 -0800 (PST)
Date: Wed, 16 Dec 2026 10:32:35 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Olivier Moysan <olivier.moysan@foss.st.com>
Cc: Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Sumit Semwal <sumit.semwal@linaro.org>, Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, linux-iio@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, linux-media@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org, linux-sound@vger.kernel.org
Subject: Re: [PATCH v3 02/12] iio: adc: stm32-mdf: add core registration
Message-ID: <ayJaAeK_1vtuB2y3@monoceros>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
 <20261215-upstream_mdf_v2-v3-2-62589170d6fd@foss.st.com>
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
	protocol="application/pgp-signature"; boundary="knwwmgmpq4vu4lgs"
Content-Disposition: inline
In-Reply-To: <20261215-upstream_mdf_v2-v3-2-62589170d6fd@foss.st.com>


--knwwmgmpq4vu4lgs
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v3 02/12] iio: adc: stm32-mdf: add core registration
MIME-Version: 1.0

Hello,

On Tue, Dec 15, 2026 at 06:38:07PM +0100, Olivier Moysan wrote:
> +#include <linux/mod_devicetable.h>

Please don't include <linux/mod_devicetable.h>. That file is about to go
away and <linux/platform_device.h> already gives you of_device_id with
less dependencies added.

If you really want to do full IWYU (I'd say: In this case don't, just
rely on <linux/platform_device.h> for of_device_id), use
<linux/device-id/of.h> instead.

Best regards
Uwe

--knwwmgmpq4vu4lgs
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsiWq8ACgkQj4D7WH0S
/k5DFwf/X8eV1qVojShL1m7ZzrJfQ6cch9NIzYN1CjnIAKt33g5v24PG9AuLHd07
aRPVIAlEYKFP0xIT5cTlLQoXlqm9/rrYe9MAohyi2VKqeUTuutvkyqY6hl+C/yIQ
b128Le8789EV4uJjXnd4T66ww1kf4IQDu7mWHlfxANogTSx2R1DEoTWt20whqARe
PuHJGpOPB0O9s8m6KURYdakX1aU2IeGhlCpEiyWL+rxcHMBEU+rVHlxjvCL4/m6K
F4tTNDZ44aEYXPWuEm8JRfFOg3q0+hSxtHAp+5Q8L6oLc2dXZa84h33SUx/NOAgR
3zeY7h4phE9/CA0D6JpXKYFW1POpbA==
=bc/u
-----END PGP SIGNATURE-----

--knwwmgmpq4vu4lgs--
