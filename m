Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782161;
	b=g1pnn3N5wLE2dcJr2o7cgk0szQygQCYUrOX59qzYdp51Qb1EE+xvDYp6TNiHMXbRpiAi
	 vzhspKLcrRvyyXFq794HeMCxBqA8MsS+HuNEM1xqSC6Fb7pCucKlamj8C9Ay1frrFU/Lu
	 xIHQundUA6JWZR8I5pnj5lQDG/lSLTJ0MemYRQlduqgzcAKIs+sCho5aUocgCWP4gL+Zh
	 WzaaIIqfjL9hm4i4Bx2fYPsczXlMTpboG3qzab/MYrlYNpPYzNGJlBEycEx9/PHV9PPVM
	 u97fOu3jTWXH+aHnppxJi2MbIAtoKbwZTUX7yx5zr5P5MNkLiyaTgJEEtnJ5H03SM8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782161;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uMqui0g3JcEPfcx/R3qS0hytBJaXX6cUSEhjz4Py7ws=;
	b=4y8sdRza+emnETOxuI7ecgzJStAeF8h2ZB1bbw8uobgGaXYX/Qibmfg/PItqHqbPwSOt
	 nM8R1JOnoAiAgBRYxbajqtg+RxEkX5Lm3Pz6AC0uAWorLMHPBWGb/U2W3VpGvukvKcw0R
	 XrKQF3JUq1MZ8X5PJwFv9l3uc9bFYixUXueVGhv7CriqH/ap1EKwDizn3dFYsAIpWqZkI
	 BHTqHpMm53hhW2HsFCPZ9SbDtL8zsLBCpqsIi6bc69plXRcaRce3u75hlEPEkfmIm81/d
	 f9SgJk/U4IPc4qjuQRtNkyiCI19rQdGNzFzBAB0xw+b4/CrPPF1Z1O+Y2hEsqRxs6Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZCq6K24;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD01A606A31A;
	Sun, 20 Dec 2026 15:56:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZCq6K24
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AC561F000D9;
	Sun, 20 Dec 2026 15:55:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797782161;
	bh=uMqui0g3JcEPfcx/R3qS0hytBJaXX6cUSEhjz4Py7ws=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=LZCq6K24PML5CRoWO/q5PZKk1KC3flG5lLphUA8XuEMMdGqN4M9moEHTf8+vaJzsh
	 x4OZl7a8vwH4od8i87S8AgFHLRbWSZo699npppL4gqEIsqsBEK8sGvdtbQuPFMVd1+
	 DTlj1wQtEczXUQq4ritfJgUTGQOE3CVCKnXM8QeWuroIpoW6rlVlnr6giC/SwU+R1P
	 aSRiaO6h2hl77nakdwIm4kC8ssAmu9rCbCekwyLFBx2aHamdeLpWa7tvqFH3E3Mrjp
	 jK6CY13kqoADvGO+FXnh5gy8p3F9jJ77A71KOuQapZGys2i6og0SoIadWpivk7Ou5Q
	 lx84UKOitfM4g==
Date: Sun, 20 Dec 2026 15:55:50 +0000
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
Subject: Re: [PATCH v3 16/21] iio: adc: ad4170-4: Drop ad4170_iout_pin_tbl
Message-ID: <20261220155550.1eaaddb4@jic23-hlaptop>
In-Reply-To: <20261218-ad419x-release-v3-16-8c0cc98464b5@analog.com>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
	<20261218-ad419x-release-v3-16-8c0cc98464b5@analog.com>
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

On Fri, 18 Dec 2026 16:10:36 +0100
Janani Sunil <janani.sunil@analog.com> wrote:

> The valid CURRENT_SOURCEn I_OUT_PIN values are the analog input pins and
> GPIO0 to GPIO3, which are two contiguous ranges. Check them directly
> instead of looking the pin up in a table listing every value, and check
> the pin availability in the same branch that identifies the pin type.
> 
> This prepares for devices with a different number of analog input pins,
> for which a fixed table of valid pins would no longer fit.
> 
> No functional change intended.
> 
> Signed-off-by: Janani Sunil <janani.sunil@analog.com>
Applied.
