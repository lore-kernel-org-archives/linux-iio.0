Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796517313;
	b=NDNZ54ztErrdNS+cSIV9D6iNNtxtN8uOeOWi+sDFBOidZH8s6HVkP78YxM4uwzirFlF1
	 56Zj1YbvjqjKe4+Sw6lCy0O2V52B2B+66lmPc86AczhLhTZLD0xA5igQ2NnV1yP0ILdMu
	 ytpoQYx48zHsZrDQUpZ8xqr/rWJMeA+vFvZbcMq7snMyIfuIYqj2fiuDbF2ErxjMuS4Rh
	 MHdZrXnBtuC3nIhOaZPIwXZOcmddZkJCeGidkuHYOuOWeHN6BUeUAYY5i0zRWx32u/x57
	 0tULxzdlzGVufNsHCzNdZkDS5BbJZcgsrXPvGPvOPcDCD3tWzz2bsq35ducJYmVYeMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796517313;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lXdlnjc4Ycm/NyecqwSnyc5ZdOGYnaueFKO/AUh46ow=;
	b=QTRY8i2QCygY9d/jlJfnsXncV3rvqWkAGuMO4mNaOygM6xWxZ125nn/Gj5A08whXAJuM
	 1iuwkFGnoXor/AIKEb0UDWp5TQdIqbUE+pj1e5CFez2RvRUOcE3PvTaQx7kVySsF/Fz4V
	 XrCNtLI/fruAFeC2VswyliieDmFyr1xkSOyCU6w+3Hb3BIFoui61+ZMupIWFry35YhA3S
	 skyJAX8HyfWcH1HbS19cnTVW+b6qOmvC9ptC+1KkeIhIc24mY8jdmsMGGa1mAK8f6SAQh
	 /3VM+ES1nm/ClryhyrM5d6xP6YI+EaXLnqn8+I8q34DAJcQgcsT6vN3ZfRhRzDNyeTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="E/SNNJHa";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF1E2606A31F;
	Sun,  6 Dec 2026 00:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E/SNNJHa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 385981F0092B;
	Sun,  6 Dec 2026 00:35:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796517313;
	bh=lXdlnjc4Ycm/NyecqwSnyc5ZdOGYnaueFKO/AUh46ow=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=E/SNNJHaF9JrmlIm5sh7X4JdNIOFXIP33nUHx+wqn5ZqUgVo4mQmXMOJwwswgo3kk
	 vO7zmE4meVlggzwDFgq2OpIRAb3JoTQMJRYEqgF5ELaRBpnKSYKEN+rwmhHIwQStWf
	 kaAWVwZm2DATrrZsK7cUQMOy+lZvVsQyYQiNxlejNps+DUkUwMT5R43kDRLVCpcFsv
	 KxtvcNoWVZckr74TMF55mv2tEKjzTgeg9pMuPkV3jcHlVZFkQVujuwdPucfPUFhOxB
	 KYOQGs+lzQrmbpA4lqnULCrpjxGl/vhDkB5nxDXkOv16kaPMmAJtLCUSQHNv6dgkhj
	 OmUypaBZJ3cug==
Date: Sun, 6 Dec 2026 00:35:06 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Lee Jones <lee@kernel.org>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, David
 Lechner <dlechner@baylibre.com>, linux-iio@vger.kernel.org, Mathieu
 Othacehe <othacehe@gnu.org>
Subject: Re: [PATCH v3 3/3] iio: proximity: isl29501: Fix division by zero
 and overflow in isl29501_set_freq()
Message-ID: <20261206003506.502e66d8@jic23-hlaptop>
In-Reply-To: <axFXvzvauaPm067g@ashevche-desk.local>
References: <cover.1796242847.git.lee@kernel.org>
	<d152e7b47f288cb36136dfb3bbb715807a8da137.1796242847.git.lee@kernel.org>
	<axFXvzvauaPm067g@ashevche-desk.local>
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

On Thu, 3 Dec 2026 13:51:27 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Wed, Dec 02, 2026 at 08:21:12PM +0000, Lee Jones wrote:
> > isl29501_set_freq() computes freq = val * 1000000 + val2 % 1000000 in a
> > signed 32-bit int and passes it directly to do_div() without checking
> > for zero or negative inputs.  Writing 0 to the sampling_frequency
> > attribute triggers a division by zero in the kernel, while valid
> > frequencies above 2147 Hz up to the sensor's 2222 Hz limit overflow
> > signed int.
> > 
> > Validate val and val2 up front so that the requested frequency lies
> > within (0, 2222] Hz with val2 in [0, MICROHZ_PER_HZ), compute freq as
> > an unsigned int using MICROHZ_PER_HZ, and return -ERANGE otherwise.  
> 
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
I tweaked as suggested below.

Applied to the testing branch of iio.git.  Getting fairly late
in the cycle + I'm going to be travelling over next few weeks, so
I'm going to be holding this for the merge window.

Thanks

Jonathan

> 
> ...
> 
> > +++ b/drivers/iio/proximity/isl29501.c  
> 
> >  #include <linux/iio/trigger_consumer.h>
> >  #include <linux/iio/buffer.h>
> >  #include <linux/iio/triggered_buffer.h>
> > +#include <linux/units.h>  
> 
> Yes, the headers are mess in the driver, but please make them as
> 
> #include <linux/kernel.h>
> #include <linux/module.h>
> #include <linux/i2c.h>
> #include <linux/err.h>
> #include <linux/units.h>
> 
> #include <linux/iio/iio.h>
> #include <linux/iio/sysfs.h>
> #include <linux/iio/trigger_consumer.h>
> #include <linux/iio/buffer.h>
> #include <linux/iio/triggered_buffer.h>
> 
> (this will be a minimal intrusion with a small step towards an improvement).
> 

