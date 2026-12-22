Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928774;
	b=WobgUWksS924uYYD+oRmV71o0qJHnM+B3+EVFAmnyVLszVWAzeXrNdrQucm4EcVMIWVy
	 dUAIzTOAoXlacJZDefEi4XtG76JuekgydPAKSgLJB3TPOiYW42q+zynkdNWUai2AmhoOw
	 rd42hi4lsxw65BhNq9MKZNwQjd7Q6V7ys+/wIBu9aZGA5K7AGnjHBHyipZEdTORA+hUsc
	 Rq/J/hPB474ZcgMdp0tg2/DXQpZTMa4oyV4YOac6RM94sNEe2o1DJKns2SFVTvLq5hoWr
	 QWJRbjua5vcRZ+ls462LT/QrAvyRoQcUEHLkqSKvz+UUVgTz0ukoRnrnaY1e8s4eykA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928774;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2yODrue8pj8pnpMxfApXX22rmQPujoTe4zuQYekF+LQ=;
	b=gfopREBbWSiKeWliOJZc1l4cuAVCRs4F4sKqXYX18P4tjplMXDfNV7KVH7jlJwwafu56
	 1JM1z/yAeqPSYqAyMifs52mFKOq5HKuigsM2l2DbmkBYsFooqPaxUJeg9UKtIegfZ12RG
	 M4xeGsEWt8hALtqMEmVCdMxGNnSzzIGIy8ZEkK0uEyDQeMJCt+SDiiTY+hM+H3GTgG65i
	 JTfQ//m/E5rXOr4mOM3gpWZt9cTCi3AoH1s4e/j4skiixPCYZGW/4wtftC+HtaIvU/U4M
	 qbXtKuZQGYn4EYrxIpBiKCoY7b04NBrd8yaDoAPFIxWw76GN6CHTlZO14yRqL6LfssA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=REM910Bz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79907606A31A;
	Tue, 22 Dec 2026 08:39:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=REM910Bz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6F8E1F000D9;
	Tue, 22 Dec 2026 08:39:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928774;
	bh=2yODrue8pj8pnpMxfApXX22rmQPujoTe4zuQYekF+LQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=REM910BzEE3oDE9VbEjim21q+nt0Zk9VwgvdSWVX9wyAuTQIoQYpKd3usWe7ATUtW
	 BaAQLKuas/H5t7ofUkh2et/gTC2lFLR7deJuWr0oUtqSsDRpcOlw4j9By9W49kkcHy
	 xxZeCJlZqwBrS4pRuL4RXm1d8BVWoXD09M55i6d9OGHJQWdiNi0dGTUZHPlV1bOWB2
	 G2gg/w1++4L0mZw1JmCQXJD+2b26q7jtZIc6WcyDxDn6RAqwHuXjifoTkRX/iIEDGs
	 wXPuXxFbaD7OwsdTUGFHm/7EjPPQ8wpIHp+JJI5MBx7Tm0a0vCkgvRzUPl9Tc8M20T
	 vKfbBU4BLmxLg==
Message-ID: <9f3ca1b5-d567-47cb-8e95-f655182b4507@kernel.org>
Date: Tue, 22 Dec 2026 09:39:29 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v2] iio: adc: max40080: disable the unused alert sources
To: Stefan Popa <stefan.popa@analog.com>, jic23@kernel.org
Cc: dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 ciprian.hegbeli@analog.com, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261222075159.294244-1-stefan.popa@analog.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261222075159.294244-1-stefan.popa@analog.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 22-Dec-26 8:51, Stefan Popa wrote:
> The driver does not use the ALERT_ output, but it leaves the interrupt
> enable register at its power-on value, which enables every alert source.
> According to the datasheet these include the conversion ready flag of
> the single-measurement mode the driver uses, and ALERT_ stays asserted
> until the flag is cleared by a write to the status register, which the
> driver never does.
> 
> This matters in two cases:
> 
> - A chip with ALERT_ asserted acknowledges the SMBus Alert Response
>   Address (0x0c). If another device on the bus has that address,
>   transfers to that device can fail.
> 
> - If ALERT_ is wired to a shared SMBALERT# line or to an interrupt
>   input, the line stays asserted.
> 
> Write 0 to the interrupt enable register at init.
> 
> Fixes: 309bd0104163 ("iio: adc: add MAX40080 current-sense amplifier driver")
> Signed-off-by: Stefan Popa <stefan.popa@analog.com>
> ---

LGTM.

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts

