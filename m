Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239275;
	b=1/NkMnswL0fbislsdtt0Vr2pAFf5FIEv3neun5ocU7fRusHwzik0fvDAsWQEYY31cg62
	 dvFBdjRttO10SSvoXEMGQZYr3YZsjQc0y7RgjWvQpSHzdMdwNUZlo7Wl9lbkq/qK/eNqD
	 y2lA+Cb0Rqa8JSqWGTgPnhSav04NfFZVTpGkyj/kHfsvUkXrCJ5KjKku+e8oNyeB4LgB5
	 YrVOnHR42mdLmN+8ODqS1DeDzdOZoXzYVdeNefe0eda9jBw7Eb2tD5D8l4wZ57ILazBs5
	 P+tO79RxmdIgm/I5SslN+SF7eE7UnGfPlE6rGetN+sHol4lHJH6YUazXNnzVlf05S2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239275;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=M06QVNuIGrYkkCQdOy9sojbbdaza0LD4R7iF482bE9g=;
	b=49Ae6hqZGVQL2KKyV54FpHz9IRFEt48u13HA+gXSvhvGeixLweKpC5iZ5qb6zeyoh4Kk
	 FO9j2kVAZFxsp72hxFUaUJx3YNfG65yjFgGrT7yXWm1TFrDhhjzsEOqb2umXt2YFYi+Nw
	 NtYV7KgPnTlQEigutzRW/RATYcIJvJXg7+wcph63ViSaYTNyK+Z9qVIDXIJrz4lifazdx
	 o6XBoKCqZrGFvmW8D963zxFKbPCJ/Aq6a/QtvTTKEXCkF2ZyrAVJLkJogJrwxX8ZDNwSH
	 exGMj6KadCsgP29wWNcbllWqOErZSOmnV4XLvyeHvp6DkAiceX8Dhbb6F6Vdm4FJfhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="A8eV/1PR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A64606AF2D;
	Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8eV/1PR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AABDC1F01576;
	Mon, 14 Dec 2026 09:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239275;
	bh=M06QVNuIGrYkkCQdOy9sojbbdaza0LD4R7iF482bE9g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=A8eV/1PR7GdywMdL5LCd5kGY0aHLU5yunCcyMSzF05yw9gUaFHaz/LZE+0/+oCZMy
	 P86aS5VEkkyqXMn4r2YeY8GDmIivGfFNN9E6PvGYTSS+92qy+gSWv0Ndpo1kivf2Ld
	 MO7ooKdEDWM6XnmxwJo3APvIm3tGxnonJ4TH9Zkz1jxzFA+rxZVckxww2ap3opVhva
	 TyoK/8aD4Mt5fS/thTiwRyisSmZntLaphByHQBZJbteFgq0nyG+tgTcvqTVj8Z2uba
	 /e5Qq5fp3yjHwIMbM6uOSW5ack8HkUcOqvRwBNFAEEVq97opwUeCuCpq368pw6PV+j
	 5RaqK8fRoaA6Q==
Date: Mon, 14 Dec 2026 10:07:52 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: dlechner@baylibre.com, linux@analog.com, linux-iio@vger.kernel.org, 
	antoniu.miclaus@analog.com, stable@vger.kernel.org, andy@kernel.org, nuno.sa@analog.com, 
	Michael.Hennerich@analog.com, jic23@kernel.org
Subject: Re: [PATCH v2] iio: filter: admv8818: init lock before clk notifier
 registration
Message-ID: <20261214-comical-bullmastiff-of-glamour-db3ced@quoll>
References: <20261213-b120-v2-v2-1-b40f351b05fc@stu.pku.edu.cn>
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
In-Reply-To: <20261213-b120-v2-v2-1-b40f351b05fc@stu.pku.edu.cn>


On Sun, 13 Dec 2026 16:21:19 +0800, Yuanfu Xie wrote:
> clk_notifier_register() can run the rate-change callback before
> mutex_init(&st->lock), and the callback takes that mutex.  Initialize
> the mutex first.
> 
> Fixes: f34fe888ad05 ("iio:filter:admv8818: add support for ADMV8818")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Initialize the driver mutex before registering the clock notifier.
> ---
>  drivers/iio/filter/admv8818.c | 4 ++--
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




