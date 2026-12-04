Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796403111;
	b=SGV/XrPHUlCNSjn7MbH6B+R/lmzxU+viM9E1u9FKZU3pi3w/qKcZ56MYxih5OW//37xQ
	 DISCqEAEbEsYf6ZavCHup/OQ+6dIcn8b3JKgaznH6Cl8vQpvKyAnwAeVr0xLq7IIO2kA7
	 ck5tlo8bAUmGhpzT6MrqNHfuaU2p9PBLgcewphsdF1pL9QmITnvmUPHBnf27CEBFStgOi
	 sXLzJ9xqd99UPBX/a2B9Pgpj3hreeEqjEA/9CPgCqu67+43glwZI0vyFhgjSaYHfFZmQa
	 D9RIsJs5KpqI7JldLSSuQruTPGAX/dEkUvdoU+ORCEnyUnVymdrIgHkyYQcvui6FsYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403111;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=DDMrQ+0G8cG2xOmskurrD25azKjTpz8C4laGgVytoYM=;
	b=0KnLACEskxT2ht4F8tlpURs+RQy9w84T93Q6NFAo2UY+etUS9exiZ1a4NYog6PhKxvX5
	 9ftSWWHYCnRWpnFV8RvWqOX0dgLl6OZbzzuQzYuJe6zINzI2DsBzC/BAClcAtDpqZThqQ
	 5ZayfDgw6pbvesSKgJwGgdiuUA/Bbazr1jYlBcZCyS7nfqUjb2YMbajfzEffQh1jaJRKU
	 lxw8DG+K7MUQNOasemEAWJeQ1/N7/EVgD4XF0GS4oyYXDR+UcJr/T+tyrXl8npikzfP4Y
	 zVcvSkp46qaXLRDMoEPtO/teWrLg6CYsJOP8TqJT0ISQSfvQ4znvE8YAyVkDAb+LbIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VAG8rZrC;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B41C606A322
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 16:51:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B41C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VAG8rZrC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796403111; x=1827939111;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=DDMrQ+0G8cG2xOmskurrD25azKjTpz8C4laGgVytoYM=;
  b=VAG8rZrCFjrb19oOwXnFr0OysJ1TUt5EBE1dQz2qDbfVsiHZ4FQ84xZI
   fw73r8+H7pvA7mO7jLPu9k6S1mvln0Xg1Q/KxAty0OVCn14+Q6g9Jmjqr
   lAXhJU7FRIzqG8y807L0G3cZsPvpKTMlLaSlsiPaER7e5rowB3DpAy4Us
   PA9UwqToDslK/jSgfEhuOmD4LMGsA5nxuO+MuLAcgts22QQ1PLIn8XI9x
   jmGi7dhgRKLFNebEAkcqCA03GyEa/2Lv+g1lJwVdRITbXAko7LfEHpcN/
   3Y4U7iuvDVcvNgg+GPfwiDW5GiALcTN3LQUZwG12m6TOBb/cdJv8H0N/h
   g==;
X-CSE-ConnectionGUID: 5zAIN8OASRCtep8LQWeHYg==
X-CSE-MsgGUID: LjSfpL98RHKBMhj393S4/g==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5408376"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5408376"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 08:51:50 -0800
X-CSE-ConnectionGUID: +LCIB55ORkCMlVn3UufSGA==
X-CSE-MsgGUID: 1hALgxnbRKK+ifipcXi/VA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14698013"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 08:51:48 -0800
Date: Fri, 4 Dec 2026 18:51:45 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Jakkapong Saksrisuwan <me@jakkapong.dev>
Cc: linux-iio@vger.kernel.org, jic23@kernel.org, dlechner@baylibre.com,
	nuno.sa@analog.com, andy@kernel.org, kapoorarnav43@gmail.com,
	gizero@gmail.com
Subject: Re: [PATCH v2] iio: adc: mcp320x: Fix scale of the MCP3301
Message-ID: <axLvoWy4n5aaaZZR@ashevche-desk.local>
References: <20261204014023.19018-1-me@jakkapong.dev>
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
In-Reply-To: <20261204014023.19018-1-me@jakkapong.dev>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 08:40:23AM +0700, Jakkapong Saksrisuwan wrote:
> mcp320x_read_raw() reports the scale as Vref / 2^resolution: it returns
> Vref in mV and chip_info->resolution as an IIO_VAL_FRACTIONAL_LOG2 pair,
> and the IIO core shifts right by the resolution.
> 
> The sign bit of the MCP3301 should not be counted toward resolution, so
> set it to 12.

Looks perfect now, thanks!

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


