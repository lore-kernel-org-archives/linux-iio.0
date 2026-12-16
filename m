Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456754;
	b=RJ8JloMolv13yMIeoBOGQNt/Rf/d2lqUy9mrdzjIrPP2zEBrTOTudTRkcEPUFEGF77uT
	 wl4U6WlSMK0PV+SCnv29nM8YKWV6sSspweHGiST2nBMq24LrJ+xxUbzIWQoXUBHIYd9mV
	 7n6AabkIgJ2PiXYIEPBDPyLHurFmwkQkDOyso0ry/WtLrw63wKOygNw9/pDqcmuPXFKU8
	 237CaAEUfAeHeU7Z6rVdp/LX6EMeicVecJoEPXDJHN8amjp/4qBYPX52VE/NjPoofYlRb
	 ThwlxFCMs+XRPuE99MPQebL2pQZPXCx+Ow1Dca9KOB9SDASk/N9al0HZ8YYjhAnFRaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456754;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=sBKTcvUHDrq16HZvlACN86tTtHyMLrJsYYCe4OXeTq0=;
	b=1uRt1UJaWUXdgHVC5ZZVxglKWFPkPD2k9ekBgPkClNo9cFUsaly57fytWUN/emt8s1Xn
	 oJCVSrs8n4vwAavYJmgRSTSG26xzqKeAFwzRMiraSSBBTV89PkqNdAJJvoExHHdP2WYm7
	 gpzG9N9bSwgHsey0BvaYI4GGVorcRTIHdveOhzZ0bdJIBx/iq/tK9il3oXYYYgJG25WbM
	 8J780wbuN9B1be14io9hwpBA5BUmPLVf/luI0aymGf6R5FfRlluMF5CqZNe/FT8aeHbpi
	 HEeRkns/NAQYRFQMDI2G2Uj2WpOA1gPoejb6+Lq/5aDArwvmrDlJJRoM1qKKxhgdILg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=acxpfP+y;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3962606A33B
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 21:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3962606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=acxpfP+y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797456753; x=1828992753;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=sBKTcvUHDrq16HZvlACN86tTtHyMLrJsYYCe4OXeTq0=;
  b=acxpfP+ySOJuuZ+fffqcfnlaHGO5sGh6KFn8ZdsIYmh/aibu0hdJZ6CN
   4xfP3h8XMcdtEa4SEsxx8STinXXih2fPtOje6fB9wd77F2odKnBUuzaDN
   R2EC5EHrpOoVkxtuJNss3Ul4XgbKhRUngZlhbShwuI4SaeKPX+AAAqB0j
   +ToQRiG3BOYi9Q3ShWUwFKhg8ZKfrNQ0eG9MyYArvgYvGUoaAaqV96QSf
   p7IOdLrhCxkOpV2c6+GozLS0HfawcYZY3ImK/Wm8RVzwTU1dnFDrfxLwa
   Q69f1hvh7woJ4Nu/41JBhmJrJUhaQIAOqaazEQ9kohe5XCAvd0o7mL/JC
   Q==;
X-CSE-ConnectionGUID: +5uvDxpcQveADnrEcDqMbg==
X-CSE-MsgGUID: T7H2maLgRIq2xsj/7k8d+A==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6450561"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6450561"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 13:32:32 -0800
X-CSE-ConnectionGUID: +dqbJKJQR4OdF3dh/MtOyA==
X-CSE-MsgGUID: Fqz1RGd0RhiKPPAnyEVC4g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19450441"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 13:32:31 -0800
Date: Wed, 16 Dec 2026 23:32:28 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: "Ponomariov Pavel (XC-CP/ESD2)" <Pavel.Ponomariov@de.bosch.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH v2] iio: light: apds9960: Use modern guard wrappers for
 locking
Message-ID: <ayMDbIF1nkjAezWI@ashevche-desk.local>
References: <20261216190948.526189-1-Pavel.Ponomariov@de.bosch.com>
 <20261216201224.583289-1-Pavel.Ponomariov@de.bosch.com>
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
In-Reply-To: <20261216201224.583289-1-Pavel.Ponomariov@de.bosch.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 09:12:24PM +0100, Ponomariov Pavel (XC-CP/ESD2) wrote:
> 
> Apologies, I forgot to include the formal changelog and greeting below the 
> cut-off marker in the v2 patch email. 
> 
> For your convenience during review, here are the changes implemented in this v2:
> 
>   - Swapped out nested scoped_guard structures in apds9960_set_it_time and
>     apds9960_set_pxs_gain for flat guard(mutex) and early returns to simplify
>     the logic.
>   - Adjusted whitespace formatting, added missing blank lines after guard
>     initializers, and corrected comment placements.
>   - Extended lock modernizations to apds9960_set_calibbias and
>     apds9960_read_gesture_fifo.

Please, slow down. It still has style issues with the change. Can you
carefully read what I replied to the first version?

-- 
With Best Regards,
Andy Shevchenko


