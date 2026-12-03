Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319946;
	b=dJ9N+uGX6xM5DPVkeGy9qm7Xx+fRL6sJYrlRY9kUXwNtkIZ/sDxNJ68FlBHuBK4LfKrN
	 jolObhNMqFOf0LBebwh00lQNcvKCZakfAsCzm9GA+YVfE9Ol0ZZOkHxZSDecT7bgbEJ9f
	 uErP8Jl46fT3vx6AJAz0mgte3xkxNUF2QPMKKo7mGMEMLstQQx7le8k+aDPLqRJ20QiqQ
	 +E1hVr0jOsLq2KSqMHcFAkBgMNXnjH+PvcuJ6+RDZp1IXi/+No8p6hEkc8fRcKxTiXrw0
	 8ezh/cj/DrMy/7AoFGh+v9AveJBRjRskESbrR5l2V25lNyOBXmSqxncU6dnouyFbjyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319946;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Mo8psRzUZ/w6R+1AzE3OaHRLOW5J0NEajDRE/iR9DBE=;
	b=SifIyPxzPX2HQtLDGtqdtANm/lFmMuqoLw8DMSbh7cRtieyX19vZst+F21XPu7v/mWy5
	 f/h+TISONZuJ4f1Nvr4KJCb4zzu/TjtnoADOtTuT9xwM4wzwIRpr+F53/Q6gsoabGA4Qf
	 6hzulCo0vZSJUayl/Sz5hIKFZPVbCt6qNZWcaEyoUUeVxiZc9l2j50mGsE/jynnSQggTh
	 JEGiD7ABRHaiHH0fSmHhsKXsxrzQmOJl4k+Hq4Mqwb98rGbRiqW+AufpQkqQlCxfqp+Vd
	 uIYPPu2jkD7+xvqVjZEcjJRZsCIrZa63Bpn65xjXTA37kukOn5/gvFHyHJQN+DL591Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OXHv1GZl;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36786606A32F
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 17:45:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36786606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OXHv1GZl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796319947; x=1827855947;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Mo8psRzUZ/w6R+1AzE3OaHRLOW5J0NEajDRE/iR9DBE=;
  b=OXHv1GZl7w/gDEBELVReo/jxHTCCCbr630dWnb1hF/kz18Ab/HFd8f3T
   WUzW1wwZM3ZaolUxUqzOIMwJ2RHRdLLVvgV6DJMjEliedrWF8mkyu8NsI
   2XI76kGcAIcUKHbmyG007HsNHgwYbtnX/USrpPcROURD+yr/tAeZB5h8x
   KzeJuWNtxca44I7BhXE5mLc/Z1XBqxrdGnY4a3htX1A/6x4iM7lp2TpIX
   KwgIrsbu8vuQ2dL4JJUN4CD6w/khu80OSqpQOufpSp7Sk+gDPEhgEW6+E
   aOCafrDLfJdxLQOQhEOZ24eD094P8bgZZ2cYAjnu+sXNapwoQpUd9rQiT
   Q==;
X-CSE-ConnectionGUID: Y7c4MmPNQGOTxHpyaoiuNQ==
X-CSE-MsgGUID: onUg1OlgQUOFGNj7QHyT0A==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5227442"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5227442"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:45:46 -0800
X-CSE-ConnectionGUID: 3YvVyAbnSda1GPYii5O8eQ==
X-CSE-MsgGUID: 7KIEGmVfT8Gb/Eu3R5+R3w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14038668"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:45:42 -0800
Date: Thu, 3 Dec 2026 19:45:40 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Rupesh Majhi <zoone.rupert@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Eddie James <eajames@linux.ibm.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Lucas Stankus <lucas.p.stankus@gmail.com>,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Petre Rodan <petre.rodan@subdimension.ro>, linux@analog.com,
	linux-iio@vger.kernel.org, crofts@kernel.org
Subject: Re: [PATCH v2 0/6] iio: debugfs register access through regmap in
 the core
Message-ID: <axGqxCpmiIKhan_d@ashevche-desk.local>
References: <20261128184025.87548-1-zoone.rupert@gmail.com>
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
In-Reply-To: <20261128184025.87548-1-zoone.rupert@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Nov 28, 2026 at 08:40:19PM +0200, Rupesh Majhi wrote:
> More than 25 IIO drivers have a debugfs_reg_access callback that is
> only a regmap_read() or regmap_write() on the regmap of the parent
> device. Patch 1 adds a core helper for that, patches 2 to 5 use it in
> four drivers and patch 6 adds register access to dps310 with it. The
> other drivers can follow in batches. Callbacks that take a lock or
> claim direct mode around the access are left alone.
> 
> Patch 6 is tested on a DPS310 on a BeagleBone Black. I don't have the
> other parts, so adxl313, adxl372, bma220 and ina226 were run on
> i2c-stub under QEMU: direct_reg_access gives the same results before
> and after.
> 
> Based on iio testing, which has Andy's split of the debugfs code [1].
> 
> v2:
> - 1: the helper moves to industrialio-debugfs.c and is NULL without
>   CONFIG_DEBUG_FS (Andy)
> - Reviewed-by from Nuno on all, Tested-by from Petre on 4
> 
> v1: https://lore.kernel.org/linux-iio/20261124065016.185124-1-zoone.rupert@gmail.com/
> [1] https://lore.kernel.org/linux-iio/20261127113635.1691512-1-andriy.shevchenko@linux.intel.com/

You can add my
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
to the patches 2-6.

-- 
With Best Regards,
Andy Shevchenko


