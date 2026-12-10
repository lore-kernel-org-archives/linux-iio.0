Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912307;
	b=vbbtDcdUeLimxtrz77MRHV/C5CSGGTyo0p/GPLkUfh8cwymgxW+C4b2uxFp+bPyGGVow
	 +jd9Sldf6hWk6fadO/k8RPSubzXVJRjZaMYXjGUybRoJo9RFSqjZWU2lzIgShctRHzdwr
	 cKOFymM7W05TDgkITClvQx64sGyuiWNGLQT85QUakp+acVdwZYSAHRWJCge0wna7JZC9V
	 WD1z4pRJHIM68xDIes/q4/6/kT0IBjMUb56gli51sAP2oqkqeNyR+DXLm5h7NeOBF16Ot
	 7MHXQQ7MfaKaRpnwjV/prcBDsQjFiVydjQGoPZ8tEcYSmwgYSi5tzyQYF9ucjaXs6SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912307;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=KdHrQDVV0o3dSf+G7o3Hx2vNsG7FDViQz6GCYbUq8uE=;
	b=B+r6FH2SjAdnjpylLAwNkqmDPHKSxzi9ZCEXZ3hlpmOKeXxFPtywFSmZa6EKZeR3O5M8
	 JtwQO38XYPxbV9FswI4EgsTTnCfXI/3qJAIIGdvVcjc5Rw4VOCah8qchiMbhiBJV2uFce
	 2RKToG3QpIM4cx7j5cdiOxwIbMN4yAjkSZQ+qw4eiGU4zfp9Y+P3WUDLNdSAf+XX9c7MM
	 8tNP/dn21CqNXNqTyIFzPiFdsYCvHMui30LziW6+CKOi8CmrEjzvvfE1HrkSH7I9oF3rz
	 SewJ0hAcJt7I0qSQ5JfKHjI1xlLMbf1i+HO+qTIbdlnv00Yl8+vMv3hcBvSbM+n3hDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HKAermNg;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50335606A329;
	Thu, 10 Dec 2026 14:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50335606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HKAermNg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796912307; x=1828448307;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=KdHrQDVV0o3dSf+G7o3Hx2vNsG7FDViQz6GCYbUq8uE=;
  b=HKAermNgy8+0EkImwyhdRsFhyx+SSu4/2PGWVHL48H97psAMzJehK7EC
   AUvWf3/hJPBLdkP3nRCFg9lEYFhAccEQ/sPvVJfGinSUx98mwOR+6bzOG
   kgvS6clvEi9J+KiJTGeEz3YRNF4/68yhYWpm8PZijP6ikxQggEQSfXAVU
   m+mm06FKdUGA66oxN4TtbpQBJL8loN6IrfSa/ZdflBBlP4aIEurcoer6+
   OIe6YtWR259cacptd7sUvCgr2eaZyZs54r/pyMcS8Q7YytFbeFiZW9eU+
   /sXBcl6PGQSOD6uEHfvw5n4Sr8c9YAvuzM2j+QAtXWr+Vezu3fMoAs9U0
   A==;
X-CSE-ConnectionGUID: fAgPZ2tBSu+lV0xAq1mhOA==
X-CSE-MsgGUID: bQA/MC8JSSmDdcLvOT4HBw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5889914"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5889914"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:18:27 -0800
X-CSE-ConnectionGUID: 4tSDp42nRiy7TdNlNazAPQ==
X-CSE-MsgGUID: oHbNO4vpRWOfxADfCIuzcw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="16199334"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:18:25 -0800
Date: Thu, 10 Dec 2026 16:18:22 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH] iio: adc: palmas_gpadc: calibrate before registering the
 device
Message-ID: <axq0roVBBTJlR4As@ashevche-desk.local>
References: <20261210125124.984107-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261210125124.984107-1-yuanfuxie@stu.pku.edu.cn>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 10, 2026 at 08:51:23PM +0800, Yuanfu Xie wrote:
> palmas_gpadc_probe() publishes the IIO device with
> devm_iio_device_register() and only afterwards runs the calibration
> loop that fills adc_info[].gain_error and .gain via
> palmas_gpadc_calibrate().  Before that loop runs, these fields still
> hold the PALMAS_TO_BE_CALCULATED (0) initialisers from the static
> palmas_gpadc_info[] table.
> 
> Once the device is registered, the in_voltageX_input sysfs attribute
> is immediately readable, and palmas_gpadc_read_raw() ->
> palmas_gpadc_get_calibrated_code() divides by the per-channel
> gain_error field.  A read that lands between the registration and
> the calibration loop divides by zero and takes an x86 #DE (kernel
> oops in palmas_gpadc_read_raw()).  The threshold
> paths (palmas_gpadc_get_high_threshold_raw() /
> palmas_gpadc_get_low_threshold_raw()) divide by .gain and are exposed
> the same way.
> 
>   Oops: divide error: 0000 [#1] SMP KASAN NOPTI
>   CPU: 1 PID: 90 Comm: cat Tainted: G  O  7.3.0 #2
>   RIP: 0010:palmas_gpadc_read_raw+0x541/0x620 [palmas_gpadc]
>   Call Trace:
>    <TASK>
>    iio_read_channel_info+0x19c/0x1c0 [industrialio]
>    dev_attr_show+0x3b/0x90
>    sysfs_kf_seq_show+0x115/0x1b0
>    seq_read_iter+0x29d/0x790
>    </TASK>
> 
> Move the calibration loop ahead of devm_iio_device_register() so the
> gain/offset values are valid before the attributes become visible.
> palmas_gpadc_calibrate() only touches adc_info[] and the regmap, both
> of which are already set up at that point, so no other ordering
> dependency is affected and no failure-path unwind changes are needed.

...

> +	for (i = 0; i < PALMAS_ADC_CH_MAX; i++) {
> +		if (!(adc->adc_info[i].is_uncalibrated))
> +			palmas_gpadc_calibrate(adc, i);
> +	}
> +
>  	ret = devm_iio_device_register(&pdev->dev, indio_dev);
>  	if (ret < 0)
>  		return dev_err_probe(adc->dev, ret,
>  				     "iio_device_register() failed\n");
>  
>  	device_set_wakeup_capable(&pdev->dev, 1);
> -	for (i = 0; i < PALMAS_ADC_CH_MAX; i++) {
> -		if (!(adc->adc_info[i].is_uncalibrated))
> -			palmas_gpadc_calibrate(adc, i);
> -	}
>  
>  	ret = devm_add_action(&pdev->dev, palmas_gpadc_reset, adc);

Okay, have you read the code around? What does this palmas_gpadc_reset()?
Is it related to the palmas_gpadc_calibrate() calls? Changing an order
of the actions in probe can lead to this being not called.

-- 
With Best Regards,
Andy Shevchenko


