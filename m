Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445203;
	b=FwUtmZ3MsFbGwB+ln9Xg+5Ql42vPnTKgJU0uQGHbk3TXxalualMELk0PvEfuBZVKTfGI
	 hXVNGhDdvJv8cc/HKemf912HWo18JL+cBb4xJ0s8kbZg1z5s+fO/4h+Gae0r0HWYp1rt0
	 f0S3sYZJ1/On6fgdT0aCo4EsptCRKjHcifjilNs858wyXScwnPLpeo2teYc01vRJ2mFDK
	 Ofhhs9G/q/igyT3n3AqmAGwmeC2Ur3KFtDGS/a/UNxb6koGycJ90jvFCP4AxkXFOxGVy8
	 DbroOuDWlFCiSwtatA1VaItURerWHq3H8aMo4O9APtKQZkYlT8cA53fkpW1NkjwIPhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445203;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=G6fVJWeZut94Jc/mZZMtCAFTLAYChiTbnIfWTb1wjQA=;
	b=a7libGyLMxqrnKW7nV6EWUA4ojQlmoc7F+xQyhkt4uphKHuIRWgwo+vKNz9q1erX1Rfr
	 sqSHnsUyaaBhBEkuvx4QJ+f71/DDJzUPXpocG79+P6kqFf0JN4t0kBO2+CYx6pwQIIMXX
	 xcd6xBEQtA4AXxdrF09wPaWR9bx/2jMZupTWvrpzyawT8IDgqdRRBSd2JZBj44ac3Ix7C
	 7IYiIM9T8xuGx+4Ys0gi5RrsB1EYNC+NpB2pq570TzQRkMrfigey6BGm4BgYqEbRe2SHL
	 OHE/LXT1zvJlbi3e90ddQKK+pcXXdHl6rqQUY/6/GvLUShdeD9xJqQAFdSzYjzKVXSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JipVok6H;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D049606A31D
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 18:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D049606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JipVok6H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797445203; x=1828981203;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=G6fVJWeZut94Jc/mZZMtCAFTLAYChiTbnIfWTb1wjQA=;
  b=JipVok6HCK2ux/nCjVZubFogvDrQASc2Vw9JkUYmNYlbMuokZTwBsw0f
   EgvJrrZOc0ITAYLaPQYuARv1lP6vNQKqdvjfqpbLG/+M6vxmXOkoZRTuJ
   l2RlMPxKY6fbqspaR2vQuTwOir5IX5AHGJ/R0eRhapqtCBQuXcLgLPtAc
   XJZvcj62sCsJ3t4WO2ypqAM10cSuhvFbP48tfMUew6xxWAeGKiEZf8ATh
   3yVhEfjti13zr1JcRGyf5re5Wa+nHxyBhN4Oqf2feazelsjxgAa8fUGGG
   sfsuq1ZfLwk4fVgQ4Wy7+nmaaMa3p1iOME/fwTSaKM7hJRskOMFBmy+ZA
   g==;
X-CSE-ConnectionGUID: Q5rewmFFSIOX28hnyfmBxA==
X-CSE-MsgGUID: crWl7/BBROasS0ybehaAZQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6555793"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6555793"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:20:02 -0800
X-CSE-ConnectionGUID: 4lPLXtL1SKqHRd3sn3mmag==
X-CSE-MsgGUID: brgneyFaTLyOT1YaktQJ8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17668699"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:20:00 -0800
Date: Wed, 16 Dec 2026 20:19:57 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: "Ponomariov Pavel (XC-CP/ESD2)" <Pavel.Ponomariov@de.bosch.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: light: apds9960: Use modern guard wrappers for
 locking
Message-ID: <ayLWTXBYx32W-r14@ashevche-desk.local>
References: <20261216151047.284219-1-Pavel.Ponomariov@de.bosch.com>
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
In-Reply-To: <20261216151047.284219-1-Pavel.Ponomariov@de.bosch.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 04:10:47PM +0100, Ponomariov Pavel (XC-CP/ESD2) wrote:
> Replace manual mutex_lock() and mutex_unlock() calls with modern guard()
> and scoped_guard() macros. This simplifies the execution pathways, makes
> the code cleaner, and prevents potential resource leaks by ensuring locks
> are automatically released when exiting the scope.
> 
> Tested on physical ARM hardware with the APDS9960 sensor. The driver
> loaded, probed, and executed cleanly without any locking regressions.

...

>  	for (idx = 0; idx < ARRAY_SIZE(apds9960_int_time); idx++) {
>  		if (apds9960_int_time[idx][0] == val2) {
> -			mutex_lock(&data->lock);
> -			ret = regmap_write(data->regmap, APDS9960_REG_ATIME,
> -						 apds9960_int_time[idx][1]);
> -			if (!ret)
> -				data->als_adc_int_us = val2;
> -			mutex_unlock(&data->lock);
> +			scoped_guard(mutex, &data->lock) {
> +				ret = regmap_write(data->regmap, APDS9960_REG_ATIME,
> +						   apds9960_int_time[idx][1]);
> +				if (!ret)
> +					data->als_adc_int_us = val2;
> +			}
>  			break;

Why this obfuscation? Use guard()() normally.

	int ret;
	...

			guard(mutex)(&data->lock);

			ret = regmap_write(data->regmap, APDS9960_REG_ATIME,
					   apds9960_int_time[idx][1]);
			if (ret)
				return ret;

			data->als_adc_int_us = val2;

			return 0;

>  		}
>  	}

	return -EINVAL;

...

>  	for (idx = 0; idx < ARRAY_SIZE(apds9960_pxs_gain_map); idx++) {
>  		if (apds9960_pxs_gain_map[idx] == val) {
>  			/* pxs + gesture gains are mirrored */
> -			mutex_lock(&data->lock);
> +			guard(mutex)(&data->lock);

Comment is in a wrong place, also add a blank line for guard()().

>  			ret = regmap_update_bits(data->regmap,
>  				APDS9960_REG_CONTROL,
>  				APDS9960_REG_CONTROL_PGAIN_MASK,
>  				idx << APDS9960_REG_CONTROL_PGAIN_MASK_SHIFT);
> -			if (ret) {
> -				mutex_unlock(&data->lock);
> +			if (ret)
>  				break;
> -			}

Same comment as per above: Widen the scope and see how the error handling may
be simplified due to use of cleanup.h helpers.

-- 
With Best Regards,
Andy Shevchenko


