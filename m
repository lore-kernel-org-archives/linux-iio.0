Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797884502;
	b=ilayB3XpHEimC7ytOzRK01EyJuSseqmUC8vl130FNRzbPTt4ggKpU+JtO7btifaAzjge
	 EHm4rh89q5VtbNGXGyhPp6NMc2fYh1hJIE7JDD5WWvdHa1utEJTugot8RjLE1WR12UJpE
	 ezCY5ZjwvEsNpI9i0AYjK6iGuY58WqTHQo7isxdsIBvoLzyw+NtmPTAYp4/SnUQZM6bIL
	 BSA3lsd5lu1cUwXnYMUXoj1mDAt6zS0rwhkAB8zYausHy9HQQ6tX3VJE4B/mUj6z2sb9C
	 WfrG/FvBU6IFH2SLE6wsK6RJdToUcDT4HGjUCdy2cORqZ0qF1uLS84G805wVNMqtoAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797884502;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7AhxdBZ+6GZ5Qxf0HzKGcIqs4qQwfyAgrvmP5CZcxi4=;
	b=j9sXTGgh21Okzion+YnisxbB6/QjPGHFLtk65sv67lya7GZE+2mYDjR+j8tdIlw0Hru5
	 33/fThUbg4JmTLw8pzPAYc2/wfiGUpZqaM2zxs9RQ8kUyymyS1ETQPTrAZAMW3Nrfx5nw
	 tunm1jiswnJ+jTJwwnkTPZF7px18gv/HWmJzNcTRziKQe3zMDRwZ+LcSXHmT/1Gg2mgv4
	 ZIjDK6RNWR+BsgyXGlPj1rFaeWylNU+WOFk9T+vJKzW4+g4lO6GJKExbOkXCk7IxAl5lz
	 K/Uqt8vApnV7iWT+95x4l6bCwbviiFjBWkucauBFb2bdeqEgkiYgwF3w9hE9MB53aqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bIAhgKQh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFCE0606A31A;
	Mon, 21 Dec 2026 20:21:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bIAhgKQh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E676E1F000D9;
	Mon, 21 Dec 2026 20:21:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797884501;
	bh=7AhxdBZ+6GZ5Qxf0HzKGcIqs4qQwfyAgrvmP5CZcxi4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bIAhgKQh8XHYbVkonj0Po77R75/XFPO8irmlnH4pqjp/0US5+8UP4OApHsigjN8eg
	 0NNI6WqpnEk81ZuVcl21fJRxsBRQbn4GzNUY2I05tODfGadxqUo7yRWg183mYd84E/
	 xe6W/YQTV8r3OU/j+QQ4YjClb8Ylhy/J1KPpCi+XTxSIHV8pNCR3QzDBGV5oDxg5Rp
	 BEsHKTy5x+Qo4b6Ox/HdYHTX8mnz1bsmHjFnSD9MwAn6ZA0pPjxcc6tbBmQ2B6qK46
	 qAyeCnz8mymZX/nqPKynJoth4FPdjPPIjMvqNPQxW/4aM2g1NWrrT+M5yz43CWNUYU
	 mICK49RJFTPKg==
Date: Mon, 21 Dec 2026 20:21:35 +0000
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
	linux-mediatek@lists.infradead.org,
	Ben Grisdale <bengris32@protonmail.ch>
Subject: Re: [PATCH 1/4] dt-bindings: iio: adc: mediatek,mt2701-auxadc: Add
 support for calibration
Message-ID: <20261221-skinless-unkempt-19ebe6628e43@spud>
References: <20261219-6768-adc-v1-0-6f05e5eb6d37@protonmail.com>
 <20261219-6768-adc-v1-1-6f05e5eb6d37@protonmail.com>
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
	protocol="application/pgp-signature"; boundary="dItpV/PrFtLncQ/9"
Content-Disposition: inline
In-Reply-To: <20261219-6768-adc-v1-1-6f05e5eb6d37@protonmail.com>

--dItpV/PrFtLncQ/9
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--dItpV/PrFtLncQ/9
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaymKTwAKCRB4tDGHoIJi
0iOdAQC0CPr/Y+rcHRkhpvuQcU5+7s7Fs/SCxgiVCTU9wHmkfAEA1N2XJ8qlKGW3
p89ZYhC8OZuD+Saop4E9ZSVn3t/JOQk=
=IV2/
-----END PGP SIGNATURE-----

--dItpV/PrFtLncQ/9--
