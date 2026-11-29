Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795915186;
	b=etc1CaM4DWj/oOqMBARRknjBd+mfMx0fuk68/A5sazkcZEnC4Yzw3eKtcVdXCyYhFoQ0
	 90PUNTJjKIdzOJqeiuQsxyX+h+gSR/MjxJojG2Lm31o+g8dynirh4sYFpyiokBXhGvBHr
	 3Gy+LJC6wooGu4m7Z7VMir3eZ75x3BEFsbhVLwUbmPzWO2Rbk2fDcl/2jvGZ2jvEDUoqT
	 w6sBB6YVjbsi/+8jZaMUTbUWVEDC+X+KLZcc4DGJY6afI+pmUM5lZzW/X6kzhNTE1I9Nr
	 kmFD7ZUOTBUVeMPHBHEd9oNcoTEKdFjqNlU9M7gx0bCKx7B5s6UJpP3at8tSKGWxrUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795915186;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3U5Ry2zruaPAZKEJ65TbV/Asr/BGA8f+LrxonWvpkxk=;
	b=qI/3P3qyPj0HFPBmVV+GUPLFI6aM1vua3RTBxeIDKvfvZbm7yL9SCtFsT8srHUoszcO4
	 F0lK3UTYsTX1QaKnCq9u6is02BLooRudMveUH2lViODDHZNdWurptoJ6IW8BG0IrmjuaV
	 bPppWjSmg4I1SeSdp7sNEjJEeHmjcWYSgwMZzYUuu0QcQY/eWPlc2RslZ0I9ow8NeP/B+
	 haFKt5j86HOVyDJGzMz2B6qGXLoD42ExDBjnQbFEKrqywQ+GHzU9Gz2TzQxKoiQvnxe6U
	 mR/pppes6YbZ8hr2GvYzsuQqhBpZo+2NCT5L2UPOp1pxGsREzj249piTd1lVmgXSTIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkS99G0h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B586606A31C;
	Sun, 29 Nov 2026 01:19:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkS99G0h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CB061F00896;
	Sun, 29 Nov 2026 01:19:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795915186;
	bh=3U5Ry2zruaPAZKEJ65TbV/Asr/BGA8f+LrxonWvpkxk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=JkS99G0h8dTVEW2LWdrwujxhd2+Vd9PjcrbmZw1eCZ95uKwMNThMGQihh2E2m0ren
	 tACrFsZmgG8LrZHourJyO7eqOfZTm5a1WaGzHd4BFw3EiWBDvmGJmiHUa5hk7sHn2y
	 Fav0YTF48PuVH8kgddCejXbLdnMEvot43WOLER/2Wme/BXzdb2LEX1N5FDPQ2zJaQT
	 8LFczHDEfcYAtVC738E+BQloW3WMTt/YUq4P9U9wE25H5CK/SSfhFob6tP6jh7CrrL
	 O0HsltLVbclGYCxxcZd1Sx5WXFYiRuzb8rGHr61PFYFgkq1I8sjjw3nx/nz5zIjiu1
	 BLzQUxs7M/xDw==
Date: Sun, 29 Nov 2026 01:19:42 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Arnav Kapoor <kapoorarnav43@gmail.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Gwendal Grignou <gwendal@chromium.org>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: proximity: sx9360: use an int array for the
 sampling frequency range
Message-ID: <20261129011942.0cb4b8a8@jic23-hlaptop>
In-Reply-To: <20261107204031.4ea3e36b@jic23-hlaptop>
References: <20261104175608.205872-1-kapoorarnav43@gmail.com>
	<auuqD75_H4OVHqva@ashevche-desk.local>
	<20261107204031.4ea3e36b@jic23-hlaptop>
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

On Sat, 7 Nov 2026 20:40:31 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> On Wed, 4 Nov 2026 23:56:31 +0200
> Andy Shevchenko <andriy.shevchenko@intel.com> wrote:
> 
> > On Wed, Nov 04, 2026 at 11:26:04PM +0530, Arnav Kapoor wrote:  
> > > sx9360_samp_freq_interval[] is an array of struct { int val; int val2; }
> > > that read_avail() hands to the IIO core by casting it to int *. That
> > > relies on the struct having no padding. Declare it as an array of
> > > int[2], like other IIO drivers do for their available ranges, so the
> > > layout is plain and the cast no longer drops const.
> > > 
> > > No functional change.    
> > 
> > LGTM,
> > 
> > Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> >   
> 
> Looks fine but will have to wait for the fix that touched this
> code to make it to upstream for non fixes.
> 
Applied.
