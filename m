Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798616616;
	b=QoYcL+kZ5dwU+L+Uo1Vez8eRCNN67tHP04nCdh2BN+wfrmuuOTC3Nnuyip0Ud+7/z+Hk
	 69IvmnLDEmQeQIG7UV11o/I8UKpRPuP2TiBx05SYlmrKnyw2PpZg9yjVZwHSqLLpueCi2
	 KI8PLLILkwF9dUandv5sf/hj58f1P1BgBcFcjLf8hfNwM6b1p7RbRRXWVLJXlSQTC8xnU
	 3Spz7/iwJ8bPw5XgffJxfLkDf1G9WRVbQzNkbwEjkFK5MyqYNd1NBj0SXuW0bhkcs1X3z
	 ugL7nsFcFjSfy9GLbHeLDCj1SpXZR+oVgBIhX+dXPvVuN4NJqiic8GNaqFC+SB4bKnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798616616;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=a2kUem24U6pWKQ3fBylEbAHEV4rDQ1BFhfBnzYuZDvc=;
	b=mqq8F/Zu44TnaCKdhUkImbfwN+zIGJBnReniFeQbTjMc2Pu8/+dA7wf1vSKEqZ8UU4sR
	 mhDNKzcx1VXZ4xX7FQE/tBxtCJ6WQrCOJ8BNWL3EreMZHLcL70xFIZ+ZgjP0rpgjV1ifb
	 hM4Uu219t+JwcEOJUpc8BC9xt/X/2kyMs7zc4h+cze93+e0OXMtnekhpobOWGyyqElOhw
	 fnLxw8Lzrs0ElRFC65J8F4A9/2K69hbXNeIsNthVWz+wBCFBJ412RU0erficDDuT4iH4u
	 5H7urjugD0OxfTPexrVSNC7ziTuRJZCGD824zRQUD2XQDWWUASuspD8TEd5/EwKejQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=il3IyngS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F71606A31F;
	Wed, 30 Dec 2026 07:43:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=il3IyngS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FDDD1F000D9;
	Wed, 30 Dec 2026 07:43:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798616616;
	bh=a2kUem24U6pWKQ3fBylEbAHEV4rDQ1BFhfBnzYuZDvc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=il3IyngSbvEvNG+nf3OaYFBWs9oK2WYU/WBpiz8DoQ8StY41t9U3KIV/zQCI2thn8
	 5pmNA2eWTopCZDd7i0nD4vFo1s4PT+3r9oSX9v3MRwkSCEFZRvjg3GXf0wTIi90xtk
	 oeGWTZuRdJ4wMdDM7/sSS+nsEbVlwCrpp2fuaDHhV2ULZJXDgG4Q1eEYwFVtcuqWQO
	 4SEKiY6gVJ17TtiJk2dWEwUK7hZthXeVTDu03gniDNnRE4GLWxkmSE/BtZVpMZQynK
	 EX0tGszAkf43sMxGI7wxalpxmsuwCZXatB8V2gg2VdmBUqFX3jVUBfzUNgQM6uawm4
	 1ogfBCQzLpgqQ==
Message-ID: <b4959b58-89a8-44e0-a984-3c9fac2a9448@kernel.org>
Date: Wed, 30 Dec 2026 08:43:37 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH] iio: adc: axp20x_adc: Fix the AXP717 battery current
 scale
To: Leonard Widler <leow149@lucidmail.xyz>,
 Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Chen-Yu Tsai <wens@kernel.org>, Chris Morgan <macromorgan@hotmail.com>,
 linux-iio@vger.kernel.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261230010905.2072708-1-leow149@lucidmail.xyz>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261230010905.2072708-1-leow149@lucidmail.xyz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 30-Dec-26 2:09, Leonard Widler wrote:
> The AXP717 reports the battery charge current in steps of 0.5 mA, but the
> driver uses 1 mA. With a charge limit of 512 mA, it reads 1127 mA.
> 
> The offset of this channel is still unknown, so the reading does not drop
> to 0 when the battery is not charging.
> 
> Fixes: 5ba0cb92584b ("iio: adc: axp20x_adc: add support for AXP717 ADC")
> Signed-off-by: Leonard Widler <leow149@lucidmail.xyz>
> ---

Good catch!

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts

