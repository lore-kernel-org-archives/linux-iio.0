Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797169496;
	b=kCHkIT642AczehmQH+USFnda7I6FbxGlGm44sG51WdjNW7iLVyMrp4/5aSF2p+5FQYAD
	 gvrD0GzCLeuJiP13R6vtS2rw80LaSiYYWpefRGs9IacRObblh9uSCK66n0pbiKaHqDTYq
	 i+7V8skgSYiEH1i95SVTOVuKeAvD8MTRvq9XepgmwaZF3TacOOzuuEVBQU/sN6+QPZHbc
	 T+UcMU3Y+CiAe7kwClL8rn1aZm4Dkz4T44/hulI2FPrqc/SdKfvG+qFqp1oHetJN/EUrb
	 lBHX8VA/I8PNo3OOgvrFMyHFvyiIWxwK3DYQSdGHOl5XaNuzwcdIVw3JGILSNcZCMBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797169496;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=SjIFD1HETeF2jNsOQiybUribwnYM0sfJlLTqW/JXNYQ=;
	b=siaum56NdhtdrBb1BG0orhc75qkXIK+c6srHhlVw8fiD/8db5xqy+TvHbpn44xwCi0K5
	 gJ/kdhViFLYeiNE3VTtufJtIIYBfcvRLwnTZwmd1d1E0zjhTEng0u/wogQ9duvCTkLtEF
	 ECkhKAMWjQDdfO3uCh2bwyrU9ve01jDPY70AESms10tmbiRkHPRoEM2Knghv8OU5Hdnd9
	 N40d0v4VjmA/XyI+sMbCtIdtpVTb5+AxEjEvoFc04ABz2yEPX87iBufd7iL4r8l9X3+RG
	 nGK5M79pp9wKmvBpxSfrRpyxhI0UOSt5OfUkxl42XU4ePeT6q8gD1KEA7G4/rNdFuzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e6wTzQCq;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E899F606A327;
	Sun, 13 Dec 2026 13:44:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E899F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e6wTzQCq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797169496; x=1828705496;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=SjIFD1HETeF2jNsOQiybUribwnYM0sfJlLTqW/JXNYQ=;
  b=e6wTzQCqiUyVO8U6HMmsB9zjak0aunjXopfbulvPQq7V6dBzFk9f0+vG
   tgqG7XlU+rOfqA3thA9TVXkEr8Sn/oYqsUlWREBedE0dUUki5/278kD+9
   cq9jNLzRLBzqRK3kS5zBuC33utQUIuH1XhdAlHGmXfYVj8dp8R8DMlW1d
   Bx5OMOIEjI+U7T22TKCtb3kdlpsGPdLrX9DSsEbG32YiKu/xluRIXOh6U
   KFmxKUmkBFHe803wOIvbMO83QDnpwGV8XMllFwowGOoiS4Zyx9+jDYRuj
   feMK/qio0dJVjLd8HgRlQ2SJSf/+JB3HKDoilGolVqn7KfYz4emgjXOyD
   g==;
X-CSE-ConnectionGUID: fNNd69lATKqPIds5sNGIwg==
X-CSE-MsgGUID: I/j8HgMWTNm0LxHFY6m3Dw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6223542"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6223542"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 05:44:55 -0800
X-CSE-ConnectionGUID: wxNcPCysTXOlrprOq4yqIA==
X-CSE-MsgGUID: uupT6RfJSESHVDPc+eHMNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16831536"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.96])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 05:44:53 -0800
Date: Sun, 13 Dec 2026 15:44:51 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Haibo Chen <haibo.chen@nxp.com>, Jonathan Cameron <jic23@kernel.org>,
	linux-iio@vger.kernel.org, David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, imx@lists.linux.dev,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3] iio: adc: vf610: fix completion initialization and
 calibration race
Message-ID: <ax6hU9OoaYemMXYg@ashevche-desk.local>
References: <20261213-b188-v2-v3-1-1a1887f93b3e@stu.pku.edu.cn>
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
In-Reply-To: <20261213-b188-v2-v3-1-1a1887f93b3e@stu.pku.edu.cn>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 13, 2026 at 04:21:36PM +0800, Yuanfu Xie wrote:
> vf610_adc_probe() requests the interrupt before init_completion(), and
> vf610_adc_calibration() reinitializes the completion without quiescing
> the interrupt, so a stale interrupt can complete the calibration wait
> early.  Initialize the completion before request_irq(), and disable the
> interrupt, clear pending status and synchronize_irq() before
> reinitializing it.

Slow down. Read the comments already given.

-- 
With Best Regards,
Andy Shevchenko


