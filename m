Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911524;
	b=EpKOIORpkQKDW6If1D0xhbRa54emt8SZDABXgarNzzA6hMWghnATts0uZHoeKs76DtRk
	 RhMiNEDfHkSInzoZXV/HN4EjWgus+m8STXoAjInrLHEjSjb9cILVffx8Ee8QFcpi+wB5W
	 zQvnFOXp3KTHW+0squV3PVj7Dnp24vXL1cU6AtcHMZ+0dodOIBDKFgtx/FujpW2K5/Pfw
	 2xs2LHnz7z2BSqDHxllSE8mUDX3I37kEc6hwuygzIy0wGMUPEa7BP1UPegR8nxKPeReOb
	 IDT3y4ZUR5qi5j1ZqE4e5ummJl2SWBVpxOnMAY4YUX0sg5fJlzMc8z+pvN1Oxj+uMPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911524;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mHxAgTiHEzvyPDRTlS2p9ZzbYlTZ8M3Pgr4gCaceIxg=;
	b=wh13Dnq8xNZ/YMqvJLuk8r1WAj7B5murRIrKVNSbS7/SWFOkI4XuOhD728MocWDSe/F8
	 bYu5gsL2PZ4DrW7i2Pq8colOXAJONTgIZDGeB6HYmhD1P61pU7GBcSF8aP5bLIwvbUQee
	 ZxsV7qxdM32cwQllOK3YaOgA+sDuYRBbgEeS6eSaqsQ9enMTLxTarYX5OY6COy/860rDr
	 x9677XH1ky4bYTYvvuVBh9GJNQYwzhvNvFELzcATdnA0jk8IipUPDRx9HiIvNem4Rh8fO
	 yz3QBcv9mCM3w476aOhIJAv+W4PzyO2uJ7KqjB/Ty6kKe4AcC0Y3Q/O929YGFTd/zWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhcQph9P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51EC6606A31C;
	Sun, 29 Nov 2026 00:18:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhcQph9P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 715741F000C1;
	Sun, 29 Nov 2026 00:18:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795911523;
	bh=mHxAgTiHEzvyPDRTlS2p9ZzbYlTZ8M3Pgr4gCaceIxg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=LhcQph9PyPnSm7IXSIHP5piupOIkSfF+1LHwPtUDO9JbKfsSt7i1t4K+3ZRq5fq48
	 hVx+Ae/K5vz+oIPhkMgHWsE89BgYwU+RZH4e4iaw6Fg4rhZ9poTuxQUZKEwoKoZjFo
	 deN+zIODHFjn38Pl9CeVVWqVbYyZzV+iQc3nxk7HsRSmWxz0lm/S5AUCV8/SR5NCMC
	 iYHsCLsKq28lAx0RT5VZ9dkUjFMOElONnF8+kt062TcQJ8hefJJy91rjvOl/YpNE39
	 RfAu0j13yhMtFnflnLDZt1k7UeDBf0iiXCqLc/X1GQkocJEGCbHu2XZui2HNVFB15p
	 M/oP+2LA6vWRw==
Date: Sun, 29 Nov 2026 00:18:35 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>,
 linux-iio@vger.kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
 andy@kernel.org, nicolas.ferre@microchip.com,
 alexandre.belloni@bootlin.com, claudiu.beznea@tuxon.dev,
 giorgitchankvetadze1997@gmail.com, amin.gattout@gmail.com,
 antoniu.miclaus@analog.com, gregkh@linuxfoundation.org, mripard@kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/3] iio: adc: at91_adc: fix NULL pointer dereference
 on trigger remove
Message-ID: <20261129001835.7ebee1a5@jic23-hlaptop>
In-Reply-To: <awQH_Rr8b_Eu0Vew@ashevche-desk.local>
References: <20261117140510.391907-1-abdelnasserhussein11@gmail.com>
	<20261117140510.391907-2-abdelnasserhussein11@gmail.com>
	<avyEb9La1tqS90Cp@ashevche-desk.local>
	<avyEqQEL3A_YNcgg@ashevche-desk.local>
	<20261122002118.723b23b3@jic23-hlaptop>
	<awQH_Rr8b_Eu0Vew@ashevche-desk.local>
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

On Mon, 23 Nov 2026 11:31:41 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Sun, Nov 22, 2026 at 12:21:18AM +0000, Jonathan Cameron wrote:
> > On Tue, 17 Nov 2026 18:45:29 +0200
> > Andy Shevchenko <andriy.shevchenko@intel.com> wrote:  
> > > On Tue, Nov 17, 2026 at 06:44:37PM +0200, Andy Shevchenko wrote:  
> > > > On Tue, Nov 17, 2026 at 04:05:08PM +0200, Abdelnasser Hussein wrote:    
> 
> ...
> 
> > > > >  	for (i = 0; i < st->caps->trigger_number; i++) {
> > > > > +		if (!st->trig[i])
> > > > > +			continue;
> > > > >  		iio_trigger_unregister(st->trig[i]);
> > > > >  		iio_trigger_free(st->trig[i]);
> > > > >  	}    
> > > > 
> > > > Yes, but no. Please, rather fix the above mentioned IIO trigger APIs to be
> > > > NULL-aware.    
> > > 
> > > Actually the iio_trigger_free() is already NULL-aware, so make it only for
> > > iio_trigger_unregister().  
> > 
> > I'd rather we didn't.  Any code that is unregistering a trigger
> > that it didn't register is probably really very very buggy.
> > I'd like them to crash or at least guarantee that sashiko
> > flags it.  We could add a warn if it is called on NULL I suppose
> > but that is ugly.  
> 
> Can we add a comment there to avoid making such a change explaining
> why we won't iio_trigger_unregister() be NULL-aware?

I guess so given the question got raised.

Jonathan


> 

