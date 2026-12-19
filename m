Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668890;
	b=DHj1Jl5tHX5+dFJzut8I+XpnC3XOR05/dsWwmIdukYAfidlpEv3GLpQy4HyHRGipQr0w
	 8s3Y9gGbK+OuPkodaqs696VCb+I/iMPidM+BIoKly8B9QYM2WqarrUm0BMenFCFIXpZfI
	 S1d/51tm7nxKbg/ofxWWQVyVmFE2tXDTHXz21AIQq5Ftvv8fYfdTdcZeJp+ldSmZtjYQQ
	 o8AfpsUvE7ZdyNrSkPnABSSNldGwq1XKXPDIub1OlnoJdCTgJZ+z2y78elrymI8aKMQpH
	 cNOr4XP5K1CVtPRWqtimUxwyw+BrgjTAMo5PgqmppgJTFzYjxSmvhZEDWxAYit2/P8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668890;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=/jchJzxDqX7845tcpKzvSzJD7xOa+UGZ7WHnCcqS57Q=;
	b=4J/Cg9/ZUH4stQF8VWv5Phjv0+RARUvlKeO8jYOQvD8eOLRvwSzIf1bCTClzTfT9GSzh
	 Ep+ZOAHIXVjkdl1mid8oRLQLZOxPyWexm1FYyikmKC4UMgNN1ofyNQAchqjn9WDi76hS1
	 Tl31HgwqOpGByNH8X0P15XH3We5EkPgOh0AvgV4kcCbjAtTS/aZ5YAC9bkfA+xakXmSlX
	 HSyamIt7dTGAnK252HxHrahElTh6kaAulSEwXOg2r0bkDijYj2a7HzzVT4mncaXwQ8DCN
	 L51Cbsakm1ssOBs8859SNDj36NDz0zEYlQPjMBr92ZUGKDUwNx0Tt2tYaqOb+HmMQng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQ+EE5VG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64D4C606A32F
	for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 08:28:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQ+EE5VG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A27D51F000D9;
	Sat, 19 Dec 2026 08:28:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797668890;
	bh=/jchJzxDqX7845tcpKzvSzJD7xOa+UGZ7WHnCcqS57Q=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=dQ+EE5VG/VAQ2v0T+wZ2ppWmDpcdmjNaogWiHAb6YGmhQGe9o8JeThrF3nDaE2pwo
	 H3NHzzeNP6ChxUM9JrMJaasXcF1mbizoJ70GGoPrnU0FibnPI52XnPE00GTvDcbPdQ
	 +PZXxrZmi9TRsHX4DogD0DJ0hs8ucLDwI8puAT9irf4JRaBSPrLg+Z3Tb0+fVfIO3G
	 pJTgjufj1qCm76ljz2qDNMkMbpMpDGa+Vee66jD3M6MPyGG7s61oupevkNE4+ZyseJ
	 2EN8Rct1JmYFegLX3AU2yWUy9tNN1xZlez+YjcJCCd7VGl8HwAOSK8qQt8uWaShPHr
	 e12ofmGNiMcOw==
Message-ID: <66aad8f8-4781-4a28-9329-1fdd95545716@kernel.org>
Date: Sat, 19 Dec 2026 09:28:06 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] iio: light: apds9960: Use modern guard wrappers for
 locking
To: "Ponomariov Pavel (XC-CP/ESD2)" <Pavel.Ponomariov@de.bosch.com>,
 Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org
References: <ayMEp6xhZnJxdUs7@ashevche-desk.local>
 <20261217155632.1972665-1-Pavel.Ponomariov@de.bosch.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261217155632.1972665-1-Pavel.Ponomariov@de.bosch.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 17/12/2026 16:56, Ponomariov Pavel (XC-CP/ESD2) wrote:
> Replace manual mutex_lock() and mutex_unlock() calls with modern guard()
> and scoped_guard() macros. This simplifies the execution pathways, makes
> the code cleaner, and prevents potential resource leaks by ensuring locks
> are automatically released when exiting the scope.
> 
> Tested on physical ARM hardware with the APDS9960 sensor. The driver
> loaded, probed, and executed cleanly without any locking regressions.
> 
> Signed-off-by: Ponomariov Pavel (XC-CP/ESD2) <Pavel.Ponomariov@de.bosch.com>
> ---
> Changes in v3:
>   - Replace break-loops with early returns in apds9960_set_it_time(),
>     apds9960_set_pxs_gain(), and apds9960_set_als_gain().
>   - Simplify apds9960_set_power_state() by removing redundant ret = 0
>     initialization.

Please don't send a new version as a reply to the previous version. It may
break workflows and tools such as b4.

-- 
Kind regards,
Joshua Crofts

