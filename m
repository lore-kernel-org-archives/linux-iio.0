Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851648;
	b=sNHyyOnp3Sag9rJeVYm+INx/Wj+DW5qE+UL+hEVAnAflNhU4WSRoQqm5h4rMpujiIQXm
	 Od16xsTd//vbAvAkBpdaMpEL+y+VV6Sd1CwCzPD432JfIUy/bfPFq8TavtJIyktD9m6AE
	 IkzOIMX7YjHmYB7BkNI5yBvLJ3U9levcgh1p78bKHmCognyv+stJbSmQkgCKUuKTXMWrg
	 OZcfvVTkVgAXdzhh2zSc2ZxGW9i7tva+APTnj8xJXWz9Lxldw0upYl5j6L00xa/xX7PBi
	 4937y6J6O2VGBi/SnVGoTSANzX8OnX4JjBbF+sWFu6Aj/T+ucLvx++YWaH3s3ERdcqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851648;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uT6wZBd1rhvjWkr7uCoblzffUJdMnLxKJeOpGNdK+CY=;
	b=Aj6NIXv92VfSxj9mWeRAXfaZ7dXiDRTGk9OPHJAff3FNmpQ0sfjCeoOZrDK0oogBXtmo
	 8LTGZdnDYAiXJ2zrIZvzK6R2BKRw03+Gm66BJbkBCUQk4I7i3tUR1l2kHID9lsVqtecMH
	 AnG86gVlhcgQIszVTXM3TTqeBGQwaDPhDrdqbRAGecX42p70S+ZCidFI6yOTp3UX6uUGr
	 3pybczRWaf0gSBFhU8/RIm5Yv3JmgQOYeRn4rj2oKXqCTSdSa2GgRmVtKEOMAXAAdS4nj
	 xlny/Fxd2yt/1mlERFPPbSWlzAMyBD0AqWA5chVxKGH+3pfPV2LcomI7OKUdEL/x6qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ebYOI9HU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CEFA606A31A;
	Mon, 21 Dec 2026 11:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ebYOI9HU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65BF81F000D9;
	Mon, 21 Dec 2026 11:14:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851647;
	bh=uT6wZBd1rhvjWkr7uCoblzffUJdMnLxKJeOpGNdK+CY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ebYOI9HUrvFKoBv9Phut/JqAsy+8iKAt0ipgMvdBqPGJeFwgaj7Bwl6uhVpMVU+es
	 C+KLMAqq3ANRU8lz9O78TNthWiZtWmfPUZ1cDvukM8NGYDwle2pkjqkEyqsAtHsxTg
	 hYIXDGt117lCRWksHKuw/KlLRp823OHdvegHojBlkdf96uOpioL1EVvj5FTiOMiCy9
	 CvAnZuv4H+9l8Z+WJBIfavxq/tC+fXEvVWy4qXvlBIZ2DJRH0hHklCKT8Zb1dwHHCY
	 /PoJh1RF7rLWAq1kSzTNPxCcVJmoYKy5uHx0/wjUN9Czl32Lih5K+7f55KxPNArIpg
	 44w62FfjrS9lg==
Message-ID: <05fa13bf-8cd7-40b3-b5a6-348c33a21fea@kernel.org>
Date: Mon, 21 Dec 2026 12:14:04 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH] iio: humidity: hdc2010: disable automatic measurement
 with a devm action
To: Vineet Thakran <vineet789thakran@gmail.com>, jic23@kernel.org
Cc: dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 linux-iio@vger.kernel.org, stable@vger.kernel.org
References: <20261213105125.235354-1-vineet789thakran@gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261213105125.235354-1-vineet789thakran@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 13-Dec-26 11:51, Vineet Thakran wrote:
> hdc2010_probe() enables Automatic Measurement Mode and then returns
> iio_device_register() directly. If iio_device_register() fails, probe
> fails with AMM still enabled, because remove() is not called for a
> failed probe, and the sensor keeps converting at 5 Hz with no driver
> bound.
> 
> Register a devm action that disables AMM as soon as it has been
> enabled, and use devm_iio_device_register(). devm releases resources in
> reverse order, so on remove the IIO device is still unregistered before
> AMM is disabled, and every probe failure after AMM was enabled now
> disables it too. This replaces the open-coded cleanup in the
> measurement setup error path. Drop the now unused remove() callback.
> 
> Fixes: 0115a63c9993 ("iio: humidity: Add TI HDC20x0 support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
> ---

This change is fine, but you should also change mutex_init() to devm_mutex_init().
It's generally not a good idea to mix devm_* and non devm_* stuff.

-- 
Kind regards,
Joshua Crofts

