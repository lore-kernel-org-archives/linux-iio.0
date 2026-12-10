Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892307;
	b=TYiL//+kTOOmEeBs8cNwrSU5bCFQ+PKe9svzjBNdLUfwv62hX5ssuucJCxsDu05ZAJjE
	 jiJKmMgfQw4wch0uBwNc6k/iV0oHGPpy6ATfOcPN2HtTDjlIYAg78LY8iAFLR+qRQ8l86
	 G5YnaCxy56hNbyrF39gnPELKbdfoNVIlHWQ2AAT2wHMgt7ocmURJQp8QQjH2TMIKkVQpm
	 nnQcL/fWpOxm/mHi9DPGoeG6i20saY5FmArBXF5izn1AJRaQxxWviipwMcb+/lO8COKHl
	 2hSXTNq8dYoQb+ZyqMeATKoGVyliNgIkwDjKw6GhOtHnFW9LD09c2PuOgvZJaw3yNMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892307;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=muYHwRzBDCjC7i1Z/2xeMxzck6GFD1uk2tK24rZuc78=;
	b=5NjsKu3KLkYNf1iF+hCJ+IFS+5IT9wiXOQWrEwIsTt5WKAeQYLjWIjQrMpXVS7fzfLJx
	 8BR5SiOh8z7rovxeJYFGy9CC3PLaEltIfushnHggGItcdx7jM3skxer9Pz/dSPdrXz+D1
	 eMrmYL6Yj+QePuyK085byxkA/3ZGAYuJpo3Q6/IxYqF72S53UcAe9kTx07KjzSvAy3kkc
	 mEccFcnwqNAEzIjC1cX+vtpRtAwLIrrgvkAzJJc6zA6KTypYeJlRhqmscUvme4C6gR1Y9
	 hsspQPY1ShlF0grJYujKa5KdjhVxlXd9eBp/CH3tjQTjxWP2yTJZFB6ZAo9StzCgbYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OZCYYUXh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43BD6606A327;
	Thu, 10 Dec 2026 08:45:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OZCYYUXh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B1141F00A04;
	Thu, 10 Dec 2026 08:45:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892306;
	bh=muYHwRzBDCjC7i1Z/2xeMxzck6GFD1uk2tK24rZuc78=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=OZCYYUXhTue8D0gRsUTEFSLexvjeHHvQrQo1E04o+MkrizdZbAKpbXS0LPCHNZlEO
	 FA0QwoVwiuf/d6dD6R9TACTNDttZwl7rMgHSI4dKJeWizPizR6satRT2XtQxFUrohU
	 ADjy1JRbi+bkBdW2fiuxu+hY6qwkEnsjGAnsD4UYk2uoWVAvSnp4g90GHlsjiRgPhO
	 vkyc/+84d0Tb4TLcSfnvCvIjBbRazCIK+N0oappOBuWF2pKkUDqYj66/WpixT4iNyq
	 TGDjuVyU7yLNP1A/PIwhpyDfZwF/c395XLh9K/evOaP0trWAFu9JzCZf5o3KRUswYK
	 aiCy5lZSmXddg==
Message-ID: <fcfb726d-c1ab-4436-af66-8d1803e5daa2@kernel.org>
Date: Thu, 10 Dec 2026 09:45:01 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v2 0/2] iio: pressure: add InvenSense ICP-20100 driver
To: =?UTF-8?Q?Petr_=C5=A0tetiar?= <ynezz@true.cz>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, =?UTF-8?Q?Petr_=C5=A0tetiar?=
 <petr.stetiar@prplfoundation.org>
References: <20261209165318.3819642-1-ynezz@true.cz>
 <20261210082543.654036-1-ynezz@true.cz>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261210082543.654036-1-ynezz@true.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 10-Dec-26 9:25, Petr Štetiar wrote:
> From: Petr Štetiar <petr.stetiar@prplfoundation.org>
> 
> This series adds Device Tree bindings and an IIO driver for the TDK
> InvenSense ICP-20100 barometric pressure and temperature sensor over I2C.
> 
> The driver exposes direct single-shot pressure and temperature reads
> (raw, scale, and offset) using forced Mode 4 conversions.
> 
> Tested on a MikroE MIKROE-5153 (Pressure 20 Click, Rev B) against
> jic23/iio testing with KASAN, lockdep, and UBSAN enabled, as well as on
> a MaxLinear MXL25641-HDK-6 (OSPv2) board (Linux 5.15 backport with
> Device Tree). The Rev A OTP boot path was exercised via out-of-tree
> KUnit tests rather than Rev A silicon.
> 
> Changes in v2:
> - Resend with the intended hardware-tested revision (v1 was sent by
>   mistake from an older snapshot of the branch).
> - dt-bindings: document supported buses (I2C, I3C, SPI) and INT pin
>   electrical properties (open-drain, active-low); drop Conor's v1
>   Acked-by due to these description changes.
> - iio: pressure: icp20100:
>   - Drop unneeded <linux/mod_devicetable.h> include (Uwe Kleine-König).
>   - Retry the wake-up write up to 5 times regardless of error code
>     (addresses Sashiko AI review remark on -EIO wake-up NACK).
>   - Defensively wait for MODE_SYNC_STATUS after switching to Mode 4
>     standby before flushing the FIFO (per Sashiko AI review; likely not
>     strictly required on the normal post-probe standby path, but cheap
>     and guards error recovery while the 8 kHz clock domain syncs).
>   - Mark FIFO data registers (0xfa..0xff) as precious, mask and clear
>     interrupts at init, enter standby at init exit, log unexpected
>     DEVICE_ID/VERSION, and wait 5 ms after enabling supplies.
> 
> Petr Štetiar (2):
>   dt-bindings: iio: pressure: add InvenSense ICP-20100
>   iio: pressure: add driver for InvenSense ICP-20100

Please don't send a new version as a reply to a previous version, it
can break tooling like b4.

-- 
Kind regards,
Joshua Crofts

