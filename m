Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655730;
	b=5Vn/vtnxAhDN7IhO7+yBHnpE3TlzbkYzklLIAez/rq/VUwZ4V7hXCnu9iGXrL1Jq8P9I
	 IuuMweH71S/GlX3jqkiThpRkjVFV33vUylJcDP0h6zsiCupYVpcIMIQxmJ78A9KOc7250
	 6hIWBDo0nrxuhcq4Ib28lDBYFsqfGTrTKyslXLXRcnnNSkuZeW9zZPa3seNmQ2o5bSp8o
	 CvvMiKKesHHzb/oa+PfIbB33QIYoi2uFo18nw+o/AybggDKVWHDySvLreLAC+bXaRKBYA
	 9x7LmlPafsPfiXzJ1NdJV3tsVcEfQE+EgzmT3yy8Eg6k65QiTSvW6AeOFDHApuHpQJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655730;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WimZtj8w0Vh0EH5BORvzavi9l8qnoW0R+5xVuGTpeXE=;
	b=4bf6zF1ZgceEh0/bVix14tY9RXeUQhP0OW6XdcvAwbtqIi7iRAhwPpxrW2W8HI+pVKNt
	 Pzio9WPxfP17QaklfqE2b0b2gEofxa9ivYY25sThrxyKisThhly9abS0FD7wD9k4tV6WP
	 KAGXKD2yLZLd7INgRdRSZ4AGn9AuqvdRPXrlMBkiTk+iGd/+pQzDUYHRp47PRjkwm5DJl
	 GpqKnmC+5yvWfnNT/KE68ixCF0yFB+RTX9INAGk4r6A3am/pW6oQ9Msk27dVJcGuM/Izv
	 rRg5aKiKukulYJWZzxhzACb1oECRwBVmQEvKVqgE/ZhwvaZ1kZTRdOG4hqYodwHsm4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eysllswx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D149606A31F;
	Wed, 30 Dec 2026 18:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eysllswx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABAED1F000C2;
	Wed, 30 Dec 2026 18:35:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798655729;
	bh=WimZtj8w0Vh0EH5BORvzavi9l8qnoW0R+5xVuGTpeXE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=eysllswxLC2rmAfTJeyTTq0LDaF9N/XtIxzIWNdYfrnDeqSRS0idAox0YeTQ+8lnu
	 tYdjf0Z6CDGS1jXu9Jx6crh4g5Lfb1AHqM2kp4mDLX069RVSz3Jl8sEADLSPB+U91J
	 VWEkNdm5g50nhd61RSell9uXlP0veK0lZYc8wJe2nqmXTPVhibNQvNe7DRUxSGMihA
	 JGzEjgaFzlZthlLim9ilZMwPf0WdXgDruQqhzJSQd0hqtuXbpEIXY9MhEkzss5NVyI
	 ox1ByDaqabEmqKqZBsrCwLcJc6Bxp/QhhwckT5HV4aLvxaLeCeDnnZ04+kkxka6tM5
	 /rIhp4Ya0Kt5A==
Date: Wed, 30 Dec 2026 18:35:21 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux@analog.com, Michael Hennerich
 <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Arnd
 Bergmann <arnd@arndb.de>
Subject: Re: [PATCH v3 1/9] dt-bindings: iio: adc: add AD7793 and similar
 ADCs
Message-ID: <20261230183521.09c1bbd3@jic23-hlaptop>
In-Reply-To: <20261216-iio-adi-legacy-platdata-v3-1-4c998810324f@analog.com>
References: <20261216-iio-adi-legacy-platdata-v3-0-4c998810324f@analog.com>
	<20261216-iio-adi-legacy-platdata-v3-1-4c998810324f@analog.com>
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

On Wed, 16 Dec 2026 12:01:44 +0000
Nuno S=C3=A1 <nuno.sa@analog.com> wrote:

> Add a binding for the AD7785, AD7792, AD7793, AD7794, AD7795, AD7796,
> AD7797, AD7798 and AD7799 low power sigma-delta ADCs. The driver has
> supported these parts for a long time, but only through platform data.
>=20
> The ADC reference is described by which supplies are present: REFIN
> (REFIN1 on the AD7794/AD7795), then REFIN2, and otherwise the internal
> 1.17 V reference. In the same way, an external clock on the CLK pin is
> used if one is given, and the internal 64 kHz clock otherwise.
>=20
> The remaining properties describe how the analog front end is wired:
> whether the source impedance is low enough for the inputs to be used
> unbuffered, unipolar or bipolar coding, the bias voltage generator and
> the excitation current sources.
>=20
> Acked-by: Arnd Bergmann <arnd@arndb.de>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> Signed-off-by: Nuno S=C3=A1 <nuno.sa@analog.com>
Sashiko suggests that maybe the two spi bits should be required
spi-cpol;
spi-cpha;

Seems reasonable that some constraints on those are necessary if not as sim=
ple
as required (I haven't checked datasheets to be sure either way!)

Jonathan

