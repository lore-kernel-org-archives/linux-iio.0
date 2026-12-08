Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719917;
	b=yBsDWlKnxyP4zHrCWs2jMS1Rlz2YorOM4zNbr1IoiAmgqVpyRGKgMIsCVgJliHfsBIu2
	 B69ZXcRuy7LN2VCotT6n5d/WvaBTrhmuxnXWzYwoad+hGK4zO/GkA5Y0OrhiIk6y8WyoQ
	 2pA3j5JYBJV6ngiw6Wme4y/oHYnJMtvUEc8njHb96+pPzhCL0D+tAh0uwCU9wv/aIVT5S
	 6Hc9Rwe1pyenLqWr+pPesC3ccyGS0i7/Z03ZZAZzFBIpCdSP1vVotLvSqB6gsDesWQrL0
	 hjXwUf4UnIbvmpV5i7dF42Ec0WFz089uBD5rKSR8cW3D23Cboc99ixNuIbrcOmPcJZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719917;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=naWLaqt2wm3zhXTBVK9uhA+cV02vafiPGjIyYpr29Ks=;
	b=eqCsNCvkjQcwWduv1M3BML3heMGvGM8FnzqogHYhJNH0iULzoju4AtZ1X9H2EYVrrCLj
	 F5i2RR2YkHPnkKRlBPgmcgviSiXnSqkXepLVA/qSK5PGdq2iYPtiZyzmtHKIhBqEfaTpB
	 +OxFnBbFGLWG1FxS7zaeWXIjmAkGbY2Hx/sWxN5Nj/nbI3raa0Z7o9CiRwCObcKag+dtc
	 XA3w1bUr05S2zna8QbucMGZdc4+V7t/lda8XLgg15ALV98G/HKmBDU6kPueEkstUdBJ+s
	 ZSayK3bmRfcdMW4fnppexf0n4AhAr5S++d3ucv/1GQndUSTXZJ6p/C1gSSOFLcEWb5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kWQNMSNv;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F4D6606A32D;
	Tue,  8 Dec 2026 08:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F4D6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kWQNMSNv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796719917; x=1828255917;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=naWLaqt2wm3zhXTBVK9uhA+cV02vafiPGjIyYpr29Ks=;
  b=kWQNMSNvNco5m6/lEhxA2tCaBG0EEklR61gyTEIW6rZ/0o4Ne5QjegCr
   MgfGmFBrwRe6q9w9PyR/mkJkH53fAvd046/URvWfZstnRfZl28gDPeFqZ
   4lAsEo6naFpS7pRYsPvIMdSNGpJ0CE9UWs9OGe7VcyxTh6fbRqzqNKYMF
   a+nO1abETRwtHGCDMSzPTDNOKYb9fUmIgdedG2YFbED6qj8H3dEZjnLqE
   axnH128gB5OhDhWYxFA/nIZfg8ch5vQHAE5arH8tMElhFsTmXjOy7p66R
   PvBOCh6Fk71dCWOC0VAc+lmrQhloB6P+HaSs2IpNT3zeyoWabFHJmepnT
   Q==;
X-CSE-ConnectionGUID: HbgxPUVJT+K6afu5m4fy5w==
X-CSE-MsgGUID: shi/NIHCTaKyamovcrlAhg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5567809"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5567809"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:51:56 -0800
X-CSE-ConnectionGUID: OwnGb63lTAqLBusRePbhJQ==
X-CSE-MsgGUID: GHL90qdDSfShUSeR6slYWQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14967109"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.95])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:51:54 -0800
Date: Tue, 8 Dec 2026 10:51:51 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Jakkapong Saksrisuwan <me@jakkapong.dev>
Cc: linux-iio@vger.kernel.org, jic23@kernel.org, andy@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 3/3] iio: adc: mcp320x: Add support for MCP3302 and
 MCP3304
Message-ID: <axfFJ170ETZ654GI@ashevche-desk.local>
References: <20261208040902.66513-1-me@jakkapong.dev>
 <20261208040902.66513-4-me@jakkapong.dev>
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
In-Reply-To: <20261208040902.66513-4-me@jakkapong.dev>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 08, 2026 at 11:09:02AM +0700, Jakkapong Saksrisuwan wrote:
> The MCP3302 and MCP3304 are 13-bit (12 data bits plus sign) differential
> ADCs with 4 and 8 input channels. They take the same command bits as the
> MCP3204 and MCP3208, but return two's complement data.
> 
> The sign bit is not counted toward resolution, which is set to 12.

-- 
With Best Regards,
Andy Shevchenko


