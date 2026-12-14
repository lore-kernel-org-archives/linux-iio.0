Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239276;
	b=sPsl8rAYs/oNo70sBU0UTA6Rm6cbgJp8h3MucpsZYr551EpzVCpVOQkJ/t3aERgbqOid
	 RzrPBMPD3+A/CjXyDxQNgWQot0gVlttjdz3i/zJE3/BRTvk4yky63BEPOeVXyb0xg8P3N
	 MVIvp+Z09sI6QKFaHvtp11yGA7CjP4RX+bl1by5S2/jJHjKR9LEFnNy2qYLfo2Qm0+iPp
	 QjhQNH/2m6x0atjcGxyvk+HPE0ka/SYe9Ke61n5Ngkk/jAXQ2UBoWdCpKnA2kCShuPEuc
	 jdX8AR8qsetdzAU9opp1agWjmNBbOaJ/Oz8z0LordXh2tOmtEAGwCHphQ49mNrtgEfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239276;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YRIzM1jHmDF91dlo2XwqZMO27/eLDXPE9WJYstozruQ=;
	b=3Z4ApnhPE8nNBwlyNkBHVTGsB5/FuXJD+vVU+vJQd1vD7C1/1Gw6USMimUsX/bg4pKXE
	 +MFdHwMrihk42kT+0UfeGrPcV2UKB71dfiIbBm7h6cVKes+g3lAbjTzyDGsAw1vkKgExr
	 95t5B+0ZTomTlqfG8qRJ3rVnX9LSojHY/yvsYJqYrO6TMaEc8HfogADt2AWSRmeWUPI+0
	 FR+np+RyyCumwEADjcXbFQPHo/4Etlrghiqp7UnNcSoUQPw8YupVPusdWLPVFm2yPA9ir
	 oj14qdiRUW2vDzo4/ginw/kUQtiT0goPKFQH2nQXnGY/wQFrLgPdNAq2EDjIcPxLo9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mdlty7HB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE72606A6AC;
	Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mdlty7HB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BF6C1F01806;
	Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239276;
	bh=YRIzM1jHmDF91dlo2XwqZMO27/eLDXPE9WJYstozruQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Mdlty7HBRz8RgLUkhUWaY4jTLjLcnOglfQj5V9iQBS7WUjwkbDKtwirxe5Hg1KA0p
	 OZKcUufarG370LNIqQtEqP0181rn/fYwrpRzHur1wtX1PZiZSPlq0OJRuuN/osGvLX
	 ygvkv4YdN44vlVr7m44UKgamxnZ0QqHL9SNeRI8aBPStf7FxRckTVnpclySh6zcAl3
	 Mkg13RyKFFCt1hs3UmlpQ8Yfvdb2lAt+gNzdEWA+DiUPa8563z9INecAX+NiI8uXg/
	 BO9Qnb3/5lFtsONhIe8JJdBK65HUDK+OKz+zxnMsDBXkB1SuBIwZx6qjeNDreet6BB
	 OBBOAqtwg7q9w==
Date: Mon, 14 Dec 2026 10:07:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org, 
	Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, stable@vger.kernel.org, 
	linux-kernel@vger.kernel.org, David Lechner <dlechner@baylibre.com>
Subject: Re: [PATCH v2] iio: adc: nxp-sar-adc: request the IRQ after clock
 enable
Message-ID: <20261214-loyal-augmented-wren-af3fda@quoll>
References: <20261213-b187-v2-v2-1-95152df831e0@stu.pku.edu.cn>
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
In-Reply-To: <20261213-b187-v2-v2-1-95152df831e0@stu.pku.edu.cn>


On Sun, 13 Dec 2026 16:21:34 +0800, Yuanfu Xie wrote:
> The IRQ is requested before the clock is enabled and before the
> completion is initialized, so the handler can read the ISR register
> with the clock off and complete an uninitialized completion.  Move the
> IRQ request after devm_clk_get_enabled() and init_completion() next to
> spin_lock_init().
> 
> Fixes: 4434072a893e ("iio: adc: Add the NXP SAR ADC support for the s32g2/3 platforms")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Request the IRQ after the clock is enabled and initialize the completion next to the spinlock.
> ---
>  drivers/iio/adc/nxp-sar-adc.c | 13 ++++++-------
>  1 file changed, 6 insertions(+), 7 deletions(-)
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




