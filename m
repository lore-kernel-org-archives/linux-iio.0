Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599422;
	b=oQgra1+iWuHQi0C4cGQPgtz7Bz6BzaSrdMuV7uTfmmIZLWGoe/36n8a/5uCZSfSbCKLO
	 XuyUakpUhHUh1V0mf/OvED7aRxg17HFKRMDUOcOgzGA+pPTJopoox32qlbJJXciCqC07D
	 SGfVZZ1iSCzG55VGJAsRIOBpqa0eJA4AiihnyR0jOhjA5w8KbD1ghY9TTvWkt2pHOEwow
	 4G93nYtxWOuBY+NsrYV28FqXxLj/7mGWSUssMk65DzQyG+3PIPzOANKu03cReso/6hRKg
	 uSvKzNxuWxB+SzVsUFBxAxBvPJfLx7wmm+qA/aOG1ajkjhPQvOgBrgWO7fNoIrhQIvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599422;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=htav3j5B95TJTSY65Ssm9PmuEpjFsrpDm4x9aWWek+Q=;
	b=NdLUsMR+DHpKjl2AdNXNTQJgbIOJerk667onTxAYFY5nFzNnan2lzq2vYggu8GPvVoND
	 P/2VuVlN+xfBO9IP7Lrm2b1lxFt2H6D/KQUrwR8k5oLOPJ5QhYQS6jM6TEkrGYuIjklEw
	 yF7Qa4tRPBIqEr7nAL8x5AaHw2i1cm8yoar53fy9+Wv2NFIf7WxNn/2xqHbcxIf8VK7mr
	 tdqCNHN6euEDuhoaIXVEIwoERVkK6H3VO9Hw525dr1A3TT3wv6QG0H9Wk5cZy8St0JFtv
	 wJeMvDRRkBQWU6CVbQ9JMsMXweacIEPxkjKeSIKDePR3dLT2HnR8iSjkrT0Q2iV6HTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lpyglbgV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62576606A31F
	for <linux-iio@vger.kernel.org>; Sun,  6 Dec 2026 23:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lpyglbgV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 413E21F0092B;
	Sun,  6 Dec 2026 23:23:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796599422;
	bh=htav3j5B95TJTSY65Ssm9PmuEpjFsrpDm4x9aWWek+Q=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=lpyglbgVkk4JDgULlRK/d84oRHKPZ93RKrwu//6NwKxpblvvSSUtfBcsI6eFTTwkk
	 6oiLbq3LcIAwE4pI/zRuDs2kKjPfndPVsZDUrBRy6smlvhlSXlZ2xPeqLMQhYdwpzw
	 WvFGDJB5rC7nCXox9aH7Ko/az1FtQIO0iSe2ftOl9DGJU+/f+ypec9Z0usYe7s9198
	 GoBVYjZtWP23VgQnNocxK8f8syzi3enO0H3m9KNVKMWtm06PjcrnkVaiJe9ocFgA1j
	 MeAZQvOtLFFjerPcrZlLyu6VDY558zlcId7lNtt3Rutzm4OZn0QTqC/i9OQ40K7hMT
	 YdLpiYIgIz1+Q==
Date: Sun, 6 Dec 2026 23:23:36 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: fuwh1120  <fuwh1120@163.com>
Cc: dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 giorgitchankvetadze1997@gmail.com, dakr@kernel.org,
 u.kleine-koenig@baylibre.com, kees+treewide@kernel.org, gg@slimlogic.co.uk,
 balajitk@ti.com, oleksandr.kozaruk@ti.com, linux-iio@vger.kernel.org
Subject: Re: [PATCH v5 1/3] iio: adc: twl6030-gpadc: use
 devm_add_action_or_reset() to disable IRQ
Message-ID: <20261206232336.718361a6@jic23-hlaptop>
In-Reply-To: <2dab39ad.2e8f.1a2469ba861.Coremail.fuwh1120@163.com>
References: <20261204171539.2120579-1-fuwh1120@163.com>
	<20261204171539.2120579-2-fuwh1120@163.com>
	<20261205003208.4cda38fe@jic23-hlaptop>
	<2dab39ad.2e8f.1a2469ba861.Coremail.fuwh1120@163.com>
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

On Sat, 5 Dec 2026 22:28:56 +0800 (CST)
fuwh1120  <fuwh1120@163.com> wrote:

> Hi,
> 
> At 2026-12-05 08:32:08, "Jonathan Cameron" <jic23@kernel.org> wrote:
> >
> >Unfortunately without that the Developer Certificate of Origin
> >doesn't apply and I can't apply it! :(
> >
> >So please send a v6 with that fixed up and Andy's tag.  
> 
> Really sorry for this! I will send a v6.

No problem. We've pretty much all managed to do something
like this at somepoint.   You don't want to know how often
I've miss spelt my own name ;)

J
