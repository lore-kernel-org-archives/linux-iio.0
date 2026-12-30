Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639462;
	b=bKP7x7Yq4RgR826dSOF8Yyo9Zcm8OmgvVvbPrtaPXdupqdMaXhBJWleXOCop+cFd/ENg
	 6RCe5SVZILTLNpZZAGzoyhlh107PlXimN8VJlp0dxolj2G2ad0t2rtRaDInpYor6Q/nJc
	 lueyKiAIYG8YBfuJF9SoNCjnoCp7SLGDxhvbcrwuZMHGqZ/yw3+GZHkMrYz0qmta3AIah
	 78aeufcKBO1R5CuV408mldX0ZZ88tUxia4Er3HdxDDEM683Lq3OvrKTNu0q4XIOssJCQQ
	 T1ZRG1HXZNTFUP0eZtG7ql/Q8qsV6RjB3r0lIyOTSRaSmMEximBHSmfkVAxhB57r8sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639462;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lvDVSY/6SA9jcD8QUM4G/CaZiW4ue2d6n7VeVD3900s=;
	b=hkr1HJkSlP0/Z26i+Dc17w07tlusyYmQBugiOJRlDcn6fLxPL7k9/akWaLuapuYj/T9L
	 Y5sVAvmwXot6/NUQH1pDDjZR+175dM8N9cIPGIJEOMqIm9FT5SRMzbH/HEfw2H1s3OPZu
	 1+F9JnkjlnH0FjfuabNX81tVh+HKCrbXw8/HbR9l7ksF8yT5ymrkbTx4pCZ6LjqiOACI9
	 D4baqRzZG8zMS417UyU4NG2RfdZ/H67W5y2/vb824xFAf56leh2kxOp6I7eKUsChtbirT
	 1mBQls/IWgGJyqjvrE/1Cvq3LCJzticrwCfTnEpeIw4MIc8BIVQvTN3Vi0LoSc5FhMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=POpKCeHl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD8D5606A696;
	Wed, 30 Dec 2026 14:04:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=POpKCeHl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A4671F000DA;
	Wed, 30 Dec 2026 14:04:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798639462;
	bh=lvDVSY/6SA9jcD8QUM4G/CaZiW4ue2d6n7VeVD3900s=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=POpKCeHlCU/6HSzNlI2NjlN6Quxc5ineyyWITddEC3oILwJ5x2VwE5fJEN+/n21a2
	 VAjdXxLQkWcFuWE7NYJwKvtXsBDkeLqQggmUK45gLVkEhtbgqNru8v5nqqTT0PXbLT
	 r6BVlDNePpRNKE2O549CmpAp2RnPrXzrFd2ssDhdcvko9wdMUXQnezdrX1dy6GZJcE
	 KpCOdgucUdtmp4KM/oqHgbKtnmr5IrEoxcdM8PLhXfyNY4GdBU3+N8XbbYqgOXFN0p
	 TKNDaXs2lkZ3NC2PTwt/QDZ3vRjLEjBpX716i2Mex3S5irN9Ax+kMuA5c8ayoKH8IH
	 7l0EySQ4FsW2w==
Date: Wed, 30 Dec 2026 14:04:14 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Joshua Crofts <crofts@kernel.org>
Cc: Nikhil Gautam <nikhilgtr@gmail.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
 andy@kernel.org, andriy.shevchenko@intel.com
Subject: Re: [PATCH] iio: chemical: ccs811: Restrict data-ready trigger to
 own device
Message-ID: <20261230140414.46efe698@jic23-hlaptop>
In-Reply-To: <b480c687-6ee4-42f9-91cb-56d13c195892@kernel.org>
References: <20261214114829.20358-1-nikhilgtr@gmail.com>
	<b480c687-6ee4-42f9-91cb-56d13c195892@kernel.org>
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

On Thu, 17 Dec 2026 12:37:07 +0100
Joshua Crofts <crofts@kernel.org> wrote:

> On 14-Dec-26 12:48, Nikhil Gautam wrote:
> > The CCS811 data-ready trigger is driven by the sensor's nINT line, and
> > its set_trigger_state() callback reprograms the MEAS_MODE register of
> > the sensor. Nothing prevents another IIO device from attaching to this
> > trigger, in which case set_trigger_state() is called without the
> > CCS811 device being in buffered mode, so the MEAS_MODE read-modify-write
> > is not serialised against direct mode accesses of the CCS811 itself.
> > 
> > The data-ready interrupt is also only useful to the CCS811, as nINT is
> > only released when ALG_RESULT_DATA is read, which is done by the CCS811
> > trigger handler.
> > 
> > Set .validate_device to iio_trigger_validate_own_device so that only the
> > CCS811 IIO device can use its data-ready trigger.
> > 
> > Fixes: f1f065d7ac30 ("iio: chemical: ccs811: Add support for data ready trigger")
> > Signed-off-by: Nikhil Gautam <nikhilgtr@gmail.com>
> > ---  
> 
> LGTM.
> 
> Reviewed-by: Joshua Crofts <crofts@kernel.org>
> 
Applied to the fixes-togreg branch of iio.git and marked for stable.

thanks

Jonathan


