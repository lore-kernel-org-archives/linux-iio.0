Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796588047;
	b=Ob6fM72XdHYwkpkW8UIcywhyxiTT6vf48SYGa+jejnOTa/v87OJxGM094qUI5C7KY/pj
	 vnMlBYKa/bjw8m7nQ5pOC86/1DnoNWiIH8dPHOucz0wWwTmLtcxApGwJOXJXi5YVAmDgN
	 TdzVdxZkv3WT25KsBvSskBglYeGHwbSMZcmXGMZUriOmooyq60eouZRx/Y1rwrLIiI5VU
	 iPubCF+p7LiUhp7nf53kyGk1KoLtvuyfwO3GM4D1Sb0bf4ot6ZShSi2gUZkq6KGMLFzHA
	 AWe7vXJVSjyCNl9ed+MWk5TDrFLNVU9nb1EQTp1+SjlD40B1/4C3R8/00wcckzTaK0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588047;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0Pd1orNjHKlAnyDAmRvnekE25MRH2Gyv4FjR4AqPV08=;
	b=TYqR9BAmf778KjlbMan/T2Ij8Tdd7CaSDnje0b2pUwl11p5aguOVIAEC3KJdN6SvqR/R
	 tXefTVYJ5MN0XzPrv2Yy27K10bPWSFHcX7/g3tRlfA4hBVBgsW7FIDtMgm/Vg3FPIMlAJ
	 0E3gYvbVfpZDov34bLMRMqjgHdNL5297O70A9TNOkzw6PSW7sPUau4/DYY/Op/2bLxLsj
	 JzLwjmODIVkuAj427IoiF8fXK38FBUj/tcJ+8B79o/WNwJLtSsHOxdSkZ7Pm831MsDo/N
	 8ujKyRB07G6/h+cuFEa9f96UsbpZKpRUlpX/U4CuYKp9kt9MEKdZuaXKZCiKrDJGdGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQak1hYn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A380606A31F;
	Sun,  6 Dec 2026 20:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQak1hYn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78FFF1F0092B;
	Sun,  6 Dec 2026 20:14:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796588047;
	bh=0Pd1orNjHKlAnyDAmRvnekE25MRH2Gyv4FjR4AqPV08=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=TQak1hYnwDR6n3mYTHRasBaj/uu3hg5fi0/1B7KcsZPcUbEzDzaPcuDYrXm2SF+FC
	 Mzn6KT9P83TRwbeP6HCXY3hoaGl12BR1CHAYh6zs6XBUuuNkUw8Ne4muRC6w38L0Ko
	 XrPv7ZE4ePShSRYN9qPaBttYmqp48ltcxGWpFv7COLepHaZkRKpTF93Pw5pNXiiHjq
	 lTOoYMvNRbKxW/ia4xzMHTpZ7Qg4rx5sLj1RoKq/Yt1FRtRikxYjJ+g/ag/hKygjwk
	 6pm7qFyRmIXUon8GShGebfVpXAA6YgVrjLL2bUIGPBvGtJ/f1V9Q2KKycp1Ze00Ae9
	 NnRkvdsTliXqw==
Date: Sun, 6 Dec 2026 20:13:58 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Janani Sunil <janani.sunil@analog.com>, Marcelo Schmitt
 <marcelo.schmitt@analog.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>,
 Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner
 <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Ana-Maria Cusco <ana-maria.cusco@analog.com>, Conor
 Dooley <conor.dooley@microchip.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux@analog.com, devicetree@vger.kernel.org,
 Janani Sunil <jananisunil.dev@gmail.com>
Subject: Re: [PATCH 07/18] iio: adc: ad4170-4: Fix overflow in sample rate
 fractional part
Message-ID: <20261206201358.57b7a7c2@jic23-hlaptop>
In-Reply-To: <axGjK6SiqLf3lzKd@ashevche-desk.local>
References: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
	<20261203-ad419x-release-v1-7-18578ab50524@analog.com>
	<axGjK6SiqLf3lzKd@ashevche-desk.local>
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

On Thu, 3 Dec 2026 19:13:15 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Thu, Dec 03, 2026 at 04:19:47PM +0100, Janani Sunil wrote:
> > ad4170_fill_sps_tbl() computes the fractional part of each sample rate
> > with mult_frac(), which works in the type of its first argument. The
> > remainder times MICRO overflows unsigned int for remainders above 4294,
> > so the fractional part reported for FILTER_FS 65532 at the 16 MHz main
> > clock is 7.001085 instead of 7.629860. A slower main clock makes more
> > entries overflow.
> > 
> > Compute the fractional part with 64-bit arithmetic.  
> 
> ...
> 
> >  		tmp0 = div_u64_rem(st->mclk_hz, 32 * ad4170_sinc3_filt_fs_tbl[i],
> >  				   &tmp1);
> > -		tmp1 = mult_frac(tmp1, MICRO, 32 * ad4170_sinc3_filt_fs_tbl[i]);
> > +		tmp1 = div_u64((u64)tmp1 * MICRO,
> > +			       32 * ad4170_sinc3_filt_fs_tbl[i]);  
> 
> A single line is okay in this case.
> 
> 		tmp1 = div_u64((u64)tmp1 * MICRO, 32 * ad4170_sinc3_filt_fs_tbl[i]);

Sashiko calls out some issues with the patch description.

I also wonder if we can tweak mult_frac() to deal with 64 bit division?
Would be some fun __builtin_choose_expr stuff.

Not sure we need all the options, but some lazy LLM usage later
(this was more or less what I was thinking it might look like!)

/* n / d, using math64 helpers only when operands are wider than a long. */
#define __div_auto(n, d)						\
	__builtin_choose_expr(						\
		sizeof(n) <= sizeof(long) && sizeof(d) <= sizeof(long),	\
		(n) / (d),						\
	__builtin_choose_expr(is_signed_type(typeof(n)),		\
		__builtin_choose_expr(sizeof(d) <= sizeof(u32),		\
			div_s64((n), (d)),				\
			div64_s64((n), (d))),				\
		__builtin_choose_expr(sizeof(d) <= sizeof(u32),		\
			div_u64((n), (d)),				\
			div64_u64((n), (d)))))

/*
 * mult_frac(x, n, d) - compute x * n / d without overflowing x * n,
 * safe for 64-bit operands (including a u64 divisor) on 32-bit arches.
 * Requires (d - 1) * n to fit in the type of x * n.
 */
#define mult_frac(x, n, d)						\
({									\
	typeof(x) __mf_x = (x);						\
	typeof(n) __mf_n = (n);						\
	typeof(d) __mf_d = (d);						\
									\
	typeof(__mf_x) __mf_q = __div_auto(__mf_x, __mf_d);		\
	typeof(__mf_x) __mf_r = __mf_x - __mf_q * __mf_d;		\
	__mf_q * __mf_n + __div_auto(__mf_r * __mf_n, __mf_d);		\
})


> 
> ...
> 
> >  	for (i = 0; i < ARRAY_SIZE(ad4170_sinc5_filt_fs_tbl); i++) {
> >  		tmp0 = div_u64_rem(st->mclk_hz, 32 * ad4170_sinc5_filt_fs_tbl[i],
> >  				   &tmp1);
> > -		tmp1 = mult_frac(tmp1, MICRO, 32 * ad4170_sinc5_filt_fs_tbl[i]);
> > +		tmp1 = div_u64((u64)tmp1 * MICRO,
> > +			       32 * ad4170_sinc5_filt_fs_tbl[i]);  
> 
> Ditto.
> 

