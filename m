Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762381;
	b=GBkvcpNxNyADkces87bRadJzQJLra59C/dqI3kot9ZVJey3D7kIl68tVDabpurhcj0Ix
	 onOgVEhaVld+knQZ73hykktoZ+2i6ammOdBauYUB6Mrn1dNaZgo4iOmrGsJiuDKHAm4L9
	 /4l/BTx8m/GQC1gQCeO/FoBjrl2KvLk3ffh+NUQnF1tJMS0G+PP6aZjL3BzLoGsJksn/U
	 P9tbWs8AgBF/ywOlkf2Ob6v22p6/vHtGAFhR6ufwVqNsYUQ6awjrTWJ9dg5TF1LCBm0WQ
	 g1K+NEZBd053n0rFcc1OWberNpF14rlc8VZBwxrCreFdd3EJtDCj1mMPAfsxRip2u1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762381;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=WzQXXtt76AVu7psmHLMdmQ/wcvrgTS11imQmfRrMVVc=;
	b=iTWQRh2kwAv19i3OZCRvt85uHdV3PNp7qFyq1ptfPooDp02BT6I74CC2+LQnEJWWAYWI
	 R1Bo6JSVRQWDs0YXIzxzAIA6OxZhDxiExDVoSfeAzEXy6sXXReqvzRkeFvec90Im3XmHz
	 Dbbh0O5OA4mfXZCCUBi62sKU0DJJaHtg3TUXjm89xV71YkHmBN+F/a8B9byAmSy6Dn4CV
	 c50y4PY0OsI9ATR3fgFG5w0WRhYCZdtRViUpsNHC2Ft2wVz8Wr6RoNYgzA8AhpN42KQzi
	 VFAaFlWuQKhjU2DQeJE2CKkhxfm8BQQ0dbeh+xMAuFKVyBdD0JB9lLswvEi4Yu1tKTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KF3DeP05;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13DB6606A31A;
	Sun, 20 Dec 2026 10:26:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13DB6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KF3DeP05
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797762381; x=1829298381;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=WzQXXtt76AVu7psmHLMdmQ/wcvrgTS11imQmfRrMVVc=;
  b=KF3DeP05CTx0WTmF7ouo3jf2qDL/sz0bwi8oZCjWdM3r5u3OVCruDJsD
   Ld0zJq49s35SM1DOzOj/s6ce6uaORG663HfcbOde0xgc5nFcvrBAsxomh
   +lPz920BUx8LbMayvZXIwSqRewWnbf2nK7LoZ93S5eeW8+DlxGHoMCG6f
   mRe5oGfWwwRFsDfzthDJiPp6fWE2eReDPsCxteyZIFvjQ01ktWNQZhuWZ
   PB4f8/K8tkzyQIX2re5Uo1vfrg9PK6wIRwQK4e7+mE/pC9+a8ZwrUXNl5
   4H/837epQRWoFoUDD7g16OA1A7UCQg9IXMaXYt362TRU5rwop3foPA7JG
   A==;
X-CSE-ConnectionGUID: RhVfOATYRmeXx7MQdQvjwQ==
X-CSE-MsgGUID: hDACH2rNQTGWBlFoXQpdbg==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6872133"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6872133"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 02:26:21 -0800
X-CSE-ConnectionGUID: 1/ZM3cUlTu+4yYBc1wWKIA==
X-CSE-MsgGUID: 7eLsCyZ7R6a3gbqijuBbmw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18574169"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.48])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 02:26:18 -0800
Date: Sun, 20 Dec 2026 12:26:14 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Jakkapong Saksrisuwan <me@jakkapong.dev>
Cc: linux-iio@vger.kernel.org, jic23@kernel.org, andy@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v3 3/3] iio: adc: mcp320x: Add support for MCP3302 and
 MCP3304
Message-ID: <ayetRrjCN03n7Jdk@ashevche-desk.local>
References: <20261219095752.9193-1-me@jakkapong.dev>
 <20261219095752.9193-4-me@jakkapong.dev>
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
In-Reply-To: <20261219095752.9193-4-me@jakkapong.dev>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 19, 2026 at 04:57:52PM +0700, Jakkapong Saksrisuwan wrote:
> The MCP3302 and MCP3304 are 13-bit (12 data bits plus sign) differential
> ADCs with 4 and 8 input channels. They take the same command bits as the
> MCP3204 and MCP3208, but return two's complement data.
> 
> The sign bit is not counted toward resolution, which is set to 12.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

...

>  		*val = sign_extend32((adc->rx_buf[0] & 0x1f) << 8
>  				    | adc->rx_buf[1], 12);

In a separate patch probably also good to convert this kind of accessors to use
get_unaligned_*() and if required put_unaligned_*().

>  		return 0;
> +	case mcp3302:
> +	case mcp3304:
> +		*val = sign_extend32(get_unaligned_be16(adc->rx_buf) >> 3, 12);
> +		return 0;

-- 
With Best Regards,
Andy Shevchenko


