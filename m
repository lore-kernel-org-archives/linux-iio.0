Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781933;
	b=3lg3Niz8SNfEGTGECH9CU/UPmf/ow0BFLFBIUc+CSnm1nv3GvGmUq8QnuM87RapFU1Ze
	 kkni11GKA5KcWUJeRoXWW52sXQ79gu8VOtBq5SD0ZrYoDrVreIqONQPu1O0LPSQOfgUPD
	 lAhSJErHImNk5epyBi/Aoy6y7HeLsix5ds7tITnZqZbEbumDULLR0eyhR/EUsBtIngCFJ
	 toV+oLudReEstR2E/HAXapPpVEilyeMy/wJCux26snQN0Xb+MoMJ/NkL65O0261A5dvCe
	 p/DAiqxQAppmLhgUa7uwIIIz0ZVaBwo3h3x4etE45fneUsp++8aJY7rwa1N/fQES4Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781933;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1KTvKtd4nr6fVNDjLS6RkFIjC/+2N7Kd5PcIPpvCKNk=;
	b=ZPqknrQvv32IEg/sRNVS4H+tKkq8Fjc69tmVLxltnaX71Ef8/U34GMFwn5cDXuSuBqrG
	 fsF0FM3yVQLt3+J1H7+0X9VZoIXq7FXvnsUXcnqxlM6sTXW5HKCtMtIqo3vybo/8EpWp+
	 bj1HhNdsvU0N+wotOQKTitOtrbgKJebz2vgO8NP12qC6YU3xjbzfa4AKxde6f1FMUsMhV
	 ZmsUfSvvVYIOoC1xzQb6glL746KEnzsiFem5Gz54NzSsRE8KPpyD2UJD1E9YkzHGs8LMm
	 jsnYPlpfvAE6dEfTLFAOacWTSPPeAD/VHPdPStCQoGNBQFSWE9At1mXv3NIMBrpVXnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jay/AE4P";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62CC6606A31A;
	Sun, 20 Dec 2026 15:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jay/AE4P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 268F71F000D9;
	Sun, 20 Dec 2026 15:52:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797781932;
	bh=1KTvKtd4nr6fVNDjLS6RkFIjC/+2N7Kd5PcIPpvCKNk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jay/AE4P56cifsxfl/jq5DKAX8Nrh08YbfLiz8aKr1Uh0U3eJLQJMJpUCeWzcltmW
	 dxzRgaSuMDGscvwKoFMT8w0/WIYYU0q2tpjK6llgPp+LgVUZAVyUlbcYtuJ71yryP0
	 JAE1/T3HGQ28MAOC79HEUE3w6IPhuyckj0+OyKnsCL9lPSjJIFTQJnocJmJA9aBbYK
	 Xo99pafZzDqeeHg8Ut+35VS/6yrg32Bu4QDCzzwN2+ObV3ae/NLwKwhCCskWIoDEmZ
	 tyuKNqJ02YngiT3ewbD0E/r5Cr+DYkPZxX3Lc7K0hnIABY2oiUi+5eFsNrkwZTldwl
	 YyXBp0eA0HOYw==
Date: Sun, 20 Dec 2026 15:52:02 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Janani Sunil <janani.sunil@analog.com>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Ana-Maria Cusco
 <ana-maria.cusco@analog.com>, Conor Dooley <conor.dooley@microchip.com>,
 <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux@analog.com>, <devicetree@vger.kernel.org>, Janani Sunil
 <jananisunil.dev@gmail.com>
Subject: Re: [PATCH v3 12/21] iio: adc: ad4170-4: Do not drive XTAL2 when
 using the internal clock
Message-ID: <20261220155202.47991b31@jic23-hlaptop>
In-Reply-To: <20261218-ad419x-release-v3-12-8c0cc98464b5@analog.com>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
	<20261218-ad419x-release-v3-12-8c0cc98464b5@analog.com>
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 16:10:32 +0100
Janani Sunil <janani.sunil@analog.com> wrote:

> When no external clock is supplied through the clocks property,
> ad4170_clock_select() selects CLOCKSEL = 01, which is the internal
> oscillator with the clock output routed to the XTAL2 pin on AD4170-4, or
> to the CLK pin on AD4190-4 and AD4195-4. That drives the pin at IOVDD
> logic level even though nothing requested the clock output, and on
> AD4170-4 conflicts with boards that populate a crystal across XTAL1 and
> XTAL2 so that either clock source can be selected.
> 
> Select CLOCKSEL = 00, internal oscillator with no output, and leave
> enabling the clock output to the clock provider.
> 
> Fixes: 4e5fde667782 ("iio: adc: ad4170-4: Add clock provider support")
> Signed-off-by: Janani Sunil <janani.sunil@analog.com>
Applied.
