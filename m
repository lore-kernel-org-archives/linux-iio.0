Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577141;
	b=G3dIsJnKxcxrlYf0++EJ4P/In4XsI0lHrtOSVsFFG2rTje6pHnW5CY4ft6zQnd506YKI
	 8/PPvwoDI/Sb2IHEA9nGHjLjsGocx3ZZFif3fscW1qTGWgy6H7VgnUhCa09XoPxGuTh1D
	 fY+g0uLoyiuChPjgx4QSJhW2JzCSHsihw7qzD8ou54q2Q6vzqq80WWKWX78cKIR07PiBk
	 VpD9cZ/ocgB2OCqzbac72MOJ4wUxWfDXRIJepjO3ZdA5NKH/pyPIVHb/0sxQlH/5vOxS3
	 frE8mMUyHGLxskgjOD/bCrKTumqZyhYhy1hq8Z+okM21ls0OwvxorGs/TlkBvMoIULQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577141;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oWI/ZwF1XLHeF//qsDwvkhgGH4Hd4nc71C0qtevjwRU=;
	b=sxMScMagBwjlrStNmb17ZuNfmYJ5Ts2KPcueFLstUbBoL/uSVBCkHscU2XweorNWGpIa
	 Gu1jntKdAFxqoZe4KcAezP62RbnYi3SInYeN3DsRxn3evmVFSWGzLd4j6wl2svMbcaiwj
	 uiqxHTnankWAM5XSq1IaENi/+FRPpVlfreBAvncLsRVKyWULi+G9wW/VIPJ8jPv/uD7sT
	 0N2qDs6b0KLx0hzMUgdgdcbb5jrEe9eGdgxuMBe0+tApJPIN+lEq64y2azfw+PGVhGKFK
	 75IB8fg6Wh+lgDGX3ygFJ4jZjSEbGUioPhWPdYAQ0tedVWoTM1zuuteyvODdFE9BoYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aw99r+lB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C6A606A68A;
	Fri, 18 Dec 2026 06:59:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aw99r+lB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 207201F000DA;
	Fri, 18 Dec 2026 06:58:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797577140;
	bh=oWI/ZwF1XLHeF//qsDwvkhgGH4Hd4nc71C0qtevjwRU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aw99r+lBdAJc47e4wtsk6Prdph1aWQvVfmVxcD8ohVTVyn0X8wdkK6TrxoLJkSAnQ
	 z1CgeAwCAXb21h8UKPGZFxPfTwP+xdTgY2E5cCtq0M71VUC1ham1bjro/4nqYzCDse
	 PPmMf+aaTdadddCClnpu/vjfl45U0YhaOmiydPBRLGb5CZ5Y416LWBYQ3fquu7oQlu
	 HpK7f12a6yzHzGKQqloLkE297nyPpaLQ+yl38he7nrvjMqgHvdeFUs956Q53q5k8W5
	 x19x7IQ6W1cjttdyEUKYVMvaYeorgWydJAElEyVcEaKO8H+aUW1Z+a5GABh5ASqnLz
	 kx3BwA3X3DC3w==
Date: Fri, 18 Dec 2026 07:58:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jakkapong Saksrisuwan <me@jakkapong.dev>
Cc: linux-iio@vger.kernel.org, jic23@kernel.org, andy@kernel.org, 
	dlechner@baylibre.com, nuno.sa@analog.com, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: iio: adc: microchip,mcp3201: add
 MCP3302 and MCP3304
Message-ID: <20261218-massive-inchworm-of-tact-f5dc1b@quoll>
References: <20261208040902.66513-1-me@jakkapong.dev>
 <20261208040902.66513-2-me@jakkapong.dev>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261208040902.66513-2-me@jakkapong.dev>

On Tue, Dec 08, 2026 at 11:09:00AM +0700, Jakkapong Saksrisuwan wrote:
> The MCP3302 and MCP3304 are 13-bit (12 data bits plus sign) differential
> ADCs with 4 and 8 input channels.
> 
> No fallback fits: the MCP3204 and MCP3208 return unsigned data, and the
> MCP3301 has a single channel and no command input. An MCP3302 fallback
> for the MCP3304 would expose only four of its eight channels.

So a subset thus exactly the meaning of fallback compatible, no?

Best regards,
Krzysztof

