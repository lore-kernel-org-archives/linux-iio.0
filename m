Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044070;
	b=qfLIc3Vh6VHozGKTDEgXl5sdRmFjBtZN6X/MQAoWrOqfFW3zKc+QyWfO3wQS4tDf8hP3
	 QJqpjJ/XCIaR+CCoYmzAY3emdKsT7B54P1/IFy3Wuynw3Dpub8AGv+/FzhV75JrFWbPb2
	 11TMQ7+TpFMpARcNf6902QMZ9Hf8qH4Wmr/Wb4BF/Ld2bKx81Sl536zHWkKGPlhn5Ap+z
	 QdiEAW4SV7cmxrvpLC3yzHyFb/RS5sjxUmhG61YZ+RQ44y+aqpuWsAV4jchFFtFY6IVjx
	 aAQjtydGhOp9a2eLZaR5Ee7S1nC4yDcd+jrv3R4AM0ch+UiwXhUwSe93EYqfiZDJv0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044070;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=u3SVnwIK6QM5zIuOGgTyGR2YQZeAYBQKspX//GGzAbE=;
	b=Jc4r1Az5MpRLHGtaoY5HkyZQn2dSaOL+Z4P+/jkrVdAlsysuTaHAbZjvm3rk/jB+7taR
	 ie3K6utY2uMvY8YXXtGrzb5nLb80s6VzvFub7o4iISve5/NrrN3vifacfgdM6xJKtoAAV
	 WVjKZdCrNGIkMwbQTRbO4XVQwyrWY2eIRZfdIcdpQ8OZIw/h8avsJ3qKJs6D3nOY1uvD6
	 hlsPyudvE/+Ppyf6mJbFfpf3k/ZudntuLm4RjxdAOewkQpseUP+N5g1HpdyYqev8L9OT1
	 TKrpIshBcEogjKr79RbJlGY9XwcBJ8SPD+HkOuo2yIWzsqUgkDIVw4Ry5RgS6gBW1+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EgOF1Rva;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CECE7606A31A
	for <linux-iio@vger.kernel.org>; Wed, 23 Dec 2026 16:41:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CECE7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EgOF1Rva
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798044070; x=1829580070;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=u3SVnwIK6QM5zIuOGgTyGR2YQZeAYBQKspX//GGzAbE=;
  b=EgOF1Rva0322OBbliR2P+UTG0lgETwFhoraUhZCDzMU9KOywQ3X7Fx0d
   sHV8+B5P1KCz9U2l2JPrCe8r7hWBnnH4Sn3Yz50YgVk9Qk+eaRhIOOi+n
   p9S64y4Zme0UXn2T6F0M4u0J8+vWgCubkbe+kV5WtIUtsQUtZNmwpQkwj
   QjgCgPQJKbaxpiE4SvqLOs1ArQwOtY6jCHwOf3BkLUmm1kzjThzgqEkna
   4JxhAMUzKYrMbdPCKx//J6c3SChGpDUetGkL5pIwXk9JkmdIayOFHhjKv
   GW8ESP8g+4YNC9zYBXZVnVSHrQXH+bv1lLfNm//CQtL15tNoC5HD/qsXE
   Q==;
X-CSE-ConnectionGUID: GiXZY7GYTtiqEJF0uiMYEQ==
X-CSE-MsgGUID: 7D/qmcbCQPu/LfYhpNTtrg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7046716"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7046716"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 08:41:10 -0800
X-CSE-ConnectionGUID: qHpOUD9NT0GzQIAzlFfqCg==
X-CSE-MsgGUID: y6FwBLqxRs6qEhIQGjNZhA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19224691"
Received: from zzombora-mobl1 (HELO localhost) ([10.245.244.189])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 08:41:06 -0800
Date: Wed, 23 Dec 2026 18:41:04 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: "Ponomariov Pavel (XC-CP/ESD2)" <Pavel.Ponomariov@de.bosch.com>
Cc: crofts@kernel.org, andy@kernel.org, dlechner@baylibre.com,
	jic23@kernel.org, linux-iio@vger.kernel.org, nuno.sa@analog.com
Subject: Re: [PATCH v5] iio: light: apds9960: Use modern guard wrappers for
 locking
Message-ID: <ayv5oDFIaCov-wDi@ashevche-desk.local>
References: <20261223133556.1891472-1-Pavel.Ponomariov@de.bosch.com>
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
In-Reply-To: <20261223133556.1891472-1-Pavel.Ponomariov@de.bosch.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 23, 2026 at 02:35:56PM +0100, Ponomariov Pavel (XC-CP/ESD2) wrote:
> Replace manual mutex_lock() and mutex_unlock() calls with modern guard()
> macro. This simplifies the execution pathways, makes
> the code cleaner, and prevents potential resource leaks by ensuring locks
> are automatically released when exiting the scope.

...

>  static int apds9960_set_it_time(struct apds9960_data *data, int val2)
>  {
> -	int ret = -EINVAL;
> +	int ret;
>  	int idx;
>  
>  	for (idx = 0; idx < ARRAY_SIZE(apds9960_int_time); idx++) {
>  		if (apds9960_int_time[idx][0] == val2) {
> -			mutex_lock(&data->lock);
> +			guard(mutex)(&data->lock);
> +
>  			ret = regmap_write(data->regmap, APDS9960_REG_ATIME,
> -						 apds9960_int_time[idx][1]);
> -			if (!ret)
> -				data->als_adc_int_us = val2;
> -			mutex_unlock(&data->lock);
> -			break;
> +					   apds9960_int_time[idx][1]);
> +			if (ret)
> +				return ret;
> +
> +			data->als_adc_int_us = val2;
> +
> +			return 0;
>  		}
>  	}
>  
> -	return ret;
> +	return -EINVAL;
>  }

Now, since you are basically refactor entire loop body, it would make sense
to move it out of the loop as invariant.

static int apds9960_set_it_time(struct apds9960_data *data, int val2)
{
	struct regmap *map = data->regmap;
	unsigned int idx; // this can be done later on, int is okay for now as
			  // you haven't touched it.
	int ret;

	for (idx = 0; idx < ARRAY_SIZE(apds9960_int_time); idx++) {
		if (apds9960_int_time[idx][0] == val2)
			break;
	}
	if (idx == ARRAY_SIZE(apds9960_int_time))
		return -EINVAL;

	guard(mutex)(&data->lock);

	ret = regmap_write(map, APDS9960_REG_ATIME, apds9960_int_time[idx][1]);
	if (ret)
		return ret;

	data->als_adc_int_us = val2;

	return 0;
}

...

Ditto for the rest of the similar cases.

-- 
With Best Regards,
Andy Shevchenko


