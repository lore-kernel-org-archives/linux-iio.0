Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796396396;
	b=Bxxy6e4URuzWfF+SjOrniwtNE8f2mon3ssoVXRYioTGNOwzJIFvung1QuqioCfoZjFN8
	 jmibuE567D8Pkd1iwPEtftIz9ooGkvYZQqMkqggO1ik3afVxZPXRwbawdfMEYQNOxm4YC
	 +ASrWj+tAOTQeEPLbiveSEWC6pbDZtjrGZSr7peQrWYK5FDnjQ9lMSIlr4gIwjBeqyHfD
	 NZ/on0tLtU9Ts/tX9bmEy4zePadhh9L2puwcPxvs8YQf10n+7KOXISOg9HyfCrvKLFbHJ
	 afzWwj5+ysGKzdP6j+mQ97gnBZmcGqtKR5tRSE/LxVHnoZpeHipzo25+jB4R1zyJy2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796396396;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=QncOZjq491+dMuRW65+AanUd5+Gl/nHB/6/rHDM4kLU=;
	b=oH5DRiitTRsDsWhN1loqlIp6x+FRfkyytlGhpicNskbfTH9KflYzQGyREq7cqjDpUoSK
	 eI+RGu8rVZm109H7GgCzr64kIsaMmaBlOxIDDrA/qZC3K/5pmb4jxTOtXLINUHL2vve96
	 7ophFsDfHGo10ERfS8BLa0bogZsamSzSwvq+WRVhmdzAifZPt7Kht2+Bim8/c09BM9g3C
	 vKZ0y2XPQt4rwm7r1fJWgcLMBSV1tz4UzCl4qo1MHqIzmtwfKNokIeQEuUlPPyFejnS+I
	 97r3wwcBmi32qz/28RUHhJuY4Oe1ckYWoZZ5JulyTSDTtWv2dVUKr1lFfT/pp84Tj/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N90W0HFk;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57211606A681;
	Fri,  4 Dec 2026 14:59:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57211606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N90W0HFk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796396394; x=1827932394;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=QncOZjq491+dMuRW65+AanUd5+Gl/nHB/6/rHDM4kLU=;
  b=N90W0HFk8HmkhCEHR5tEds3nzOrBb2CGayBDFMf2DRxAVELy2DUvi+/0
   +7ltEo4DsTXi53sZl/mexZZwuDyg5mn3kXHE9YNtwoSXXXHm9IJq7TPn2
   50sQjnzoEDrK5QjX2Ip8yj9cl9iiWXhuruP5nPMuZi7QL/s9GYo79No8e
   j0LAZoMrN5Fm/BXMUsu1VWHBcfhqCXR9ySwrNBLOH37hSngDBZsIqdTnc
   tQmBYFCuozlZUGWqWrX+z6Mn2ACUlZbHUG7WbBwmgs8TfGa/8J7vQ6Cgu
   mHSNk3tkwPSvR+1tTpqf+Vr0kfFQDfB7oRnLNbvS20ugtZPSfhNT1kDvU
   w==;
X-CSE-ConnectionGUID: Wc1fN7ZGSCyJvGGWRL7pZQ==
X-CSE-MsgGUID: kqxzDXA8RoaGirZcE/uv+Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5358851"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5358851"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 06:59:53 -0800
X-CSE-ConnectionGUID: uHHEMtZmT6K9jpbF921WRA==
X-CSE-MsgGUID: R0T2LDboQoelmnt4uKwE4Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14573293"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 06:59:50 -0800
Date: Fri, 4 Dec 2026 16:59:47 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Joshua Crofts <crofts@kernel.org>
Cc: Jakkapong Saksrisuwan <me@jakkapong.dev>, linux-iio@vger.kernel.org,
	jic23@kernel.org, andy@kernel.org, dlechner@baylibre.com,
	nuno.sa@analog.com, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 2/2] iio: adc: mcp320x: Add support for MCP3302 and
 MCP3304
Message-ID: <axLVYxweUhqLsjrb@ashevche-desk.local>
References: <20261204110214.40106-1-me@jakkapong.dev>
 <20261204110214.40106-2-me@jakkapong.dev>
 <axKwUeYAWOxVldNc@ashevche-desk.local>
 <20dcb6ea-c444-498e-afe7-29f35bfafde4@kernel.org>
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
In-Reply-To: <20dcb6ea-c444-498e-afe7-29f35bfafde4@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 02:26:32PM +0100, Joshua Crofts wrote:
> On 04-Dec-26 13:21, Andy Shevchenko wrote:
> > On Fri, Dec 04, 2026 at 06:02:14PM +0700, Jakkapong Saksrisuwan wrote:
> >> The MCP3302 and MCP3304 are 13-bit output ADCs with pseudo-differential
> >> inputs. They share the command frame and channel layout of the MCP3204
> >> and MCP3208. The sign bit is not counted toward resolution, which is
> >> set to 12.
> > 
> > Did I miss the cover letter?
> > Always when there are 2+ patches in a series, provide a cover letter.
> 
> Side note, I once suggested this to a person and a certain senior maintainer
> pushed back, saying I was overcomplicating things :)

He-he. I have a script [1] that creates cover letter by default for 2+ patches.
`b4` IIRC also does the same.

[1]: https://github.com/andy-shev/home-bin-tools/blob/master/ge2maintainer.sh

-- 
With Best Regards,
Andy Shevchenko


