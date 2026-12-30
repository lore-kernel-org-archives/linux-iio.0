Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618035;
	b=phwekHOBm6HbveKg6HbVe+DOUNB4UcZ/xc0j8+Aw22XF2QIiO94Gq0OrQBf8ZBesSkfF
	 ffrRF9+jVHDcGNRZGsefippbUUnYiu3N3Y2uoiaHTDvYqg0v40aaVOYPseuACjH9juLmd
	 Ia4xXE78UxJVt/guiWQKwRKZx+aBa+TR+yetOAIuhUUCYlA9RaMyxeXxvSgz7/PsJIkXc
	 jeN4ududlcKNI6WOnYw9iTa5yS4pStVzAVjbypTO+erwlxtX18U5TOfOrFBntUIrluSoS
	 daZhbfjiz2zhZOXdB3BEeNxZJptI+wy2zXKdr2j/sD7EVfz4XmxnFgJJ8wyZc3FvgCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618035;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xFMAcyY5EvtF9rJtEzDyD7uHFXjOJa3+Cie48gYeHu0=;
	b=V1L/Ttfo/X3txzzo6VYPN8UMbXGP2yntQiCxk3JQnTbhgM36L7v3eXAdO1AcDjh2N7mf
	 lr2cnb6vhDgY+xIWnD/W/0JsKKPbBvl+MZH4++bdCpdGo2rRmYJZxSTjEWv0nko7gXF8k
	 43u2dzw6hkS5H1A2LfXGWAuvYoF+FXWNctv+vS865CYyOL9V1LPqFeCQF+48c6AjBBeHf
	 zNlj4QTeWXDbJjKrBCaQMP3OtYF7d1+9M8y6Qa08OG9OWspYLKbLAvJRJOFi3hrP91n/h
	 1w5YXlOHD5vZgGKI7ADFU69528Hzu4uqzSnwdGGeSw5dD3FhhW52PNmAii2KNWMDfeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FFAYuWPo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4EEB606A31F;
	Wed, 30 Dec 2026 08:07:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FFAYuWPo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBDCC1F000D9;
	Wed, 30 Dec 2026 08:07:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798618035;
	bh=xFMAcyY5EvtF9rJtEzDyD7uHFXjOJa3+Cie48gYeHu0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FFAYuWPovw/U1V+E/wavo9xnv1cKyLjVe+31zQVnPg0iVD6dNKsNhEFWjstfK5jtl
	 OjUwKRRs5d61Ewo/5aR0oMZHPFhICSjGqxj5PulMX4oVvpWfVcEpQEpii8wGcZalXf
	 lFlcNGcYvviG0muM/W8zG+JkuH/dMGNrno9jMYevVGtEUg3pjTCHG1L7Vm+GqnNtTY
	 lWhQcsJleia3iQZpLLNfnNQxjjBeNTC2/VmNWof9QLds0y49wSZ2jTl+SafioaSqlq
	 tJazwHNroqHb/eR52HTzOeMZs/B78Dx/m3uHETbeer6KDq8UniWVD5x3OrwEGNXKew
	 6OazJWx7poQeg==
Message-ID: <65b3f9e0-1d2e-4aba-a8f7-d079e15f8c5c@kernel.org>
Date: Wed, 30 Dec 2026 09:07:16 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH 0/2] iio: Disable runtime PM when registering the device
 fails
To: Yuho Choi <oss.patchbox@gmail.com>, Jonathan Cameron <jic23@kernel.org>,
 Crt Mori <cmo@melexis.com>
Cc: David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261230052143.663096-4-oss.patchbox@gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261230052143.663096-4-oss.patchbox@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 30-Dec-26 6:21, Yuho Choi wrote:
> pa12203001 and mlx90614 enable runtime PM before iio_device_register() and
> leave it enabled when that fails. These two patches undo it the way the
> remove() functions do.
> 
> The patches do not depend on each other.
> 
> An LLM helped write and run the reproduction tests.
> 
> Tested on next-20261221 with KASAN, on the QEMU arm "virt" machine with
> test-only fake I2C devices and a kprobe that makes registering the IIO
> device fail. Before, runtime PM stays enabled; the next bind of pa12203001
> fails with -EAGAIN and the next bind of mlx90614 prints "Unbalanced
> pm_runtime_enable!". After, both bind without a warning.
> 
> Yuho Choi (2):
>   iio: light: pa12203001: Disable runtime PM on registration failure
>   iio: temperature: mlx90614: Disable runtime PM on registration failure
> 
For the series,

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts

