Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798817010;
	b=0W1vuvuTmPOWeREW4CKaj9MWPRdx2KI/gabzEPIIuc4MdhwsOXcE8jjydX9xMR4R2UAV
	 jgp6X991/CGtFCRK660F19QByThuY4iazDIVBOyByaEAcJZV3I/m9I/dSGCmU+v9hJB+c
	 6bTFXeMBTqQs7Q7dRt95IuYKePIGUd9L5oPGkJaeO2FQ4SwuhdIEg6EMcxHmDnfr2uG/G
	 hOH4wxSIH4kdZUueyddzFMMbr65fRzq+1ytaeIbQfqNAk0J67YMUWec14/UIFQ6ke39sO
	 WgILkA6PognulXfvtysykuvhlDEKQ4lq6Ij8M+9IMz8ptSh9uxmnJFmXHpeVXigho5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798817010;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+0R3zfcjsHIYa5mmtlzyWEntTVsTFnq0+N47vEBK8aI=;
	b=bEc5IVEEu4Kv8+jEqZaTu2ozAJTqUBV5KZD8NfPUiVjt3fuW5goZSM8HEP+hlge93sax
	 HUh7hrUWOHUKMPz2tkGhZplHImcN4w1PLy00E0HWATaTydEPQXs8/2+86miZ/LCQkmqVO
	 RdWLBIXh9fBesCI2B2eDjLxHmoPKNIm3s7obU0OGuxlNRrHdDX7JLGylarVyh0izTS0a7
	 sYsHrBMvMJ1XPh/o20cMruaYUJfYTrOVGzDXU9l5RObOkGMnGsbRgqLgq9ix2ls4bQGu2
	 /r1mgF0/ETESx8+VgsE5PtwIudIv5LbwkmZjtj3jcc6EVNzcrFW39mHm3Yggqg4FGuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5Dn061Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC08606A31F;
	Fri,  1 Jan 2027 15:23:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5Dn061Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEEE11F000CA;
	Fri,  1 Jan 2027 15:23:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798817010;
	bh=+0R3zfcjsHIYa5mmtlzyWEntTVsTFnq0+N47vEBK8aI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=F5Dn061Y7vWUpHf5vIH5d63w8wD6hWu6dAUicbFONXykksKjxgrYs1S7XTJaN9YG6
	 Wi/+koYm7/9w1YUsKw7Z08NpwHy0Bx3vkuxZvl4l9TXVoJopeNR8CLqQ1wpohBP/tb
	 i5crZncmLeLyAZD2ILnWXPvP5YsKluEOc8vyHgMCpprG0qeN/DxAGlr3eTKEFBCyXx
	 xLkKHqVJbTv7jxoV1o2W0UoPn09axszu1UciTGcA9d2IApgi91FwSba3kWlRn3HoA0
	 FhhqYgMhW6V05+tXRF34KhAjX38jDaVq7MME2X6jw57w6kmciW6LdO8LsOcK+6EWUL
	 aELYlIp9/1V0g==
Date: Fri, 1 Jan 2027 15:23:19 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Bruce Tsao via B4 Relay <devnull+bruce.tsao.analog.com@kernel.org>
Cc: bruce.tsao@analog.com, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>,
 Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner
 <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 linux@analog.com, linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/9] dt-bindings: iio: dac: adi,ad5758: add AD5413
Message-ID: <20270101152319.2d962d24@jic23-hlaptop>
In-Reply-To: <20261231-ad5413-upstream-v3-2-cdb880ce3280@analog.com>
References: <20261231-ad5413-upstream-v3-0-cdb880ce3280@analog.com>
	<20261231-ad5413-upstream-v3-2-cdb880ce3280@analog.com>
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

On Thu, 31 Dec 2026 22:45:38 +0800
Bruce Tsao via B4 Relay <devnull+bruce.tsao.analog.com@kernel.org> wrote:

> From: Bruce Tsao <bruce.tsao@analog.com>
> 
> The AD5413 is a single-channel, 14-bit current and voltage output DAC.
> It shares the register map and the SPI protocol of the AD5758, but has
> no dc-to-dc converter, offers a single range per output function
> (+/-10.5 V or 0 mA to 24 mA) and has the SPI CRC enabled after reset.
> Document it in the AD5758 binding instead of in a binding of its own.
> 
> As adi,dc-dc-mode and the range properties do not apply to the AD5413,
> its output function is selected with adi,ch-func. The property is used
> at the top level, as adi,ad74115 does for its single channel, with the
> CH_FUNC_VOLTAGE_OUTPUT and CH_FUNC_CURRENT_OUTPUT values that
> adi,ad5710r and adi,max22007 use per channel. This follows the
> discussion of v1 [1]; comments from the devicetree maintainers on this
> choice are welcome.
> 
> Also describe the pins the binding did not cover so far and that both
> devices have: the FAULT output as an interrupt, the LDAC input as a
> GPIO and an external reference on REFIN as a supply.
> 
> The AD5413 needs a negative AVSS for the voltage output; with AVSS tied
> to AGND only the current output is supported. Require avss-supply for
> the voltage output.
> 
> Document the polarity expected for reset-gpios, as the examples differ:
> the AD5758 keeps the convention of its driver, with a logical high
> level releasing reset, while for the AD5413 the GPIO flag describes the
> asserted state.
> 
> Link: https://lore.kernel.org/r/20261128235457.525425a5@jic23-hlaptop [1]
> Signed-off-by: Bruce Tsao <bruce.tsao@analog.com>

Sashiko calls out that not a lot of sharing ends up going on in here.
Maybe it is worth reconsidering separate bindings?
https://sashiko.dev/#/patchset/20261231-ad5413-upstream-v3-0-cdb880ce3280%40analog.com

It is absolutely fine to have multiple bindings and yet share a driver.
