Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554061;
	b=aHeIbuVF7GdjQ1R5ikbEiATD/oL+r7wb2rEOrtlhi7SSiaqbwQsGtwp0AgFCF4dh0L2W
	 cgcvzuCTIczaryLytL528lIG8oOwCpQ2lPAtk2to4FRHUcyIBTfhwMjY7hKFUKMs9V43d
	 WAR2kOccYimxt5/IRnHICIeRZWUoWQKMUAKHHb0qUyWz8fT5dnTdmUGTWgrJarW/WD4KB
	 hRMHI3dTRZxQ+b7yOqNDTfLQip81THVa3BhaTPtXrndsSDAOorOhR/xOLG1rZ+LgpX2ei
	 UVwNhsts5b1SqY7wLF5PA1lIky8a0lL56kRsix/Tyq4UW/+6dpLOTC8CgOaRfx9Gx2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554061;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NQy5d0mLbCbOTAwSJmFziwrW6Rq0H3EpKihbz8/udDI=;
	b=qvVPoHGPtJi3scp3lgtyOHBPloZG0APscWsWotR0MeFlIaPQCRI6ehj3NAjMBjIH/ftF
	 qEPN2GqdOvcjujRWNl5WLaW3qxApbR3sZtk+GDramzFbA6Kgj945cqQq7QfQuhcYzkv2C
	 4xXw9ptcE9pxW/KAF/EfIvvWvCBukmnIYegRuHmfszmmXGb69BKO6NAFJHN9qV7RSX4fm
	 q6XHXihciIpySXlak6p3jaqDs7vKIvXQdM4CygIX1KhntX0SG7Q4zZl3poQ8piuuvsQ04
	 s4CikQTjy9jwyEjsVmh1Ex9aaZfg03vz5gdvJmtEMf1ZdhvpzsBqVj7sSMqg9JixZJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fmlKjHAi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9F20606A31F
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 14:21:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fmlKjHAi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9A141F000D9;
	Tue, 29 Dec 2026 14:20:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798554060;
	bh=NQy5d0mLbCbOTAwSJmFziwrW6Rq0H3EpKihbz8/udDI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=fmlKjHAiKMfj6z3+DEVGjI0MitiqUbXK5KIkTbx6h06PyVTkTBWSdqM7QocwNQIz9
	 WdaVDH78jkZDVGfjCKgoGjGVMVZ3DvdeAtjS2+OquQBZ0iTCQCtwo225pSDoUHmPr6
	 s9bbnoNjhvnOge3x7Ar3im80xjrXoNzSjNhuTZ4HJuw/BfbP4DPZlvzyESKrUcoOoD
	 LdgDDaYxIl3zGSNdzfD5Qd7P9kzegTRh8OarqwgQ6rgq/wE6o3Y2NcKQ/gyjDzGd/w
	 1QeT6oBG8rXl3al4R6gmk+sUQB4um+KqYyzBSVOCSYc1IjfKj2WMEdXYSBMPyT9oiJ
	 OKRgQ+BQIe80Q==
Date: Tue, 29 Dec 2026 14:20:52 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: weidongw@illinois.edu, Crt Mori <cmo@melexis.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH v3 1/2] iio: temperature: mlx90632: Reject zero
 emissivity
Message-ID: <20261229142052.643b0b8b@jic23-hlaptop>
In-Reply-To: <ayqa8CvXqEIDRbc4@ashevche-desk.local>
References: <20261221-kbug-l2491-v3-0-b059ea89621c@illinois.edu>
	<20261221-kbug-l2491-v3-1-b059ea89621c@illinois.edu>
	<ayqa8CvXqEIDRbc4@ashevche-desk.local>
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

On Tue, 22 Dec 2026 17:44:48 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Mon, Dec 21, 2026 at 04:42:49PM -0600, Weidong Wang via B4 Relay wrote:
> > 
> > mlx90632_write_raw() accepts emissivity values below 0.001, which are
> > stored as 0. The object temperature calculation then divides by a
> > value proportional to the emissivity, so the next object temperature
> > read triggers a divide by zero and an oops.
> > 
> > Reject emissivity values that would be stored as 0, and return -ERANGE
> > for positive out-of-range values.  
> 
> ...
> 
> > +		/* Accept only positive values */
> > +		if (val < 0 || val2 < 0)
> >  			return -EINVAL;
> > +
> > +		/* Confirm we are within 0.001 and 1.0 */
> > +		if (val > 1 || (val == 1 && val2 != 0) || (val == 0 && val2 < 1000))  
> 
> Now you can use just 'val2 > 0' instead of 'val2 != 0'. It makes line shorter
> by one character.

True the effect is the same but I think it looses the association with
the comment if we do that as this is checking if the value is exactly 1.0

So I'd prefer to keep it as it stands.
> 
> > +			return -ERANGE;  
> 

