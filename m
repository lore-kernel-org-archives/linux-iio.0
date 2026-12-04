Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406851;
	b=mpvJBNHPuFr1gaCsNYrMG/wSlFuyEkX/dX2NxG8YSkwKlcC23ZKJpTPriHCWa50R7aDi
	 3HeaxPmrmSMshoN8+S3OG6g98HoNmLEWDKW25qEPkwKFJcAOa70fUghoYCuJnVwkxl8xy
	 aY7efbjpVTseJA+EKIYRFXZE4htOvvjaJ/2iC32WwL7iv7mpPpuU/g+0R/q+H4toOcfJ5
	 OUrt+WyD1HwktUx08H3GoHbJypTZKqTI2RAXh0UgXyKIszYncEblb7hGQ7d5xLdc69WdH
	 EOH32m1okKMBTTWazf3kPixMYyXsowe1dhxZiynE/FbQ0y3tGdGVIyPPbPaA2bTCSbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406851;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=6YLO/fZz9PUQd8B66dQrzkajYfkE4c6vOFgsY0vyTPo=;
	b=DjgLKr6Ce7RhLHymxKGdDHtIl1axIEYblfvlfkHy3OmLg8cQf5N8JvQfNxNCRhhDPTnd
	 VajXfLxXIb6BAf5QQaJu1tDsHDlv8zmjkmN6VEyhQvSuMpUtmwgDLQ9OhSodxSO/9oBvs
	 0XN3SDGnBAw3b2IwnTxF+sW5e/UADJAgJ/++2i0j1nLRMyTHU/NGJFgDX5MYBiG3Gcchq
	 U4gI8Tmn3eHeri7ZsWJ6VqNWwWFZnu0VhSIGWvGuh2gyadaqcGCr64Mmmo36oDOq/VElG
	 MvIbWlolT/be4dyBAmmx3Zu64V1G1CF0UuEHYnh97u4dEnLhbbjWEo9T0cbCK7bwSNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AzqT4qxJ;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47107606A334
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 17:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47107606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AzqT4qxJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796406851; x=1827942851;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=6YLO/fZz9PUQd8B66dQrzkajYfkE4c6vOFgsY0vyTPo=;
  b=AzqT4qxJWqgfwjfkPRsHm0zI+3UajN66cxuepnw7ngBCUqR2ZGbQw1ge
   gA6xBLU5+7D8p6w5KsYQFlQOubAaAaHKA7rEQdTENiF+EDavGQciRkfJC
   uKpIqhIrWu6Nm3p6BjHmDbMcQYvUtBhZc31WGeVTy1ot+Qlk8coplH0nZ
   gFPT5DLWANvnfYrx7VrXIUDkOWBu4tC1H8juLsSEGh7BpSLUGDD83VRdg
   1JIKGewcyibHdD5/zyxWjxx2t8zigE3tQLmwpK4oXqsSiJbPEr8JopQxq
   6MFDkFJhReFwNTVG9yNTnBsrUNoYY8FfvRIK498KIDCFtw7F7eizpvyBf
   Q==;
X-CSE-ConnectionGUID: 7LHMljjHTNGYAmn9IUiLgA==
X-CSE-MsgGUID: wQntGmqGRP6gWEJhIPn3Mw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5406578"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5406578"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:54:11 -0800
X-CSE-ConnectionGUID: +Ucx0q6NS3iXWCih4n4U8w==
X-CSE-MsgGUID: F8FkCBbAQGOhV/Vibi77hg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14155039"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:54:08 -0800
Date: Fri, 4 Dec 2026 19:54:05 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Wanhui Fu <fuwh1120@163.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
	andy@kernel.org, giorgitchankvetadze1997@gmail.com, dakr@kernel.org,
	u.kleine-koenig@baylibre.com, kees+treewide@kernel.org,
	gg@slimlogic.co.uk, balajitk@ti.com, oleksandr.kozaruk@ti.com,
	linux-iio@vger.kernel.org
Subject: Re: [PATCH v5 0/3] iio: adc: twl6030-gpadc: convert probe/remove
 cleanup to devm
Message-ID: <axL-PdP9VBlLtONJ@ashevche-desk.local>
References: <20261204171539.2120579-1-fuwh1120@163.com>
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
In-Reply-To: <20261204171539.2120579-1-fuwh1120@163.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 05, 2026 at 01:15:36AM +0800, Wanhui Fu wrote:
> This series uses devm to manage interrupt masking and IIO device
> registration in the TWL6030 GPADC driver. It also removes redundant
> I2C error messages from probe.
> 
> Patch 1 registers the interrupt masking action with devm.
> Patch 2 uses devm for IIO device registration and mutex initialization.
> Patch 3 removes redundant probe error messages.

All LGTM now
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


