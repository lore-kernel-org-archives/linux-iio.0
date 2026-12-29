Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544813;
	b=K/rG15AjRW+gIE6Q8aNKm3kaJBMyzqjKcsIhPxnK7RJrvGHrERJMWwxcUdl4CnqDLhkD
	 IEns4efZ+zhg9xCGuKXiCTZgAH9Jm/M4M+XsYOiPsVq2mSxMr0cNm3YRPSo3u7v0IsUZ8
	 KDAS/qQoy2jMGag8p2gGFm7+kDwTUhCkJuWb8JxhOGjaCvJDyXX2N2EF8cO27tPzxb4nf
	 B3YbEqhas16cLKvqJmdoaWHeZjQ74oSTpBJIcpVsJG46mc4R2w70tcK7/Kv+Z2YY/vtG7
	 ca7+/d3ofL2hf2b3yOCS6DFGmghHdQtWW4sw+ZgYZfwTwBgxFOIqqWphfpFXEdWY5WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544813;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XNzLiDcTFyBohfdELJeZSWxh8Pcdx0UeX3/ufPK37f4=;
	b=d3a9xybrx0xEKRe1cn1VyJ6DLNEEte6halvHxJ6Z7T2qM2mkyIwYuATSWnIWaVE7oNy1
	 BiL8KWRzSuEAXrhflTku42sXcvctxgN0VY2iVasWYNXOcBmwYW6yZGaylrGPv+m9v4789
	 LQxyHi8kTHPKzci6SWrQy35OMPYT0rzlji6SPOsKXmjdqo8j5Jlt9iWvEkBAbY6Ms+pvK
	 Of69JLQhZPz2vuFqCLdjD9gyBQo7px7xeRt2YFChQGKE2h7j1u1ZxdV7GVLGe2//WDbvB
	 l55cbuMXPfM7v39E0WcVYJ2fKrfHG0yA16NP8IfEqTv8lyXCI+DbAM2/tjG5zTXuO2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MBS4vxCi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F512606A31F;
	Tue, 29 Dec 2026 11:46:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MBS4vxCi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5762C1F000DA;
	Tue, 29 Dec 2026 11:46:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798544813;
	bh=XNzLiDcTFyBohfdELJeZSWxh8Pcdx0UeX3/ufPK37f4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=MBS4vxCihbpw08vNikYK4gRF7II6+MEjH5oqfnoTElLU7JacVPfmOAddJf1gp8Z4i
	 mGRgQ0+808zAtWK9PFGo1mDNlODGwqWqwX3U1N7TwYuYSoj3/fYDRmWvqR5/aE8uvJ
	 Ckslh0UtncBEmCDi2HAClLEIgIt+/p0UrVYgK+2gFFPcLFqRH85pNidn5t3UTmHant
	 nBGR2XeLCTxgxW/a+ndB64xDpNU4o5/TGXlvgbqRA3t45ODUbyGybBvfi6rd7u+Jbq
	 aPNwvX67DoMzcy3bp5SZOA+BkvHkbBNmSIiHSCRmMiL3JpustWMcmSHd17TM+4Gksx
	 fl2YUAq9bboSw==
Date: Tue, 29 Dec 2026 11:46:42 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Santos <jonathan.santos@analog.com>, linux-iio@vger.kernel.org,
 linux@analog.com, devicetree@vger.kernel.org, marcelo.schmitt@analog.com,
 nuno.sa@analog.com, Michael.Hennerich@analog.com, dlechner@baylibre.com,
 andy@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v2 2/3] iio: adc: ad4000: Use HZ_PER_KHZ and HZ_PER_MHZ
 for sample rates
Message-ID: <20261229114631.42dcc829@jic23-hlaptop>
In-Reply-To: <azOL6qsGKfMWswIc@ashevche-desk.local>
References: <cover.1797985718.git.Jonathan.Santos@analog.com>
	<ebb3b9c9e8e8854fcd356f42e1a5fc0b3900b3ad.1797985718.git.Jonathan.Santos@analog.com>
	<20261223172956.2760c3b5@jic23-hlaptop>
	<azOL6qsGKfMWswIc@ashevche-desk.local>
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

On Tue, 29 Dec 2026 12:31:06 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Wed, Dec 23, 2026 at 05:29:56PM +0000, Jonathan Cameron wrote:
> > On Tue, 22 Dec 2026 22:34:03 -0300
> > Jonathan Santos <jonathan.santos@analog.com> wrote:  
> 
> ...
> 
> > > -	.max_rate_hz = 1 * MEGA + 333 * KILO + 333,
> > > +	.max_rate_hz = 1 * HZ_PER_MHZ + 333 * HZ_PER_KHZ + 333,  
> > 
> > I clearly missed these when reviewing before, but to me this looks very
> > odd.  I'm keen on these constants for avoiding counting lots of zeros, but not
> > so much as a way to express the 1, 333, 333 in the above vs 1333333 which
> > is same number of digits to count.
> > 
> > Maybe others have a view on this?   
> 
> Ah, I missed that.
> 
> In my point of view it might be either a plain number here 1333333 or simply
> (10 * HZ_PER_MHZ) / 3 with a comment /* 1333333 */.
> 
> ...
> 
> > > -	.max_rate_hz = 1 * MEGA + 333 * KILO + 333,
> > > +	.max_rate_hz = 1 * HZ_PER_MHZ + 333 * HZ_PER_KHZ + 333,  
> 
> Ditto.
> 
> ...
> 
> Note, that the original code also prone to the same issue, so it's not new.
> With that being said, I think this patch can be applied as is (as it does
> not change that approach), and a followup to fix the unreadability.
> 
Agreed. Applied to the testing branch of iio.git.  I'll be rebasing
that on rc1 once available so any last minute feedback is welcome
in the meantime (and after but patches on top at that point!)

Jonathan

