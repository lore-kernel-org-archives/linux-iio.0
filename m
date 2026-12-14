Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239276;
	b=IVt427sVFrFRMd6KZIrtGA5/lRJ1E0sEbhocEZ3mZBF95viJbT/3G1novex4dmqvDf9y
	 fcM7Zqx0jRNJyNBiSKoHlughhRWtWXDOx65oUifnieU09bd3vjPGC0kunoZlnOtfkZq02
	 qBKaJ1TILeGhN5HuKQQ16tEsvRTAgFK+rivMvg82lpC1xTTYzsBNZNz0Ppu5NyeYXBW20
	 kalP+6XPiSCZLBcOXcABaA2vop8yBSdBGOl3XHin1IMHH/n9lV6ROJgikAfG6Nsk759K6
	 uD3bApo4K+04HN8lqX8V3SV/nJWD/Jhgu8f8ULHWZ5j/5qrrjdYv1mL2pBa43rkf9Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239276;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2onWZ3Jx8BNpDrSzolR33S3hIffCGIBNZ/0I8AM+ZZ4=;
	b=Nt120FNq0nhjutiYmZN/fTA7+npamJ8prIGXZ2NwzbyvDE9FUSyHbO7HVEWgLr8ljhz7
	 FVzZg146Zkjl0c7yetQisw0lFY8Ofuf5Cg8aT+2oOkuff3/6JUDZE0eEdz35HCFKajg53
	 djh7agZLksCjRhX7uwrLqAV8k8E5rVJnq0zs2l+oUFbCnHxnaR6lDKP7tRVEObf37roTl
	 daS3Dtq/etZ/j7UvCyvKAcfMG3Ez15OxmCPIjOAIBCfycreE+lrvV6FSbbh9zdyclSJoC
	 yrq2FWcFAKHjxTgKX+zPtu+gj3SmZeq7e9iP7eB/Di6+3wxFo8NgMKt87FxfS9LJ38g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XQ7T2qBG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DF1606B5A4;
	Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XQ7T2qBG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F38B1F01574;
	Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239276;
	bh=2onWZ3Jx8BNpDrSzolR33S3hIffCGIBNZ/0I8AM+ZZ4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XQ7T2qBGuJCG9ZwM2Xf7dW+Z/rgFHHh/nWI104Kqn358Gl2T3sBsDu2WrIYLb8s6I
	 8DPLBqoDBfRjDs2BJvp+AuPkfYCuRMBuIv1MXO8iFQHSlSU6dY/0QgwJmsyDUCpYvW
	 SuTk2dHdVQC4KTvzf/M/YTTL1UKzQgdfvadxOvf01NTVcexQbU/OuZxWvCnfy6++gy
	 3gJoaAGhQabJjmBJAL4IKwsllZ+DqX158H/BfgkWyaN1S4yiBLJc4dsJwgmkkwt27v
	 SV701nZ5eiuuBnNUTRRwXLbNACp5qAweJK7Lt5qadLm8Gh68G5+n+XA5l6WzTmL1Sp
	 QaDVeN/GDJqgQ==
Date: Mon, 14 Dec 2026 10:07:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, David Lechner <dlechner@baylibre.com>, stable@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-iio@vger.kernel.org, Jonathan Cameron <jic23@kernel.org>
Subject: Re: [PATCH v2] iio: light: st_uvis25: allocate trigger before
 request_irq
Message-ID: <20261214-chimera-of-mysterious-atheism-9ebb29@quoll>
References: <20261213-b191-v2-v2-1-85c9c515dbcc@stu.pku.edu.cn>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261213-b191-v2-v2-1-85c9c515dbcc@stu.pku.edu.cn>


On Sun, 13 Dec 2026 16:21:42 +0800, Yuanfu Xie wrote:
> The interrupt thread can run as soon as request_threaded_irq() returns
> and dereferences hw->trig, which is allocated later.  Allocate the
> trigger first.
> 
> Fixes: 3025c8688c1e ("iio: light: add support for UVIS25 sensor")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Allocate the trigger before requesting the IRQ.
> ---
>  drivers/iio/light/st_uvis25_core.c | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




