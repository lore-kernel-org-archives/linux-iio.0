Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544210;
	b=EiiFZcaaagTtpgpPQ8msxeIfKRRSp2WnjLxlBm3nQwEIGHXRE0JH1U94soc/R6eOXeVl
	 mYOsLFzOeSuJuI92FWZtV8+LzuwwNccS1yWhrz/TKtht3KkRnQsGXCGMObDR3fGrdONJw
	 sESxCi5R/+Yc4c0NG63M5szWUsdzYLN44syA/pF2/ZSge9SGqUAqsKJNtFSRS6m6tZzSN
	 Si6+vgo3Lu4Z6rAy3+aDTxkNYsOQs0ndtc8/qTMa8DP8FilTKIpKAZb+/+3J8b5JOwRpM
	 b+ZxNkwCgnERthwMUowH0VJgIijTEq+53/cRoyuKbgAKHfTuetAXdJLsqHFSYwdBMAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544210;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sfBWYsEYVKJxpOy1xMkmrO2w43U9mLOOsuQjf86it0Q=;
	b=Ke89w7NANgVkbm5PFwWmfJmn0FXv/hYBZ4QcBTymg6+mnGhqd0e93QGQ4Lw2HBiu3ADN
	 qi9IyDX9rMy4nFLVxsZ/5MBPQn5MDpme7lbg2rzP6ImVvTZ6+YJu8B1wXIB828O33C++I
	 d5lN1cLAft2PvNxBjDbfd/YjnbVtvEb19WnfacinEsadU7eyrgF6Gu60W5lhebUeF422h
	 SBc+7lNCF/R0gcXPY7p00MU6LJ6XB25wx0whQLNKaMB9Z6lGqSvMJtgrPaW3wHe82FcAx
	 6eXQ5MmBeNSxN27ApYx2148KRcn+7S3GIY4bD5RnRUTbi9kYds2jbb0erqLOZGW3AUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BNYzWuv3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93904606A31F
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 11:36:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BNYzWuv3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64A0A1F000D9;
	Tue, 29 Dec 2026 11:36:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798544210;
	bh=sfBWYsEYVKJxpOy1xMkmrO2w43U9mLOOsuQjf86it0Q=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=BNYzWuv3sTvjPTwPkVL2rO3dKI0jjWgTGo8hx2E/U0ho/awSz7qExwLR7qQAMCM+/
	 NysnzV7RJM12hgRTDaQsiERvWNEwKBtI7wih1nBPI7zfNinXzK0njcxGcTOf3Pajm4
	 yp0meT3+LRBhLbIXwMvZE4xZ1gxcRwRT/U7bgIS2IbapiZYk1yP0lE7NQnL1jYKuSd
	 7AVX32C055WN62DlY6dW92RZlgZgB4F0Afz42gkSgzE6Ch4Ay8p5kzMT1KBbxL3T7c
	 DHmlF7iCG9nULSVNqu0qqiVGLziaBoTYPmSsFKTXGp5Yz91CE55XwsJovkOLBizIw3
	 m3B+L/X9RPpTA==
Date: Tue, 29 Dec 2026 11:36:42 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Ponomariov Pavel <Pavel.Ponomariov@de.bosch.com>
Cc: <andy@kernel.org>, <crofts@kernel.org>, <dlechner@baylibre.com>,
 <linux-iio@vger.kernel.org>, <nuno.sa@analog.com>
Subject: Re: [PATCH v6] iio: light: apds9960: Use modern guard wrappers for
 locking
Message-ID: <20261229113642.1a8a696b@jic23-hlaptop>
In-Reply-To: <20261228181954.3514214-1-Pavel.Ponomariov@de.bosch.com>
References: <20261228131729.42ae4528@jic23-hlaptop>
	<20261228181954.3514214-1-Pavel.Ponomariov@de.bosch.com>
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

On Mon, 28 Dec 2026 19:19:54 +0100
Ponomariov Pavel <Pavel.Ponomariov@de.bosch.com> wrote:

> Hello Jonathan,
> 
> Thanks for the comments.
> 
> I've fixed my git user name and removed my department
> id from it (XC-CP/ESD2 - is corporate department name). Should I just resign
> and resend the same patch with different version number
> or should I do smth. in addition to that ? I just want to simplify re-review
> as much as I can.
> 
> Kind regards,
> Pavel Ponomariov
> 
Given the other feedback I left on rewrapping easiest plan is just to do a v7 with
both tidied up.  Given the changes, it is fine to send as soon as you have it
ready.

Thanks

Jonathan


