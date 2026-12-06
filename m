Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796516797;
	b=Da75KOTGYcFNuuUzCA8c5zIRcseKiGpXIKOQQef/QMGQrdn5nQ317pO3tgVlAEuYCmr6
	 30AzDII/+hN/kj3VjR+AmPE3+HHf92OzquXLYZRhTplFgTRevFoWGyAXlAnNyQLCXh8ZJ
	 SI7hlBFnTy4baOVAAEfl2RpLFMLEvvd6zWzwP0f44O72bR+ntkedeA0bduAWASc7Svex8
	 rY3D+ovSgrgO++8uE/BWcZudbSTCFYWTdNvfPpIg7spi/aqFTzftze/Un0nS+oACeY4sS
	 Crt7dXUY+D6fHx9T4/BIGha3GcDcgXumtiE+PRsF1yeFxSWBxFVNuA2xB41RW8qWRew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796516797;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7tKM2gpQ8bqo/qYLZwdbe5zzgxD0hKQb2yv7pgUD9JI=;
	b=LWgZ0KyJHyM94tO4rf6qDhifUD1HkLHGOloX+I8diCrbnzPkQyKPMTqH/eCt/4mcAibP
	 02eWp8fDdf049zp4xcxjiA/1gozlkZmk6rMnDdiesFs3aTStka0xzZFOCqT8iLT8zb0ms
	 mpR66T3aYPYIo/QsgaZu3M5KqwFWdjg3/QnOfrYvuMKLKW/yluJzwvra/q5LGSuF/QWp6
	 CRtJgSWpBuh+cxJMc14lhKwI2e4htQgngxyIRqwjd6mzqrXeIVS7NgNQQfxIiwr17Ph8w
	 6j8h7uNqh8hDUye5iHKE96jZeOG+qc4awN+5j8aDRqsoYKfVCEjx6jmWlzu0x1TYpsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jHN0AvRp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB1AA606A31F;
	Sun,  6 Dec 2026 00:26:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jHN0AvRp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2F5F1F0093B;
	Sun,  6 Dec 2026 00:26:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796516797;
	bh=7tKM2gpQ8bqo/qYLZwdbe5zzgxD0hKQb2yv7pgUD9JI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jHN0AvRpW9toYoCIXwV3iTLGdA7LJeGvmFG10dbKBoq2aqSXZoZ/v/uYpqndjfpdQ
	 N0D1wKHman8c4z1sf2MbVQywKt0YT2MSr/iEfTPGTliZcqxyiNCsgsaCL0gvAPDJbn
	 FbegNzOzMZEU7BdYeNEsw/O83pAXn8AvBL/Jk6inhyMJpy203g8FCBo/n+A5XoSqJL
	 yi6vciE4+YmLjyc3wHmtgx6+NWJtDvRoCgxn6hIZg+tMfDgw9oKvNKJ2cSVPbz/ES3
	 tygmgxjBL2CgqbkIKpFgTg7b0aV/3GodVQStOasIdLB0DSHpInCEWHnxzpP+EBHpkx
	 BOrNAGfxRNxuw==
Date: Sun, 6 Dec 2026 00:26:30 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux@analog.com, Michael Hennerich
 <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Arnd
 Bergmann <arnd@arndb.de>, Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: Re: [PATCH v2 04/11] iio: adc: ad7791: drop platform data support
Message-ID: <20261206002630.3e111072@jic23-hlaptop>
In-Reply-To: <20261202-iio-adi-legacy-platdata-v2-4-0fd64abe73f4@analog.com>
References: <20261202-iio-adi-legacy-platdata-v2-0-0fd64abe73f4@analog.com>
	<20261202-iio-adi-legacy-platdata-v2-4-0fd64abe73f4@analog.com>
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

On Wed, 02 Dec 2026 17:05:36 +0000
Nuno S=C3=A1 <nuno.sa@analog.com> wrote:

> There are no in-tree users of struct ad7791_platform_data. Without it,
> the driver already keeps the power-on reset configuration: buffered
> mode (on parts that have a buffer), bipolar mode and no burnout
> current.
>=20
> Drop the platform data header together with the code applying it.
> As a result, ad7791_setup() can no longer fail, so make it return void.
>=20
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> Acked-by: Arnd Bergmann <arnd@arndb.de>
> Signed-off-by: Nuno S=C3=A1 <nuno.sa@analog.com>
Applied.
