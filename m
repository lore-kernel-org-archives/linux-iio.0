Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796519128;
	b=E5uq7ugTRbKcnPWM/HLAoQcru1oJaW6o9gNBJYQd/xsFUyMLZMOr235RjELgMoMioZht
	 WPDUg3ia1xY63XYY/SiUx8Lx9J5kNhqT3yN5UJ6K7Loi1ex4kKDA5ryoxT+feJ+D+zc+Z
	 QyFx0ceiBqa10kwEp5hrv7x7YhJ4uyb6QYNMl8zMRNW6lsV9wh+0pnAVmULw3EEhWF1ex
	 OyzUFh4I27QLViG2VaH8i99pU6miTsqvIA1jLpDcbVUJuMvsPQZZ6zITmdEaM9pjiL4dx
	 xVhw6KWnvFvGJxLbcDi2SDslmwIm193A1vAN4IY0oErbxlwo6Wsu9vl213AS/LcqR+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796519128;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WTfPV1OcdOOJchAXf+zpEQqHAXdexfMNDK6J3onaGPI=;
	b=jbwWDzN/Hdgjhd/rj63Lc5YMNqRfpr6sfta36wGKlnVimbjT6kWPud2zx2ETgbKklxnT
	 CDGq26D6NhZcCP99M6Ja7IzyN6/yJ5n89SuSqi1DigHeco5g693klYdnDbbDuw6nAma6k
	 OIx3A51wd8qT5IVQUnzWeip8TmUZ6W09FQ79cYslHDwP0V+uz460hHQi7rPrTsxgferrc
	 zML3kMCwo1doA2bp4LPNOwK3+hAhCrELkjyi5KOphzVJ2eWmP8pDI97lXMDyUAw8Pp7fI
	 RS3LnR950z2fhx+QaN59CYW5yNsocimv1FRWQWRyvm0i2pJYE6+rCsMeaHEHFwZF8+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jITnhON7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6775B606A31F;
	Sun,  6 Dec 2026 01:05:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jITnhON7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 418611F0093B;
	Sun,  6 Dec 2026 01:05:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796519128;
	bh=WTfPV1OcdOOJchAXf+zpEQqHAXdexfMNDK6J3onaGPI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jITnhON76Ge6z9ffrsdwnpMzuIkfAfG5EziEmeZO/ijzneCVTwy/oyRVXFi/t/LIa
	 f2hF+i4U+s4CXolC7xsrtO6Kz/fkg0Xjf521/9dnI5tXrqt3tXDHSZhmBs00543r2S
	 W4mdtbtg9KxilNIC3WOYXKTP4oK/KJmPHA0H3DqIluRdrc3Ua5VJTemo1NO6BFys95
	 xQVwUnDhbU9Peo9Pcrna6KnD+k/3ltNllaefXWjKqABeui9yjvTGnw84s2lrIRGUiw
	 EMMUYzDsGn+GtvQVrpbNepgvPsDc5fwisqGAaTBnGi7+/g2wgvZugjyk2Ou1UyuFFJ
	 jjnw3cCOW+eYg==
Date: Sun, 6 Dec 2026 01:05:25 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Rickard Andersson <rickard.andersson@axis.com>
Cc: <hvilleneuve@dimonoff.com>, <dlechner@baylibre.com>,
 <nuno.sa@analog.com>, <andy@kernel.org>, <linux-iio@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <kernel@axis.com>
Subject: Re: [PATCH v2 0/3] [PATCH v2 0/3] iio: adc: ti-ads7924: Fix
 hardware reset
Message-ID: <20261206010525.6413b3b8@jic23-hlaptop>
In-Reply-To: <20261204121458.744588-1-rickard.andersson@axis.com>
References: <20261204121458.744588-1-rickard.andersson@axis.com>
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 4 Dec 2026 13:14:55 +0100
Rickard Andersson <rickard.andersson@axis.com> wrote:

> From: Rickard x Andersson <rickard.andersson@axis.com>
> 
> Changes in v2:
> - Replace "Allow sleepable GPIO for reset" with a conversion to the
>   reset controller API, as suggested by Andy Shevchenko. The
>   reset-gpio driver already uses the _cansleep() GPIO calls.
> - Use msleep() instead of fsleep() for the 100 ms reset pulse
>   (delays of 20 ms or more should use msleep()).
> - Move "Wait after hardware reset" first, since it is a fix.
> - Use func() notation in commit messages.
> - Collect Reviewed-by from Joshua Crofts on patch 1.

Given there is a software fallback, I'm not going to wait
for discussion around dependencies for patch 3 to resolve.

Applied to the testing branch of iio.git.

Thanks,

Jonathan

> 
> Rickard x Andersson (3):
>   iio: adc: ti-ads7924: Wait after hardware reset
>   iio: adc: ti-ads7924: Use msleep() for reset pulse
>   iio: adc: ti-ads7924: Use reset controller for hardware reset
> 
>  drivers/iio/adc/ti-ads7924.c | 33 +++++++++++++++++++++------------
>  1 file changed, 21 insertions(+), 12 deletions(-)
> 

