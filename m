Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599589;
	b=rpK0i7QtgGy5Q9Xl/EByHHkNgFBHZxSGmJqMjxXHkYUJw3Aoc0TGd2uuGkZvkf1GRgU1
	 POwyuCZvq782Lm9X5GNq8w0XlsYm9huU2/EZuOI3cD3bE7N8WKVCMuQR3jHHnNt7RYhGg
	 mmj6wkzLaUEprL17u5lFvgZ/GFrK5CTrhxjV+q6fkTISZgHC3Mg20X8FNumMiZB3EIZNy
	 VysC5q5X+7KJBKC8X7OnLp65Xocs1Q4VQ23fed5I8TMt1cqc5QK3uLVOwCw6IlBh29bbO
	 rOkX7a/VfXdaTkzOHG0HDmhdXLA0mvrLtfsdUBt6pSYjdf63j1jM7MpIZE00j9tTogg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599589;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FPqiY7uQUbd2KXOyVSeby9+T2SZnrcoNMwxcQOjEKrM=;
	b=umoMa0AryiiFQrFvkS37XjBeMdrTWe8U8eMhhIPHaNE3CGWd7MYsyw/zKgE6sV7I/BoQ
	 g/SScA3gRghgBHSLPB05W8leurkzAf6moQX4GPVCujgk3k4/ydJWJ6ZBFXIqYkReL7jRD
	 gzjEUbxT/GKynN2JTbz+UVl4Cu+y5+DjvrD+W2Y7a3i0qYFdTpjY7tieVseQDsO7gh92W
	 5s7QEcZ84ZLS3GqKSgsRNNeTX00r7+gFlaHn5wxIhX0im4lYbkAVx4OhtWvJiwcpdnM87
	 0woLsxIo/1fTMmXfTdfK2PSldKOVtc9PG0ZbAMMogCbr0mPNhIJG6fBHTx8ERJgC84A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDh+HvjD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A12606A31F;
	Sun,  6 Dec 2026 23:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDh+HvjD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 224301F0092B;
	Sun,  6 Dec 2026 23:26:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796599589;
	bh=FPqiY7uQUbd2KXOyVSeby9+T2SZnrcoNMwxcQOjEKrM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ZDh+HvjD1w/LuV5FFLujdoh4zGQoD2Hu0mJD69y+exsRQ8WIZlhIU2563Rgef82C8
	 jl4N1J9kB1dcPB3WkvINuSjm7Yz71bmupAoGsStRG84l8V1nEpZwOe9WJ7uofiyVXJ
	 hMj0Wq12r5VGKIqhiEXFIg+7V/Rx4UP1b4HUNTqbrEmw8T7VXeLkgnqL8RpRslAw0P
	 eEheJ1xGUp11div2RiBT/gQlNb755UYA0oaOarvAoXYedhL37OO1XI2i+OgwqkCS31
	 0RjzdoayeG4jR5P4mz9fOyVq+5Y6novAzBkUmcvOjEL1o6CsOxnYR2swDGMauaLyB7
	 Vf02yMklcdO1g==
Date: Sun, 6 Dec 2026 23:26:24 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Arnav Kapoor <kapoorarnav43@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Andy Shevchenko
 <andriy.shevchenko@intel.com>, Yasin Lee <yasin.lee.x@gmail.com>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/6] iio: proximity: hx9023s: fix sampling frequency,
 resume and event value handling
Message-ID: <20261206232624.20dfb083@jic23-hlaptop>
In-Reply-To: <20261204162808.923774-1-kapoorarnav43@gmail.com>
References: <20261204162808.923774-1-kapoorarnav43@gmail.com>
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

On Fri,  4 Dec 2026 21:57:57 +0530
Arnav Kapoor <kapoorarnav43@gmail.com> wrote:

> Five fixes for the HX9023S capacitive proximity driver, and one cleanup.
> 
> 1: writing 67108864 (or any value for which val * 10^6 + val2 is a
>    multiple of 2^32) to sampling_frequency divides by zero: div_u64()
>    takes a u32 divisor. The check added in a318cfc08537 only catches 0.
> 2: reading sampling_frequency indexes the 32-entry period table with
>    the PRF_CFG register value unchecked; the configuration file loaded
>    by hx9023s_bin_load() can put any 8-bit value there.
> 3: resume re-enables the chip interrupts only when the trigger is
>    enabled, so threshold events stop after the first suspend.
> 4: out-of-range threshold values are masked into the 10-bit field
>    instead of being rejected (-32 becomes the largest threshold).
> 5: same for the 4-bit debounce fields (16 becomes 0).
> 6: cleanup, no functional change: get_samp_freq() doesn't need a
>    64-bit division either.
Hi Arnav

These look fine to me, but I'm going to let them sit on the list a while
in the hope that Yasin has time to look at them.

Thanks,

Jonathan

> 
> Changes in v3:
> - 1: compare with 1 * HZ_PER_KHZ, and write the division with named
>   constants, MSEC_PER_SEC * MICRO / (val * MICRO + val2), with a
>   comment on the units: val2 is in micro-units, so the frequency is
>   counted in uHz (Andy). Same values as v2 for every input.
> - 4: reverse xmas tree order for the locals, and the comment moved to
>   the line it describes (Andy)
> - Rebase on the current fixes-togreg
> 
> v2: https://lore.kernel.org/all/20261126213710.1047676-1-kapoorarnav43@gmail.com/
> v1: https://lore.kernel.org/all/20261123165255.239490-1-kapoorarnav43@gmail.com/
> 
> Yasin, if you could test these on hardware, Jonathan would like that
> before taking them; I don't have an HX9023S.
> 
> Patch 2 assumes the whole PRF_CFG register is the period index, as the
> driver already does; I don't have the datasheet to check whether it has
> other fields.
> 
> Applies to both fixes-togreg and testing.
> Compile-tested only (W=1 for every patch, checkpatch --strict clean).
> The checks in 1 and 4 were tested with a userspace copy on 32-bit and
> 64-bit: all 32 table periods are still accepted, and the threshold
> check matches the v1 one for every value.
> 
> Arnav Kapoor (6):
>   iio: proximity: hx9023s: fix division by zero in set_samp_freq
>   iio: proximity: hx9023s: check the sampling frequency index
>   iio: proximity: hx9023s: re-enable interrupts on resume for events
>   iio: proximity: hx9023s: reject out-of-range threshold values
>   iio: proximity: hx9023s: reject out-of-range debounce values
>   iio: proximity: hx9023s: use plain division in get_samp_freq
> 
>  drivers/iio/proximity/hx9023s.c | 55 ++++++++++++++++++++++++++-------
>  1 file changed, 44 insertions(+), 11 deletions(-)
> 
> 
> base-commit: 23c47e17ad8c18057f17be2a5beeccde9b5ca112

