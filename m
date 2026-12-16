Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423737;
	b=ihSegB7E+ux4wjGa5zRyf48sISCFVlGWVyAueUyS/vVTeQcUkvuvRLvhCqFobNTsPHyt
	 Rc7t5QG8y6OD+RkEDosnA/H1uF0vCyADpJHgoVDkjwR18iDNGuyqaR/vcgaEBFZYbKvl1
	 c2MNfiZlLfqGJGhBeDY9oJb7KbjJ6x0jcx8Ll4Pw4wyBMZOrY//hLTzSX1T/G/LMg7BrF
	 iFOXOx76HBNpRErMaHKGqfsMuxpPditYXvEKZ5dyve45unUyJgrf1Q46xXFzpGJjiOaFy
	 RfDNmjgmn/fCtmKaSNlkDMtopWXM/dyrIWuxm4p3L2df8CwjXaphPg1zYOBNxrENuaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423737;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=dqgIza2MjeM3ZhAsYVVATRNDEbPfyRwiJpw/I/lauqU=;
	b=ySHavrCmcAoT5UFoiI3EdJXigoT34aZLiQDkPYG+nTzTMAkIE9X8N2vTsaVlt9iI0Kz2
	 u07K2DJwOlQc6KgZBITUrtJFQ+yOjEOZ/dDYm4Rt1+T7N68s+qRJOVyBiJwJBjf5s4bpp
	 bP7ewS0O9LbjKnStdjkHvmU+5vZc1c3x6fryQAjGS0x9EBaXBTo2eSD9i8QdWLwSkO1UN
	 yFALsdq3V3qhEu6Td3wvae0exebSqZv7r0Mo0dmQzBl3frS7+ncDEXUh6OA8CINimabFR
	 MzHNy3EE98sGcHcjVdo2O6K2qnNvBO0gML7b4HW7sVajJxyc3VKxVRpq8eSw0LvE22g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Tau/m/VF";
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5688D606A31D;
	Wed, 16 Dec 2026 12:22:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5688D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Tau/m/VF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797423737; x=1828959737;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=dqgIza2MjeM3ZhAsYVVATRNDEbPfyRwiJpw/I/lauqU=;
  b=Tau/m/VF736JI7ScLUfIl9Ls/8W+9lpdWtM4tbdgj7cm0lxfpTISC12o
   53kc2LnbIL1+1bdmv1ZgLTgT/PCiRXfluYJ2KSc770iXCCbeLjez5+EmT
   dIuwj3eNoz45V8eguN7S0V0dglugN4yLaSrj26drZ4xv7Ph0JxLBgut1Z
   DPez/XcrXWnxNXxIOFdHFU6kO0fIH5ac7FoOYqmdYhaAOesRRVX+FsJGH
   dizsVmaOcu2TU1Q82ReVHnbkA17n9EarbhulrbteANasNhfXHifIKGsEO
   D22yiuTm33iO2CPPf42a7JsQo12shGtxwe9svPw0puoz57jssycywg8Sl
   g==;
X-CSE-ConnectionGUID: ZNaLxjuoRlyMyBSlyYPBog==
X-CSE-MsgGUID: Uxf8hJD7T1GBDbVBXdlAMQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6464439"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6464439"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 04:22:17 -0800
X-CSE-ConnectionGUID: kMuDCc+HQAKsuMC+eh10qA==
X-CSE-MsgGUID: Sc6aMLqZRHOJ1WGHF0LdOQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17449583"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 04:22:14 -0800
Date: Wed, 16 Dec 2026 14:22:11 +0200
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
Subject: Re: [PATCH v3 0/9] iio: adc: ad7793: drop platform data and add
 firmware support
Message-ID: <ayKCc4tuDE_2JWjg@ashevche-desk.local>
References: <20261216-iio-adi-legacy-platdata-v3-0-4c998810324f@analog.com>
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
In-Reply-To: <20261216-iio-adi-legacy-platdata-v3-0-4c998810324f@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 12:01:43PM +0000, Nuno Sá wrote:
> The ad7793 driver can still only be configured through platform data,
> which nothing in tree provides anymore, and it refuses to probe without
> it. That leaves the driver unusable on any modern system. This series
> drops the platform data and adds a binding and firmware properties
> instead.
> 
> The ad7266, ad7887 and ad7791 patches from previous revisions were
> already applied, so only the ad7793 ones are left.
> 
> I want to keep the changes to a minimum and not end up with a big
> refactor.
> 
> This series was also prepared with the help of AI tools.

Wait a bit, really. This series has same issues in the first patch I just
pointed in the previous round a twenty minutes or so ago.

-- 
With Best Regards,
Andy Shevchenko


