Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797799036;
	b=wxuAT2fOgFWPqwfl58FNF91E9zJqJa5fKooE51VafcZQeUVvyTFrv/O6fBLZjf/GTutd
	 p05zLDjAU93zwVH3dD8E3julfme6D87yRg19j8HUq8gL/h7QgU5eJCM91ywHmE8ItC60S
	 XTt9+/8xKIDQgp3PTZTbvMf0oKIKxBv0IK+mg+FTzciKx08SLQ6gB6pLogu0dmZHlDewX
	 Sr4FRY1S8Q7WLmwEpiStx9vmVaaeAw7mKPoeNrnHP5rrssw2RWdBFb49ZGZvDHaEfQGUG
	 YdIe8dGYN/qmFLqp8am5/GOKLTiVmVBDWciSVrSFfxZRfgVplvPgJOnWKhbCrVG66bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797799036;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qpm9dLIRhmU7+Elp5XTVdsXsiSxPMgHwYKfBFeJI7p8=;
	b=nIk+Hio3x0qKskbH93/Xdolhj61cw29nY3qtlWSnY33v9q/O8dIWVemaKU98/EBl0DHU
	 UVerG3+RslBvCcjb+U61pRvH1Pmu1ATAe5mBhThAe9Jfbkz3yIdKO0DjEStKYI91jg5x2
	 EMd9Mw5SXO4EheDi0vodW44+94aqCirOEiN2/RmamlHAV4Mszow5+crGgbhvljce75wzW
	 qGR7AmUjRTEmhWa+pMj+k23I8cu0a80dSJxUV4TvuJ5KMpmnHxYQtXoInrWYDPGuTNl7m
	 JodBwHUnpIiZFGhUGYa6JpMOZ4ne5q7kuEc62BxTg1dr6hWsGty4ePISJTEMMNbJQLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e3EkXuRA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2084A606A31A;
	Sun, 20 Dec 2026 20:37:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e3EkXuRA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E41141F000D9;
	Sun, 20 Dec 2026 20:37:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797799035;
	bh=qpm9dLIRhmU7+Elp5XTVdsXsiSxPMgHwYKfBFeJI7p8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=e3EkXuRAD+CJHsS+7rZkXz2kQdty+Tki0u7x5zOG456fE+eWv/KUoxE2xvj6dbmFb
	 znYqUUci9DCaEqrHXJ5o+jqQAcrrlq5kXyQiT1mcQaJhKVcCunjAPOqxPh0xuiTOKk
	 HjyXXAKqbChi85g/sUQUJchK4ZWYiHwroHbTyKK1p1v3cJUAviMC8VWfGZz4EUhYJJ
	 oA0T0AvYFoVjZkEK73I0MRSxlGf6crvJxdf0Eo5Z4HRuJZuw3gcCWH/toG7StS3Lnp
	 NlWXrBDZWsUgu7THG47bLW5sXywNEEIR8bLpZRGlO5f1j6xChdjruEP4nb5l7pz7LN
	 MqWv4dXrPPRGg==
Date: Sun, 20 Dec 2026 20:37:05 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, linux-iio@vger.kernel.org,
 Michael Hennerich <Michael.Hennerich@analog.com>, linux@analog.com, David
 Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, Pop
 Ioan Daniel <pop.ioan-daniel@analog.com>, stable@vger.kernel.org
Subject: Re: [PATCH] iio: adc: ad7405: fix missing BIT() in
 info_mask_shared_by_all
Message-ID: <20261220203705.0887051d@jic23-hlaptop>
In-Reply-To: <ayLVSaBw5biMV7C6@ashevche-desk.local>
References: <20261216-iio-fix-ad7405-v1-1-46be84152820@analog.com>
	<ayLVSaBw5biMV7C6@ashevche-desk.local>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Wed, 16 Dec 2026 20:15:37 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Wed, Dec 16, 2026 at 02:56:43PM +0000, Nuno S=C3=A1 wrote:
> > IIO_CHAN_INFO_SAMP_FREQ must be wrapped in BIT() when used in a mask.
> > Instead, plain IIO_CHAN_INFO_SAMP_FREQ was used enabling ABI not really
> > supported by the driver (and not exposing the supported one). =20
>=20
> Good catch!
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
>=20
Ouch. Applied to the fixes-togreg-for-7.5 branch of iio.git.

Thanks,

Jonathan


