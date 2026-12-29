Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798576042;
	b=T9X5DSzCWsZtIC0zi8sbhfWF/bqLPhfV4BdyKlq9Y8o1uFThCRP0wKUuPuety/MXo7e5
	 nbrArq1gEv96xLlW087e5eqIs5H/wH7jKKMcqUlMCwA6c7JymHocrtzEYpRibczmV8LLF
	 2uxyhD7zAMChaFWkqVZa2uwk6YgqG9r2PUmLwiE8GAi2KCegUMr/TT+8q0u2FZWTR4s4S
	 lgtyjGnz2C00/FX7eqjo2GqJlb2XZ5HTv8qPCqxStxOjOj1wxFvBCWrZEkmidypJ0IIqj
	 T/Jva8Ze5VSlh2iNh75tsFaSRwYb8AwZcDKU0mlJ8x4EqiJmNzUUcUvO/TCumFNcrew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576042;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8eNrRJCeZbQg3s8s3+4cl0VkcFV1w921T6g4XK5sgnE=;
	b=Whd6BCIGxjIvTDuna08JEDOoC8ANjgHHEkhUAJWywM9jM0GFitFEtqvZm8eKjhRJT6Fe
	 Fj2hof3Ep7ukxatliXfeGvovgCR2oxkuv0nliR06Lb7yzrVrjRudwU2ikw2Ssg9oIGjS5
	 ZlG6oViPLPoAn+/qRD4/U0tfJW4UhLjuefZliIcq9TO0WenavGY9sRHlz2ZN0zg2AJA4O
	 5+kYtfuK/rWrgIUPyrWsbKLVv6gAF03kTn88mXt/gHDoWFOtJPhjvCNEV4Q22vxdb0m+H
	 r7E1BH7T0M/d5VW7ZIoy+DMGAu1v96T9nIDao6YJ4cY4YUXtfe/d+z3XiQfQAbnOP5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nk9dxgIt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C92606A31F;
	Tue, 29 Dec 2026 20:27:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nk9dxgIt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 680851F000DA;
	Tue, 29 Dec 2026 20:27:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798576042;
	bh=8eNrRJCeZbQg3s8s3+4cl0VkcFV1w921T6g4XK5sgnE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Nk9dxgIte0NtfZM/BSO9GpqXUk1XN43Gl0DIrYD8zWyW5kBg7b+CeEHrD78GLX6OO
	 kOgwxihWfb3KDTG0xx2v5ySnDVRRaiXLk8Sr0YUs2jMGO2kvBQoh9U9B6Ni/wsTZNn
	 cD30Mo7JNd7TVgh0yCCjCj6wc4UAQ2SgZG0TXi9TjqwH+WGlITh67z69q/SjBTJCnt
	 gALOLJGiftcj5LDltsb/qyHjn3dNaUhuJOw1e8p0OY7GdARE/eRAtkHti6+I2lawj9
	 XJ4cUaeE0atd7ecdeSgCFtpOAq7cwqUXVCYcx3eU60XqOlMidA+ILzWcAOncIkZVhn
	 k/8JkkVaDfz9g==
Date: Tue, 29 Dec 2026 20:27:14 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno Sa <nuno.sa@analog.com>,
 Michael Hennerich <Michael.Hennerich@analog.com>, Andy Shevchenko
 <andy@kernel.org>, linux@analog.com, linux-iio@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v2 0/2] iio: adc: ad7124: fix divisions by zero in sysfs
 writes
Message-ID: <20261229202714.65bfc669@jic23-hlaptop>
In-Reply-To: <20261221094547.68304-1-vineet789thakran@gmail.com>
References: <20261221094547.68304-1-vineet789thakran@gmail.com>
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

On Mon, 21 Dec 2026 09:45:45 +0000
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
> 
> Changes in v2:
> - 1/2: clarify the testing table (Andy): 0 and 0.0 are the same input, UBSAN
>   reports a location only once per boot.
> - 2/2: add Fixes: b3af341bbd96, the 32-bit wrap predates the fractional
>   frequency support (sashiko).
> 
> v1: https://lore.kernel.org/r/20261219164054.155340-1-vineet789thakran@gmail.com
> 
> Vineet Thakran (2):
>   iio: adc: ad7124: reject a zero scale value
>   iio: adc: ad7124: do not divide by a zero or wrapped sampling
>     frequency divisor
> 
>  drivers/iio/adc/ad7124.c | 11 +++++++----
>  1 file changed, 7 insertions(+), 4 deletions(-)
> 
> 
> base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
Applied to the fixes-togreg branch of iio.git.
Note I'll be rebasing on rc1 once that is available before sending a pull request
to Greg.

Thanks,

Jonathan
