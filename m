Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797192657;
	b=IKhMIIfhJKax6D+F9a7rQt/nF597otaaRKJaHi0qg49LixUw56y3Pk+2yNnoxUQRovXg
	 9l6Y2hfOO8tgQl0Q9vG+1ta4jnLBBHVg8ApomXU897Iw8ahCvTtWv4m5ubncujbF+4bbd
	 M++n63U5m94urSPqsttaBnpHEkQAbi5cjQnd7F3aXTCLf2Se4m8U2lgB2zdIOH+XiwYCX
	 /9+yOkB4RmvND8bOWa17RYFsOIkmDQRzRfuEFHKGUcr49CifDgwOhiqQqhYXVK7TMSNgD
	 A5koVioNscWVgA25+d/BliiwAXE1EB2sO8QZs7I4bhTTBlv/HGWTTwQl0kHiq6QFRQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797192657;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lXG7LHeP+r/7wDF/zsB1spH6miesm19dJ82Aw6ncT98=;
	b=rn4qw025tBrZrLxbeeOGTZMhrYe2K2lrJmJo+IrYXKLNo8SsuJ1/RensvYfcyOuo8mQz
	 23l9wttZwiDsobi6/lTcwZAjcqqcsZ0MkbSOrBjBU/QkEOJzHOQr40apwzroxb9GRqTeM
	 TZbjeR3gK82MAMTLWYi7kNKHZ7ZGnqYctet6VGTjsAC7sbtDnw6O9b8MuKDrc8E8rm57q
	 vYicOsdr8vFOcU4NNr2FQ/rpzULVn0E/+SaYhiHH6JKwYA2PqmSWYOH7Fjp2RoDwbXHlT
	 KAK39d0gdY1NFRa6srocwMybKHeP4GExrkddBVxRaKO9gL467vWYxX2uvhi1XyYZ8lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NTnbz8ot;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F73606A31D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 20:10:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NTnbz8ot
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8832F1F00936;
	Sun, 13 Dec 2026 20:10:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192657;
	bh=lXG7LHeP+r/7wDF/zsB1spH6miesm19dJ82Aw6ncT98=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=NTnbz8otIo5EY26cpK/Mz924hF3LzwVI8GN5PUS/50bLkWlU5WdfYVeDgUWkHpPGs
	 HYsg0e9S8PHqzE+rPZESvkxijr2cpQ8SnrtUyPMWtpJN2ywKWmIrzNcdImGTtGLCnm
	 /mdnKPGCNS/pEnYwiEQ2vJ2/4xi0jja+rOYLVwhZ/1HlUzJYLkZHj3tvEhLTiMOqi0
	 LEsRctWPHn+O+KzLGDyWEct1w9ZhM2JzvIKxgTfhvwGt0hBzRPiFcuVE6Hj+UxBCid
	 ZXy3lTh2S3EoxAhl+BdpHudAPgqRy3CwFKacGd9F6T6dA7UKACaf/Ym86SrP3M7sv4
	 fBBX8xeZN6z3A==
Date: Sun, 13 Dec 2026 20:10:27 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Adi =?UTF-8?B?S2FkdcWhacSH?= <kadusicadi1@gmail.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, linux@analog.com, linux-iio@vger.kernel.org
Subject: Re: [PATCH v2] iio: adc: ad_sigma_delta: use size_add() in
 ad_sigma_delta_clear_pending_event()
Message-ID: <20261213201027.00f4f3a3@jic23-hlaptop>
In-Reply-To: <axq4LR9HEtUGN4-K@ashevche-desk.local>
References: <20261210133704.40399-1-kadusicadi1@gmail.com>
	<axq4LR9HEtUGN4-K@ashevche-desk.local>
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

On Thu, 10 Dec 2026 16:33:17 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Thu, Dec 10, 2026 at 02:37:03PM +0100, Adi Kadu=C5=A1i=C4=87 wrote:
> > Use size_add() for the kzalloc() size so an overflow saturates to
> > SIZE_MAX and the allocation fails instead of being too small.
> >=20
> > This does not protect against a real issue. data_read_len is at most
> > UINT_MAX / 8 given it is the output of BITS_TO_BYTES(), which takes an
> > unsigned int as input, so the addition cannot overflow. The change
> > follows the best practice of using overflow helpers when computing
> > allocation sizes. =20
>=20
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
>=20
> > Link: https://lore.kernel.org/all/avIEiKfQIOkjgaal@ashevche-desk.local/=
 =20
>=20
> Not required for this one.
>=20
Tweaked whilst applying.


