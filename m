Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797131544;
	b=ApUKPBKzHxaJ9veXvJdLBB9GAE7j49UgNW6Swit2mxSeE/bqVY7SfA8c22uc1C4PbpSg
	 pr2QfviBFjP72G+mboiGcocqF0QEONGP8W7y8v/+zZNxJF2e6lYRC7F1yKDFPKmDGvRxE
	 Wh52dcoIWqgKGvBDXBfqjtVjIHqHJBL637avklp+PI3rEYxRkEIJw0Npo0DHt5SMzBPTL
	 ScpGHGbEtHSqT9f5DLUDABTBExe9T4wV43iNbYbuBv7QsrHWQtItvtKPAUx/PR70ZVQbt
	 Qx+M5rpiE+vlNrkInHIP7yQByahvVMiKZA6e2Kk4qjXewzafa4bccCXdSJyllPf3U2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797131544;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bk294whYLgHEjIENju4QmWB+kDIkxDtAW3Qbg+zbVZc=;
	b=loseZH57F2DJZzERLiCdAkU9iCh+l00ZPeyBySgU2EQnd3qJykgYeypvfXpZV+YAauyp
	 1CecO9K9CS/ivLve8/wcg1fFLo4u4tesVnJhdnSZGzTAX9ge0OHStCX3G50ZrGzANVOpr
	 4TK3marwRz28ABGdp/4iqa+pCjurftimIRBUR8GJWTBs3DOrZvH49kTM4ckB/J/rwTojW
	 r8vwV47e3otqfr0EPWD4GzSSfdSinMvEkwNnZn5AFAbdw/DdTdJH/w3dn6yIxgDYisOa/
	 9AbpYpZVlxOPSWool4d1fVdY51xVHlDR6jYUCZJ3/9R9K7Uat/G8xLYT2XElTUPe6hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eQQkI5Yj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED775606A31D;
	Sun, 13 Dec 2026 03:12:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eQQkI5Yj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B16961F00936;
	Sun, 13 Dec 2026 03:12:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797131543;
	bh=bk294whYLgHEjIENju4QmWB+kDIkxDtAW3Qbg+zbVZc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=eQQkI5YjuvY1kCzPcU+GfQwnpbykYYJfl3t7+g1IZxvO9hYYsInytgK2Bm2KSc9L9
	 mu3nOs2/PYwQrEu/aRwQc0EjwQykNjmbU7sHYkrv6LFHQ5jV3z8vQJ1tXa7FJlt09D
	 tR6xvmDiyks15FwgO4EcC7SvXcDbBizUS6GOuBZboI1sRFrLdnf5A/J9tPx1EqJUhj
	 JcXbyHn5cfa8if64/3hu1KGdkp757eaSyhG46rTQnX0sFrEjisU2x8ksacDkJmnCQv
	 cYp1LkHVew9HCUg1+yucVAJulPz1EFjskwScj6pG5H9b7YBEy9S/Bmh2kaowKl0ue6
	 Y9Uhiy9aaOanw==
Date: Sun, 13 Dec 2026 03:12:19 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: "Maxwell Doose" <maxwell@maxwelld.cc>
Cc: "Guenter Roeck" <linux@roeck-us.net>, "Aurelien Jarno"
 <aurelien@aurel32.net>, "Joshua Crofts" <crofts@kernel.org>,
 <3514767322@qq.com>, <linux-iio@vger.kernel.org>,
 <devicetree@vger.kernel.org>
Subject: Re: [PATCH 2/2] iio: adc: add NXP PCF8591 driver
Message-ID: <20261213031219.35750e23@jic23-hlaptop>
In-Reply-To: <DNIUWQ5D9E9Z.INV7L9EMD7H0@maxwelld.cc>
References: <20261211-iio-pcf8591-v1-v1-0-916dc73e6190@qq.com>
	<20261211-iio-pcf8591-v1-v1-2-916dc73e6190@qq.com>
	<bf3a5f90-cf3a-4808-a649-a0739b49356d@kernel.org>
	<DNHX28NG7AG9.221N6RRJAH8X6@maxwelld.cc>
	<axw6CzCO2yZ2tQWD@aurel32.net>
	<fd688328-339c-4ab5-b857-d4cbc5988671@roeck-us.net>
	<DNIUWQ5D9E9Z.INV7L9EMD7H0@maxwelld.cc>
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

On Sat, 12 Dec 2026 09:24:31 -0600
"Maxwell Doose" <maxwell@maxwelld.cc> wrote:

> On Fri Dec 11, 2026 at 12:28 PM CST
> Guenter Roeck <linux@roeck-us.net> wrote:
> 
> > On 12/11/26 09:59, Aurelien Jarno wrote:
> > ...  
> >>>>> +static int pcf8591_read_raw(struct iio_dev *indio_dev,
> >>>>> +			    const struct iio_chan_spec *chan, int *val,
> >>>>> +			    int *val2, long mask)
> >>>>> +{
> >>>>> +	struct pcf8591_state *st = iio_priv(indio_dev);
> >>>>> +	int ret;
> >>>>> +
> >>>>> +	switch (mask) {
> >>>>> +	case IIO_CHAN_INFO_RAW:  
> >>>>
> >>>> Wrap the case with brackets, as guard() needs a scope for it to work.
> >>>>  
> >
> > Maybe use scoped_guard() instead ?
> >
> > Guenter  
> 
> guard()() with {} is what we would usually use in IIO; scoped_guard()
> isn't used as much for some reasons I can't quite remember.

Couple of reasons.
1) The simple one: Switch statements usually result in large indents.
   scoped_guard() pushes it up another tab.
2) Switch statements tend to have breaks in them. Given scoped_guard()
   is a secret for loop, subtle bugs occur.

Jonathan
> 
> Max

