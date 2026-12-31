Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733656;
	b=T5bSCiyhD9houiMrbWgm+4oyRbJRXqPWrvwlXYtGecvFWfTRXTVSNwFmC3o8+xLwCj9m
	 aVT2EqospEdIBZmGjJMIhyrOXf/eTCny2OcPMS21HW+6ektdNkBVuYjUs9hEJE2wofg8v
	 ygtj3ypKU5KQfGWCo2hnuSAWMnFHYpnUTY9ibHSWjvKZJOnuJ501ri5X3cCHGXxDWXUyq
	 05x1sTt/qfKJUH9cQKyOSrPrt1ndYthKP250iMws/s4Eq2vg7mmYrIq2LXAJ/hCg/uh4a
	 TSKKbieFtV1YM2NZpIvQXVkDmYWg2x1MnNc2XmLpOJ7snqMQJbXLwZV+5u2MDxwg8Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733656;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HqksniGF7KZpAtT9knrF3pnzWUfCgL31035UAdnx5o0=;
	b=do887ycUIpZoiraxOQrEJWHK1UMSTssRCu2mj68QVAsBeSh4/NKQaNx8V9V5tOVBy0Hx
	 76BQLAWkSELlL838j+oQAA4A3pjw6NRlPClL1E1VKNLsMYtT2WciPPkmtyhS7VSAbyM1T
	 7ERI8ZVOAMsKwOt8RcVkQoenLGMUWKRu8J1I68qr1ySSFD6NbML7jVaFJ3yrAiB1zRaOe
	 HLLYV7mKsbNJxa14VmFUvL5YzEyFBexfZaITqtdVriIC11+sbg6QEQHhyGKZugMhARMIb
	 EgIgwrFDbTLS9J18Ru5jyQgLEJSz8CBGqAae8p+fcUHanap3UZnmgPJOzdDDq5+wM3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="k4ghJx/T";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A59F606A31F;
	Thu, 31 Dec 2026 16:14:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4ghJx/T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CCEF1F000CA;
	Thu, 31 Dec 2026 16:14:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798733655;
	bh=HqksniGF7KZpAtT9knrF3pnzWUfCgL31035UAdnx5o0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=k4ghJx/TTR/2tLZT/tMucCCgRW4Z/xo9A2U/o6Zj0I/t1ZXble1G6tE+nZR6hwqaM
	 pfILhqJff+/CXwQ1lC6RsZ52WmSXyAlylViUy2+4ZFZsKDMpgyJA6O7quYplN7QZrN
	 38DHO7loTlyYYWqMGapFy9pQQQtJJevkTy/paLijn6bakVfiN7rXvx1Z9IMHnyboZw
	 caxXTOIUyQe3tDIyxTtUuvhfa/KdtkJXJeKuSU25DOyZ0UrSe6Vcydal1vGknYa2i2
	 kFRB0eI7W25o8WP2IambAOyPzhxGlFH3DeHUKOTPQCpQo25AVAfXcZExvS6vLIfVeE
	 Z6klSFWIvEIYg==
Date: Thu, 31 Dec 2026 16:14:09 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Joshua Crofts <crofts@kernel.org>
Cc: Gabriel Rondon <grondon@gmail.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Maxwell Doose <m32285159@gmail.com>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, Stepan Ionichev
 <sozdayvek@gmail.com>, Yash Suthar <yashsuthar983@gmail.com>,
 stable@vger.kernel.org
Subject: Re: [PATCH v5 2/3] iio: accel: bmc150: take the lock before
 checking ev_enable_state
Message-ID: <20261231161409.593beb41@jic23-hlaptop>
In-Reply-To: <22d1ca51-fc62-4232-b197-9505add80e8f@kernel.org>
References: <20261230092048.59286-1-grondon@gmail.com>
	<20261230092048.59286-3-grondon@gmail.com>
	<22d1ca51-fc62-4232-b197-9505add80e8f@kernel.org>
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

On Wed, 30 Dec 2026 12:50:17 +0100
Joshua Crofts <crofts@kernel.org> wrote:

> On 30-Dec-26 10:20, Gabriel Rondon wrote:
> > bmc150_accel_write_event_config() compares the requested state against
> > data->ev_enable_state before acquiring data->mutex. Each axis has its own
> > event enable attribute, but all of them share ev_enable_state, so two
> > concurrent writes of the same value can both pass the check and then both
> > call bmc150_accel_set_interrupt(), which counts users.
> > 
> > After two such enables the count is 2 while ev_enable_state is 1. The next
> > disable only drops the count to 1 and clears ev_enable_state, further
> > disables return early, and the interrupt is left enabled.
> > 
> > Do the check with the lock held.
> > 
> > Fixes: 3e825ec98d36 ("iio: bmc150: introduce bmc150_accel_interrupt")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Gabriel Rondon <grondon@gmail.com>
> > ---  
> Reviewed-by: Joshua Crofts <crofts@kernel.org>
> 

Fixes need to come before changes like header reorganization. 
