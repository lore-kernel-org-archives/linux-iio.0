Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189387;
	b=OPtlSCdEgqTqPOfrNrMRuxj7ZieOnFXPbbglVDIZJLMgWvkpS5NV3xfIXlH4BP8/8r59
	 77PlZHlE0F4yFQ74Ehwg/tc4Qw1OZHUJXyVHtN+zhOsFxTev8TMnioj0HTsQT5Kl0RvZX
	 d9qU4JQMNqJU9Cp5GaqpBh3u4xSdSYTDiU9cyoqlSM7wbzMer0n6pfDY2p/zKZPihpY2h
	 sGI5ZEXIPw1rdB9BQWIN6mEenKxQdXDZr/OH+sLAJVPSAe6tKKMbp1ht1vnSfWrYeJ/Jq
	 LoUll03daWjoTYjHAo75Tc1KLvxuF2q9+M3RpN7P3kioMjwlzWw1/hYGxalVVpkESzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189387;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=I087aEPBClluvr2njxFeoI+mmktt7DRcx2ZX67uH8A0=;
	b=jDrVjrhWecFmapZrYn3V8mzPLOQrKU1TLrjanC55OMokiGrt28G3yfgyHakRE6Bn1SzK
	 QZBllYptWlmxrTRUFT+imYgpEg4h6aMtgCpMrH/Rrrku/yWvlF/5IHw0Rr2fsWTyMxDVN
	 1oTB5zlrIz6CNE1TX+Ap44eb8DdcOfwiAxzc915ylz/dfPbmWP+xHdCfQ8nBc1SBhQ+0j
	 wDlJ2FmTNgCvHKhSHYw9uEhVAKKb76raJchONiJgKFIr0iJXpW5Y1n6KQqz/F4r8tMNwa
	 eFoFXqq4tLQGF8gsumCmVpXgEQu7YmCtrHwrkQOKj+eTwFm1RRKz18x503d9e+jmhVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gpzOOl83;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A7DF606A31D;
	Sun, 13 Dec 2026 19:16:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gpzOOl83
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61BF81F00936;
	Sun, 13 Dec 2026 19:16:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797189386;
	bh=I087aEPBClluvr2njxFeoI+mmktt7DRcx2ZX67uH8A0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=gpzOOl83eyCcoRgtFUTlW7iRpKF/DWTe4r5ofcZLr2P/DeVptxazcw/fAcWLrRcjN
	 rs0gLajySGSV/ydFzyh44tGPmCPAS+S5p1h/9S0eLcUBw1pKKqcve0onNUgLdBcdxK
	 Okiiu/ILeTKJGQ3JQYHGEgaA59TwfRxJ0FFflKGPnUHlWH06oqelnB+6awO7e6B2Tb
	 wa+w46kKtyzsmB7B5g7+lCvugSkskXGjNbVzc6NBvR76h0afxQIuS+j3hLqixtU8v7
	 iXMBY7N++ecI8LAAxylZesKIcwHoAu+2UkoJKXv6J3dA/2otCj9BkGDbMA4qYjm3Ld
	 FzY2X2tVjaZoQ==
Date: Sun, 13 Dec 2026 19:16:18 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Janani Sunil <janani.sunil@analog.com>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, "Ana-Maria Cusco"
 <ana-maria.cusco@analog.com>, Conor Dooley <conor.dooley@microchip.com>,
 <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux@analog.com>, <devicetree@vger.kernel.org>, Janani Sunil
 <jananisunil.dev@gmail.com>
Subject: Re: [PATCH v2 07/18] iio: adc: ad4170-4: Fix output data rate on
 AD4190-4 and AD4195-4
Message-ID: <20261213191618.17e14b60@jic23-hlaptop>
In-Reply-To: <20261210-ad419x-release-v2-7-f51041539ebe@analog.com>
References: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
	<20261210-ad419x-release-v2-7-f51041539ebe@analog.com>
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

On Thu, 10 Dec 2026 16:52:19 +0100
Janani Sunil <janani.sunil@analog.com> wrote:

> The main clock divider (CLOCKDIV in CLOCK_CTRL) defaults to divide-by-1
> on the AD4170-4, but to divide-by-2 on the AD4190-4 and AD4195-4. The
> driver uses the undivided input clock for the sample rate table and the
> conversion timeout. On AD4190-4 and AD4195-4 this doubles the reported
> sampling frequencies and halves the calculated settling time.
> 
> Add a per-device clock_div to chip_info and divide the main clock by it.
> Initialize each channel's FILTER_FS to its reset value of 4. A fixed
> default sampling frequency assumes a 16 MHz clock and can make probe fail
> with -EINVAL for a valid external clock. For example, with a 12 MHz clock
> the default filter on AD4190-4 runs at 46875 samples per second.
> 
> The external-clock case was identified during review with Codex.

Policy has changed on this stuff.  Unless it is very unusual preference
is to just put a not below the --- on how AI was used.
Also general preference is don't call out a specific product unless
there is some strong reason to do so.

> 
> Fixes: 5731f2a06c0f ("iio: adc: Add basic support for AD4170-4")
> Signed-off-by: Janani Sunil <janani.sunil@analog.com>
> ---

Jonathan
