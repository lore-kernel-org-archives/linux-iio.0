Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868304;
	b=MfoL89tbWIQp2gu1syqzhKJG6mfX3kTxyP4Az+osrgs6Gjj6ioPAcyzemD3m6coF7Sb/
	 BVmxf1IYX2Ea8l3hy/rigH70Kuzal0nI1ywXKjfUbwM+92vPH3T6eC8PvYsG4e933I82P
	 KDdeNQKnOQSO6hcup2PhTqsV73TwQGS/u+dHrS+sMjDy62gIf+yH72Lhp2TcQSDT+Io11
	 YEi/24a3GpANwCK/dnP0GMjEbSY2VJ5VqO3uIRDJRsUdHztbXKFg8f7EmrrFd2+bNvo6r
	 nkxcc3M/RjzAEOvjLoQDPLSc2xwvLvDFiRiVuB4vfvPZAggfcx5Rhfca/tmkqydSIYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868304;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9okvgwfGsnL32VeAcoalNtWY3Fu6gC+TokSbYxrEAE8=;
	b=HaydN76Ws1D/xNuOX9YlPO40+/ragrucwICvbdAIcm3XSPQA0OtI29ItrgLx4skm5JL6
	 fxv0g6AOVxWHOCvFMdyDsF997wUWPE89W6dBkbwyi1w/x7w/ZCwspdX2NMUkK0HCSZBpo
	 KdZlgZqDMv3y4zIoTKTX2D7NbdSkvS2Pw8Fy+sZqnRwZcyVr3gZm/bwYYdIMjk3UeEpds
	 ncoIUdLhjFTdfJY2WB9YO6wuT0bhbfrxxqsKBab43u3HNeTesU4n8kQN3yofQd+BqJved
	 VyGNhqhOtfuWmbrExZEkUWTQk8qhrdq5ij+00di4vDhwCQd+dvsagtoVKeRZ7F3v8nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SqsUoNsq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1347606A31A;
	Thu, 10 Dec 2026 02:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SqsUoNsq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9A2D1F0092B;
	Thu, 10 Dec 2026 02:05:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796868303;
	bh=9okvgwfGsnL32VeAcoalNtWY3Fu6gC+TokSbYxrEAE8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=SqsUoNsq3Ujjc2YNgs4LmTBXv+OyDF9m5vb17uEmyqNfHbPEXNTKg2VNOfiDxGbJz
	 6376FrFX/PS7kudqMEEwKJnhUjKobwQkAyyVQ8MRk4bP4pbJLMwAtexm71SEgJsE1S
	 oh8XTmVy0XQKOSunqsQAs7824JaH23iemErqUwEacq0955p/wchmqCiVXxXUlZT7iM
	 +zIrNdo0gGCols/O5sCaBWjJxuH0BUwtSM7bMLCLOwbOD2WABDp08TcCqXo/sE0YAh
	 1ckKIzGR7QmEcxde3DlqSOKJrMa5fV1P0fjXGZnuY3m8CL/+0ENJUW1S8WRXepESmo
	 fHqZh9eVtWzcg==
Date: Thu, 10 Dec 2026 02:04:56 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jakkapong Saksrisuwan <me@jakkapong.dev>
Cc: linux-iio@vger.kernel.org, andy@kernel.org, dlechner@baylibre.com,
 nuno.sa@analog.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 3/3] iio: adc: mcp320x: Add support for MCP3302 and
 MCP3304
Message-ID: <20261210020456.686060c2@jic23-hlaptop>
In-Reply-To: <20261208040902.66513-4-me@jakkapong.dev>
References: <20261208040902.66513-1-me@jakkapong.dev>
	<20261208040902.66513-4-me@jakkapong.dev>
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

On Tue,  8 Dec 2026 11:09:02 +0700
Jakkapong Saksrisuwan <me@jakkapong.dev> wrote:

> The MCP3302 and MCP3304 are 13-bit (12 data bits plus sign) differential
> ADCs with 4 and 8 input channels. They take the same command bits as the
> MCP3204 and MCP3208, but return two's complement data.
> 
> The sign bit is not counted toward resolution, which is set to 12.
> 
> Datasheet: https://ww1.microchip.com/downloads/en/DeviceDoc/21697F.pdf
> Signed-off-by: Jakkapong Saksrisuwan <me@jakkapong.dev>
Hi Jakkapong,

I might have tweaked what follows, but given Andy's comments as well
it looks like you'll be doing a v3.
Please drop the two comments below.

Jonathan

>  	case mcp3550_50:
>  	case mcp3550_60:
>  	case mcp3551:
> @@ -343,6 +355,18 @@ static const struct mcp320x_chip_info mcp320x_chip_infos[] = {
>  		.num_channels = ARRAY_SIZE(mcp3201_channels),
>  		.resolution = 12,
>  	},
> +	[mcp3302] = {
> +		/* same channel layout as the MCP3204 */

Trivial but why state the thing that is obvious in the code that follows?
There are a lot of instances of this already in the driver, don't need more that
I can see.

> +		.channels = mcp3204_channels,
> +		.num_channels = ARRAY_SIZE(mcp3204_channels),
> +		.resolution = 12,
> +	},
> +	[mcp3304] = {
> +		/* same channel layout as the MCP3208 */

Drop this comment as well.

> +		.channels = mcp3208_channels,
> +		.num_channels = ARRAY_SIZE(mcp3208_channels),
> +		.resolution = 12,


