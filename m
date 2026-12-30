Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657550;
	b=1N2OVXpCBJapKys7CtXEu5vysr/oWuVwZApH+IOhw8X2JcjzKs7uBePeoDwB/iqAnRZ9
	 QF8dtFgwhCqgAgT76IL6d+XUYUa8l+FjYqQDl0ZNFhjScQ+sNlbO+XSaMS2B9ukURQiwN
	 nSfsZgmZ6BF+Aj4DKiI9CbqX+eDlgAauqrWmTBlhgYIyT7j9GP2YLtDkZ2He0w6WcuOlX
	 87IPvBYpWwgW/PW5FpcMNFIE4a7ZCwAb2fj+G5PsmDOYnrVLwNTphEpobjwqAbuB/+N/1
	 DDKdbIXvnmL/Raa1dkKcA11UpNGPkU0WQ7J/bixcXcAA0j7by0HUgD6RQg4L2nWOf3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657550;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pWYFBEjX7Tu7H6m4j0sbkG5XF5EdYBN1PIVggSIRwh4=;
	b=yknnumoxSplmLfgz67UM5FSde5ucTlCkga9ku2wGavE3N+oE9I+PGOG190B302eWPR7Q
	 JRnbpeFHtiROzfDT4dEwL7KiyklzcFs6QoeRTHFEc4ReJZPhOljxgMpv+dMm8cxR2rsbg
	 K/t7pT0850/BQXj/FzT2K6KEqw2WI5h9M46StPW2CCxW5AK+R+CH2D4PoaKbtkyUk4u2J
	 bXmo/RVWX+ovl3WyN4nDw7lUBHUAYuXLGKXz22lGSEBx6Yc7xdBeDtHeoCzK18kUx3HhM
	 lrFD0OABiTPNHW6oLJZTwggCu4dXcPu4Cp0Zk8xm3gBkDAY7UBbHp5oZ88/DPvbNKhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LzvvsK7b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CC94606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 19:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LzvvsK7b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7869E1F000DA;
	Wed, 30 Dec 2026 19:05:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798657550;
	bh=pWYFBEjX7Tu7H6m4j0sbkG5XF5EdYBN1PIVggSIRwh4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=LzvvsK7b0Ky5oUA8QU3ZC7TUW4FgdikvwCUZcDVw9cwRdt73MQsQQL4PAgJtwxJJ6
	 F17YYi9u78AdkdbDNku+5cXMxRdn4ps85/7aPnZFFN/J2+xqglkr7tvVTYWnNAlALP
	 ZEr7HyGfR+jtEzEr3I3g2qCqs0x4+JB9X99JmMHoaxFm1pSFQUX2P7n5wzU49Jr+Pe
	 4VhkfEuFYphK5qA7KNVimJPuPjbpVL04s622GGgjTPPxPY5tdWhwYH3quYNqAYYN5P
	 9tsKbNL+tCPsBDoacM6C8W1Ib2JhvCuB0pQlTpMnP/d3Qodj+9AsVoqxekWwhteUSH
	 bcnXInX4YdgyQ==
Date: Wed, 30 Dec 2026 19:05:42 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Vaibhav Chahar <vaibhav.chahar26@gmail.com>, Marius Cristea
 <marius.cristea@microchip.com>, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: adc: mcp3564: Set .have_vref to true for mcp3461r
Message-ID: <20261230190542.3fbe51d7@jic23-hlaptop>
In-Reply-To: <ayLXg_yfzgJvTCni@ashevche-desk.local>
References: <20261216170337.202936-1-vaibhav.chahar26@gmail.com>
	<ayLXg_yfzgJvTCni@ashevche-desk.local>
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

On Wed, 16 Dec 2026 20:25:07 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Wed, Dec 16, 2026 at 10:33:37PM +0530, Vaibhav Chahar wrote:
> > In mcp3564_chip_infos_tbl[] for mcp3461r value of .have_vref
> > is set to false whereas all *r variants of the chip include
> > an internal 2.4V reference and have .have_vref set to true.
> > 
> > For known chips adc->have_vref is set directly from
> > MCP3564_RESERVED_C_REG. However in case of unknown chip found
> > err = true and mcp3564_config() falls to err branch and sets
> > adc->have_vref to adc->chip_info->have_vref, causing probe to
> > fail with -ENODEV ("Unknown Vref") when using internal
> > reference.

I have no idea what this bit is about. It doesn't seem to be talking about this
device which is known. 

Also wrap to 75 chars.

> > 
> > Correctly set .have_vref to true in mcp3564_chip_infos_tbl[]
> > for mcp3461r.
> > 
> > Fixes: 33ec3e5fc1ea ("iio: adc: adding support for MCP3564 ADC")  
> 
> You can't fix something related to HW without at least reading the datasheet(s)
> which you didn't. Better to test on real HW.
> 
> NAK (even if it is correct, which has to be proven first).
> 

Minimum we'd be looking for here is a specific datasheet reference.

Jonathan
