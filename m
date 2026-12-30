Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640487;
	b=4W3V40gr6D5L7ZO0RF+gwBLGu4oCJdELfgY4lQoPT+VJdc8mK4Wcigk/bxDtgVFLx1c3
	 MS7o9PZvMZaTCoyLUjxNMZcW4BjBD1ZfOFtxxVjPkEc33uOGNAUthvQZC9OcpxoM64L72
	 TJfGxadNJdzi8FI7iBHN54s6xgpZq/GIVK3WKlbhFnysMuMeicH2yvM3KmQ07Zp0NfxfQ
	 a6hSs4vPcn2lLjCvIJufKsk2AsHz/rVRnd2MugsAFHCLaujee/rg6rBi8kqFZ5rrakOgZ
	 BmEfKtMBhBjFuA11s/7SuX6SCC5oyrKOQ7de5IUkv8iwEY9fMcMrjZOXuqDVXgDVoUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640487;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=o55ARZRQfkoNY4PCDpfPM74CRJhfBXfHPCTOQtOsnJc=;
	b=Na4MR5BnRp3YalXnfbxAgWiG/o4M3TE93iuvPuady+x0RlKJQUczNNXzPHXQtRUQKjwO
	 RHG//e4l6L/knDmu0CVNJ2VjVz54Cci+2Rq0qBw+jiWVXiHhvH4lFNSwU7B7iGviTPs3W
	 N8jEq/FfYpvjjQY0HuKkkK+vd+boxdZqI/U4JqejpiEZLyMa7z73Pngg7xZBYNd3tBqVG
	 KLfvuc/bZgN+FreR7tj8kqz5gXes5TlJ6bt2WIIRzYOi+KdlIm6wWFUM2L8f0U3tzcZWX
	 vG+KTXwCU7/P7EzSo9zkmC8H0WPQksfisHuN1Nh+IM+Ig4ygcxEJe6nJFr0CrYjc0Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TdThyAB2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B53C606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 14:21:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TdThyAB2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D543C1F000DA;
	Wed, 30 Dec 2026 14:21:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798640486;
	bh=o55ARZRQfkoNY4PCDpfPM74CRJhfBXfHPCTOQtOsnJc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=TdThyAB2HBACc7y490FevwIdiRv1UZBIf2fmSokcMbHvCEINrPKN3FPXH2nJ2XHRr
	 AvHVJVu7kFZpyC9y9WjAOKvlmLzwn4+SSme1Jd2Ta24tMeIf/xz7eMOtOKi6xeDJEq
	 noZGFL6AHd8Biq0KQh5FAC865Z96lbBC53EWKj63US5iYsGGXAyG0L0jnl6rzHvcd3
	 CD/qOlNG+dM2se5P7uaZXXS+Q4ZoqScaUxATev8nznXDjuKvPxWCLAlYmtgLLuJu+v
	 0mPUvyqFwJjunpVGe2+9W8Z69jheB1i1WB1SY5En4Na1vVI6er00cAwabZEm9lsH7S
	 xUsFOd0r8YLDQ==
Date: Wed, 30 Dec 2026 14:21:18 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: "David Lechner (TI)" <dlechner@baylibre.com>
Cc: Kurt Borja <kuurtb@gmail.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, Chris Hall <c-hall@ti.com>, Patrick Edwards
 <pedwards@ti.com>
Subject: Re: [PATCH v2 0/2] iio: adc: ti-ads1018: allow reading attributes
 while buffering
Message-ID: <20261230142118.5ee4511a@jic23-hlaptop>
In-Reply-To: <20261214-ti-ads1018-attrs-while-buffering-v2-0-6be7052d51d9@baylibre.com>
References: <20261214-ti-ads1018-attrs-while-buffering-v2-0-6be7052d51d9@baylibre.com>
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

On Mon, 14 Dec 2026 11:18:16 -0600
"David Lechner (TI)" <dlechner@baylibre.com> wrote:

> Make it possible to read scale and sampling_frequency while buffered
> capture is enabled. The first patch adds a driver lock for the cached
> per-channel settings, which were only protected by the direct mode claim
> until now. The second patch then only claims direct mode for raw reads.
> 
> Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>
Series looks fine to me, but as per discussion I'll expect a rebase when
some other series lands (honestly I now have no idea which series that is
- way too much in flight for my little brain!)

Jonathan

> ---
> Changes in v2:
> - New patch to add a mutex to protect chan_data, since reads of scale
>   and sampling_frequency no longer claim direct mode.
> - Link to v1: https://patch.msgid.link/20261210-ti-ads1018-attrs-while-buffering-v1-1-a0f870d176f6@baylibre.com
> 
> ---
> David Lechner (TI) (2):
>       iio: adc: ti-ads1018: add a lock for chan_data
>       iio: adc: ti-ads1018: allow reading attributes while buffering
> 
>  drivers/iio/adc/ti-ads1018.c | 71 ++++++++++++++++++++++++++++----------------
>  1 file changed, 46 insertions(+), 25 deletions(-)
> ---
> base-commit: 3d5fc6629ce1a906615410a86a5410d2722693ec
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/jic23/iio.git togreg
> change-id: 20261210-ti-ads1018-attrs-while-buffering-1bf03508db03
> 
> Best regards,
> --  
> David Lechner (TI) <dlechner@baylibre.com>
> 
> 

