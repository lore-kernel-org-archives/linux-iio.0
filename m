Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798658017;
	b=xvKKvarh0FM8cv0wXXu1Nw7hPaRaPzlmLq9WrOjIGTHz0H/Aowc8mtx7pZe9nR78J2Vl
	 eLya1dKj6p7/8rtKQMiY69sPrXHlIQUUlWO8bA/7SGtHujeDiHYnEaJ2CPZi0H1tRjHEG
	 EgEBl1iAr2L26XqI22W+9mjLN9up6W8pHIc8ivzKIEocA6imGMSpY69CQm9/zbm7B1PzX
	 w4iE6tifj0o3ouMhOuBZR/SAnUTLnVgMgdvG2D+UVEVYwFd56VemRSQT1GEMT6cXJKUzF
	 ia5JRfPVflS2w4uwYxhbXLDu/lAI9swYLqP93tuYambhW4vvZ5bbLxHQJvZcZNUq9Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658017;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=P2xSeh7bwbTjtaKj32xrqP1BGiLqW3S95+tURLPy+Vc=;
	b=R78nDFLv/NVlNxpbudgnAiGlLNuTr+yY/wJGi5ngED2tV7iII8KNsJWx6QRXJTYjkMnG
	 dVgllwgnREUX4aBVFmw8mf39iZJ17JDp3ojTPoFAHpT6Deo+kpfNHP0v4dfZGq3L5iv0g
	 L0TpXElA5SWreNZVrrfLLeHkGb5qfd4wTpDvcNutOnsIKJ5SW5Lnth5POCG5LZDAhF2Tj
	 IcZ2ldXFa+X/Rl41NrJAvhvppsgP2FW+ZLVRd1FjVlrR2nH/JLi2KMu7VbUrWczKMdDFh
	 xtdBrMgXFbKKYzYTHl+mspofO6KL6CUD0aTRCdM9uf1dPP/Rpr4bsHjXeiLfuJpkgHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hsejkkac;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF4F606A31F;
	Wed, 30 Dec 2026 19:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hsejkkac
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8088D1F000DB;
	Wed, 30 Dec 2026 19:13:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798658016;
	bh=P2xSeh7bwbTjtaKj32xrqP1BGiLqW3S95+tURLPy+Vc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=HsejkkaczrLMM6iIMfQo0pgKgLllk7AaKFUHFReqctlsxSAdqvU3RIrgmpkVDoHQc
	 Zb8ve0kJOuA71V/Igv6Rcr/4YpBg3vW3AhdCM1tIyeREu8fVjV/t49UpwOEKF4Cu+Z
	 qL2EL1TqiAsc14TIi4tUjsyZE0UMekX2JyInWzcJhw4c6nqxljKxnRlwWxN4Jgee4y
	 HHdFLIR+nu+4NeZ27Ri+3th/LscPnrJGygVyD2s1qv1FIzADH7przyB8OPhOkSnJy1
	 gP9cZxgo8DJLTIAV1bqdOnILVPhlSyI66f7yqfJRmSuEdVlTEWEZ2ECjXRzLzS4gwf
	 5wz1pTMFtpQLg==
Date: Wed, 30 Dec 2026 19:13:27 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jakkapong Saksrisuwan <me@jakkapong.dev>
Cc: linux-iio@vger.kernel.org, andy@kernel.org, dlechner@baylibre.com,
 nuno.sa@analog.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v3 0/3] iio: adc: mcp320x: Add support for MCP3302 and
 MCP3304
Message-ID: <20261230191327.66d03190@jic23-hlaptop>
In-Reply-To: <20261220152452.3e279dbf@jic23-hlaptop>
References: <20261219095752.9193-1-me@jakkapong.dev>
	<20261220152452.3e279dbf@jic23-hlaptop>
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

On Sun, 20 Dec 2026 15:24:52 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> On Sat, 19 Dec 2026 16:57:49 +0700
> Jakkapong Saksrisuwan <me@jakkapong.dev> wrote:
> 
> > Add the MCP3302 and MCP3304, 13-bit differential ADCs, to the mcp320x
> > driver. Build-tested only; not tested on hardware.  
> 
> I'm always a bit nervous of untested device additions except when
> they are done by someone deeply familiar with the driver and who is
> testing with similar parts.
> 
> These seems simple enough that we shouldn't have a problem though.
> So LGTM but I'll leave on list for others to take a look, particularly
> to get tags on the dt-binding.

Applied to the testing branch of iio.git.

Thanks,

Jonathan

> 
> Thanks,
> 
> Jonathan
> 
> > 
> > Changes in v3:
> > - group the parts in the Kconfig help and give their resolution and
> >   number of inputs (Andy)
> > - drop the two comments on the MCP3302 and MCP3304 chip info
> >   entries (Jonathan)
> > - let the MCP3304 fall back to microchip,mcp3302 (Krzysztof)
> > 
> > Changes in v2:
> > - add this cover letter (Andy)
> > - convert the Kconfig part list to one per line (Andy)
> > - use get_unaligned_be16() (Jonathan)
> > - explain why no fallback compatible is used (Conor)
> > - describe the parts as differential, not pseudo-differential
> > 
> > v2: https://lore.kernel.org/all/20261208040902.66513-1-me@jakkapong.dev
> > v1: https://lore.kernel.org/all/20261204110214.40106-1-me@jakkapong.dev
> > 
> > Jakkapong Saksrisuwan (3):
> >   dt-bindings: iio: adc: microchip,mcp3201: add MCP3302 and MCP3304
> >   iio: adc: mcp320x: Group supported parts in Kconfig help
> >   iio: adc: mcp320x: Add support for MCP3302 and MCP3304
> > 
> >  .../bindings/iio/adc/microchip,mcp3201.yaml   | 33 +++++++++++--------
> >  drivers/iio/adc/Kconfig                       | 10 +++---
> >  drivers/iio/adc/mcp320x.c                     | 26 +++++++++++++++
> >  3 files changed, 51 insertions(+), 18 deletions(-)
> > 
> > 
> > base-commit: b9e48c71faf371d5866a7ac3eeb7bcc2779ad95b  
> 
> 

