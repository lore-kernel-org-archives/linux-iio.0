Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599361;
	b=C3ezhEtmMuXReSBDKm33jYQF334je7U2s6e4mzDgagF9YanDXLFy4by3G1Y0AgNtgH+K
	 E5Wk08k39UcJP1NDKplEUajh6vQM/eG8DNWVUOsxn8DDsedkzLHlw7VkaNtXl6JURGqc9
	 pmnvDBJHs3pPxZNaMoCctnYxoAAIVw9DeTrfd7yJAFhzFdk+2eqoqBRREiFZbe/DIDteA
	 W2Jzn0pDKv3/yx7Bg+MPnKlGOA+7WTuB0xN0msHEPA+mDHtGKqK7ZSzo1RPc8Pf7U20O4
	 rvV1CKnmqY3MjUPRGaE6PUnxn/Kb0t5w5QYsGDHSSgc+hLhjShkHezM31Uhk7bgS5GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599361;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NaP2qkMKbe96b0qeIAWyTsL0lulvAGXr5/s4r3aGWgY=;
	b=CMDXdCFS0CD9vzLaxWR3kQc4xGEPMg4iTYLvPA5qXypNtuIPr+Lhel1QIic2WXP30i1a
	 sR5DEHDLF0NWdMSkweAV4dSDjQwrhPKEkaXnHiC6g/P6zgWlfz45vxy9XKxP9twjVo4jU
	 ffk40LPSTDqbw7fbGT6G0jE+l9DQQsneeOyXY+/ceOYLmGqa4E/8vmWvUmYPUfH+ambLI
	 onehorkLtz9f+BkRaNAXO2VtHVf+xaxiF6HIp9Mh6ewHeUBtbGmVweyZ43+1a5+8KQc3R
	 0/jkK2puVWLADgOZTtND4V4eIh/r1ULN89sR050w622Yy+zZ+NfF+EXlbaK85kkr03g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcXdolqC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 457AB606A31F;
	Sun,  6 Dec 2026 23:22:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcXdolqC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 008A11F00A07;
	Sun,  6 Dec 2026 23:22:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796599360;
	bh=NaP2qkMKbe96b0qeIAWyTsL0lulvAGXr5/s4r3aGWgY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jcXdolqCYbY4uxFZffcGll6uKePkNPoSq+Non9/ib5UwCkOjjTD6UqE6nl6RfBhA3
	 e8jZBOI8NiLf/Y0fZUlklR0ocAtzNqi+nLHjBocQb3NowILfo0XjLNQPp2X8p7ZvB7
	 c7sXt79guCFnED7J7ZlwqIqnlkKVPKgE8La65e2DXNWnWklymsBxLWnNguPfcyoS2m
	 yjy2xsFCCu4e3L3T6m0uyXVt2ucA8wyKm+VkTtEITRoXd35eE3H7/VbJZ80/XvuusG
	 ATMcDyZ0gwOMZveU5+4gU/xOPW+Bv6LV4H8jmd53kOz+w/zXDR/tD8rhee8u+2r4/B
	 S7756e1zv0wBQ==
Date: Sun, 6 Dec 2026 23:22:37 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Arnav Kapoor <kapoorarnav43@gmail.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Gwendal Grignou <gwendal@chromium.org>,
 Stephen Boyd <swboyd@chromium.org>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] iio: proximity: sx9310: reject fractional event
 values
Message-ID: <20261206232237.187622dd@jic23-hlaptop>
In-Reply-To: <axL46K69aR67PnIl@ashevche-desk.local>
References: <20261204163201.924347-1-kapoorarnav43@gmail.com>
	<20261204163201.924347-2-kapoorarnav43@gmail.com>
	<axL46K69aR67PnIl@ashevche-desk.local>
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

On Fri, 4 Dec 2026 19:31:20 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Fri, Dec 04, 2026 at 10:01:56PM +0530, Arnav Kapoor wrote:
> > sx9310_write_event_val() ignores val2. The threshold, period and hysteresis
> > are all integers and are read back as IIO_VAL_INT, but the core parses
> > writes as IIO_VAL_INT_PLUS_MICRO, so a write like 1.5 is silently stored
> > as 1 and -0.999999 is taken as 0.  
> 
> > Return -EINVAL when val2 is not zero.  
> 
> ERANGE is better.
> 
For this I'm a bit in two minds. It's not really out of range
in a conventional sense because that is controlled by val.
It's 'inappropriate precision'.

Ah well, doesn't matter a huge amount either way, I just
don't want patches fixing this case to report -ERANGE across
the tree!

J
> ...
> 
> > +	/* All event values are integers */
> > +	if (val2)  
> 
> 	if (val2 != 0)
> 
> slightly better as we operate on 0 as not anyhow special value (in opposite to
> error codes).
> 
> > +		return -EINVAL;  
> 

