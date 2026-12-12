Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797035576;
	b=wewtARC3TCI6Qug17EN5KUV/wL9x4mQJuKAUJc37riPWvpeQyAtPuXLEuPhDrYfn8EfJ
	 in0NMZUVHkly2/VM9S5Buli7wCMweuAEF1A3feN+3VW5HtuBCYQiEW6y4ycu+NBQcr0kY
	 WAkOeeK/sRhGMa1ZBVaf0nAazWIbNfuqLe6V5YfUIUe3ZDSq/gnjqD27qREiLxkoub7pB
	 tstOUse4qkfHEcV4f96SzONVyzxKmJve/vCB4IE4GkfElOhrf7ntIT5v8G8QN8O7aDinM
	 AU7G6/XfP/2b5wvYp2FM14TdRug35iAGEglwoX7eVEbGnVd/ocJKcaPG06djyZ1Ndmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797035576;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CZ/PV0aooZWoLFgQ2J1b9SpUM0iCijPh9V7gt78qCos=;
	b=AyKBlEvcb6OszXn3XL8BCUIEfJRHHrdCC9juKYV3Wqq6k0UtUr5y8qh4gV3edE0FIbU3
	 Q2sUr5Ng/+qcGHh3PTyp8b1ixtOVtSGp4t1OjzWU3zY4ykfBhHEb2U3B+bM8l6FTNJk2t
	 s0ZeUG5HS0Ccdn+ksoBxlCMNz9zWzYVkL/HVHMZDcTAtZMpxnmvKHpvK7S1YCx0+In6XS
	 yCcp88lsTxxjLLA9n22O1u0ztSGP3gHyhk9AIHHaVy57KKTnRj28rTq6UzzaKyGw0rT/8
	 uFgA7tvRuL9AdnhrK6U2BnV/Ul7W+ZVKTUQEBih9q0u7OqX+yqdUZlM5J8QjR8/d1uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=alHukMV7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC9B606A31A;
	Sat, 12 Dec 2026 00:32:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=alHukMV7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 573CE1F00936;
	Sat, 12 Dec 2026 00:32:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797035575;
	bh=CZ/PV0aooZWoLFgQ2J1b9SpUM0iCijPh9V7gt78qCos=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=alHukMV7ym/8ggpK7cSAOqAdNnmT6bdLEwv/NxUkp5U9OZSwGvUnXQ8plEonTs4EF
	 03gm/7PC1Dul6IRGnHBf0FYox3nG/wIdUi0sGdQTRw6Yey8Xjdz5u+aQG0zJPLPrh8
	 KBmbhY9fIW63zw9EUqJ8yyhi6ZsA00LjsGxmh1lEqB9MKTyIsKE5Ivg8eYOL3P3pzz
	 FzW/cOzG6JV3OlFUBbdkKt+UIjCodtKomn3fBr9GMRP6N3rrRJqtm/8EY8D5EKsZoS
	 3Wns7Bppv68MtDaXQzEKp8SPsq6TJ3tv4xZ6Gzd490m8eGkbV787PFQPVraWqdrzW1
	 bdIFWB18NMynw==
Date: Sat, 12 Dec 2026 00:32:48 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Arnav Kapoor <kapoorarnav43@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Andy Shevchenko
 <andriy.shevchenko@intel.com>, Yasin Lee <yasin.lee.x@gmail.com>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/6] iio: proximity: hx9023s: fix sampling frequency,
 resume and event value handling
Message-ID: <20261212003248.2c6211aa@jic23-hlaptop>
In-Reply-To: <20261206232624.20dfb083@jic23-hlaptop>
References: <20261204162808.923774-1-kapoorarnav43@gmail.com>
	<20261206232624.20dfb083@jic23-hlaptop>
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

On Sun, 6 Dec 2026 23:26:24 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> On Fri,  4 Dec 2026 21:57:57 +0530
> Arnav Kapoor <kapoorarnav43@gmail.com> wrote:
> 
> > Five fixes for the HX9023S capacitive proximity driver, and one cleanup.
> > 
> > 1: writing 67108864 (or any value for which val * 10^6 + val2 is a
> >    multiple of 2^32) to sampling_frequency divides by zero: div_u64()
> >    takes a u32 divisor. The check added in a318cfc08537 only catches 0.
> > 2: reading sampling_frequency indexes the 32-entry period table with
> >    the PRF_CFG register value unchecked; the configuration file loaded
> >    by hx9023s_bin_load() can put any 8-bit value there.
> > 3: resume re-enables the chip interrupts only when the trigger is
> >    enabled, so threshold events stop after the first suspend.
> > 4: out-of-range threshold values are masked into the 10-bit field
> >    instead of being rejected (-32 becomes the largest threshold).
> > 5: same for the 4-bit debounce fields (16 becomes 0).
> > 6: cleanup, no functional change: get_samp_freq() doesn't need a
> >    64-bit division either.  
> Hi Arnav
> 
> These look fine to me, but I'm going to let them sit on the list a while
> in the hope that Yasin has time to look at them.

I'm going to queue these now, but mostly because we have more fixes
from Lee for the same driver than anything else. I'll be rebasing my
fixes tree on rc1 once available in a few weeks time.

Thanks,

Jonathan

> 
> Thanks,
> 
> Jonathan
> 
> > 
> > Changes in v3:
> > - 1: compare with 1 * HZ_PER_KHZ, and write the division with named
> >   constants, MSEC_PER_SEC * MICRO / (val * MICRO + val2), with a
> >   comment on the units: val2 is in micro-units, so the frequency is
> >   counted in uHz (Andy). Same values as v2 for every input.
> > - 4: reverse xmas tree order for the locals, and the comment moved to
> >   the line it describes (Andy)
> > - Rebase on the current fixes-togreg
> > 
> > v2: https://lore.kernel.org/all/20261126213710.1047676-1-kapoorarnav43@gmail.com/
> > v1: https://lore.kernel.org/all/20261123165255.239490-1-kapoorarnav43@gmail.com/
> > 
> > Yasin, if you could test these on hardware, Jonathan would like that
> > before taking them; I don't have an HX9023S.
> > 
> > Patch 2 assumes the whole PRF_CFG register is the period index, as the
> > driver already does; I don't have the datasheet to check whether it has
> > other fields.
> > 
> > Applies to both fixes-togreg and testing.
> > Compile-tested only (W=1 for every patch, checkpatch --strict clean).
> > The checks in 1 and 4 were tested with a userspace copy on 32-bit and
> > 64-bit: all 32 table periods are still accepted, and the threshold
> > check matches the v1 one for every value.
> > 
> > Arnav Kapoor (6):
> >   iio: proximity: hx9023s: fix division by zero in set_samp_freq
> >   iio: proximity: hx9023s: check the sampling frequency index
> >   iio: proximity: hx9023s: re-enable interrupts on resume for events
> >   iio: proximity: hx9023s: reject out-of-range threshold values
> >   iio: proximity: hx9023s: reject out-of-range debounce values
> >   iio: proximity: hx9023s: use plain division in get_samp_freq
> > 
> >  drivers/iio/proximity/hx9023s.c | 55 ++++++++++++++++++++++++++-------
> >  1 file changed, 44 insertions(+), 11 deletions(-)
> > 
> > 
> > base-commit: 23c47e17ad8c18057f17be2a5beeccde9b5ca112  
> 
> 

