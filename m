Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783469;
	b=U2XAgLoxN8UhU2guSR66/7Y3lyfYQLxTw8b+4hqZacUFDuumnXQUvlLIfscVxAfUyIj4
	 YMvXaynHJYBE+JvRl3mSjo2uBDn3Z97OhpC0qXca2IK9yHgql2FpVN51IJCgzruBMb1KJ
	 SpmFr10ROCLbYoWO++r8kjU4y2Etpoe8EwzbnlcXs8R6aiudSH9VYdcZv9UEZ5dnfHyqO
	 sxITCwr436hdfiwINHYUHwY3E1XCviCYMXelWg4H89zBDcFEbVIZQb1l3XFEZKICR+OMu
	 lFBfguEsmM1VbR1QW1lpfSiBLrHWp0InA39K6ublCK1yyDEGtbBTRytrcPGMVsLtyWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783469;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IH5Cz6XU4/kktEOstN56Dijj/K+Jo6cgpYbhLmMS758=;
	b=zXgPRpLnptAAlI2HSuv4e6rUuknB3Zh/kgr087qrmvczjqT2ZiSl8v6UA+zyCNwgYKa5
	 v5nxjJi4q0K2y4BwJaeI4Y2nfKYADQD5BDAdiySOxiwR733aHYjGo7d2O2oSuRSk5I/w3
	 lEZ4zM+ujjTAAwJCctabEctT5MRbpZ7roChQo13yVbBHxXO7AsSviNjkPeN4Ccy5e8f6u
	 XJlxre0xqivoumZGSGost94QL6XpExc/6YM5h4M9Xib/VbGWuR9HPWQBHCNrJoitJnffm
	 Z5xm7WL0uxM4TvGkt9J+8FnyVswPW9/Qo+0sfej3HUHDHCyYQtkru8HuXcZvYp8+xRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ME6yOccm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2653606A31A;
	Sun, 20 Dec 2026 16:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ME6yOccm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66BB71F000D9;
	Sun, 20 Dec 2026 16:17:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797783468;
	bh=IH5Cz6XU4/kktEOstN56Dijj/K+Jo6cgpYbhLmMS758=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ME6yOccmw3dyHvvff65LYDvQSLnnhkLzSqEnijqNhds1N0ZnNAt/NjlrckWTcGBCp
	 AdEZKmJdF1c+13xID41IBZkF+eBC4VBd5JfzfMgp6rOgRnZpmYjkl2EfpY08rWNBHa
	 PjNC9Vh+YURdu0ppMd9hVqik0gQor+u2j7mAZkODtRg8tk8Wn4HTUCUTIEWQn7y0L0
	 9sePinp3gMiz2IfVzHqdLeKGE7SNglT/ty4nbunquLgBMa3nF4jV6bIVbmwHw6gwVf
	 Ikxi9SxraTI7CjUJvnJ/Fmz/vvmnU9cZDoNbMnbSNFdFF9NyIl5BHiPmcN1UKCTPkJ
	 8O14lsxa6gbuw==
Date: Sun, 20 Dec 2026 16:17:39 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Joshua Crofts <crofts@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, shuaijie wang
 <wangshuaijie@awinic.com>, linux-iio@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH] iio: proximity: aw96103: fix firmware memory leak on
 allocation failure
Message-ID: <20261220161739.26920c27@jic23-hlaptop>
In-Reply-To: <20261218-aw96103-memleak-fix-v1-1-ace5188c4b0a@kernel.org>
References: <20261218-aw96103-memleak-fix-v1-1-ace5188c4b0a@kernel.org>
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

On Fri, 18 Dec 2026 15:43:09 +0100
Joshua Crofts <crofts@kernel.org> wrote:

> If kzalloc() fails in aw96103_cfg_all_loaded(), the function returns
> -ENOMEM before calling release_firmware(), leaking the firmware object.
> 
> Move release_firmware() to aw96103_cfg_update() so the firmware is
> always released regardless of whether loading succeeds or fails.
> 
> Fixes: 07b241262dca ("iio: proximity: aw96103: Add support for aw96103/aw96105 proximity sensor")
> Cc: stable@vger.kernel.org
> Signed-off-by: Joshua Crofts <crofts@kernel.org>
Applied to the fixes-togreg branch of iio.git.

Thanks

Jonathan
