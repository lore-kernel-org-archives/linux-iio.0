Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796468561;
	b=xZcLpMv+NPV1bokLKFlpBhk0xkezh2jXU3sprvyzHfgAUEpBeGvA3P/6W1Yghaj/ktJH
	 wFiwI0LVtKplal4y8LGNaK5gUxOOq98fxpK1VL0fB38X/L6SBNQh03uDt5GZ0zU0Pg8cq
	 OYbHzwVc+5HOYlx9VjALxgCM2WLhYD0XADOhhpz6fU8SnP/OyPa3tiWTWeq4JVBjDKad/
	 JPZ6DlCd4sNFLkwQs0DHfgt3UAqpMpsABvGGtSgtNDmKLT6JVH/uszIc0z8RV+5oDbkiY
	 WH/WuQzLNav/ZO2eqrqCb6ZCvn3NKe6a+YhX02Ro0hQD4VEshoV5RGKB0zCKVVRzkGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468561;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=l+qwoDrAr4PWvzbaGESa1yo1XmUYjhs9zGRHzAiIyzQ=;
	b=1pZawtoK9lwQYN3qGvn0n6UBZ6lFyjwd12SAuM6haqDZAwm5xZhovjXSmU/d0sGu0iAU
	 PIUuzoyySreMKWubPpQc/fHM3YNPZDw1okCLAj3mxq1pkDz6WeaYDlbytCInubcygPtLS
	 nwZdBkfBfoPM9m78ZT4Br0xXWtX/y68NRgq7cNg3nuSkhC9yR6feORg+WEvLnFCrx6yhi
	 RMonA1I36nzwAZ1lD8zEtkWGSggh/VE9+jaoJvEpkjZj9FOytjjt17wrPZaMfgRfsU/pr
	 K/39re+zyuuAfq46Te97n+391Cs9y8CsTS61rxxfWp2ikwBXxf3DYBdC0P9AMAoRKJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QsePV5vg;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4B26606A322;
	Sat,  5 Dec 2026 11:02:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4B26606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QsePV5vg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796468561; x=1828004561;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=5d+veNBM4j7gAuk01erjFm1X1Qy2ImXFs6rZKrNGFYM=;
  b=QsePV5vggthX+riFE95vBjsmC/r7AjJd2u8zZRXm7OZL6ArrxbldqYMJ
   Cw3FTbZIbLcyfXam8X7sWwyiL1Hp4lGEMXu2ecU0j7cWtcqARgKF3yXJ4
   2waP/HJLCiF2gIoleTiR2yfzbhsjhfqqbsdHSGwccXF4Y3/pnn0FP57Zi
   QQhvr+RQbfrialWAT5LDkyNgeRfa2YA5fsX6Pd589vV6Bhu2nhnVafvlp
   9GNx9yu4hXXk8Xh4ydj9TFxqOMGaXB3eCW6Kur4d78kAv14qaumRVBg8j
   9zFZmr1pcPIsbNJTn+AmatJJRaMajVgOM3dQlGWkkBlEsjf0tMv+wKtV/
   g==;
X-CSE-ConnectionGUID: x+hUO/6OSzSSiPaGQgQFhg==
X-CSE-MsgGUID: C3fDkxPLQwSEPWgDL49DSw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="27176"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="27176"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 03:02:40 -0800
X-CSE-ConnectionGUID: NHsnRNZ0T8qCPd8O9W5mUQ==
X-CSE-MsgGUID: c6H9OQwPTh6CC2tT+DCT/Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5750548"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.126])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 03:02:37 -0800
Date: Sat, 5 Dec 2026 13:02:34 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>,
	linux-iio@vger.kernel.org, David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>,
	Prasanna Kumar T S M <ptsm@linux.microsoft.com>,
	linux-kernel@vger.kernel.org, git@amd.com, amitrkcian2002@gmail.com
Subject: Re: [PATCH v2 0/3] iio: adc: versal-sysmon: Fix interrupt teardown
 and hysteresis, update maintainers
Message-ID: <axPvSvSnpEBBfPyr@ashevche-desk.local>
References: <20261130101937.1022383-1-amit.kumar-mahapatra@amd.com>
 <20261205010519.3ebe3627@jic23-hlaptop>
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
In-Reply-To: <20261205010519.3ebe3627@jic23-hlaptop>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 05, 2026 at 01:05:32AM +0000, Jonathan Cameron wrote:
> On Mon, 30 Nov 2026 15:49:34 +0530
> Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com> wrote:
> 
> > This patch series:
> > - Fixes a race between the interrupt teardown and the interrupt handler
> > - Validates the temperature hysteresis written by userspace and read
> >   from hardware at probe
> > - Updates the Versal SysMon maintainers: removes Salih Erim, who is no
> >   longer with AMD, and adds myself
> 
> The fixes branch of iio is more or less closed given where we are the
> cycle and approaching holiday season.
> 
> As such I've queued this on testing branch of iio.git for the next
> merge windows + marked for stable so it gets backported after that.

A bit of offtopic here, but for a couple of weeks I see no changes in Linux
Next with regard to IIO subsystem. Have you forgotten to push the respective
branch(es)?

-- 
With Best Regards,
Andy Shevchenko


