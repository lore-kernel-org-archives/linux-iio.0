Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795915370;
	b=0b5HhL1MdBp2pbFS2M3ZqjbHToVuOr7DF2kiPbWRMkj/jzicCpsimjUgD+6OaQ8R47DV
	 LXY3YBpTMXUq1EjA3uIJIcG9DmBLC4gxKuQcHkv3DdHRnMaj4dl7/cZPnpqcaqgvfB/7s
	 Vk25CVK0USOlLAGEj5ZDFHCQf0cNkKQ5irbHknHvEztReWr6l5bIE6DajOlf6oxqtKIXC
	 1cSLsQnuOkKLTYKMauqPXVlXHtdHvV80IM7AFn25o99pacWYjtBsMZ7trezUSy7Qb2vCD
	 2uhkfQKX4ydlGnEeXLPYI/v5yqGRvxPGbJKPFHlgaR6vS6WuN+ISGqAtNkukFZMM8og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795915370;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AyXglFVKD3vHTYO/7Bkqaq8RsDqaS264ZPTN1YIRDNQ=;
	b=F3axcKQi4I3urPuqg402yxMxRgRUupv+SHvHWdBxv5wkq1hwoUh9Uuos1u/A91yfHK8R
	 CxboxL4DxJ1HzsmOTDXlbEqYTtgbUR5wm2aL//TlwrfPuZb+PcwuudplxQ1w7XZ+mVx07
	 30d0dEiArGM9Qc/tK6osntGw6XWift0P9Kjr5sZnsyHqdYikhrEO9BeeSrQkShdsW9NGc
	 wFrt0lP7FHqG2PS4OK4LLPkW4NH73wh2fCrcMZwVZ4Ou5NINFdRAwFADNo6pppKCRbPVg
	 3zx1KCQA+A60J2AxnCvc/TlkIBFbLrjXNDrm+thIh+sLuEsej7YU0TA8mohimm4ODhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jj+kF34Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE5E1606A31C;
	Sun, 29 Nov 2026 01:22:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jj+kF34Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B85671F00896;
	Sun, 29 Nov 2026 01:22:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795915370;
	bh=AyXglFVKD3vHTYO/7Bkqaq8RsDqaS264ZPTN1YIRDNQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Jj+kF34Y9zJ6t4IYRHfsmZ3MQlZKg/Lat8OKwBf1QXXqArOiWJmNYLErz23yKw5+Y
	 d+HwinR7n003+lPEUegdcBxp0AnO3mlQTm9eKytySnGV9Q/kVTw03SW9ETqSUIAAlV
	 APl2+NzAdr6kfAQbu81uGkwiPN/2siufodtwj+FLl74j2+jkCQkaXTs9psy45NR5Wy
	 +WTNNMPUyBXMjGpZWt4ylbSWL0oN9hl1c66qE9uJuM/1Y433p/fDBDuqLdlAP591Og
	 /obl055E0M5KtbISepjbL8Wzg1TUKS+xabkgwSYEZBQaNe36t7mZJZp21yE5bcy08Y
	 9Qv9EIaY2mTqQ==
Date: Sun, 29 Nov 2026 01:22:45 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Yu Zhang <yuz08559@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v3] iio: trigger: fix use-after-free in
 current_trigger_store() on concurrent writers
Message-ID: <20261129012245.2d7620c7@jic23-hlaptop>
In-Reply-To: <20261115042343.87716-1-yuz08559@gmail.com>
References: <20261109095728.59024-1-yuz08559@gmail.com>
	<20261114235118.4414bd1f@jic23-hlaptop>
	<20261115042343.87716-1-yuz08559@gmail.com>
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

On Sun, 15 Nov 2026 14:23:43 +1000
Yu Zhang <yuz08559@gmail.com> wrote:

> On Sat, 14 Nov 2026 23:51:18 +0000, Jonathan Cameron wrote:
> > Probably goes back a long way but please check and reply to this
> > thread with a suitable tag.  
> 
> It goes back to the original trigger code: the mlock drop before
> reading oldtrig and putting it is already there in
> 
> Fixes: 1637db44413e ("Staging: IIO: Trigger support added to core.")
> 
> Thanks,
> Yu

Thanks. Applied to the fixes-togreg branch of iio.git
