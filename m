Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798738150;
	b=N4wUE7+T7eLsKuU7fjsP0YGMw/WfEsSRjM6fvld4XIGAaxYUZoOwmyTorh6B77WXQ+zn
	 cnfUYxTq8wTKw357VByJC4D6K09scedhzo/JlSWDoRuDE5pDerNcMAF2OYLj8WHyoyKEf
	 ZJyYqYzI6QjxvgEHr2Lbpec7Q6xxrau6P/Fi/G5BUt6GZjzRxnDLW/oAXFCgbpCN8Aoaz
	 NJh1pcKJJToq/MDj50IKy54D8AzpZt1ZQDmXpRaLM98XsdAmJdOFu4x2zHCp3hZUVdCLg
	 minwyr/xAjvGDz0Lt48T21p9BrID3wmMpOdvshD+mNpzm08v+iSTy9wBYUygAIvxqzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738150;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=twtFPn4Gkb0HyYDwZAQZ2Q45fFHKtPDT6mIcnfAY2WY=;
	b=nnqmIckU6RELl6lUtydJ6E7UABgZkB19YEexor1HNONbV59eCJGwyuy/Fj1Uh5AiCHBv
	 GpVju5I5YbKwhs/OFOQHeEonZLEhYelwd/C7o5nMK/Ojka7z1K4HVfTuh2KE7Mb/EYIVo
	 VV1mR+sOBwO1xGDZrfUmQnqAWlksM/cYAv4VlXZVJwY/YkMzsX221dk1VVBZ4UfSNmK6F
	 uDl6J3Qi3FoplbbJozYXZg5Y0+7YlfBriMDiHY1+8cyAz59F4InKDVlftbJxtvfis9jI+
	 vpJKhaLYXdkoTlG/TScCm/RjgwCdTxBGFuteCeoaE1AVBREmwtk/XXOxEil61bP3cHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mi48+GJn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58FA6606A31F;
	Thu, 31 Dec 2026 17:29:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mi48+GJn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 533031F000CA;
	Thu, 31 Dec 2026 17:29:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798738149;
	bh=twtFPn4Gkb0HyYDwZAQZ2Q45fFHKtPDT6mIcnfAY2WY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Mi48+GJnXvB+q/Ivnl6wK2x/Ei8Mf5SQ3nrtgl2Df+um9orsyfc4ZnR80zArKY6Zv
	 W4U4F2NXA4CK+tUoIcft+bhXOwOp1ZgBDcWgFAqwS+1bQDo8/ywDWuZl4Ia/+Polp6
	 XVwflueQvjsQm4FrrTyBjpJ24g7+NnbGTWqlYtjWUWkyXJlw2evkJid9TkKgGDfb48
	 bPwSen8VWx2OnTBPUYqwuAAoaDY0pwa2uCaJGADipcVFiEJNCgd9yDCmGJ/BgVlHuh
	 vHQyfmxbUr9wr05ylDUnK9gCSjj6bRGqPJ4MRbLTomg262kaXI8FK6lNA7b0vm+qB7
	 yLBjWgjv7ub+g==
Date: Thu, 31 Dec 2026 17:29:00 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Joshua Crofts <crofts@kernel.org>
Cc: Yuho Choi <oss.patchbox@gmail.com>, Crt Mori <cmo@melexis.com>, David
 Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] iio: Disable runtime PM when registering the device
 fails
Message-ID: <20261231172900.30ec50e9@jic23-hlaptop>
In-Reply-To: <65b3f9e0-1d2e-4aba-a8f7-d079e15f8c5c@kernel.org>
References: <20261230052143.663096-4-oss.patchbox@gmail.com>
	<65b3f9e0-1d2e-4aba-a8f7-d079e15f8c5c@kernel.org>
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

On Wed, 30 Dec 2026 09:07:16 +0100
Joshua Crofts <crofts@kernel.org> wrote:

> On 30-Dec-26 6:21, Yuho Choi wrote:
> > pa12203001 and mlx90614 enable runtime PM before iio_device_register() and
> > leave it enabled when that fails. These two patches undo it the way the
> > remove() functions do.
> > 
> > The patches do not depend on each other.
> > 
> > An LLM helped write and run the reproduction tests.
> > 
> > Tested on next-20261221 with KASAN, on the QEMU arm "virt" machine with
> > test-only fake I2C devices and a kprobe that makes registering the IIO
> > device fail. Before, runtime PM stays enabled; the next bind of pa12203001
> > fails with -EAGAIN and the next bind of mlx90614 prints "Unbalanced
> > pm_runtime_enable!". After, both bind without a warning.
> > 
> > Yuho Choi (2):
> >   iio: light: pa12203001: Disable runtime PM on registration failure
> >   iio: temperature: mlx90614: Disable runtime PM on registration failure
> >   
> For the series,
> 
> Reviewed-by: Joshua Crofts <crofts@kernel.org>
> 
These are fairly small fixes so I'll take them but both drivers would benefit
from use of devm_ for all the remove stuff and error cleanup.
Will be a bit trickier for the mxl96104 because of that dance to ensure suspend
occurs, but there should be a path to get there.  Possibly a devm_action_or_reset()
that calls pm_runtime_force_suspend() in remove (though need to also be careful
with disabling autosuspend perhaps).

Anyhow, both applied to the ever growing fixes-togreg branch of iio.git.

Jonathan


