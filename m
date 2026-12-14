Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241266;
	b=aOI38vfTKj4Fe5Ey3KDSrQRemIUpRCRg8T/IuaIagLju9oy4614UazgRXZAbqydxSzNC
	 brsRCRqwgfDzVI4cTPURT5WVCROtBDrIDh+EjbUcgUAjFjAsGe4MbeefKwrN2nBAfuzGz
	 Y+K/MgQxhgBcF1qUUcJfiVwz880JHXEdM/8IqS7hCpCxrcKY3iutdSf+BhysLYSK8XTpk
	 uYNUl5UtOO3Pdnpyr/BNPr9rhP3zn/ecglimGSUpRt+1Hcd7ZKINs49wv6RU6fLIIxNKh
	 pKhUakDF//4c/aEl2q+bgPIPXWm80CeEPYxShXn81U17tMGSwm6BlyW7ua+Tso/g40A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241266;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=prGQtrMymx4nl3wYXZzK521X9J60YRdRdQHS0kKlD9I=;
	b=uZc/hcrSlLTmSqmsbB93UKrfQScxbbZT2Gbt6pG+bTWcORhywqOuXj7GgFMpCXVshh3V
	 1/vu2wmF8Iv4kAaBMIlnL6NtEINGAlbqWyXfjrGMhBOs+vvfnsukedkDVzZ1fA+49HFwy
	 7p9GsNi3ZLZrrScd4bOdkdk7fMnA2PkMy5WeMvhV90JemV7vXnQQtwDPbOB//vvqFT3b/
	 Xpbe3yWzcAwrUDAgljP+6smxifve/yLXAz8DspbRxeqCm42zhMIRudWpuY9KrM8TvxEyb
	 j3ac2KK5DNMBTvqgw8NaMrir/BTATHuz9zMu2qT4LbFoybP1OORoKWPbKQyvMWnUcCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aJS5Ye/w";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66989606A31D;
	Mon, 14 Dec 2026 09:41:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aJS5Ye/w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF55C1F00936;
	Mon, 14 Dec 2026 09:41:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797241266;
	bh=prGQtrMymx4nl3wYXZzK521X9J60YRdRdQHS0kKlD9I=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=aJS5Ye/whCpBxScfnEY5dq+n7av7eim6S4mBPs+KS5zpPpomEFtkzD4x5FVFFqhrx
	 P+1M0vE68cZMm36bshCF3jFzxVqPQIpZbSebfxX0tUGSNRGo43xMOlOXnZC2A6JHOF
	 h1M9RXHgzTtLtCD+0aWf/MvJxi1OPYfauCzjrluyNJKCKWXo+HlEnFRJd+0+S4rp7v
	 Aqu5IdpNavCXOlAjJo4n805ZnpmrBfSvEDZuyDUuf7n3encM8PwC5XR3+0KKRTJeyh
	 7I+Q0WVEw+RwuSpHfmTPZOV8EUx90rVhcC2y9rjAhmOT5uemwOhk8SxOHzGybhy/tv
	 ViXydczdxIa5Q==
Message-ID: <70bb8d47-df23-4ceb-bb27-7c354c2e2aa9@kernel.org>
Date: Mon, 14 Dec 2026 10:41:03 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v3] iio: trigger: Zero-initialize the pollfunc
To: Chi-Wen Weng <cwweng.linux@gmail.com>, jic23@kernel.org
Cc: andy@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
 benato.denis96@gmail.com, siratul.islam@linux.dev,
 linux-iio@vger.kernel.org, cwweng@nuvoton.com, stable@vger.kernel.org
References: <20261214025707.2593757-1-cwweng.linux@gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261214025707.2593757-1-cwweng.linux@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 14-Dec-26 3:57, Chi-Wen Weng wrote:
> From: Chi-Wen Weng <cwweng@nuvoton.com>
> 
> The suspend and resume triggering helpers check whether pf->irq
> is positive before operating on the associated IRQ.
> 
> However, iio_alloc_pollfunc() leaves pf->irq uninitialized until
> the pollfunc is first attached to a trigger. Calling these helpers
> before the first attachment may therefore operate on an invalid
> or unrelated IRQ.
> 
> Use kzalloc_obj() to zero-initialize the pollfunc. This also avoids
> potential exposure of uninitialized data if a driver uses
> pf->timestamp without setting it first.
> 
> Fixes: 2837efdc7cef ("iio: trigger: allow devices to suspend/resume theirs associated trigger")
> Link: https://lore.kernel.org/all/20261129001728.41b338e1@jic23-hlaptop/

The link should be removed.

Otherwise LGTM.

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts

