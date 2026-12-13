Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797192003;
	b=a3YEhUXkt6+pw1u/ZsRENEEpAdmEib37hqhWTFP4hFo/Dqq7dbXT649N9zfsGdj1LEEs
	 PXHaGU9k1aq9dzk1UpVzTo251E+lFdKqHfM6zD2bF/tsj9M4mtz54MWZlB0sJY+i7UVC6
	 GiBPUcQKZxvRTPtfBNuj6QYUggQ1okuVjDhRsXVYJzbtXCWV6U1m7l83P5zBUHsm2pmV1
	 fGgKnoa4xPMT3eATT/USZ+2xkkw/w0bR3OUklxenEOhRx5XCwM0YVQPN6LDPsFEiB/n1I
	 ObQXpfEF18O31m9NeoFkr1p5UONA36U9pgKnOF3kQr90ZmZfV2jwO4ahl/NeItbknvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797192003;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1Ur/nURkB7DtoJY+rNiPtoLWgjMO8dqw8d1VobUkans=;
	b=coAtSQ9M3uzq/xm9+tFiOvewE7NAlcqP+Llc7n0UYYL9smc5tGsdErray49Hajq31uJX
	 MJwBl4UWPRzipZrWac5VnG5HsMq8qmUkIgk3dJrW9qx85/0qOx3GUq0T2/MAkLDRYXw6H
	 2H0Mef7TjeVDfRnCz0x8/EUO/txOLRpBSI48PYLlb67Mn1KBL+tgojByhGn9HQANjUvlG
	 lJfV90QOf0NlnFwIh93K/j2z9zI6YbhdIRoMSJJ0vIUxXMwElCKbP1Sc/6pEol2Rn8jQu
	 8WyjJgYA5aFaNqI4ODDJQ2t8n7vuR0urtqqWylsFAN0TZYBjqSrY60Hu/45/NkREOLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkaSWFpB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 095BA606A31D;
	Sun, 13 Dec 2026 20:00:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkaSWFpB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D5221F01562;
	Sun, 13 Dec 2026 19:59:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192002;
	bh=1Ur/nURkB7DtoJY+rNiPtoLWgjMO8dqw8d1VobUkans=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=SkaSWFpBWPsHMyv47E+/78sIv9/VimliGOFWfdDICjAT6ODP4XH+qTSIjPbEgz9/r
	 9iCzuS23jTeKzs4RZD540aP/p1zFQr+H/bVvFtlGENlcheJCqbydMFf8FXhvJgjjLl
	 iimamNWHe2fG/axTCqVSbbvUto3KsgZS4ij+H7w+LQtTYZCFiU6a7Y4UU3dX6rqiET
	 3QDl+/M0Bop5iSMbvHtX+O2qxUxhi1lw7f0hIQTutTIXYw1oH+wpWFLCtfPYqDxUZR
	 RtlByh0ay7U6qM5TWzjbJd0C33I4K9Fdxp5TwZbGQUnjYfDGcK90qq8YDIfxJajiNZ
	 qJq1H0d1xnm4Q==
Date: Sun, 13 Dec 2026 19:59:07 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jaakko Koivisto <jmatko@utu.fi>, Andreas Klinger <ak@it-klinger.de>,
 David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/6] iio: chemical: sgp40: Replace manual locking
 with guard()
Message-ID: <20261213195907.3149e674@jic23-hlaptop>
In-Reply-To: <axrHH1xpA3EBqo6V@ashevche-desk.local>
References: <20261210133756.1122466-1-jmatko@utu.fi>
	<20261210133756.1122466-4-jmatko@utu.fi>
	<axrHH1xpA3EBqo6V@ashevche-desk.local>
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

On Thu, 10 Dec 2026 17:37:03 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Thu, Dec 10, 2026 at 03:37:53PM +0200, Jaakko Koivisto wrote:
> > Replace manual mutex_lock() and mutex_unlock() with RAII-style
> > guard(mutex)().
> > 
> > Extend the lock in sgp40_measure_resistance_raw() to cover the I2C send
> > and receive cycle, preventing I/O-errors if the device is currently
> > running a command, or clobbering the output of a previous command if
> > a new command is issued during the sleep-period between i2c_master_send()
> > and i2c_master_recv().  
> 
> ...
> 
> > +	scoped_guard(mutex, &data->lock) {
> > +		x = ((int)resistance_raw - data->res_calibbias) * 106;
> > +	}  
> 
> {} redundant.
> 
It's a relatively simple bit of maths in a non hot path. I'd be tempted to
just take the lock for longer and use guard().

> ...
> 
> > +	guard(mutex)(&data->lock);
> > +
> >  	switch (mask) {  
> 
> Interestingly in one case you went into each of the switch-cases, here is the
> opposite approach. Any justification for inconsistency?
I assume because in some calls the in read_raw the lock is taken in
functions below that level, whereas write_raw it is in all of them.

Whether that makes sense is a whole different question!

J
> 

