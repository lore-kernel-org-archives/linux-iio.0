Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171829;
	b=BAY55iC8zifFI5OYVvUJbtB3Cw6YGLsVO/7811KNqwehQ8yShy9zk0JdJROdxktn63rU
	 WdPdGIDhYQUs4GxKLq0Dajv6f4viUdhyVQ/KIPVruCSydtXH6b/EcN7mKduD8vpyPOnZk
	 0tNCu5Ebv+er7e5ZnmyTjicTLMAzK05EAQ3ZYLw21404yyCRxt2vCkH2E3vFfgVuFlKUc
	 2N2gVwpWV2UbSI/5/jO8jGNZuMjIBwEW+3uh4NQ8Z7cFc+AisK0E41Nh+bh6BJVPvqLpx
	 i/gg5YOJDrnypdV6ZSJww6M2wFhsyO/SMY9Ca9atVwG8EgrXif/rlb9UQQxMq9DxTyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171829;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=pNE+zJ02dQCi3AuPqK0JwtWPs1dsjUzwHV55Ta/0Em4=;
	b=B+xWUq8RottWBJcLLEmeVZUc4btN+baGJvSP62i+pVbhpMnNmv96Rtc6ec/LgN7ejOvv
	 Mx0EXUs3Qt+4yg5bG17CikCx0itF+Nt2MVIKRVP6dEcQDIqkp1+q/xiZq/Zk27TLvOh0L
	 wMW0j2vInsb+a7bLisCtNQAJvaiU9Knws3N4LSAShzRcB/jJjjyVfFtX2yMSoIBS7ZkF1
	 Ud0cliNpLa7fTOQWoBbVgROE3qSyJy2LhF6NZXdiGKU8bNOLSjWqm82ZhibAmVONHFKxm
	 yzPGCE//fLThMMaAmr/jEDcoqQ9RGf1b+RO3UZfntGbB7kDbaAFuAujSpJsgRKZvR9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OYw2fszW;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF89606A327;
	Sun, 13 Dec 2026 14:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EF89606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OYw2fszW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797171830; x=1828707830;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=eeZs9KcGu/aaRxSm/HQXiC1qe6aP+r0cDbt4lZcS/8I=;
  b=OYw2fszWtEikeesinTQLH/yy/5pETvoXrPinTyNu+sAKNOBTLay7y+Uq
   mXFYrYwDP7dTo0kOnSt5LVduWmJye7XdXoqsPg/kZLMGeWLOjx8tmzJ09
   PfQhx86tCm0+gxM7/AWl6pEjtvy4pfswO5n//rp5UNJRJgDdFLCcJV+BJ
   CwVRNxcSGIiNrNGCr5YHImV8r1qRU35aeynePNmD6eX36jpNZqfk8vJ6/
   0797LGbJW2DbK0yJcLCkZKk4clJhQIo8rHFHIgqqTxZAfY/aEEWshbbXz
   iV81+zGWadh6ft3E6NTLethbKgOpUECW7UsiXp1aUwgt3e9zTt9rFowxO
   A==;
X-CSE-ConnectionGUID: IYG+cmqJT3OxvwIao3OOxg==
X-CSE-MsgGUID: HNHipldmQdKh/FMeMVxu3w==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="957543"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="957543"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 06:23:49 -0800
X-CSE-ConnectionGUID: lnszJY4NQFix2AtZM7NT3g==
X-CSE-MsgGUID: zxYM8+fvQV6aIBhrw2nXjQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16156963"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.96])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 06:23:45 -0800
Date: Sun, 13 Dec 2026 16:23:43 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: venkat.yadlapati@yahoo.com
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	=?iso-8859-1?Q?N=EDcolas_F=2E_R=2E_A=2E?= Prado <nfraprado@collabora.com>,
	linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH 4/4] iio: adc: mt6359-auxadc: Disconnect the VIN pull-up
 on errors
Message-ID: <ax6qb45f0mSLkqOq@ashevche-desk.local>
References: <20261213-aries-auxadc-fixes-v1-0-36cddec191d3@yahoo.com>
 <20261213-aries-auxadc-fixes-v1-4-36cddec191d3@yahoo.com>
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
In-Reply-To: <20261213-aries-auxadc-fixes-v1-4-36cddec191d3@yahoo.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 13, 2026 at 02:03:00PM +0530, Venkat Yadlapati via B4 Relay wrote:
> 
> When a VIN conversion fails, the pull-up stays connected to the input,
> loading what is connected to it. Disconnect it in all cases.

...

> -	/* If any sampling error occurred, the retrieved value is invalid */
> -	if (ret)
> -		return ret;
> -
> -	/* ...and deactivate the ADC GPIO if previously done */
> +	/* Disconnect the pull-up even if the ADC did not complete. */
>  	if (desc->ext_sel_idx >= 0) {
>  		ext_sel = FIELD_PREP(MT6363_EXT_PURES_MASK, MT6363_PULLUP_RES_OPEN);
>  
> -		ret = regmap_update_bits(regmap, cinfo->regs[desc->ext_sel_idx],
> -					 MT6363_EXT_PURES_MASK, ext_sel);
> -		if (ret)
> -			return ret;
> +		adc_stop_err = regmap_update_bits(regmap, cinfo->regs[desc->ext_sel_idx],
> +						  MT6363_EXT_PURES_MASK, ext_sel);
> +		if (adc_stop_err)

> +			return ret ?: adc_stop_err;

You don't need ternary, right?

>  	}
>  
> +	if (ret)
> +		return ret;

-- 
With Best Regards,
Andy Shevchenko


