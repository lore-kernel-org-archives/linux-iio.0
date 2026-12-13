Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797169194;
	b=bEciiBzuePpyQOPUh9So2QeT0QcYWEczDa1edIN+/miXjxEToz+mPKvgeSVZEkJ0PjFw
	 5rBoJkgGc5QERFT+zp5uEIpVTtMSFnVZ+tGktTBmECDpWyYZDSN0yApTa+C3qIEmtmCAf
	 RAFnaADCr2u95iKGMFd5vBEEpaGQquuro/7YH7ugA/EXRoZZNoo0b4CaeveqB5aH/pUg+
	 q3S/IsPah84UVUPz0sDz5IjNMjaz+9N8NlgT/WEnMFf7XNtBw3iKckHdSU288Mfu/g9er
	 GS5QsFwcdK9QXa5uue+UkIBd5cJvbIIqBXlPixqdBzZMjw77gNbS+cQgmtDD4AGUmtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797169194;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=kOMmsTKQ2sws2ZC5UscKKS17uag3bJJtr7vETOdts8Y=;
	b=rCgQ9Vx8m77pEGdsieMpX+G7yFPlEal8iQCG2vM3eBTboCNONN3gozV3Itr74bAIwAwb
	 Hnb6QxNBjmYX7OtvC19OejM7eeabaZiEOSS8GE7eegw3DtFD6Rk6oU2KufCTZfwEX8peW
	 RfvG6a/4TYI0wPJppm3l2ml3XL1GpbSCJ++vftmi4Kne+5pvg//cQCV85VSPn4FbJwrTW
	 iIl5UC66WAPQ8DLMDlA/UKpZz6PqdD9avyJ2Okcg3XofPntrICKKbJxwdjy3NCV4+CovK
	 /oktTgar60DAs6kcklmCpro95/i/qGPYmNNpI3pchfuAK6prTYF4AjiJLT8GXmTArsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gf99b3Yr;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61DAF606A329;
	Sun, 13 Dec 2026 13:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61DAF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gf99b3Yr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797169194; x=1828705194;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=kOMmsTKQ2sws2ZC5UscKKS17uag3bJJtr7vETOdts8Y=;
  b=gf99b3Yr8AF+onVgg9cT+Bh8Kge4jydVRATZpEPFaH2FiPYcgOhTd9el
   jvmtOPOZGpwWF7H5H3hey6oTXgpuZgdvpn6bNuRpIvBWQTgUqy2jTeaaj
   qIDj911N8ayySbcog2+/GgS6UAkrBYLAFFdaVp/zDVHjUmvvAziCuvHsD
   LuyCh/cS20MWlcNuTpIZ4vwxX6Ir8QZ0VZtrjW3ruZ1ILEDzpfRnBnamn
   1HUrD7l/kXIHZL5uL3AewLEpRHpQQmOM3DSjLLXbPAvFdfAO3v4iSv3WM
   aJQ9z+en2tSz9lgWjEaMlPdGORB+4NtlWV31q6cgBCmt8cF5UJstnIFhy
   Q==;
X-CSE-ConnectionGUID: DpVD3ufBRNSHqJYz+Ee8Qw==
X-CSE-MsgGUID: 61WAtPKNQH6TC+Unt9RgRA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6099528"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6099528"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 05:39:53 -0800
X-CSE-ConnectionGUID: ph5pa1vDTmaUPp7j4CJnPA==
X-CSE-MsgGUID: 0GOgra7LRquK+O0FxDbRpg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16566008"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.96])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 05:39:51 -0800
Date: Sun, 13 Dec 2026 15:39:48 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Arnav Kapoor <kapoorarnav43@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Ivan Mikhaylov <fr0st61te@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] iio: proximity: vcnl3020: reject invalid threshold
 values
Message-ID: <ax6gJIY6ZLWr54Ts@ashevche-desk.local>
References: <20261213002750.224928-1-kapoorarnav43@gmail.com>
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
In-Reply-To: <20261213002750.224928-1-kapoorarnav43@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 13, 2026 at 05:57:47AM +0530, Arnav Kapoor wrote:
> vcnl3020_write_event() passes the threshold straight to cpu_to_be16(),
> which keeps only the low 16 bits. Writing 65536 sets the threshold to
> 0, 70000 sets it to 4464 and -1 sets it to 65535, and the write still
> succeeds. The truncation is the same on 32-bit and 64-bit.
> 
> It also ignores val2, so a fractional write such as 100.5 is stored as
> 100 and -0.5 is taken as 0, although the threshold is read back as an
> integer.
> 
> Return -EINVAL for values outside the 16-bit range of the threshold
> registers and for fractional values.

...

>  #include <linux/delay.h>
>  #include <linux/regmap.h>
>  #include <linux/interrupt.h>
> +#include <linux/limits.h>

Even if the headers are a mess, try to put in order to some extent rather than
adding more chaos. Exempli gratia in the above case (and visible context) the
new header should definitely go before regmap.h to make the longest ordered
chain (even if it sparse).

-- 
With Best Regards,
Andy Shevchenko


