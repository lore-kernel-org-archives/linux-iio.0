Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798716065;
	b=VupZ6Nja+0aoYpyJW5Z9OOUSwEso7eLQSC+yQxl5+uzAxD70c0Y3zU7c56ruuVwfFeDb
	 bMXQYLzEevsVyVTJ2zQxpDY8E+LkciNR0rvXWomBIxSpk7FoyICiSYiYNtK00mtfCh2yz
	 ak8thT5jgiTjiYGwmKj98WeO/R3Hdnwr1/iGnCs4NzoHJWGChD/nyDi8cwXDBEdW8obEk
	 UOQTq70MxgWAiGAofROQgdSqb0rlx35m3Pl6q9mpTL9AAhG0587u7GOKVY0Ng1DE4ylSv
	 LsLr7lUM8TPTry4wVtAL4TOzAfHtB419RQB7Ra7pWCoaJx/wyY+mwqzpi/kLfwIjuDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798716065;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RCrOm38bslcCxIYUUA5WajcshVI7CtEqAYg/sP6Ir+E=;
	b=a/P2atI6FG2sdZ8ldD4esSwHN2m88iYuYXGBvu5dVAxW4983dyBYeRptAgsS9wT/JMOT
	 jYyVatdY6CL2mW5omc4dVga69lL39IsNTwM0ACCklsNa1aX5pBGNoREf1PndyuLo0Gt6+
	 YtTBWsrGTO1IgttgOPIi+3Pnh9KNumJoXw8v0WnLO9b1hOv6WYCWtagKGzEhO98WZ7YdA
	 TDvjCuubVi0u4pqd7zCnDGZOA4O13VlZb+1HPcrH/bJAeyqLpZ4aCyUhoMvg2HAMZJkVi
	 Kt67fg+48JtzIdgvv8Raz/FcBdaLjelU/c/KAgAKhmmZT0ILArv5lPXFRs7oqzqmjjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d4yKYBxq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4BC8606A31F
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 11:21:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d4yKYBxq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AB3C1F000DA;
	Thu, 31 Dec 2026 11:21:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798716065;
	bh=RCrOm38bslcCxIYUUA5WajcshVI7CtEqAYg/sP6Ir+E=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=d4yKYBxqG2KwQgAWB98xE9zqcIx6VQngL00WQZvMxB81BwKOp5gGNFou+ME60DHbz
	 ASbao/bU2taEdzKE8j/AlKv8/fp1bZU6i0pYay7bfs3fFvK/8MWi2kSsHGEQPvcvIH
	 k3kjzGOsZzjb4eWCVZs0LrM2TzTmtvUR/DDe8OW1BiwwXdpxm56QHGhYXvPplrPQ/7
	 7YFento70BCuoixS1BEZOM+7Nfqv8h4vprfF43sQW2ZcHJvyo6Xbreoe3hrbvey/W0
	 wg1SVAJw/EneqBEt0CfDH5itHHvNtfIt9rmlPZlGtI+aD7TNZPZSYPvqfelORGYimR
	 W9TFhQEeHIoxA==
Date: Thu, 31 Dec 2026 11:20:57 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>, Marius Cristea
 <marius.cristea@microchip.com>, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: adc: mcp3564: Set .have_vref to true for mcp3461r
Message-ID: <20261231112057.5ab4bc8d@jic23-hlaptop>
In-Reply-To: <azViKP9TFc0TP7kP@omarchy>
References: <20261216170337.202936-1-vaibhav.chahar26@gmail.com>
	<ayLXg_yfzgJvTCni@ashevche-desk.local>
	<20261230190542.3fbe51d7@jic23-hlaptop>
	<azViKP9TFc0TP7kP@omarchy>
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

On Thu, 31 Dec 2026 11:07:33 +0530
Vaibhav Chahar <vaibhav.chahar26@gmail.com> wrote:

> Hi Andy, Jonathan,
> 
> Thanks for the feedback. After Andy's review, I was waiting to get my
> hardware to test this patch on for v2, but some work came up which
> delayed it longer than I expected.
> 
> On Wed, Dec 30, 2026 at 07:05:42PM +0000, Jonathan Cameron wrote:
> > On Wed, 16 Dec 2026 20:25:07 +0200
> > Andy Shevchenko <andriy.shevchenko@intel.com> wrote:
> >   
> > > On Wed, Dec 16, 2026 at 10:33:37PM +0530, Vaibhav Chahar wrote:  
> > > > In mcp3564_chip_infos_tbl[] for mcp3461r value of .have_vref
> > > > is set to false whereas all *r variants of the chip include
> > > > an internal 2.4V reference and have .have_vref set to true.
> > > > 
> > > > For known chips adc->have_vref is set directly from
> > > > MCP3564_RESERVED_C_REG. However in case of unknown chip found
> > > > err = true and mcp3564_config() falls to err branch and sets
> > > > adc->have_vref to adc->chip_info->have_vref, causing probe to
> > > > fail with -ENODEV ("Unknown Vref") when using internal
> > > > reference.  
> > 
> > I have no idea what this bit is about. It doesn't seem to be talking about this
> > device which is known.  
> 
> That would be on me, the commit message is ambiguous. To clarify
> paragraph 2: I wasn't referring to an unsupported device, but the "Unknown
> chip found" path in mcp3564_config(). When register based identification
> succeeds, adc->have_vref comes from MCP3564_RESERVED_C_REG and
> chip_info->have_vref isn't used. If MCP3564_RESERVED_C_REG or HW ID in
> MCP3564_RESERVED_E_REG fails to match (like on newer part number or
> revision), err is set to true. (missed stating the HW ID path in para 2)
> mcp3564_chip_infos_tbl[mcp3461r].have_vref is only copied to
> adc->have_vref on the if (err) path, which uses
> spi_get_device_match_data().
> 
> > Also wrap to 75 chars.  
> 
> Will do in v2.
> 
> > > You can't fix something related to HW without at least reading the datasheet(s)
> > > which you didn't. Better to test on real HW.
> > > NAK (even if it is correct, which has to be proven first).
> > >  
> >
> > Minimum we'd be looking for here is a specific datasheet reference.  
> 
> Checking Microchip datasheet DS20006404C (Rev C, April 2021),
> MCP3461R is listed with the internal 2.4 V reference:
> 
> 1. Section 1.0, Electrical Characteristics (p. 7), "Internal Voltage
> Reference": specifies I_VREF = 2.4 V typ (+/-2% at +25 C) with
> VREF_SEL = 1.
> 
> 2. Table 3-1 (p. 29) and Functional Block Diagram (p. 4) describe
> MCP3461R's REFIN+/OUT pin as "Noninverting Reference Input Pin or
> Internal Voltage Reference Output" and show the internal 2.4 V
> reference controlled by VREF_SEL.
> 
> 3. Section 5.7.1, Table 5-9 (pp. 50-51), and Section 8.2, Register 8-2
> (CONFIG0 at 0x1, bit 7 VREF_SEL, p. 91): VREF_SEL = 1 selects the
> internal 2.4 V buffered reference (POR default = 1). Section 5.7.2 (p. 51)
> covers the internal reference buffer.
> 
> Would stating the datasheet in v2 of this patch now, and correcting
> the commit message to remove the ambiguity be enough, or should I wait for
> the hardware to test it on?

Ideally test it in on hardware.  The bug has been there a while without
anyone noticing so no huge rush to fix it.

> 
> Thanks,
> Vaibhav Chahar

