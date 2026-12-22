Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929513;
	b=ccGWokyJUl2683J2A5NAQr6MXQz21/XqEsVxr/aLtedUTRjdWf6ZdpT97xNxs8L9Vs9d
	 J2/RY4uifLf5DiQYqniZ/xEHWKVfPwLq3pnpq4uRd63PjYMKNuhku1hH6ybNm4/HYD11o
	 Vd+hg5OtXvJp81WofSDgHJXXkHE61LtoieZP29oJjHh18GP+Cg1s2sl3B5PUTRPkVrjT4
	 aL/xO2rwz10rQvKfZ+aYqOtjAK9Ow4xBkjhwBvYNbfgJaT/F/OpeSa/OM0dXeAv5gCe10
	 6ePw19m+dbHvqTrpO5F/VJfTIkndC81ZKme13rd7cBfSTUVWmtcmMwsfuw2v1fXa+Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929513;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/Gc3wBnWmVgm2yUuDTBZtJ8wy8/H2tAYKzD1osLlCiU=;
	b=P6/VwWXEtee3UFcaAMooYDpxZjlK0OZuur1SQJuP+Znam2kJ4BUhGEC/BVY4/6x4qc9S
	 To8yNeJkNrwMwWxiKmmyysoKDUrAzEZFMHhQQvZMbgaVvRiH2/MIv7FbPG/9fLgpQkO78
	 CknfRInMXafC7ZrKyarFa08X0hGxZ295WiGNBljDn3z1GTK+ejPcBHbHMSnASmnLmL13j
	 d/9uWaJLalFy6onR6sHE0oDrR6X4+uAmzHtqLyn3S6KMYJgcqLRfreu5cGHaWMr4YMEad
	 Ot1fYPTUAbQfYxNGA7YCAklLBW9eyU4Q4r77Qb52OcH6WzuMSy1I9OskG94GPPH92aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OItx9SfW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AAB6606A31A
	for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 08:51:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OItx9SfW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7088B1F000D9;
	Tue, 22 Dec 2026 08:51:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797929512;
	bh=/Gc3wBnWmVgm2yUuDTBZtJ8wy8/H2tAYKzD1osLlCiU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=OItx9SfWQyCWXQfVWzGYzO4qXop8KDFd+0XsU362hjMUhkSg5JBvkDQQynBdgzkJK
	 ibRYEWOmFLZm+bvVHsjuMRhfTJURJCHbHxPLnRRv4wv7NueV6aakRKgJqIl+iJizrD
	 m25CQTRrNGvcYdMGkmn6yS1Momv+RlikhaTyNssNt50nZKVpE7nSZlVIrfCFpDVEvD
	 GScoa8V/sbM7tgOrn34Y8o2j1I49VjmAjUsxfVyTFkVlUTuHixLDWXocziTI/YXqf6
	 pKLERmTFygAcOUKWpWTCd/QyiUvK5/+zD5oayOe0955EUfGWN0E7FSdEjiOesAvsi/
	 MDDoEAzUQn6BQ==
Message-ID: <2bdcb382-6b26-49e3-9668-92ea5d8986bd@kernel.org>
Date: Tue, 22 Dec 2026 09:51:47 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v7 04/10] iio: adc: at91_adc: switch to
 device_get_match_data()
To: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>,
 Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Claudiu Beznea <claudiu.beznea@tuxon.dev>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Maxime Ripard <mripard@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
 <20261220-at91-adc-v7-v7-4-9ef936d4e3d9@gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261220-at91-adc-v7-v7-4-9ef936d4e3d9@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 20-Dec-26 13:21, Abdelnasser Hussein wrote:
> Use the firmware-agnostic device_get_match_data() instead of the
> OF-specific of_device_get_match_data() as a step towards migrating the
> driver from the of_* helpers to the unified device property APIs.
> 
> device_get_match_data() returns NULL when no match data is found, so
> reject that early with -ENODATA instead of dereferencing st->caps later
> in probe().
> 
> Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
> ---

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts

