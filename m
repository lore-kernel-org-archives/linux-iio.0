Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797630679;
	b=X/OrIyyA32EM5iwtiJ/J1BLG+7XnCWhx0H3DpcwByZVGrJIRtvsenr9QV/hMHymaJm3Q
	 VQKPeIstlpdaeWZ5Hfmp8e4wp/lG88RxEi1qhsRzRJOxj9rcuCcEkbvmPoiVyjyMPGw0J
	 J/KSR5dkmrTmiIDSkKuhBhiPQuRtn3y5B5Egb6AKWe200xNBPXDK9lMyCsU9ADQGXdcHJ
	 aU5a1yGautaNDM8hxn/TkxMit1/OJfsP+3CqjtMwPjVOn0pDFQT+jPyIlW6K1dWYPx0MQ
	 aSJyGnikdNZGbLYsjxNQ8dFs3cSeTq34sphXz0rEqfwXG6MmgK3A/8KvaMkirXifnEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630679;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=LfANcb8c6K/Ul41yu3X1CIIhQ4aNhFLOgjs9s12SEmE=;
	b=oU2LVZ9RXl8XVopmk36FA/Q5I98F12Fb2NLRbR229HqV6c9Z3uu8Q8tdDsbGTW054S1w
	 Mi8qBZgy0weEpG6SfqcTS3IYficJdGywXXeBHPyjiWnrn5RHRYpxNtHZroUFFMIQpuBub
	 52U8PJs/SV4vxmggQjgW/ayTURzfbv8YAizzaH8A77IZgyX3AJjOEykH4FCD3ZMrgSVkW
	 vZQDqXz5e0DNMi0OBJqNSkk4ELlHasdE+5bdF4xpoxTgCjWqORMf0YxBvaxMTIDU/0BOX
	 cpxAsIck78rECspdaR3SzgDimnDUKra0C+bhEacC/W1mdu+ry/7Oh8Ud8rh77sJlLSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ke4+hJnx;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01FB3606A333;
	Fri, 18 Dec 2026 21:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01FB3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ke4+hJnx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797630679; x=1829166679;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=LfANcb8c6K/Ul41yu3X1CIIhQ4aNhFLOgjs9s12SEmE=;
  b=ke4+hJnx9sTF8CsAcwHys+QbLAkHLovhnpCzoX9p0wrUrBrESEWWpUUc
   5u+lLPY0qOvX7Yw3ngH3mLVx5ue6LUHR5Is/2dECwEBfaNsCcL9cPugd5
   ylxkAHOZFepTiGynzQJ0BdCFj7NONT0+WsWwCbgqIctQi+1pL6GEDe64o
   I5/m3Xn/dUp7nhDN4Hri/7E0MOxh6bBsXtLhcgr1nuY3nIjyDyNNewBlV
   hf7HoG7RhktGx+JHeGiOblTg+bKV5Y/QkY4EjwmrR+inCnM7bhWGielhx
   ouulGHLE6LkLNoEE/9xgCCSv0kG3DsiBqwSIFKw/PFvvA+OwVD7hW755/
   w==;
X-CSE-ConnectionGUID: cXP+Zui2QeS9du9a7+jiOg==
X-CSE-MsgGUID: R0GIg5rGSNWaby/39bkITA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6686129"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6686129"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:51:18 -0800
X-CSE-ConnectionGUID: ZBamRjI5QLiIXk+Zl73ilA==
X-CSE-MsgGUID: ua2nXsJPSA+k06OMXdNu7g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18214707"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.193])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:51:13 -0800
Date: Fri, 18 Dec 2026 23:51:10 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Janani Sunil <janani.sunil@analog.com>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ana-Maria Cusco <ana-maria.cusco@analog.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux@analog.com, devicetree@vger.kernel.org,
	Janani Sunil <jananisunil.dev@gmail.com>
Subject: Re: [PATCH v3 19/21] iio: adc: ad4170-4: List supported devices in
 Kconfig
Message-ID: <ayWqzhfRVo7zRFFK@ashevche-desk.local>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
 <20261218-ad419x-release-v3-19-8c0cc98464b5@analog.com>
 <ayWqQQwZUn05HbgQ@ashevche-desk.local>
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
In-Reply-To: <ayWqQQwZUn05HbgQ@ashevche-desk.local>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 18, 2026 at 11:48:56PM +0200, Andy Shevchenko wrote:
> On Fri, Dec 18, 2026 at 04:10:39PM +0100, Janani Sunil wrote:

...

> Shouldn't Kconfig be updated immediately when support is added?

Ah, it's already in tree.

-- 
With Best Regards,
Andy Shevchenko


