Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796603633;
	b=j/YP763KnMgtpZAXC1Amskn14v0wAMG0JAki0DYBKRg1csKXbNXN1xIh4HBsvA5Hz4oe
	 KKCHJ5Qdbg7zpsjJHJcVYCNGDgH5Vpsd5rJd97jo53WvSV9oZhOL8kk0HpCVNECg7yb4N
	 Sbwn7k85k1mEk6ERXAkXYiJMCKDX/0I+1f4d8ohpyacCTQ52YyeNwRctlPRfHmGbId6xd
	 nou6495uwXazg53LBlr7ioWwSP9l6Ze8wHF/JSK3+e/gOQ7uNfvsqF93/LrCFNJHGbJmo
	 9Brsb+4jRpeOSXylMAVXKnHQgckHHdh/64rIYjSsUsmLIY/SeRW3J5pkGk3dBog+o9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603633;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=A7ZGYqxAdKsK62yvlif2QnnFaCsOL5FJB1kbRRqsu7Y=;
	b=Kg9IBGLuhWqmGOpUhcjdQbnoFfsyq4iuUWGwqNpTN80i2mbLJAbu49qtvCUtxkiOU41k
	 AncF3fg8wDw/rPET18e3Z40Imul5Yu8sZB/vrFGHNPR3lRva7TWcE1H38oGfk39BiIFeB
	 WPVjfX79YwuPpiQlGV8JmvmxiLYBFEuzAZenHB2lGotxjZNxz+1gr03IZX3jwCgMLQdve
	 AZZYwZpedqFNveHxiT1aa1y4gp2o8EebxODc4KrJPgyqE2pOQcQ+9ujWmqwbd2W1XdHlO
	 B+LALyL2uLFRBQle6qHzJ6gcZMC20dSfMrPLApgj1hunc4O5o9ucosPnGwsHFdiwjjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AIlGMI6A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38085606A31F;
	Mon,  7 Dec 2026 00:33:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AIlGMI6A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86B8A1F0093B;
	Mon,  7 Dec 2026 00:33:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796603632;
	bh=A7ZGYqxAdKsK62yvlif2QnnFaCsOL5FJB1kbRRqsu7Y=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=AIlGMI6AyNTm48W+ReZ6GEOdZjAL0LO4ZB5bZB4vBjZlv3SHW9Ta6HMjsh5ZAHVE/
	 i898SOkPcJbXoK/6oOnGn35ebjq4WZGEetlQ3hbYKBCzimbOWZEqnEzGxlZ5pYKCsN
	 qeqsdPmoAUekF90DmuKusIX14UvJp0LY4ejkDbpgE0xMClqhJxpmcx6dPljl1sKA/X
	 qGJITp7VZA3OAO9EgnpEaj6zx5tCfI+0gb8VXJ6raKMxBTMmLVgW34dkPW3BZF+dlf
	 xn9GYMQolRO8Kca/q1u2JTagAJ3vTULECKY5NllQkLdlcVhtSvqBHwUJ1mRaYGlP1h
	 n6XkchX462wBA==
Date: Mon, 7 Dec 2026 00:33:46 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Arnav Kapoor <kapoorarnav43@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Andy Shevchenko
 <andriy.shevchenko@intel.com>, Gwendal Grignou <gwendal@chromium.org>,
 Stephen Boyd <swboyd@chromium.org>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] iio: proximity: sx93xx: reject fractional event
 values
Message-ID: <20261207003346.50d35a62@jic23-hlaptop>
In-Reply-To: <20261206161819.300987-1-kapoorarnav43@gmail.com>
References: <20261206161819.300987-1-kapoorarnav43@gmail.com>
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

On Sun,  6 Dec 2026 21:47:47 +0530
Arnav Kapoor <kapoorarnav43@gmail.com> wrote:

> sx9310, sx9324 and sx9360 ignore val2 in write_event_val(). All their
> event values (threshold, period, hysteresis) are integers and read back
> as IIO_VAL_INT, but writes are parsed as IIO_VAL_INT_PLUS_MICRO, so 1.5
> is stored as 1 and -0.999999 is accepted as 0. Each patch returns
> -ERANGE for a non-zero val2, once at the top of the callback, so it
> covers every event value and not only the hysteresis.
> 
> This is the follow-up Jonathan suggested on v3 of the gain/threshold
> series:
> https://lore.kernel.org/all/20261128115534.558478-1-kapoorarnav43@gmail.com/
> 
> Changes in v2:
> - Return -ERANGE instead of -EINVAL, and test val2 != 0 (Andy)
I don't care that strongly about this.  ERANGE suggested to me
that it meant out of range, but it is documented as
#define	ERANGE		34	/* Math result not representable */

Which I suppose is sort of valid here.

Anyhow this passes my good enough test and I don't really want
to bikeshed the return code for ever!

Applied to the testing branch of iio.git

Thanks

Jonathan


> - Rebase on the current iio testing branch
> - Link to v1: https://lore.kernel.org/all/20261204163201.924347-1-kapoorarnav43@gmail.com/
> 
> Compile-tested only (W=1 for every patch, checkpatch --strict clean); I
> don't have SX93xx hardware.
> 
> Arnav Kapoor (3):
>   iio: proximity: sx9310: reject fractional event values
>   iio: proximity: sx9324: reject fractional event values
>   iio: proximity: sx9360: reject fractional event values
> 
>  drivers/iio/proximity/sx9310.c | 4 ++++
>  drivers/iio/proximity/sx9324.c | 4 ++++
>  drivers/iio/proximity/sx9360.c | 4 ++++
>  3 files changed, 12 insertions(+)
> 
> 
> base-commit: 27bae9cc834c13108eb5f362da8f3fa5904a4955

