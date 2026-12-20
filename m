Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779296;
	b=NVM71DMkYdid9wpp8sSCbRZg7EWdAgHevd1s5L8QlIxiBEF091zBKflg8D/Avz3m5HRQ
	 XOz+0wyYJHS/Nw61uRUd7aJphWpp/9TvnNUm2BSX5cF07JfYvYXkefL2lLUBDJv0hVFGr
	 qiKB29R1mD+Wr/Jp7aImpyaqghycYonVt7zx57rY3oUSV0sZkjqcT3s2d1DYxm5onxST8
	 9w9+ifaod5gSjeZYZK1XUldIrtofvVm5IR7Kw7BKV+MbtBV4NCR/cPg1ApkUfxCFNpNAk
	 TjfAuaTJd2SdtVsVYtcXe8qWkjPGWBbb+Els5wsrmoHFLpAT1xq6sAYG0th5z56Vwcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779296;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9eFzWJGpfMEh04AYLBY605Jis+ObSNAvdvECu9UkK1o=;
	b=EaK4RzctwXK+t6849MKDCrY4kaSV+eQvaE9W+2m6Eu/R8GKyEeV1P9eM6+vBge6dVdJy
	 bvKnfg0kipJzrgiGNGNy9Ey6LCGyAWsAEhfIBKwRB5HuuXWcqjIoG/BqxzREMZLYz+BkG
	 TzxTGbp/JNyfiMMeKqz6c3gnbfwmsEDiqy7EL+tmeNiZf4MlqUQOw0f/5ZnUaCV8wen0M
	 K7Cr7Y3S4Z/sJA5ayw869XaLO9nvBl2fd+kNbwh0CVEVY8VE0/GQb81BDfd1F0szN5kka
	 pfayvzpRvspxpAKRoEFsPYV0SIOSSG630TQxvG5JRvjOa09RjzmEey+TixamHM1OGGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gn1g2U9F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C8E4606A31A
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 15:08:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gn1g2U9F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CB3E1F000D9;
	Sun, 20 Dec 2026 15:08:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797779296;
	bh=9eFzWJGpfMEh04AYLBY605Jis+ObSNAvdvECu9UkK1o=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=gn1g2U9FFw6Mn5Q0OQW3fn/qOktPAtF+gT60OWw3+gCD9ZbTJQQABh9UnL6i6IG39
	 g0x0S5qYsFTNXaMcvfPMn9YdrTWeDGopYTh/Rugg3G3ON63IRwGk84U2GIWILqzeDB
	 MqvXkq6k/8r09M8us5KeDk/kO+WC2Ji8GB2KU1q0CPMbVGWSBz4chX8ZrKR0GWA8Y2
	 6b5z1Qtj44FoY2i3GB7NMXuCYzkuaZ9h/bBaNMYNdwhyPXw9AJeqw0FBBaGyIi1X05
	 tLEbX+hGMGZFhoRqW/Ly0jFunl6Mp4PKd9gSCOAlAKCZSafNNukAQfFT9pXpGLbhkh
	 5JxEfTi65Khng==
Date: Sun, 20 Dec 2026 15:08:11 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 Andy Shevchenko <andy@kernel.org>, linux@analog.com,
 linux-iio@vger.kernel.org
Subject: Re: [PATCH 0/2] iio: adc: ad7124: fix divisions by zero in sysfs
 writes
Message-ID: <20261220150812.630c608d@jic23-hlaptop>
In-Reply-To: <20261219164054.155340-1-vineet789thakran@gmail.com>
References: <20261219164054.155340-1-vineet789thakran@gmail.com>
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

On Sat, 19 Dec 2026 16:40:52 +0000
Vineet Thakran <vineet789thakran@gmail.com> wrote:

> Two fixes for the ad7124 driver. Both are divisions by zero that a write to a
> sysfs attribute can trigger:
> 
>  1/2: writing 0, 0.0 or a negative value to the scale attribute
>  2/2: writing a very small (0.000001) or very large (33554432)
>       sampling_frequency
> 
> Testing: there is no AD7124 hardware here, so I ran the real driver in QEMU
> (arm64, KASAN + UBSAN_DIV_ZERO) behind a small fake SPI controller that
> emulates the registers the driver uses during probe. The before/after output is
> in the notes of each patch. The fake controller is a test harness only and is
> not part of this series.
Patches themselves seem fine but that thing Andy noted, not so much so
address that in v2 and these should be good to apply.

https://sashiko.dev/#/patchset/20261219164054.155340-1-vineet789thakran%40gmail.com
Suggests a different fixes tag - check if it is right.

Thanks

Jonathan

> 
> Vineet Thakran (2):
>   iio: adc: ad7124: reject a zero scale value
>   iio: adc: ad7124: do not divide by a zero or wrapped sampling
>     frequency divisor
> 
>  drivers/iio/adc/ad7124.c | 11 +++++++----
>  1 file changed, 7 insertions(+), 4 deletions(-)
> 

