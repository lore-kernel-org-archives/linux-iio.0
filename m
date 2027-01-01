Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818064;
	b=D5WVMb42EIejckYX5BoZ6HOwqwOixU0bVf3TCHLHbXztceSkC+0BIqgX6UoUPNf13i6y
	 78+JbQoNQ+2FHPLfQwYTxxzRBYr2vv6fW+L1PfDJ9ghUXeBXTuL0dpsSQhQtFm1hlMaQ0
	 5ZfSWKqq8KfbWo5tAHzFM/BElXH6w24B1pkWIfBe/4JJolSPeuArcelg01HENywTFNUM8
	 /RPT7UoCE9ZayiLHZltIUIz3y2Pbyn9N6XCqbzNiNQ6sPGoUhdUKFCzswGiepNtTPLvz9
	 zu6JRXXPGR/aWOEotJFwtcyEzrm0ZAG47rptebwsESFRR7kUw3jC841FcAOUyKsubkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818064;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WpyotpKPR8MQHMyP+Sk45ZgSomHHa/Gp1Fy5UFRvy/0=;
	b=A0MNvIL1vpvMWNnJ9DFzGg8UKpAHWjdAi8Lm0StPZdcNFpEbSrsivjUOOX8e2TfBNR30
	 cxqh2mG5U2ocg6mdlyRc6zVI6joPrF4mwj4iqIgpLV+rWHiOa8JB6xRESQQAnWfeqfRBy
	 XqfLg3c7cMlCdDGVDzcVr7X8O3n4/tjmUPxz7mqnFWlvFLXqpD951irI+XY0N6wtEsPXm
	 uon6dJXRvweRMFJVoGiW4WKgqIcAXtO3AfQFTNmkPy967PXGLhw3QHC9dLpZgOweQjbY0
	 DM7XBsa5K5rz94nOfCcEujqp8xJh4W4O4rpL003oCwrW7a4/OD/I1oWsjEjud+MH6Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZOySn2m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B77AE606A31F;
	Fri,  1 Jan 2027 15:41:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZOySn2m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3184F1F000C4;
	Fri,  1 Jan 2027 15:40:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798818064;
	bh=WpyotpKPR8MQHMyP+Sk45ZgSomHHa/Gp1Fy5UFRvy/0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=cZOySn2mNxd/hNOBrrAmGIq208OCqhbbwqc/EAvUZC4tXM0i/1LOjHrY3wFA5deUi
	 jG6rxyEJsWNMarevjQkdmw3KZC7PrYelvfpiiD9179ztgq6TnMrGPQOXWOXHcGLyBw
	 y6nMFVavnZfLNp+DCxMZKC7I8rE3BT7wXFd0xPalRjNJqwLmt80F/lquuYP404iSUz
	 9HwrFWBLD8JwaURPrFVuLbZW1gzUK1YilhreFuyggiRSLgYbMM4y7JqI5bPyJXdkXS
	 miEH9/8PVzLHhDDtJRDJ7Ec6RPvvPW+E4wzerRBr63Oj1GrrwrjHK8R8/cjE8OW43R
	 oQXB49cHq4SaQ==
Date: Fri, 1 Jan 2027 15:40:53 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Bruce Tsao via B4 Relay <devnull+bruce.tsao.analog.com@kernel.org>
Cc: bruce.tsao@analog.com, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>,
 Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner
 <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 linux@analog.com, linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 7/9] iio: dac: ad5758: add CRC support for the SPI
 frames
Message-ID: <20270101154053.6111b6e3@jic23-hlaptop>
In-Reply-To: <20261231-ad5413-upstream-v3-7-cdb880ce3280@analog.com>
References: <20261231-ad5413-upstream-v3-0-cdb880ce3280@analog.com>
	<20261231-ad5413-upstream-v3-7-cdb880ce3280@analog.com>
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

On Thu, 31 Dec 2026 22:45:43 +0800
Bruce Tsao via B4 Relay <devnull+bruce.tsao.analog.com@kernel.org> wrote:

> From: Bruce Tsao <bruce.tsao@analog.com>
> 
> A device that keeps the SPI CRC enabled needs a CRC-8 over the first

A device for which the driver keeps...

> three bytes of each frame, in the last byte. Compute it in
> ad5758_spi_fill_frame() when the chip_info says that the device uses
> the CRC. The AD5758 keeps the CRC disabled, so nothing changes for it.
> 
> The CRC of a readback frame is not checked, because it covers the live
> status of the FAULT pin.
> 
> The CRC table is shared by all instances of the driver. Populate it
> only once.
> 
> Signed-off-by: Bruce Tsao <bruce.tsao@analog.com>


There is some interesting feedback on the crc that I
wasn't aware of if correct.
https://sashiko.dev/#/patchset/20261231-ad5413-upstream-v3-0-cdb880ce3280%40analog.com

I dug into it a bit and it seems to be real. Ah well, I guess we are back
to doing crc8 init in the module_init() instead.

Thanks,

Jonathan


