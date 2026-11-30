Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795998360;
	b=HWRNLmy3dG1SLKVWh4TJAHrvIn7kexAHXenvtoPirqbAygTZLuGR+1VMV2Qw5r0evLFU
	 92IJ9Po+vrsdAf1KSGvje+ks/sQNHpXihBXsWhlTFKp81lsER9MgcgGeqO57pV1pf3mPM
	 ny9tZDOVKonSxgOTF24aoU9YWvIr12lNYyYh7rHo7tbTfPlHv55t85c8StEFYK7TovV4c
	 N6f70GZz8Fx1Umng2WVBz6en/ZsVNj6pFxgorjvyva095I4k4/f/mAEyJYPaLhbMtuk1N
	 8BTaMjXkqy7cYNsLhUtqANt4uLIizqWJFZWjNSkTFQP5M8j8QYJsapJz7mhDTsrbaXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795998360;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PTQfuBnaGI5v52GKJi7jSftBm5qoZcNRdTGXpV9Koxo=;
	b=Spv887WSJ1BiqAhcuAUAVtTs2nSjD4DD0CINCT+Bw9a49DjRjfRfWwQ0GB1hYj8JF0/z
	 6HwEEGjF8+wD3T7MIGClnYKy5ivWUWKzUeaAPga3UKU91jyiMaAwz1hK+Un13TynwIliH
	 BPYGPYm5VKkQIoP74e457MPEF8fxdp/Md6+8XHJoBfDpADy74ZvFbU2WH+HPRRfqEkXOL
	 h27XMcD4KC41uqduB7sgMxOz//+bmLo+dg3FU1uDBXiDm2/iHmeOt0MQA6Otkt5Wa63ug
	 MzYEARKbMs+VubuI33ukwWp78csoFLThUBLCOCVL26eL0FfDZZOsOSQiBIUtgnfD1kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AvLGnVR1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8715B606A325;
	Mon, 30 Nov 2026 00:26:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AvLGnVR1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23C1B1F0089B;
	Mon, 30 Nov 2026 00:25:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795998360;
	bh=PTQfuBnaGI5v52GKJi7jSftBm5qoZcNRdTGXpV9Koxo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=AvLGnVR1xmmd1XpkbLfhrv/ijdSO8aWo9zeQ9yY0yKPwBIwU0OTdbvq1HXm9kbNS2
	 dwlbzwO72cTeRX4fWb4u2f6S7veQDww0DmzJbiCTPiafVy8buej739IFNFooDMVeUX
	 m3wuJmfJe+UB2YA2YCDkfr80O2eYYcEBU3uca/dJgLA4448oX9Eup5JQnRtu+gSYoY
	 3Fz98BJyyhEazeJTQqGWVSUgbkzZ4Ozme3nN67blwAgGuici2O05cbbEqNkL9VY62Z
	 K3QwxgM58XtWgdsZiO1UEbzueH6GvPDd68SdgAp8wj5yvXObe6nJKscOp2Yq0hddLK
	 GYTBoPcHqZR5A==
Date: Mon, 30 Nov 2026 00:25:54 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Joshua Crofts <crofts@kernel.org>
Cc: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Nishant Malpani <nish.malpani25@gmail.com>,
 linux@analog.com, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] iio: gyro: header cleanups
Message-ID: <20261130002554.43317792@jic23-hlaptop>
In-Reply-To: <20261129-gyro-kernel-header-removal-v2-0-f5e25f2b64c4@kernel.org>
References: <20261129-gyro-kernel-header-removal-v2-0-f5e25f2b64c4@kernel.org>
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

On Sun, 29 Nov 2026 20:33:35 +0100
Joshua Crofts <crofts@kernel.org> wrote:

> Remove any kernel.h occurences in gyro/ and update the headers in
> accordance with IWYU (at least loosely).
> 
> Signed-off-by: Joshua Crofts <crofts@kernel.org>
Sashiko failed to apply. I can't be bothered to figure out why.
This addressed the appropriate bits of what it called out on v1
so applied to the testing branch of iio.git.

Thanks,

Jonathan

> ---
> Changes in v2:
> - Address Sashiko review: a few missing and unused includes.
> - Link to v1: https://lore.kernel.org/r/20261125-gyro-kernel-header-removal-v1-0-969b3e668d35@kernel.org
> 
> ---
> Joshua Crofts (2):
>       iio: gyro: adis16080: apply iwyu principle
>       iio: gyro: adis16136: apply iwyu principle
> 
>  drivers/iio/gyro/adis16080.c | 13 ++++++++-----
>  drivers/iio/gyro/adis16136.c | 12 +++++++++---
>  2 files changed, 17 insertions(+), 8 deletions(-)
> ---
> base-commit: a6d01d696125566b722cde7293fb1735b7866be1
> change-id: 20261120-gyro-kernel-header-removal-7e7ce8b60656
> 
> Best regards,

