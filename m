Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838776;
	b=m/Brkt7vEaAbXBJLjP0h1sB37pqV3NSgcZY9A8F1o6M4OC6FxTT7BH+iR2+2Z4maFxTF
	 Vc3uAL/HWQvh3GBZs5uIsRSsCI2qcSK+Sfwfh+mSnTadO+MFGG8gdrlGdSkjt6KqDNx3L
	 A+A4VY/x/9BZ7UUH4MHza+g7BJvAf8fRUMB8ndGrpx1fiKmKNegtFRC8XiUs3ozgw3WNp
	 w0PO7SnPaJzz9au8oLznkc/qXX+hu9GEgB7g+iaZa8dpS5UF9sFBNwO57MgRT4Yv3AJBl
	 +gl9GHMao+qgrblqu5yyO15D6Se9WJrt65x8nCiDI/LCbSSR6LiIZp9Zk00B9IMSOtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838776;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Q9UM7/X4sQ3yxRIpZMmObR44wiiXHkakNnJZdU3QIio=;
	b=4hixKVjsKo16ouRgmxcVlW7QwZRDK6F/moNvDd0Hm7UG6A9sKDPsx6HGWwBl8efwhXGx
	 BlsetAeTCYBY7nOLePhZoJ/s6T7MUTbvM3ogP26nEXPIyxZtM/D6zYlR7HbATXuwNbU0F
	 2m5wMCRb+G9iqXNTtu1Q96R/a7ipiNTt//X/VGC2eYfw2NFBORAX9jnjNcgX3JALcLLJQ
	 AfdInbq/DrNxPEPHTo/jvjBAeIYDTCd8fBeHAFLoeyCDRTp/NO29YD2Y/wn71n+0GKY0z
	 iJfGmuSOvWJdQN8tCnH83aul+kl1cIo3sEBfs+nqld6XBfEOOPwMjYlfM8bt2Bc/uKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UHp+i9+r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 725FB606A31A;
	Wed,  9 Dec 2026 17:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UHp+i9+r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEECA1F0092B;
	Wed,  9 Dec 2026 17:52:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796838776;
	bh=Q9UM7/X4sQ3yxRIpZMmObR44wiiXHkakNnJZdU3QIio=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UHp+i9+rNALNCYZl3vn4ZiFiLSguMhMxLHxrRD0XzlbAkvRT+DfD7PrqINVb+Ihif
	 1pXmPguTo+Ecubj1+hCE+wIa3uDg/iyq6Ze241z1DqN4Xx27SSPVFe7sKBDnEeuGt6
	 05obB4cTucs78lz6GbKGwfQK3RLc3lMdVja0Aa7h5oQftSeqYPpBG52ZaxIqQ1DNVE
	 Q6LH5UC3tL/K0LlFmkIoAMf8PG609Xvpg57u6Rv/7Y9a2Dvil1j3qTWwL+YXmDOpxP
	 Iw8r1aOBYiT5I5Ip/OsDqR14Ty7WkYqa0ySbysXGF0HqSXlRhKesZDdHAvk1OF1oZe
	 MriXb9/3bkV7Q==
Date: Wed, 9 Dec 2026 17:52:51 +0000
From: Conor Dooley <conor@kernel.org>
To: Petr =?utf-8?Q?=C5=A0tetiar?= <ynezz@true.cz>
Cc: Jonathan Cameron <jic23@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	Petr =?utf-8?Q?=C5=A0tetiar?= <petr.stetiar@prplfoundation.org>
Subject: Re: [PATCH 1/2] dt-bindings: iio: pressure: add InvenSense ICP-20100
Message-ID: <20261209-headboard-sublevel-f35b46f16ad4@spud>
References: <20261209165318.3819642-1-ynezz@true.cz>
 <20261209165318.3819642-2-ynezz@true.cz>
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
	protocol="application/pgp-signature"; boundary="w5stQlx1oHL1rb8k"
Content-Disposition: inline
In-Reply-To: <20261209165318.3819642-2-ynezz@true.cz>

--w5stQlx1oHL1rb8k
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--w5stQlx1oHL1rb8k
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxmVcwAKCRB4tDGHoIJi
0mueAP4ztMS/L3SbC+wtT0mCVVz4oY2/7K6uYT+FfBJn/FDZ/wD+MYgP/tDubNFB
S2pAV9T9SJ4giyHXXdnKFwvaAnFH+gU=
=VXky
-----END PGP SIGNATURE-----

--w5stQlx1oHL1rb8k--
