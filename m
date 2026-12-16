Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422764;
	b=PnXZSSOhKwKEPCWcKA0NjuhGGY4ZQi76nDBSYVGObTxJ0WVmPYSt/oIOwSd/PTEOjAM5
	 ZRTTG4GmEzWxvXtGOMQrCB+nb2Hp3FndRCXrBSdoKBh5RUFVhJOOKyMmiHRnXNF4YtuYR
	 Hd8BK7eEHjQKCPoh0y27gLzBx7MMiZsoj7LVbZ3KqStMk7hKrHhFhZ31X1gM1WaR4OwAL
	 STDgRRBWBN7PTgUgX4ypcR65rWsazfJ5UbUdL4uJ0Gg6Wi9TsR+4/QmzQ8fGfy9wlWzbB
	 f01OoxFAQh/Sl/DOEnFk42flQShw0gHCZ5xkQ73pkWNfz0IkvIn8KagzcqDKNi7z2nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422764;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=KsuGSoLUA8mDB7cjZ9Gupy8Jk9TgwtnCa7udtWjb6j4=;
	b=KSafjwpPahXiYz8nsIVtJbtxBjAI06Anuduhe2xftkqhpPazBQuHrpR/Q9A3RxuveKmk
	 f5i2NERORghmXEAwnPtHYV3bzFegmkQB8RIZNJBKwydq+l1zQU/SHW+ronuQcoB84KhMP
	 ulkhAPbT2Ge0DiATOQdxyitYDEpkRn/3WsVzoCKDnPIbv1C/qAP0SEUTCkJY1FUZU6mzu
	 MjPnHHLk2aObMbGJiDXRxsc1Xym7BuKaG7S7pIRY/6479rADB4ODYPqFmJKTpGshVqDOr
	 Mfn9OmFTu+NzqR3QhymdHO2i4LPZ/euulG7RP6cmdz+8Jp4NhB1k3m3PxsdVXzsrkKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FZgZiqdZ;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2570F606A31D;
	Wed, 16 Dec 2026 12:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2570F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FZgZiqdZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797422764; x=1828958764;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=KsuGSoLUA8mDB7cjZ9Gupy8Jk9TgwtnCa7udtWjb6j4=;
  b=FZgZiqdZ0UYK8424o93+MmQvYks+BErDy1Fkf9w4EGL3ZdMA/JI+PvIR
   Ln6n74QnHFPJOXYffNyELnWyaW2s6pa025zm0GkggEvjtBIgmgDB8BDke
   44i7TKEgvSZY7lYZg/6TLcHEv3N1YanjlgitodA53pKftS1A0l93fGrfG
   Vl0Oq/PPKqxUXZ5QsX8lxlBD9kmizONIXNsqeIXn39o3Ex2QgJdnfjvoa
   RrHxsGz7ruSAeqbGqmyhqfIr7zuHWG7oDLHpCT6u+rMFfwXn9Q1na+UnA
   bbg3DO84c+CudAznXgm++P4UTaypmV5I7DSIUSViewmM+HaQlkqL/pCA8
   w==;
X-CSE-ConnectionGUID: F7h41vk6Q5KYc0+AsOxCPA==
X-CSE-MsgGUID: HrHw2V3lT4e7Cg+bv5fugw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6529248"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6529248"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 04:06:03 -0800
X-CSE-ConnectionGUID: POALG7BtStiGpm0CfKupIw==
X-CSE-MsgGUID: /14/At/gSBOdbpDb3+EXfA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17413654"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 04:06:01 -0800
Date: Wed, 16 Dec 2026 14:05:58 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, linux@analog.com,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Subject: Re: [PATCH v3 3/9] iio: adc: ad7793: follow IWYU principle for
 includes
Message-ID: <ayJ-pp9ZbHTpepds@ashevche-desk.local>
References: <20261216-iio-adi-legacy-platdata-v3-0-e1f7fe5e40b4@analog.com>
 <20261216-iio-adi-legacy-platdata-v3-3-e1f7fe5e40b4@analog.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261216-iio-adi-legacy-platdata-v3-3-e1f7fe5e40b4@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 11:12:33AM +0000, Nuno Sá wrote:
> Follow the "include what you use" (IWYU) principle: drop the kernel.h,
> sched.h, slab.h and err.h headers and the IIO buffer and trigger
> headers, none of which the driver uses directly, and include the
> headers that provide what the driver actually uses.
> 
> No functional change.

This one is good (but needs to be rebased on modified previous one)
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


