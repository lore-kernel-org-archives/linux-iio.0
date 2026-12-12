Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797119845;
	b=vfp+wSTRnh5pKUg0wScbe79FlfQ7zJmQopPMz/dNKNJYM1QVSQHkgzTfic32daN01Bgg
	 ITkSUj8MXoiOBey7Ws2WGGHoTNTQVZU17V+jyo1XX5QSDGHZ7mtlcyuou47dHVPJqfsgj
	 4uAcw0VkgkhQ41TgwSY8RAkOonEBSMPZsS5DToz2TAkQI8AA4iIW7FtkcQJfnK1UKuOC7
	 9TUO3Jn9FftnYoFO2jjXizlFcilAPmnGxDeNgqk0ZCXmQW5i1o3R17krWxPCdJ7FTZFhv
	 SPvlD3/GwPGuO3sGMEk8jktnKgsSJgqoL2rlAtgg9cJyoVh4bjgVpSlhWqToEZ6rtLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797119845;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BMYAb7Oz3cqJWzeMY9Xlk4+npo6AFzD0PSAgNwj+Eu0=;
	b=aoCUmv+EI46Zu46043wkoyMfKfufEetJHCfOPUVHcMxgQUVFn4Phgkvq/+azQ2WwOaCP
	 136irBWRlDeUnm0/Wh1TDwgcGPZcTI8N/ABNo2KPdWJkoyojZu7SbAkHMV+Jq7kpFP5xS
	 KTo/lOgTcsJuhkKj1HHuur7eOjzT19K5zOAbethup2H2PLC0azYRwmZsvwmnOKub1+Lwg
	 TaBHPr287t8csEoy5FVcQhEP21fuQ/Ppt/ol9NOYrRhc6ZwfcFbkPtZhMs0kAunPZDAR3
	 yzIwgiWvAKEz7BWGqxcs4oJd09pKFqcJijVNbIvo4u/lcKmt80nF8ipK7oxmbwjycXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EYvyZGaU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0DF6606A31A
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 23:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EYvyZGaU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C6DC1F00936;
	Sat, 12 Dec 2026 23:57:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797119845;
	bh=BMYAb7Oz3cqJWzeMY9Xlk4+npo6AFzD0PSAgNwj+Eu0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=EYvyZGaUrM6e663jQJL+6rjtqCkDWRYdQw+TV5dweUhBajF8r4bPP6X415iIryUBF
	 ve5CAO7dSuw9Zrj6EWD2ULXLNCiRA6JciUHoH4Ba8cWIUMaQkfHbAsavr3lnyKKQKW
	 MuwUd/3UzYw+4hsj/dWQoN0GWmDFuQ/NxFSLWEyWPQWO0Tz5NqxL22XSc3b3ymFuDo
	 Auh2Gf4huvGINvM+rOFnSPXQtQHwomQshlaYavp4ACOY4KQFvY7LCXvBdAp4H1nIP4
	 UDjeipYZppyXie7Yvqqe9VbK+y4O2ASFxA53Z7ikhUk7njvmpyideoXG1HBWozWWEg
	 A25x6bpTqCmbg==
Date: Sat, 12 Dec 2026 23:57:20 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: maoyixie.tju@gmail.com, Praveen Kakkolangara
 <praveen.kakkolangara@aumovio.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, David Lechner
 <dlechner@baylibre.com>, linux-iio@vger.kernel.org
Subject: Re: [PATCH v2 0/2] iio: magnetometer: hmc5843: mask the rate code
 and use bitfield macros
Message-ID: <20261212235720.33189b35@jic23-hlaptop>
In-Reply-To: <ax0p9bKuBk4hNlVp@ashevche-desk.local>
References: <20261212-hmc5843-rate-mask-v2-0-bbe4785cff0a@gmail.com>
	<ax0p9bKuBk4hNlVp@ashevche-desk.local>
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

On Sat, 12 Dec 2026 13:03:17 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Sat, Dec 12, 2026 at 04:31:19PM +0800, Maoyi Xie via B4 Relay wrote:
> > This is the fix from v1 and the follow-up suggested in its review.  
> 
> These two LGTM
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
I'm being lazy today, so rather than take the fix the fast way
then deal with the cleanup later, I'm just going to take them
both the slow path.  That also means that if anyone looks
at the other things Andy suggested, they won't be stuck waiting
for the fixes getting to upstream dance.

Applied to the testing branch of iio.git. Note that is now
targeting 7.6 and will be rebased on 7.5-rc1 when available.

Thanks

Jonathan

> 

