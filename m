Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239275;
	b=kk1FjvxB7PUTk/x6LmYJo2HUMDNqF06+ABTULrpBtavjUsN0f5/XLvdPswpSbOmPmSpo
	 qaOkhAdRUWgKFNeQd12wVdkM6Gcv76dJ2oQtzPb0Mx7PvesNlaW0lUXE1XZ8wFJXLP5el
	 gT89evMllggbv+xi+upjsJlnEfXJk4g030X4ecLPZOLaerI3yWY6SFyk9kBr29+sz4R8D
	 2eArsV5QIo3bdAu6613rdaJTUpsmb2cs9c9W7KHtPphH/Z84qFgk3A7359g2/HAJWlaeI
	 lONMOoJflXkkfmXul5pYLWAq6gSAyV2iNN7vEzR4dd75r5A2l42N5t/ZIISzezkK+4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239275;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6JFXy20G+g9eP/zOP107OX6kZAgnVQrpkVDVuTE7Yy0=;
	b=pMDPQXbDYXTtLX5dOvlEF/XC/S2K+vvd72wFNNZOkimafXLt0UrbhjsnJj2agUVh7tk/
	 Ki71AKRUDbgQTH/VAv/NIQMxJnUx+c3my5iShfnp+9jAPLINYNfoMbuF+Fm217RX0Vwx8
	 nmq16LhG1VlQ1M/CNyWbPjPhWkF4gjC4nnuYl4eMSqXZxxfznDVXVNbmFfB46lEZ7FuOl
	 67/mE+5IOQiVOhT6YOExqCP9+eTAaVhBTUbirgdKJd9gHisQO0kdP6yE1dEtRkn6rrUgo
	 VPiyW3elU3C9YCYNUAipcGpcdf/hYkaD6ni7MMR1342Yrly98o1abbDg6pUt6JwB79g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NzHYSSLI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 238E5606DF2E;
	Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NzHYSSLI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DFB91F01801;
	Mon, 14 Dec 2026 09:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239275;
	bh=6JFXy20G+g9eP/zOP107OX6kZAgnVQrpkVDVuTE7Yy0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NzHYSSLI1mRvXfkMaiubgyVl+Pwlm0M4ZsAW7zoatfdc6Ql5sJt6IO59t31H6Y1yM
	 6tqTc6R+IHnevANpPx7mhUgzO4Z9YUK/3U3UXyWvWupkOGtBzRbO+w9vC6SQYXqHj1
	 R45cXy0otgtZ4gEXMmb9eQ6kD/k0L9xhH0CTyPXxeAQ38jWcdfb4zt4Lb9MD66q8wS
	 Ns8GWEXByJDiZU6Glw2/CNdN+ji9zXjCzdNwMOc5345XFewpJes8gu5F7/PYsVEUP9
	 Hv58YJvDWDJEYwxVml2brFO2KbREbHdnmexDCWT16hIvRI0oAHNBbmWFeAtC8BqSH8
	 H5HHNWc4B8l1w==
Date: Mon, 14 Dec 2026 10:07:52 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Andy Shevchenko <andy@kernel.org>, Nancy Yuen <yuenn@google.com>, 
	openbmc@lists.ozlabs.org, Patrick Venture <venture@google.com>, 
	linux-kernel@vger.kernel.org, Tomer Maimon <tmaimon77@gmail.com>, 
	Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, linux-iio@vger.kernel.org, stable@vger.kernel.org, 
	Benjamin Fair <benjaminfair@google.com>, Jonathan Cameron <jic23@kernel.org>, 
	Avi Fishman <avifishman70@gmail.com>, Tali Perry <tali.perry1@gmail.com>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, David Lechner <dlechner@baylibre.com>
Subject: Re: [PATCH v2] iio: adc: npcm: initialize wait queue before
 requesting the IRQ
Message-ID: <20261214-gay-meticulous-stork-214753@quoll>
References: <20261213-b186-v2-v2-1-d8cb7f1621fd@stu.pku.edu.cn>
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
In-Reply-To: <20261213-b186-v2-v2-1-d8cb7f1621fd@stu.pku.edu.cn>


On Sun, 13 Dec 2026 16:21:32 +0800, Yuanfu Xie wrote:
> The wait queue is initialized after the IRQ is requested, so the handler
> can wait on it before it exists.  Move init_waitqueue_head() next to
> mutex_init() at the top of probe.
> 
> Fixes: 9bf85fbc9d8f ("iio: adc: add NPCM ADC driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Initialize the wait queue together with the mutex before requesting the IRQ.
> ---
>  drivers/iio/adc/npcm_adc.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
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




