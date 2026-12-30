Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620559;
	b=JISVfsAUePT2dJ0gBFm06qyGG0pjFOwFtX1OzGFP/ebOfLKfOdpx3f67Z4jFfBDT/lxM
	 G1KwTehzsxzwc8spcf/w+CVmGMU/OR1l5OvRE75nKbKZpfm0lXKbcv51D8TfNBlKsJVtA
	 0JqD70vMRy/RLdZfdGycDtIzYJJaJV4Wrtp3Fqmcf7KD3SWuLsDDaP7xH1CdVeGUW15jg
	 5BdXDg1htV/n/rcR92jMFowTCcFDUppPaNWXx6/LVuuPbCafOwgINuXQ29XkJpj9u6pu9
	 eLD/dw1RE+aYpMpYGRY/zLAmZIxkh1+HASgu00Jub/UV4UxX/5vDL0QajB4/LlQgJHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620559;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0HKOEpjAnmI4fN+Vcw6L5r0mp5+mdQfMY9/6b84wIkg=;
	b=hfl/D+K1e/qxhWbLmYigxqqizcgjheszjQu0PNmREFcxRxOwo3YQjCbKXcmYJ76OEdjo
	 d3G53GhT+KOpXC1XRoj+Kpt5jHFRFpSKwJwH4rJZhzazgA70RumOEB60y+ZM8s6g0ZWOa
	 oq7rjOcQUI1pSrZyyOnRUjDsFRSBaE4o/e4ZwqGE2TQPtmI/21UJ1MecJHlBz15AAsVoV
	 erKHKCWaTKRoU+CXBOOjZjfaa3M09y8RKKhWDqJ8C6elL0V3DYEyBS69e9fVNHJ1AV9VZ
	 BmdhWRPWYffZZVCNp001lAJZwX7Fe+vli+0Wz7VaAChLGD7n1eoKiqrbm3+m6bea7og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ItFWcjlj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF468606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 08:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ItFWcjlj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D5DF1F000DA;
	Wed, 30 Dec 2026 08:49:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798620558;
	bh=0HKOEpjAnmI4fN+Vcw6L5r0mp5+mdQfMY9/6b84wIkg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ItFWcjlj978wmCW2vMgDho2AWkIHmYE3kgLYBh9pbveiEXJc4pQ8/CYKBry1O+KhV
	 zjkhe2LafFjzUeDZ6OXKyfBm/N6WZS6JUleB2UdxtjBS9eeTSlVtHh8RddneYFinTU
	 NGcA36fKgij+pBh71S5sC/WN8mlHqtM7ikR3gVu7CYGVgTRJRydp+XvyR1Y2otQHb1
	 8cwm+XYGugxg9dKMGgSaOee01hxcDUN9+DE8T4zCFGsB/AQlSI4Kt5yw8l/CyWs+Yu
	 i65s8RzftCWAn4pnFVOhny3sLsy+tYlQM60CCwTuJgKhZ6QWsf/XD5XKPfLEoVEiUB
	 o6/ZmSVFwigsw==
Message-ID: <6f2dfc40-44f7-4ac9-b28f-a15a14921de5@kernel.org>
Date: Wed, 30 Dec 2026 09:49:20 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH] iio: adc: nxp-sar-adc: Don't return old data when
 interrupted
To: Jonathan Cameron <jic23@kernel.org>, Aryan Sinha <sinha.aryan03@gmail.com>
Cc: linux-iio@vger.kernel.org, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Daniel Lezcano
 <daniel.lezcano@kernel.org>, Frank Li <Frank.Li@nxp.com>
References: <20261226170022.3020-1-sinha.aryan03@gmail.com>
 <20261228161712.41971ac0@jic23-hlaptop>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261228161712.41971ac0@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 28-Dec-26 17:17, Jonathan Cameron wrote:
> On Sat, 26 Dec 2026 22:29:36 +0530
> Aryan Sinha <sinha.aryan03@gmail.com> wrote:
> 
>> the function wait_for_completion_interruptible_timeout() returns -ERESTARTSYS 
>> when a signal arrives, but only the timeout is checked in it. The raw read then
>> succeeds and gives the value of an earlier conversion and also maybe even from
>> another channel.
>> 
>> Hence Return the error in that case and fix it.
>> 
>> Fixes: 4434072a893e ("iio: adc: Add the NXP SAR ADC support for the s32g2/3 platforms")
>> Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
> 
> +CC Daniel and Frank.
> 
> Seems straight forward though so I'll apply it now, but note this is to the
> temporary iio-fixes-for-7.5 branch that I'll rebase on rc1 so there is time
> for more feedback.
> 

Frank's email address seems to have gotten mangled, so CC the right address.

-- 
Kind regards,
Joshua Crofts

