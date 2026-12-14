Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239275;
	b=hUBYlCH7QLaAXcmss3qdjZng1pWQChEv7Wt00dP5kl9gY/MSE4BIETvcbm1fIoNCjOa5
	 U6tdYqEebRzcDPvZ7iZjhTeSJckI4hUAyzwghULwepRUl6rNwTYdPMW4CdUvGS/BAKZgr
	 +7kme98oFd5I2NXsFd0Kh3WaT5cJ5zQdrY/XLKL2Q/Le+UtuWYMGwj7oWuD3Dqe+DNf3C
	 8T1aUElbmsY1oMnM0NrRsL86mAcH0xzsU+D73wki6v8NiAVtkjB2eU5biWHKT2bm8GjAZ
	 OcropDWKU8FyNSYzknHhKOEMQjQTJ0Qn4iqncsiO4DOeDA6gPzeN8c9iIAI1qwm1nvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239275;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mApKmrUtXXOfTKgndUUItNv9DczJkTlMEqWMDpe5zEU=;
	b=uAnZ0ZSSuS+0CtCArIPlhXp339f9ZD/UGQkcoT1Gj0dd4l4E+QuTjGqldHthDwYrS6Ur
	 YggfWgnrmZR0zZ5+2+PxN3BGVXb+C4N5vZ+xCFDzLaGvRUY+vY0F9Zl7F2fW4cfwbo5kF
	 GzY3dkszUzfioVGuD4ZanP0ufDVqhtMyQuNoIHIPEDG125v8rWpTY+ZBOTMz3rnVfDHZf
	 Dh5bA+1fda6c00dDt5vRiCILy57G2MUf3x+gbCHc0Flof6v4JM6U/kWcqkKrpWkiBFLUy
	 zvejgtMsrQ2tW/7L/yRyDyoCMxaqHYZj4a+pepYtjeRkpqIjcB/MgcnrGuYfv4+bvXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PI75Yg5/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D6C1606AF16;
	Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PI75Yg5/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A26441F01823;
	Mon, 14 Dec 2026 09:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239275;
	bh=mApKmrUtXXOfTKgndUUItNv9DczJkTlMEqWMDpe5zEU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PI75Yg5/csfA69lkcicE96asSEFoDW8lFwjOEO1uhn6+ToowHOvhxyJ9xxH3DRnzI
	 +7Xs4W6kd4pHvJLrBfAhvtsmgypWO6gBdWRHnDLDttlwFtpbTcdkq4uIggNuc/9RTB
	 EcS84Ix+OlLwWT0PxukZMdBUiD78lieyNZBxg5X2/bNkKHj29BrCYryVkqcySQfYOz
	 TtQRaolrFUD5avQrz+ErhcKMRbcdUCup41rCQRy3f8FeZcj/50n+F/dKkRWq++FFq1
	 V83AacAROCU3kuundGpgI1CU96go+lBhf2GIu+IkXxQ5z7ot8UIA44fNxWpd0PcnGn
	 e+ditDyiTaD7Q==
Date: Mon, 14 Dec 2026 10:07:52 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, David Lechner <dlechner@baylibre.com>, 
	Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org, stable@vger.kernel.org, 
	Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>
Subject: Re: [PATCH v2] iio: adc: berlin2-adc: initialize wait queue and lock
 before IRQs
Message-ID: <20261214-blazing-garnet-coot-bb4f8e@quoll>
References: <20261213-b185-v2-v2-1-b433a0ded4a2@stu.pku.edu.cn>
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
In-Reply-To: <20261213-b185-v2-v2-1-b433a0ded4a2@stu.pku.edu.cn>


On Sun, 13 Dec 2026 16:21:30 +0800, Yuanfu Xie wrote:
> The wait queue and mutex are initialized after both IRQs are requested,
> so a spurious interrupt can use them uninitialized.  Move both
> initializations next to the private data setup.
> 
> Fixes: 70f1937911ca ("iio: adc: add support for Berlin")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Initialize the wait queue and mutex before requesting the ADC IRQs.
> ---
>  drivers/iio/adc/berlin2-adc.c | 5 ++---
>  1 file changed, 2 insertions(+), 3 deletions(-)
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




