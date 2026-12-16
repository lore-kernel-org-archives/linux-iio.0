Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457069;
	b=C3nrj/RH+I+DGTE5Id4U0RRJisC0MWARE0a+PdYEwPyLdFomVipcarFh6P/RyO9fQOh0
	 mBfhKc/xMQl0P5xq5pc+IKuzGwSYzG6Fycc75oI9ACUihJfxGiIg61QijsRTcTbRApKAw
	 eepKkPqt4JRzwpLnJ4zdTOoGdKtkGCUq7aAazi2gnkxOaTNADfWa9bnz/rCaYq25XjPdr
	 dpzRoEyQQmyRvQRaqbfkxpFXCmiZHylKhwwKaGi9oAs7iRYAPrh2EEhHa9HrX1jWH+ncY
	 zHyMwfA98LDDAxhIMHWmQPFKo3koaUxEsfHVT16wDUMClRGHCJQNL8Q7OfcT52Tc5Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457069;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=/RI570eUQUZcm+gtYwu01ykFSv4AhmdL50ZK0WMwB4k=;
	b=eqXZdoXvDgfJOxE9BATv5vq//Tp5d6+phDi75QtiFHKwRWCsn380WoCqf0Izb+tORwD9
	 r3VMnjBexiD6fo9Cc7rWHlNoNS04TXk2upflZtfp7vGLekTuj9QPY25TP6N2Swiwo40B+
	 vLS2wh9GKLUQiKsvalR88/n+0hVTcBV5PEabubwtFL10KH8pyct1U7nIgLu+yJeOYVzwt
	 ESsJ+ehUQE1WxdDo7UvXBNoVrlrcS1jwN8b0WdikFvvdL0KHNsSANWlNCAssc8tPUENXv
	 xU686Srow54EMoaDJu0RsBBYkTc8ppwRKREJk+Hj5MKGtKhe1HScvPYXhlLyPlgJhiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GxqHnXvJ;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A3BE606A320
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 21:37:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A3BE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GxqHnXvJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797457069; x=1828993069;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=/RI570eUQUZcm+gtYwu01ykFSv4AhmdL50ZK0WMwB4k=;
  b=GxqHnXvJb6CeqgyVv4QHojxBXtLnOG5ntmt3rvvjhDRo74pN0dgu/hVv
   lYBv1Vo+1MVLtwMW4SLM+p0kLemvDBTAhd5a/3MWy28aDfUA0OOASdPfT
   BUSWgfGAe09JEry96TwGo9xP5cAefX5Px2dkETc4tpmMzEKbl+gMnFpZy
   6nAyhDfuUpUEd2FmC9QcZ++6G+aJS3budB+/CeF6TKHeXXE4P3pfirIUc
   K5wEVhzi6YPsNHF5pzj3X26Olg8Kkl4sWlEvS9JAcKbCVuZ2xa57K14F6
   kfpPkdMkouqk1/aU9F/jYCaXos57gqrCWM78bWCElnaKCzrG0O2Vqk4XD
   A==;
X-CSE-ConnectionGUID: OflOtfUXQW+jlluD+37aCA==
X-CSE-MsgGUID: u9RKvi4lSM+PKSdGLXHVwA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6590663"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6590663"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 13:37:48 -0800
X-CSE-ConnectionGUID: ca5Q/gnjQKWk2i8lKkNC8w==
X-CSE-MsgGUID: X+8YXUdfRhqVMLMrxcilHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17551132"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 13:37:46 -0800
Date: Wed, 16 Dec 2026 23:37:43 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: "Ponomariov Pavel (XC-CP/ESD2)" <Pavel.Ponomariov@de.bosch.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH v2] iio: light: apds9960: Use modern guard wrappers for
 locking
Message-ID: <ayMEp6xhZnJxdUs7@ashevche-desk.local>
References: <20261216151047.284219-1-Pavel.Ponomariov@de.bosch.com>
 <20261216190948.526189-1-Pavel.Ponomariov@de.bosch.com>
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
In-Reply-To: <20261216190948.526189-1-Pavel.Ponomariov@de.bosch.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 08:09:48PM +0100, Ponomariov Pavel (XC-CP/ESD2) wrote:
> Replace manual mutex_lock() and mutex_unlock() calls with modern guard()
> and scoped_guard() macros. This simplifies the execution pathways, makes
> the code cleaner, and prevents potential resource leaks by ensuring locks
> are automatically released when exiting the scope.
> 
> Tested on physical ARM hardware with the APDS9960 sensor. The driver
> loaded, probed, and executed cleanly without any locking regressions.

...

> +			guard(mutex)(&data->lock);
> +
>  			ret = regmap_write(data->regmap, APDS9960_REG_ATIME,
> -						 apds9960_int_time[idx][1]);
> +							   apds9960_int_time[idx][1]);
>  			if (!ret)
>  				data->als_adc_int_us = val2;
> -			mutex_unlock(&data->lock);
> -			break;

Besides missing blank line (see my v1 reply), this keeps using unusual pattern.
Yes, making change less invasive is a good idea when the change is complex and
needs to be backported first. Neither of these is the case here.

> +			return ret;
>  		}
>  	}

...

>  			ret = regmap_update_bits(data->regmap,
>  				APDS9960_REG_GCONF_2,
>  				APDS9960_REG_GCONF_2_GGAIN_MASK,
>  				idx << APDS9960_REG_GCONF_2_GGAIN_MASK_SHIFT);
> +			

Are there trailing spaces added?

>  			if (!ret)
>  				data->pxs_gain = idx;
> -			mutex_unlock(&data->lock);
> -			break;
> +			return ret;

As per above. And so on...

...

>  	for (idx = 0; idx < ARRAY_SIZE(apds9960_als_gain_map); idx++) {
>  		if (apds9960_als_gain_map[idx] == val) {
> -			mutex_lock(&data->lock);
> +			guard(mutex)(&data->lock);
> +
>  			ret = regmap_update_bits(data->regmap,
>  					APDS9960_REG_CONTROL,
>  					APDS9960_REG_CONTROL_AGAIN_MASK, idx);
>  			if (!ret)
>  				data->als_gain = idx;
> -			mutex_unlock(&data->lock);
>  			break;

Is break still required?

>  		}
>  	}

...

>  	struct device *dev = &data->client->dev;
>  	int ret = 0;

Do you need this assignment now?

> -	mutex_lock(&data->lock);
> +	guard(mutex)(&data->lock);
>  
>  	if (on) {
>  		int suspended;

>  		ret = pm_runtime_put_autosuspend(dev);
>  	}
>  
> -	mutex_unlock(&data->lock);
> -
>  	return ret;

Can't we now return earlier?

...

So, again, please slow down and think on the code before sending some
AI slops as quick as possible.

-- 
With Best Regards,
Andy Shevchenko


