Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239276;
	b=kKthEXIP+kxgJF7Ae0jf6nWDJaEQtQO7nH9+5NlmU2E9LxqI7heItlPNuBUqevM+hVzF
	 iP5BKbhbM4Lr8pBNA+qIbDy8pvGoC5Y/DsiCBjOkM0cQxpOOh6uKAOG5SYoAtJDAZexGt
	 +0/bJaXkMPfqvmDj5aYu8ISoEMTrHCq+MbMm2+x8O1LDM7Li90pcL/q7GaSAMWlw9/v9a
	 uLo4MN4ZxCLtj8AK1HExtKUWmeVlpEWtcKv33sPQka7tbCNhGPODPwET2GW8zDU2z+aGH
	 neGbMbz+zGpEZ8l3FUpHmAndtP/bnJzAf9MtrzU6OYbUpOcYnb3+XdybhWbAlREOmUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239276;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ieSTHA7XgLbjwqHv/up+RyRCm4c9Z3z4GWm6SmUQirY=;
	b=ETDo7awE5qVNPHqjV5dzhIEJNTwc91A04aicR28TeuZlHLADnin0bgD3xcOX2ZAmRmAP
	 d7o6zl5WAamTsRIb5WptMUgHEmUFSlfTV6IYxDLMPQ9BmWUd+BUDdFw8eHxlnvHEXf9Kk
	 QcLTtRCDeGbnCW1jGHE8O4gr2SuBLVsm8LCUNCZoGpI33wz4/wKfuFyBDSbaamUJ3WRDH
	 uuX7pdBaX9YzPrX6DU0l+ObWd7h/XdBlWflNM5xomXQOH/FG/SScD+iHq/sfF8y5vKKOp
	 4dKOE2hgXC7Nc4aVxYO3Cl8On6NtYGgboQIbcPF89vEzPr9/67VtcKZeTXdgUXw8ULA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V8D1otzt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F93D606AF31;
	Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V8D1otzt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48C4E1F01565;
	Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239276;
	bh=ieSTHA7XgLbjwqHv/up+RyRCm4c9Z3z4GWm6SmUQirY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V8D1otztufWCSntALbSti8+G7QnUlcNu+GjIiaNbiKNvivfSOqdlfEeFKYT7/NSe0
	 eOBT25gWMcyG+pkgo5o6BgR5nWB/7qkjtR6odNKUC9X6es3T/kX6sDGAfjbqrGGsLT
	 k35Z1z//lubTgZ1OMHE42SAoziKJ0iSPHKu6eWkoOI+3vkT43sVo6MEcYTwMibWLeh
	 Xxp9yiuhRX1ix0h8D9OfChN8+YFMV1zOGr1+VRm2dnAuJB1J6tHoXElmmkxKBGQsSY
	 r/imNytAj1ZEwq3yLiBTKthHxrLIjfsy1yqaXCFudNIWyb3Tqcp95KDQ1MugqLMBqL
	 WBLLU7O1go2mA==
Date: Mon, 14 Dec 2026 10:07:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, stable@vger.kernel.org, 
	David Lechner <dlechner@baylibre.com>, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Andy Shevchenko <andy@kernel.org>, Jonathan Cameron <jic23@kernel.org>
Subject: Re: [PATCH v2] iio: light: vl6180: init completion before requesting
 IRQ
Message-ID: <20261214-dogfish-of-imminent-enthusiasm-2d6a9a@quoll>
References: <20261213-b192-v2-v2-1-8aa4fa9f95c3@stu.pku.edu.cn>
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
In-Reply-To: <20261213-b192-v2-v2-1-8aa4fa9f95c3@stu.pku.edu.cn>


On Sun, 13 Dec 2026 16:21:43 +0800, Yuanfu Xie wrote:
> The threaded handler can run before devm_request_threaded_irq() returns
> and complete() an uninitialized completion.  Initialize it first.
> 
> Fixes: 3a545861716b ("iio: light: vl6180: Added Interrupt support for single shot access")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Initialize the completion before requesting the threaded IRQ.
> ---
>  drivers/iio/light/vl6180.c | 4 ++--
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




