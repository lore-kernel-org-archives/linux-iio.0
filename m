Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030003;
	b=Ib8V0wB0SAq5e1ylhSFyI3silGNkwMvUp+MB1/HFAn4eTWhFuUgnNZcGXSJVZS+VtrCc
	 JOJoR87O9QNo2jPDo3vU9BoYr7ylDcW9L+A0aRZdk/Oa7nJ8B2HtXlhg+BtrxhfNI1C3l
	 uy/O2nU4zDm17/+ImEHy2xvoS6LXnPoIq+qR0uFtjGJx/WfnPvzc5ax8+bQnSSwB5otey
	 M1yjLeOZck7uDq3lgbxtM9PiQf2RWY7CEZ6nYSxpAZqf47zQFkvrUrJjBQBuRUWcAMPSe
	 /0+YHIIYnhsJFQeVdhEQKgggX7+lqMBg2CJsOku7XdyHo/MUePrtn0xViOoifMtmkLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030003;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7rY+O2kq9GgW9dVJ/0G/qSGZB3lecsUhfXojgutm02Y=;
	b=jRlEw5ZWrweYTBqv2knIa6zizwBlo6veOoak4qAa886YTfvkQRjBqirmShH6wUrvuBPS
	 CG6msybwlFuLU+37Yhl39yH6tObkKtvW0PhAGwk33bGpWPn4J/OQhHVM8JEXTOB2dSHKB
	 boC2bzvKtD7bevDKWbTtfbszJyt5krMbslcW1MTtA4L/8UE7cpXhRdZINBrvdp8hphg3I
	 6t1vKauBSyoCfHvcJ2BSdXjb+zsRhxplAXbdy3ZrfML3vuXYHFauhwETbpdfNFN1Ipgm3
	 vK2EpkSopcd1RyI6soNzcQBU9d95hxwqSvytNZflVbnC3t/FaAsVXu7ZNjLwOjp4RVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ki93emkw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFCC606A33A
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 09:13:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ki93emkw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BA8C1F00896;
	Mon, 30 Nov 2026 09:13:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796030002;
	bh=7rY+O2kq9GgW9dVJ/0G/qSGZB3lecsUhfXojgutm02Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Ki93emkwpXOTLDW2D8ftlLLw6ueDU9Db2lVY61oDjghpCveFXntqnQ3zeASpMzt3A
	 C3q7Tzv9N9J+c+36VfDS9Dfx3ONy58pjn4MCS02OlAbaFWp4/37EsVH6HLo2jtWYBv
	 /cF9JSF8z4PWo61gocBRlsn2gQI4FPMVMH3f7DVmqa6Ds0MetbjFfBQaMOaa/PqAzo
	 S9G7BW0OL43mQAaxteOXLlBR9Ivi84zxVxHbcjA6OLWeI6KaLNRPtzADtiAEtBWR6o
	 dlZwJOeeJx5BZa3r2d69GB+GZhh8ZseNNzmXp42u9rXxRvl/nADSkkfbSX4J1gGm/R
	 MIRvHv+zGzzJg==
Message-ID: <8fbc4b54-10de-4da4-a080-8c2d7a94d5e4@kernel.org>
Date: Mon, 30 Nov 2026 10:13:17 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v3 1/3] iio: adc: twl6030-gpadc: use
 devm_add_action_or_reset() to disable IRQ
To: Wanhui Fu <fuwh1120@163.com>, jic23@kernel.org, dlechner@baylibre.com,
 nuno.sa@analog.com, andy@kernel.org, bhelgaas@google.com,
 giorgitchankvetadze1997@gmail.com, o-takashi@sakamocchi.jp,
 kees+treewide@kernel.org, u.kleine-koenig@baylibre.com
Cc: linux-iio@vger.kernel.org
References: <20261130030359.2144888-1-fuwh1120@163.com>
 <20261130030359.2144888-2-fuwh1120@163.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261130030359.2144888-2-fuwh1120@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 30-Nov-26 4:03, Wanhui Fu wrote:
> twl6030_gpadc_probe() unmasks the GPADC interrupt before completing
> the remaining hardware setup and IIO device registration. If a later
> step fails, probe returns without calling twl6030_gpadc_disable_irq(),
> which could cause unnecessary interrupts and CPU wakeups.
> 
> Register twl6030_gpadc_disable_irq() with devm_add_action_or_reset()
> after enabling the interrupt so that it is masked on subsequent
> probe failures and driver detach, before the managed IRQ is freed.
> Remove the manual call from twl6030_gpadc_remove().
> 
> Drop the mask argument from the enable and disable helpers, since
> the mask is always TWL6030_GPADC_RT_SW1_EOC_MASK.
> 
> Fixes: 1696f36482e7 ("iio: twl6030-gpadc: TWL6030, TWL6032 GPADC driver")
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>
> ---
Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts

