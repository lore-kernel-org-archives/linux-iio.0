Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796513078;
	b=eXMDgKdPfb4UZPYGfArgZPMsELGlSDSvA8fFPOrl+z6YPBKCcdI4LCTqhbj3xdbblyG6
	 WjmiMBhrMK2GIy9wYLTHsB8ysxZbazqHr742Pu0i9rkTo8FjAhA6/Mx+dZ5u7GmM4IK04
	 +riaHT+lx+6JhmLJeuKgR3IM/F2wxXKMXFwFPS2eqUy4+FZHVLEyLzuVWDf9uvhcMxZHd
	 6j84KByG8az9XNhN3B+a1qIkLpxHpLQ5w+iUMSL+3qcQSXAPEs1znSRExS1nh6fLguUbG
	 bVL5JLtGYqfdJCrLpLj1sC2l+ZHghjpEePvkYTJ57LrkY10T0patHjrTRzuEOvDoTvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796513078;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KBlKxlb2uliAQXyEqSRyHiBPq/p/R1WEdDc2AsXTfXQ=;
	b=bxZEAK0xFcy3gByjCK3H5652viOXJK6EP4ny66NW5uuxwUjUcfWm1aspE7UnjW7OrxwI
	 mvyqBDj9y/lbkzDvhONiY39BVPx1i05HgNmrP465+e8BDtZHcAdJEwKLyNYCCCBKGeNUq
	 QMNt1pyszhI18mBHfCkv/PRw3nnELIRMg4VhFusE5uRhtu71VhhzL+oiZLV6XCcjq+rAk
	 MDjHnZwIxyuWwTpS1BLlfW+cmixU4M5pOjUGlWq/9RzaXfAgBz/tHgqHv9GIbaX86Kf6t
	 kny1Nn6jZmY1ohevpAi7fVCAyvpe7ykmljngS5+jeAhtaNUOeouFWj2EmJICFeiMlAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TEcKHGI4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E15606A31F
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 23:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TEcKHGI4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC9B71F0092B;
	Sat,  5 Dec 2026 23:24:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796513078;
	bh=KBlKxlb2uliAQXyEqSRyHiBPq/p/R1WEdDc2AsXTfXQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=TEcKHGI4xfpHCfklDSyv6OZGg2RgU7OxfO5zm0YHwYvIv1tWCGGsqTR+LHbnf5nYp
	 ukSZiAUdFA78Nm3EheksLDlI4hpTBeWTGZjPDKkAgdh3P2ISYThjukyip+VWItvJ1K
	 G1XwN2ZE07+vDYrdhxBo0Bs1a7d2mjkAeG3XeCnIS5BUPH6yO12gNQPLAQ1farxPHz
	 Z5RS5NXV9NBoqDLS2YiaCS7qhNDdAgsPCm9LVxgSTLfGhmOB5RU8QaT12Get2R6VLX
	 AeSNkW8ghtJ0lBWjtBufXGPGSTLujt0elNodviVYfX+uQto9BddsWTZXj8dzEWROZv
	 na88tiix6lkIA==
Date: Sat, 5 Dec 2026 23:24:35 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Vineet Thakran <vineet789thakran@gmail.com>, linux-iio@vger.kernel.org,
 David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>
Subject: Re: [PATCH v2] iio: light: tsl4531: Use device-managed cleanup in
 probe
Message-ID: <20261205232435.348b5037@jic23-hlaptop>
In-Reply-To: <axLumCdEqqDgZarw@ashevche-desk.local>
References: <20261203170900.161939-1-vineet789thakran@gmail.com>
	<axLumCdEqqDgZarw@ashevche-desk.local>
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

On Fri, 4 Dec 2026 18:47:20 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Thu, Dec 03, 2026 at 05:09:00PM +0000, Vineet Thakran wrote:
> > The sensor is switched to normal mode during probe, but if a later step
> > fails (writing the config register or registering the IIO device), probe
> > returns an error and the sensor is left powered on, because remove() is
> > not called for a failed probe.
> > 
> > Register a devm action that powers down the sensor right after it is
> > enabled, and use devm_iio_device_register(). This also lets the driver
> > drop its remove() callback and the now unused i2c_set_clientdata() call,
> > while keeping the same teardown order: unregister first, then power down.  
> 
> > Compile-tested only; no hardware available.  
> 
> Move this to the comment block after '---' line below.
> 
> > Fixes: aab9ba7eb263 ("iio: Add tsl4531 ambient light sensor driver")
> > Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
> > ---  
> 
> ...
> 
> > -	indio_dev = devm_iio_device_alloc(&client->dev, sizeof(*data));
> > +	indio_dev = devm_iio_device_alloc(dev, sizeof(*data));  
> 
> Yes, but not in this patch. Don't touch the lines that has no connection to the
> main patch goal.
> 
Just to be clear, it's fine to add a second patch that makes
use of the new dev local variable. Andy was just asking for it
to not be in 'this' patch.

