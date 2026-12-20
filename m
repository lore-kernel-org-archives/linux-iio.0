Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781345;
	b=jHN6E9gJ+pKRGgcX4a2IaEd7Dsj3PSsQSxpi2l8NS5R1vhAuO/Fray3r0M8/W8M+9oV4
	 rJ5/iPc28KrJlpoTn2R7wTDWP/V8FaphOpz6KFDnrwLRJOXTQLDH1X9QJEpPdWA7rSrVc
	 EbA7R4uEcm1ip/3/u/uIoABMTbPIGhH6+hnsbSDPjZeqyuo+yQZwBEYLwokd2HKXVaUOr
	 vtFaEqBamnxO9KDEwj+MZuCLi0Kulpf42q+gmCqoeeqxLDy0c3dgeqfFyX1OOydyuyWDS
	 Kj2z1hV+FqBBFbyyE2AOdKCsF2C5jRA40k13vPR3CM6GqsUHqTfOh/eYIqh4HtKduOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781345;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0bNtV4ChXUBkvYcHHu8Nc4BUKXbFsiK6dE/kqJIN3gQ=;
	b=Cdnus/Hk3jzlCOY9RLcd3KshqCVI7ttxYRCjRu/SNfNLFVIuGhuEyT4sBRFNdZOJLLos
	 RMMmrVlLcwbZVBUXKyuY3zQG8RAOhm7Z0zJaEBjox5TeFDKb6BdKdQA5ukalxjVLFM2MU
	 SwOa79thP8MQvoaGeuSkZRLC4k20O95Q7rwh4k4sFR5Q7ElURUSbQ2fHGAYnHVprLbcnc
	 nNsSpURLiJBV3cXtonf5OdgOZQtHQ1ci1z1j/E6B19ab8Z+4m9RP2i3ti8/Hitc5WonL6
	 mSSqstRLy+3kXWttd4P6adILX+OjrcIhqbGfI2wLolcwR+qUNK2Emy1Hn17TnTdTdPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=de8yKzHj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC1D0606A31A;
	Sun, 20 Dec 2026 15:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=de8yKzHj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 729E61F000D9;
	Sun, 20 Dec 2026 15:42:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797781345;
	bh=0bNtV4ChXUBkvYcHHu8Nc4BUKXbFsiK6dE/kqJIN3gQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=de8yKzHjjovoq0p2sYGQ+kHMRrd49prdUv23CFi6GXj1j8HSOVyVMJ6lgtyHPL5Ky
	 udyewUofHGjKvJg8egjtM/y6hz6yBB5i44z7o1NBKloSqfi7cK94iz7f4/e6uwG1QK
	 n3S07PoZSqrX1Kwz3ZwZZfSRXrECxvwoJEobpNENfnBFex5iUJSe3guahRHwFWvIGX
	 J2/tZ1iYq+vI0Z3AEaimrsYPehTlG/eLHrSRoA0Qvg42mRA3CkZYA2qYWNH0k7N1Se
	 YpqtFTXa0LDx/cNEcofHSVsCXU2qN8HZCEAsiZMnwUryHbiOQwNxkXQ5P1UW87kHLo
	 4hW1jkx65WNUA==
Date: Sun, 20 Dec 2026 15:42:14 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Janani Sunil <janani.sunil@analog.com>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, "Ana-Maria Cusco"
 <ana-maria.cusco@analog.com>, Conor Dooley <conor.dooley@microchip.com>,
 <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux@analog.com>, <devicetree@vger.kernel.org>, Janani Sunil
 <jananisunil.dev@gmail.com>
Subject: Re: [PATCH v3 06/21] iio: adc: ad4170-4: Fix voltage bias
 programming and offset
Message-ID: <20261220154214.7106a47f@jic23-hlaptop>
In-Reply-To: <20261218-ad419x-release-v3-6-8c0cc98464b5@analog.com>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
	<20261218-ad419x-release-v3-6-8c0cc98464b5@analog.com>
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

On Fri, 18 Dec 2026 16:10:26 +0100
Janani Sunil <janani.sunil@analog.com> wrote:

> A bipolar voltage channel with diff-channels =3D <0 1> measures AIN0
> relative to AIN1. For a floating source, setting adi,vbias-pins =3D <1>
> on the ADC node holds AIN1 at mid-supply and gives the source a DC
> reference. With AVDD at 5 V and AVSS at 0 V, AIN1 is biased to 2.5 V.
>=20
> The adi,vbias-pins are recorded in pins_fn[] when parsing the firmware,
> but V_BIAS is only written while setting up a thermocouple with
> excitation properties. The bias is therefore never applied for other
> channels, each thermocouple write replaces the whole register so a
> later channel clears the bias of an earlier one, and a write failure is
> logged and then discarded.
>=20
> VBIAS is (AVDD + AVSS) / 2. The driver stores AVSS as a negative
> voltage on split supplies, so subtracting it gives half the supply
> span. With +/-2.5 V supplies, the driver uses 2.5 V for a pin biased
> at 0 V and calculates an incorrect IIO offset.
>=20
> Program V_BIAS once with all the listed pins after parsing them, and
> fail probe if the write fails. Calculate the bias voltage for the
> IIO offset using the signed supply midpoint.
>=20
> Fixes: 6098df897d13 ("iio: adc: ad4170-4: Add support for weigh scale, th=
ermocouple, and RTD sens")
> Reviewed-by: Nuno S=C3=A1 <nuno.sa@analog.com>
> Signed-off-by: Janani Sunil <janani.sunil@analog.com>
Applied.
