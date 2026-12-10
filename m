Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912385;
	b=WVqeSKvhj+SP1ubKZV1XomBo3Nqc+jm2uDEsczls1NWJQJ7aMrSbXtVsi2Wu6x4+azqQ
	 J6B+nwsLFCShlTve/hX/8dzFlqMFPFFUBGrLELaPYh3QhNLLb8e0jDDxXHk3Qxr8FYSod
	 /jDlhOdx1zW8QNxYnpwroI29uZqorAwxfX5FlAWORyiLrODhfZ/qH8zBdFkn57yhKtBWB
	 kUw4kenPJ/fD0zZ7Z924LpbvKHbXJqEbp8zYlq0QTx3or8VJzF5y0J7+3lPn7uqjazaDl
	 efyO3jLmLg7YbqCqHP4Ijb3rBKVZqPoCAsJwRiMUk5iPQ2xIJemZDYlkt7y/Xp7Or/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912385;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=CuRCvcso8br2TgPGIaaS0CidNrQIKOlWmIzyrA6Hmi0=;
	b=vH8Qy/037aRWPS6KGl1PhZkGBVQ6r71cQhWRDNnV0hfwk28b0eQQ0cB0yVS1TIhO3lTk
	 jIDEeOApvWQONgWT+lmKSV8ilopTbv8qsBtAKdSjN3N+IZXlyJyDpTrNBCbK1jPB4WRem
	 LHi+Z25Tcdv6BjjCeH/1+crGCOL57X5e1ghdHdpl70wQtXj6ho4FmYMW+32SDeWpJnXCT
	 6Ve+2n3AcDYDCVZNO5N+SbWT3jmVdjoGZhVtbjYPhhR6rh6ycNFIO/Urb0625BI9njia9
	 ROGJCVyOVPS4vFX8vbB7Esw+93VKG1l5hybJD3TS6FbUYk5w/FycdvnbXF80PpXd92w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lm8jn+k1;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 876D9606A31D;
	Thu, 10 Dec 2026 14:19:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 876D9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lm8jn+k1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796912384; x=1828448384;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=CuRCvcso8br2TgPGIaaS0CidNrQIKOlWmIzyrA6Hmi0=;
  b=lm8jn+k1FDch+BwvZKaKAk+XRU3EXolGWkDR2xE9JD+gyjniNZxXO4fN
   pipp6xzkaiSNn23uKd+1klfwec48Xt7hv2aqNpGJbkAeWwMjluNKgIobz
   EYyQBqlhZ2Dj1l65YBclBEDR4MrZTFk1VRhN/divH+P/BpLE5yv7itS+6
   k3eh8OAzzqINsvcabja1xvrjCdM7sM1nShG90KWAkEETQHsCwW0tss+E1
   IM9xLU6MRKSBQTlSqwxMJILHDjwr0lcAaDDOlILjyayyHpBqvakW9HbNn
   PEhrNikF2eVOE7Kc9Lz+yzYWTE+OChJ7kNnjwrU399/meUXmAu++N3xJA
   g==;
X-CSE-ConnectionGUID: FpU+vohgSRSrUOHCqAN0xQ==
X-CSE-MsgGUID: qcEi+QmCQm+3hJDo/Hxy6g==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5890181"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5890181"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:19:44 -0800
X-CSE-ConnectionGUID: xYYaIEd5SVWTaVWgYrcAsA==
X-CSE-MsgGUID: +mlBKVrURsqEjFFo2K5dfg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="16199501"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:19:42 -0800
Date: Thu, 10 Dec 2026 16:19:39 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Chi-Wen Weng <cwweng.linux@gmail.com>
Cc: jic23@kernel.org, andy@kernel.org, dlechner@baylibre.com,
	nuno.sa@analog.com, benato.denis96@gmail.com,
	linux-iio@vger.kernel.org, cwweng@nuvoton.com,
	stable@vger.kernel.org
Subject: Re: [PATCH] iio: trigger: Initialize pollfunc IRQ to zero
Message-ID: <axq0-7QHohh3rn4u@ashevche-desk.local>
References: <20261210114936.2437932-1-cwweng.linux@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210114936.2437932-1-cwweng.linux@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 10, 2026 at 07:49:36PM +0800, Chi-Wen Weng wrote:
> 
> The suspend and resume triggering helpers check whether pf->irq
> is positive before operating on the associated IRQ.
> 
> However, iio_alloc_pollfunc() leaves pf->irq uninitialized until
> the pollfunc is first attached to a trigger. Calling these helpers
> before the first attachment may therefore operate on an invalid
> or unrelated IRQ.
> 
> Initialize pf->irq to zero when allocating the pollfunc,
> consistent with the normal detach path.
> 
> Fixes: 2837efdc7cef ("iio: trigger: allow devices to suspend/resume theirs associated trigger")
> Link: https://lore.kernel.org/all/20261129001728.41b338e1@jic23-hlaptop/
> Cc: stable@vger.kernel.org

> 

No blank line in tag block.

> Signed-off-by: Chi-Wen Weng <cwweng@nuvoton.com>

-- 
With Best Regards,
Andy Shevchenko


