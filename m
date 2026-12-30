Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656838;
	b=1p5GQJsOsb5LbCCBO3LNLouo/gHSLBT3IKiEPQ4roUrEogJQCwzRZYnU6T8AIiYLh72Q
	 wc74ooSgD5+l7KSz41jK4DZiY6Y0Ao4suNJic3PhWE95hU8dNdTTRelV0fyhma6YE3ESm
	 pHQg9PQiOHkb8rkMcMh0Kr35xwQxqqIc2zI7pJX6J5SW2NlghzWC0c8bOoaNOwdD4733L
	 BJ7j8b5m1AuDgEANTByCjFX5KVpgGZo6Krj9rJ/qaAMoPnrF/6+eYpuRJ6wQ8nCkvVkMj
	 13oZK9yP2ndvQTOjPhKJ2qQrRW+939btvnxj5+gY+mczglQxwF2G4HJzw+Vn2VDOYTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656838;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4P0wMeEwiRFzGJXDORWdgAoNaYPkFuNkbDqHxxHyrK8=;
	b=5fmSo2nJp72tH8C8GeuaggNpSgrDC092VNjx3f13lT0ZHOew+7KMwRn+7z6nM775ar9Z
	 +IuxhXpAZ92gda1AlKpZ2kCbwNMA/m5TdZe6t4d8LG+3+DVRZjuiyD6fpWn3S0MIv9EcG
	 zBEYgPAR7XV/DKFeMo5dQYJQqcEVhVL9i+PsR4uMkUqeZ729tHXrx9JavlCDYwbotsH2+
	 66l7ajU5n1kt+HWrivb6Ksctf3RDA7SzG//jVntf1W78t5J4G27oqqR5EswwGu5NM3bIG
	 HGmuMLeFiBIhZVKLPvzcF55h8D6mBGwg+QeyXAcwhzVGHIcM2in9hRgtHn8rt8mmlCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GjLd0OGu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E998D606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 18:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GjLd0OGu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FB211F000DD;
	Wed, 30 Dec 2026 18:53:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656837;
	bh=4P0wMeEwiRFzGJXDORWdgAoNaYPkFuNkbDqHxxHyrK8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=GjLd0OGuQ6l0jb41ZVV66eLAKho/NfA7rk5ShthgAh5k4fgd6DUflPbj+uozTwgHl
	 wDwiR77wcLv5BbpZmNlY05n2ZOVBP0NF0k0TopKTdiInv2qBxUXVvF/5/Hs8nXLzv7
	 Zm8X4hgE4twRpekC5pxCAiirn489bHpd/I8mcKE8pxdOKDjqmrVtdrz3MTPIi1htuy
	 gbD4bvSp/6OKiyhvsTjHRySHLPJNml/B7Ks26DUZdKKys9+k1EjLfm8uzvAjdYKnwE
	 477DEQoiQyl4Gv5MWFl8qYSa1tPyIYMP02at/rhUP4Q4H+8YjeFhHAysnhryfJvhw6
	 zpOFmfELOb3bg==
Date: Wed, 30 Dec 2026 18:53:48 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Varshini Rajendran <varshini.rajendran@microchip.com>
Cc: Eugen Hristev <ehristev@kernel.org>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Nicolas Ferre <nicolas.ferre@microchip.com>,
 "Alexandre Belloni" <alexandre.belloni@bootlin.com>, Claudiu Beznea
 <claudiu.beznea@tuxon.dev>, <linux-iio@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH 0/2] iio: adc: at91-sama5d2_adc: buffer fixes for sama7
 devices
Message-ID: <20261230185348.1fc336b8@jic23-hlaptop>
In-Reply-To: <20261216120806.1636329-1-varshini.rajendran@microchip.com>
References: <20261216120806.1636329-1-varshini.rajendran@microchip.com>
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

On Wed, 16 Dec 2026 17:38:04 +0530
Varshini Rajendran <varshini.rajendran@microchip.com> wrote:

> This series includes several fixes listed below for the IIO device -
> AT91 ADC. This is a series generated as a follow up for the discussion
> in the mail chain [1].
> 
> - Remove Touch mask activation for unsupported devices
> - Remove temperature for buffer capture
> - Fix the corresponding xlate to get channel number for temperature
>   channel
> 
> 
> [1] https://lore.kernel.org/lkml/b9f6771b-17ad-4e0c-b7bd-ea8d2d475932@microchip.com/

I took a look and have nothing to add to Andy's comments.
Hopefully one of the folk in CC who are more familiar with these parts and
drivers than I am can also take a look.

Thanks,

Jonathan

> 
> 
> Varshini Rajendran (2):
>   iio: adc: at91-sama5d2_adc: skip the touch mask for unsupported
>     devices
>   iio: adc: at91-sama5d2_adc: do not expose the temperature channel to
>     buffers
> 
>  drivers/iio/adc/at91-sama5d2_adc.c | 36 ++++++++++++++++++++++++------
>  1 file changed, 29 insertions(+), 7 deletions(-)
> 
> 
> base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c

