Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720122;
	b=r0NNXCrBBYkdny2/JXr3JRMSP68DPyYd/I3XdO/gacIIlmZYNt79eT2jCR3APAeYBwJy
	 vgaSe9bMlM+oBVFh71RTf/IJsy17XkugGYo/a6wBFWLMDk47YgoVvCRL8nvfOAX3275Z0
	 s5028LxtDuZ34aZr0DwekWpe+Emn2XcQ3f4kel5cXDFCj2nhstlNLjSlqdSgUxHt3N8w4
	 +zCyilUKhuTqPdNIndrqq+vYm/e124+toAXDxesVCuGvrH2s5xVe10h7lNhNwsrgfnHov
	 gC3ZiZjtvBU9DOrJGsTG59fW2jQWFrfu8tD9l8FGqAS469fc7tcwnYgyArxZ1TCuZPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720122;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YLAN8uFZdw4OOeHFXyaCNngxz/bZ8UYNTqKyQucjU+U=;
	b=szdL8eaT2jr82rgiufFwJLovr1mIXUqoQKzY9e3p84YgGMrDKiKmkgUppSyqGMxY/bSc
	 EFUWHuWraREvEM5nQdZCQmSSv1ravIThiTpp6JW7LvNt4gmCvdTg3qrUM2I6gtKVwxOeX
	 JvENGSQk3lxYqj+MVhuO8R3vcdKtRy7fipeLM3EriY06xKGrqYRvtUQqibEW3aCJEYePC
	 03rXBvmWqtxwExjEym1AXwiyCzf+4WIykIevFKMdUhUGS2iukcqonRx/SzPYsOR0DrQcM
	 I+cJ4NFJr/q46CNrUAg082zKmISh68P+X/tv+iKHJLFV0yPJ3SAaXsjxEpZGb4inukw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UihkkiW0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B02606A31F
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 12:28:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UihkkiW0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 950DB1F000DD;
	Thu, 31 Dec 2026 12:28:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720121;
	bh=YLAN8uFZdw4OOeHFXyaCNngxz/bZ8UYNTqKyQucjU+U=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=UihkkiW0uBxAuyy1a6+xjqnyaLHn7kmE7/FshhbW9pSoIbo49qZ38ERebxZqCqdC5
	 gDzmKHSfGMRJ4HiIx2x7kBbPb52ydhglfc0ur7l1U7fLEtN1GJattPAXPW0jC2ioC1
	 7TIzmxNopFz/0t6Lyik53J5HpBnc0DntcAMKAYo27pUcKfR3JsIKOI1fXp01IsadEL
	 JJXtlmt5Iq6UFBgGkWVC1GuTJxWlz/s1kLEsvyoDRigD2/HlhiIkTC+ut3JIqhf2b4
	 c3a/DuQaDQ/cHV8K+vjlx1HTDQFB4euqJ3N4hLbv0S7aqu8Crg8e30OqnFtORhKwsD
	 ktXT6ewyc5d+w==
Date: Thu, 31 Dec 2026 12:28:33 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Carson White <carsonwhite060@gmail.com>
Cc: peda@lysator.liu.se, andy@kernel.org, dlechner@baylibre.com,
 liambeguin@gmail.com, linux-iio@vger.kernel.org, nuno.sa@analog.com
Subject: Re: [PATCH 1/2] iio: afe: rescale: Widen fixed-point operands
 before taking abs()
Message-ID: <20261231122833.4803e4b2@jic23-hlaptop>
In-Reply-To: <20261231031421.614-2-carsonwhite060@gmail.com>
References: <20261231031421.614-1-carsonwhite060@gmail.com>
	<20261231031421.614-2-carsonwhite060@gmail.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Thu, 31 Dec 2026 12:14:19 +0900
Carson White <carsonwhite060@gmail.com> wrote:

> rescale_process_scale() takes the absolute value of the integer
> component before widening it. The magnitude of S32_MIN does not fit
> in an int. With a gain of 1/2 the resulting sign is reversed even
> though the final scale is representable.
> 
> Widen the input components and the rescaler coefficients before
> taking their absolute values. Use an unsigned divisor so that the
> magnitude of a minimum denominator also fits. Keep the integer
> part in s64 while adding the fractional carry and restoring the
> sign. Check the signed result before writing either output.
> 
> This preserves S32_MIN at unity gain while returning -ERANGE for
> its unrepresentable positive counterpart.
> 
> Fixes: 701ee14da95d ("iio: afe: rescale: add INT_PLUS_{MICRO,NANO} support")
Is there a known path to hit this in real drivers with realistic firmware?

I don't mind it as an improvement and removal of a corner case, but Fixes
tags tend to trigger backports + suggest I take the fast path to get things
upstream.  Hence I'd like to know how urgent this is!

Otherwise seems fine to me but I'll want to leave it on list for a while for
others to take a look.

Thanks,

Jonathan
