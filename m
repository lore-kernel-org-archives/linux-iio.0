Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745683;
	b=zmixVa2pqbenOtgm6UCmiAr0+XKOwMZ5DbQziEZqnOd9eNKKYl6KTOsK/AZ1pmlO6+5a
	 12ldQ7ju8Ad0NZiJJsUwkGJUiOL+2BZH5xHbFDOVmr9PHqckn2g/Vv1TJE1SeVD0h/glc
	 QE6cHdjeE8etiyBefW8lqJSEASDvut7jPRFX0/yKU9V7ksFd6DKjnBRi5AClABCek4EVC
	 fqyq3qm8aLmT0/OxAAApiUlaFO8JXbq7lpFCn5XDRaOhuJRxVeZV5bA7cycC9dc/o3aD+
	 4YXeN4zhCAT4x5pqjwGa5gxxtiR7Z/OXy5H++M6c27twspogeH1DhQmwMdKm/V9VuvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745683;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=TDUbtyIJV/znqpuR7qsRIJ2KgTJhwFMJUqV0jaZ5Zuk=;
	b=b4bXjK6oGTQPW65722CqCMasaZxjAUeTvANo53j2MmxmIw9cVLIwNY0sunizP0DwhfZo
	 erVMPpkVWKfu6iP2BL/sMiCBygjW4laveSI7My3PSoZIMT2dUL7mcNsIanHKvhyeRhiCb
	 iIYd1z9RhfgfyJl/DyDj2tboruGm27W0VXbbpeRqvx3QDw8b9oJLTh9P6UUfNUhUDp1pU
	 TT2XCO8bAn4TJSCehoyOMNuDXNlRMNVcxrv2Fs+U9I1E0gR3Wn+dRiIBpRvWO/KIdI2jR
	 N5Bh5LiTBcRHeVxlDMVi89wNldufaWu+/G+jAuYZPyY+2jQm1pRrqvMlcXZhakIY9JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="J/74BTXE";
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B38E606A32D;
	Tue,  8 Dec 2026 16:01:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B38E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J/74BTXE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796745683; x=1828281683;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=TDUbtyIJV/znqpuR7qsRIJ2KgTJhwFMJUqV0jaZ5Zuk=;
  b=J/74BTXEZaMn6mXx/OYD4n3+OaRBEqznJN9ikLNFx/gxD8u+MBOdlq4x
   pHwLtjVmZJhClPHNR1CQSvbY7N5cFDEzD2I3wgrad0T9DH20bQvpYOQCk
   DYcUEGDbjL//WWkFJNPAF27riA/Zq+kSf3DJ7DLmGJJXi5wZ2qNQ0TcaQ
   ne+k0GOJYbcOKGLDn8KiLeQRVUMTeXVmuxVE5rhsj8W1jW5CMp1XaPUIC
   3KFg5zb48HSMmlKmT12vA7/Vyhyc39DYEShgTNI7oGL9Lj7QmQsOd8PQ3
   fsDYbqHXmsbtGuF5A6iJfaAf0d1XArh2FzzXWkpdrOXSmBvd902unbNX6
   w==;
X-CSE-ConnectionGUID: nibFvjZxQRy9JIPli5Bq4w==
X-CSE-MsgGUID: 2xuT+Y8bRVK9InJ8AccE3Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5695311"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5695311"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 08:01:23 -0800
X-CSE-ConnectionGUID: M1+tZJPHRj2//a9yZcNhAQ==
X-CSE-MsgGUID: 2WDxo7qxRoSVoRltPDVoXg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14803122"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.199])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 08:01:20 -0800
Date: Tue, 8 Dec 2026 18:01:18 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Yu-Ti Kuo <yuti@eastwillow.dev>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Stefan =?iso-8859-1?Q?Br=FCns?= <stefan.bruens@rwth-aachen.de>,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: Re: [PATCH v3 1/2] iio: adc: ina2xx: Fix 32-bit overflow in delay
Message-ID: <axgpzp9dOUOqGPoD@ashevche-desk.local>
References: <20261208143119.679788-1-yuti@eastwillow.dev>
 <20261208143119.679788-2-yuti@eastwillow.dev>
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
In-Reply-To: <20261208143119.679788-2-yuti@eastwillow.dev>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 08, 2026 at 10:31:16PM +0800, Yu-Ti Kuo wrote:
> In ina2xx_capture_thread(), 1000 * sampling_us can overflow a 32-bit
> signed int, e.g. on INA226 with 1100 us shunt and 1100 us bus
> conversion times at 1024x averaging (sampling_us = 2,252,800).
> 
> Passing the overflowed result to timespec64_add_ns() sign-extends it
> to u64, stalling usleep_range() and hanging kthread_stop().

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


