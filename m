Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402704;
	b=jm5r6LQuxjTQ0r8iqMbfHGnonU6pvgjFQGucdPiHSSPRv5JKoq6bQlE+bhkSETIV+/2w
	 fOQbZdEat7r6Bo8COz5S03rI3DG1/kY7ymS++/dhaNYSpxGbwbNcwxzKhz3lnhacMMome
	 DMVf3Nv1BICst2IFToMe24MUS0MVnGCQDRdP7VCb+UcemHx88XTBuCgEqUVlA/gFbGn59
	 NLvrtZdMntS98lpae5q6sLnAvgO11mukRmZDbQ7sQ8pJuuQ1k6Tr3Ws5C9p0jUNNerfN9
	 Dn9laM3ZF6BTw5qjRtApbxZgBW8hyx2Y3J2BNsmdsmri5fx/n+BatBwm3HLMghTGdzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402704;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=hDZVJKMx6jDOI6OPSaYeclphJBAhf5xYWwJQA1ThD9E=;
	b=tZdraBx1b7+Oa25OFRTnuEHYI2m6zlhoo3/JbUBzE+2Z9f6jBuq4AJOBzhajpfgXUYzX
	 zQZ4anRHbsswcXzmyDbcpU2YxXa8e3GUzCyjXnkz6Wj1e5aF7uYqjzYxShIH3TO4/D0HH
	 r85pt2Ysbvt/wHM9pRLvg/O3wDAIWhhhA3dRqwsiOMsV3wNCOK84qC9g0QI+2b2trao/x
	 RAsXheKvQKFqsJjeqI5wpQ3BXp2l+9ag2LBkIViZ7JoEQZBNyo9cZFDXXt47fs/y+Wjew
	 /jkLe0fmwBmzUoh45xHnBHD5KYbPLF2TNR9jDBEdlpwMfCHrRgg+heQSUp6Y1k6g2dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H2R+Uyrb;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22D83606A32D;
	Fri,  4 Dec 2026 16:45:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22D83606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H2R+Uyrb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796402703; x=1827938703;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=hDZVJKMx6jDOI6OPSaYeclphJBAhf5xYWwJQA1ThD9E=;
  b=H2R+UyrbLACEatOUfjnWjcuEjjMmBUyni8cUW6cWUESX98hpCKiVJi9M
   fHPrAKni7PDnC2nZWXLNe9UGJbcQdWdqMhYaWEg5l6s5SPtcOsrUPywaT
   uhV7ZQ6mhID9Sk+SmphLZBtEPH8xAnk1uuCJ92haHJ+jK2cUboRmHELJv
   f6Up2fJLrcUz9GHKhOk9+StVpo/JgWHHTqq+iOavIo+NTEwyOf436O0Z3
   OxRHxclIvV+jWDJcuq7086Ku7KKfoeXKW3jFwPgDEQ9eg62dHxlFJ0bfQ
   72E331V+OLnJdMOX7uARsFOtGKlvPZEULOGt5aHPve+jF+IiQR6rUDxiU
   w==;
X-CSE-ConnectionGUID: FGoZneG5TouORdGLheUndA==
X-CSE-MsgGUID: KKgq+BQ5SxGKmEfGETWj7A==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5274676"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5274676"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 08:44:57 -0800
X-CSE-ConnectionGUID: 4uMvTo+uR6WSqbcUyorHPQ==
X-CSE-MsgGUID: YixBHmOOQdGcrlelTPnayw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="15878534"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 08:44:55 -0800
Date: Fri, 4 Dec 2026 18:44:53 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org,
	Kevin Tsai <ktsai@capellamicro.com>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 3/3] iio: light: cm3232: reject invalid calibscale values
Message-ID: <axLuBS0P8HsCfm82@ashevche-desk.local>
References: <20261203165254.135545-1-vineet789thakran@gmail.com>
 <20261203165254.135545-4-vineet789thakran@gmail.com>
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
In-Reply-To: <20261203165254.135545-4-vineet789thakran@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 03, 2026 at 04:52:54PM +0000, Vineet Thakran wrote:
> cm3232_write_raw() stores any value written to in_illuminance_calibscale
> and ignores the fractional part. A value of zero makes every lux reading
> zero. A negative value is converted to a large u64 when cm3232_get_lux()
> multiplies by it, so every non-zero reading is clamped to 0xffff. A
> fractional value such as 1.5 is silently truncated.
> 
> Accept only positive integers and return -EINVAL for anything else. No
> upper bound is needed: the largest product in cm3232_get_lux(), with the
> shortest integration time, a full-scale ALS count and INT_MAX as
> calibscale, still fits in a u64.

...

>  	switch (mask) {
>  	case IIO_CHAN_INFO_CALIBSCALE:

> +		if (val <= 0 || val2)

It's better to use clear comparisons

		if (val < 0 || val == 0 || val2 > 0)

(I'm in doubts of splitting <= 0, but let compiler to optimize that anyway).

> +			return -EINVAL;
>  		chip->calibscale = val;
>  		return 0;
>  	case IIO_CHAN_INFO_INT_TIME:
> -- 
> 2.43.0
> 

-- 
With Best Regards,
Andy Shevchenko


