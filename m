Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239276;
	b=Wo1aGOPOP6ulWdl5304QHlVU1B13FgLF24oJP5XqvYhnvbzm5gASHe5LghxoyX+6I+by
	 IRCwyra0rglEV7it6s9coIZxwLcqESoO0MPtHyspq5JbxBcOd4bIQ9sm/qI3pgblKUgp/
	 2H46GYbgd7j6PGhcWtQkz1Djd5IeUi066oykjGBoetAqLNJaB3pzQrUnQzcCCjtoDBfh+
	 LPQL/Xre8NqTs9nIkZ776zaNEK1lExbufcQuy9clg6bEeB+zScKSGn6FKP39qE02BlwZA
	 bu5QyZfLVoqMKC4RRaKao3NIKL9vNUxVb+iAvMRAT5dVa8MahUBcw7RWcFM/2pL/FFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239276;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7FmXXkvIGlDf5m92TY7is1UNRODzP6zRZQIwmwX+PBI=;
	b=ITOSlFtMoWzn6b3aX/UueoW5MC0Nz2U/sm5Cay6PSfYuwKVe27upwOS9/LxMwzWjNSIv
	 iKr/nqEW33rTbfpx/XllShiA0IPGBZIdoVsisNl/KCGFtt4W0HqPBubk/mYH6ZE5PBuJz
	 sw+lJkgimOZHWXZp8rw/K8o7GABg5GvfIFt40182jvmPVM6d53WgaHRDbX1unB7nssr7s
	 iKflpqfDXPBT4bb4NAQtcu2uqrdPzaxEbiL8gXNw+hSSW5AEskafGpVfCXYpQ1Fabrcbi
	 PUYt4g2rPXSbhzFBOkZKGvI0lJhQMZLrePE6G3Dds+Exx8rB/gwJdU5NBDTZdOOA12A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e+U6y3hw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E568606AF0D;
	Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e+U6y3hw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 500E71F01566;
	Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239276;
	bh=7FmXXkvIGlDf5m92TY7is1UNRODzP6zRZQIwmwX+PBI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=e+U6y3hwWWc1n+EMpjfV5knvPNWh1HqBGSzPTKnvdOYFmdfHVBs7xA8S8VVPgOAWx
	 ocyMWUO2DJqkrPWiV+1RyfUObjqjNRRoA0ATZA5f6yQ0N5CRR/UwnyGMwU0battDMz
	 8syjgQo79TnwbmP6is5MjF6rhlgoxNH4KKDNxEVMPc1nW4Bhr+1A7rsagsugFsqVbH
	 Mj8pQPMZG40LmE06msDXxq8Inw0xwpeqVLT+azKAzsgLQvxNqjPCU32/cfRSbEBCSg
	 cjLBG11s1CCXzB5tFp3zvsqanmXNIKzNNx1KUajhF57SnOPLBVBntCrcsitfafsEAj
	 VtiQwwYxs3W4g==
Date: Mon, 14 Dec 2026 10:07:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: stable@vger.kernel.org, linux-iio@vger.kernel.org, 
	David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, linux-kernel@vger.kernel.org, 
	Jonathan Cameron <jic23@kernel.org>, Pan Chuang <panchuang@vivo.com>, 
	Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>
Subject: Re: [PATCH v2] iio: light: opt4060: init completion before IRQ
 request
Message-ID: <20261214-tidy-myrtle-mastodon-a1bb9d@quoll>
References: <20261213-b190-v2-v2-1-975ed901fedb@stu.pku.edu.cn>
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
In-Reply-To: <20261213-b190-v2-v2-1-975ed901fedb@stu.pku.edu.cn>


On Sun, 13 Dec 2026 16:21:40 +0800, Yuanfu Xie wrote:
> The threaded handler can run before devm_request_threaded_irq() returns
> and complete() an uninitialized completion.  Initialize it before
> requesting the IRQ.
> 
> Fixes: 0c6db4506ad0 ("iio: light: Add support for TI OPT4060 color sensor")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Initialize the completion before requesting the threaded IRQ.
> ---
>  drivers/iio/light/opt4060.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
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




