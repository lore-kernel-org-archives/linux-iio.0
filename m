Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796593071;
	b=EJmnu+Duvc+Ba6UuOO3Rpm+3bovC19sG7rAtsEBmfg8z5P8Jk3sUKDHmNb4qEUEMzN61
	 AFXYjHd2bw5H06kvSUM9hlni2f7Q9g+nCXfuqx94dzNN4eZmzznqUErPpRRvm/W6UeHU2
	 C9R37VFl+E47F8toQ/NaM4hDEvqxWAiSb11xcgze0YoRIABhEgeMQc1ln4nbkfpF8CWAs
	 miCms+Yr5cLtiSaOFhgRocHwgmU7WPl2SP4YNpmBxlSWacnjmA24FRuiOjOhxIjknb6Mz
	 RK0PpOUSYnwzsw8OvMzbtfCawZKaXBoTQroqHi4VgBsIGjLtkx7RSh9b8mI6GBWTmrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593071;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OT043mrWkKK4BpSDdtz18SMlOnOYkdUPM7tT46RHv98=;
	b=rpCYKGRYtQyM1ZcoR0WlHYNKdqTRCetXMrNSBmbaFs+V6vwAMzy049VPpAkJTDVa/wVU
	 YPQBFD3FPTN1MQzXbt1JS0EDIy4YT5tgnCfsu3OcKIEdmo7vL7FFidhs4ktlC10olfepa
	 gU+xIDlyfDcXMo3wuKftkVosVkF7zhRbEFE97H8IH5Sp6rDUBDNRDMRJhvQ5r98NSp2uD
	 VyvKcNQ4IN91//ZHRAmy+LE5SU6iE+5SVUII6q87TFE631j1paGyHWRjL+frpCEFMOyLE
	 Rk+nIOFmAd0oVGLVbruHRvAjOdd6UxodE86PfQmr7elet43FYW0BevffJ0N/pGtyEcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Z/Vz24qE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2047606A31F;
	Sun,  6 Dec 2026 21:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z/Vz24qE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC95F1F0092B;
	Sun,  6 Dec 2026 21:37:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796593071;
	bh=OT043mrWkKK4BpSDdtz18SMlOnOYkdUPM7tT46RHv98=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Z/Vz24qEGjfRzcotnt7tJzgMPAdaD2d0ewSF0r0kwetDzGAsFbVEw57pjbq4aUg9q
	 TjLefUGDspdpX/kLDV6ZvIXkYp7k/Dt0/yxrl2er7cYU2keeEIHdk0pKidhcZdV8C4
	 vdxPq4oSZnC5dnOpRJAlA/4vxutAE5t+YkTxFzjpcs/Bkb5+XNsEns+Xl9UwilrVdJ
	 qV5ZzcmSPKvayEh8dv7lzq2245gWicdrratLfjlCojKMMaHmKMIkIGOrpjx8pRg9VR
	 N+3mkFrtN4e0aDbdnx/R7/YJTM7j6/DYC5CqMA+sq8MMCugfDcXOKyt2dYmmh5FF78
	 X9L48kYC+Nr1A==
Date: Sun, 6 Dec 2026 21:37:47 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Vineet Thakran <vineet789thakran@gmail.com>, linux-iio@vger.kernel.org,
 Kevin Tsai <ktsai@capellamicro.com>, David Lechner <dlechner@baylibre.com>,
 Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko
 <andy@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 3/3] iio: light: cm3232: reject invalid calibscale
 values
Message-ID: <20261206213724.5685ae27@jic23-hlaptop>
In-Reply-To: <axLuBS0P8HsCfm82@ashevche-desk.local>
References: <20261203165254.135545-1-vineet789thakran@gmail.com>
	<20261203165254.135545-4-vineet789thakran@gmail.com>
	<axLuBS0P8HsCfm82@ashevche-desk.local>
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

On Fri, 4 Dec 2026 18:44:53 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Thu, Dec 03, 2026 at 04:52:54PM +0000, Vineet Thakran wrote:
> > cm3232_write_raw() stores any value written to in_illuminance_calibscale
> > and ignores the fractional part. A value of zero makes every lux reading
> > zero. A negative value is converted to a large u64 when cm3232_get_lux()
> > multiplies by it, so every non-zero reading is clamped to 0xffff. A
> > fractional value such as 1.5 is silently truncated.
> > 
> > Accept only positive integers and return -EINVAL for anything else. No
> > upper bound is needed: the largest product in cm3232_get_lux(), with the
> > shortest integration time, a full-scale ALS count and INT_MAX as
> > calibscale, still fits in a u64.  
> 
> ...
> 
> >  	switch (mask) {
> >  	case IIO_CHAN_INFO_CALIBSCALE:  
> 
> > +		if (val <= 0 || val2)  
> 
> It's better to use clear comparisons
> 
> 		if (val < 0 || val == 0 || val2 > 0)
> 
> (I'm in doubts of splitting <= 0, but let compiler to optimize that anyway).

Not quite.

		if (val < 0 || val == 0 || val2 != 0)

Vineet, read reviews carefully sometimes they aren't quite right :)

FWIW sashiko had comments
https://sashiko.dev/#/patchset/20261205095909.47225-1-vineet789thakran%40gmail.com

The one about ERANGE being not quite right for the val2 part is a good
point.  I don't care about the oddity of very small decimal parts.
Fixing that would be annoying hard to do cleanly.

> 
> > +			return -EINVAL;
> >  		chip->calibscale = val;
> >  		return 0;
> >  	case IIO_CHAN_INFO_INT_TIME:
> > -- 
> > 2.43.0
> >   
> 

