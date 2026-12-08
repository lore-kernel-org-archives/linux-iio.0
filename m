Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689494;
	b=hn5pSZNGCwA7waxl+EOiwIA6vo3AS/uTm5uqQWr/AnuRA78nwrHv7pfyn7t4oYL0V3e6
	 D/+uJHqCbdEyszBSwbltRplYv6hCC2pUvBENDwQx4Cz4ucMK/rYnyw/abNKHMgcneuZKe
	 jd70ezC6Js1puXOqjswUIpZWSKogFAYXN+J1gasTnDWQt/E14M7h4wlLwBdFUny86XqG/
	 sRiryATWcPZCX6O9ysRpSFbZ3CuElK3WjbomKz1swdtlzKni6Y8r7V6c0Y+aaqrtIOigZ
	 yBRB49HnK3vX1k+2QRsw0T454rsQiFN0HjlFX1DWuzCB1RPtg1gDSIxcdr3z0NUfX9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689494;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wfBvj3k/vilWuGhc5JurHFcrXuf0A3bNdTVjmZo/hBE=;
	b=gVoXLeQL5gB9E0xRnoEf0oVSrjBWjbw0HmigNnBtgqMrsKQ2hL40HyBmSEL+zRSWZpVo
	 ucJQDtSS4/XXNoEhX3TV05tFjXfdmxNYSLABUB5AT+N0j5TIT/nkWRko07or9TwgCqCDB
	 tFtoqiZEOYOxOLcXFZwEyvGlYqVIiPEaAIjV/bTscsx7h8Xf+7m6P0L2syXfpY1TZ9HPt
	 Eo/eA3ikqN1abz5qua8a7BHnWquNiTS6jcU2CGeePslLNvL6ockUznKL1qxIGUb3H5Rqk
	 eGOBrR2kXVwhsjXadYG8T6ydMdACuJVz1mKUQU8Nz3Lb2975Wd3PX1vUB39a0cxS9aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HvxqnZl0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DC6606A31D
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 00:24:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HvxqnZl0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84D941F00936;
	Tue,  8 Dec 2026 00:24:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796689494;
	bh=wfBvj3k/vilWuGhc5JurHFcrXuf0A3bNdTVjmZo/hBE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=HvxqnZl0nW68O47tctTkeT2UGXvfc2IAfmxkYYrCmGiz2wWopF//hWtLq3cQDlLzr
	 Te0dBGG4fA37zt4NwWw6NWEqaeMyFV0drNUaMR8ANZrKFFx/FdIsdo/LTjUauEUdJ6
	 BsfIZuzCdqRa6QchoZuEoaCQ8HltV9Ynn8Sj5vaHcQlW4lzgbNm96otsC5jM8zJel6
	 8GBLginjnLjmXD5apVhsNMlunFD+QNga79xh4aOOjXgqeVoMqfeIAVuYIksHNtZQCa
	 aPtz+XXlVwU/L8lF4KzqxNEHc/Ji/1mupq2v1K0sdAnG+jKpYIbj7TjpZ+QkEBmmOw
	 XziAeLnX5eQhw==
Date: Tue, 8 Dec 2026 00:24:49 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Cc: weidongw@illinois.edu, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Joshua Crofts <crofts@kernel.org>, Leonard Crestez <cdleonard@gmail.com>,
 linux-iio@vger.kernel.org, Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: Re: [PATCH v2 0/2] iio: pressure: hp206c: Drop the unofficial ACPI
 ID and use a fixed name
Message-ID: <20261208002449.2a31a0cf@jic23-hlaptop>
In-Reply-To: <20261207-kbug-l2432-v2-0-bc28f39879f9@illinois.edu>
References: <20261207-kbug-l2432-v2-0-bc28f39879f9@illinois.edu>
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

On Mon, 07 Dec 2026 15:15:48 -0600
Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org> wrote:

> Andy pointed out that the ACPI ID HOP206C is not official and that no
> device uses it. Patch 1 drops it, which also removes the ACPI path to
> the NULL dereference that v1 fixed. Patch 2 is the v1 change, now a
> cleanup with a rewritten commit message.
> 
> Changes in v2:
> - New patch 1 drops the ACPI ID, as suggested by Andy.
> - Patch 2: rewrote the commit message and dropped the Fixes tag (Andy).
>   Kept Joshua's Reviewed-by, as the code is unchanged.
> - Rebased from fixes-togreg onto togreg.
> - v1: https://lore.kernel.org/all/20261206-kbug-l2432-v1-1-03fb470bb687@illinois.edu/
> 
> The patches and the changelogs were drafted with AI assistance (Claude
> Code), then reviewed by the submitter.
> 
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=1):
>   drivers/iio/pressure/hp206c.o after each patch; no new warnings.
> - checkpatch.pl --strict: no errors or warnings.
> 
Applied with that line dropped from the patch 1 commit message.

Thanks,

Jonathan
> ---
> Weidong Wang (2):
>       iio: pressure: hp206c: Drop the unofficial ACPI ID
>       iio: pressure: hp206c: Use a fixed name for the IIO device
> 
>  drivers/iio/pressure/hp206c.c | 10 +---------
>  1 file changed, 1 insertion(+), 9 deletions(-)
> ---
> base-commit: fba506008a5b548ad2708bc2765a039cb00a47ab
> change-id: 20261206-kbug-l2432-79a3fb90f45a
> 
> Best regards,
> --  
> Weidong Wang <weidongw@illinois.edu>
> 
> 

