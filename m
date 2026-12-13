Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797169275;
	b=vkJbBag+b5ByO2Q1XQl9eP+ndP0OIFYyGzNjfXmKgyUSBmPM9waBJpmIh1VV5GbYY3O6
	 5rsCiUr3tukXI29Wnju1WvDKyXEhd1d8q3xvovo4sKMbBOxrl+l6E6LGHa+/DrR73z/9g
	 R4uKaOum2kXVSNiw74rKCsP7oX2Ri/Kr2MBXevub1cm5NVUv5ZJovhl0Wp/ephnZh+yJn
	 9iLDyW6YmqN/weUOO6XiR6U9FBSPJKiSIIeTUgSLM9nsYJVQPayV3E/RZZSkRptOKbiQ6
	 6wnO6KcXBAeOEIn8Lo2inG4Bzzi5RIdeRcN/TwUXK8OCVe2QMC33uwCzHszgNj275Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797169275;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=dAjG1pavZWuxUC3CFjaR6G/OdBnHhkEC6GyPQKged54=;
	b=UgEGsd6NVjk4PyksmFeYocTtpBARuLBC44SykgIMyvKsHPx3WWs+wlGVBdbjXMjtbShA
	 ySTHDzDnR1saEdus4KwxF8LYxu25yJ7hvCeVyF2eiT8Gq5B0UOL4jw+m89PSZJELbYJ5D
	 FPwpzMzPBhkHD/5o3R7bnN6adRguiATORpLJZ9pP4474tTk05gjA6iiNWjjQ+plYJIF6p
	 4QGmrBFXHjQ8XZasWAFdCFXEDJaLsyO7d9vnIJbH5PmzDwTbUyEswM33SZHl3rr69VfAh
	 xOCjBi1GFwZ01TKr3/sF9FvgnSfttlfoIZ2YR+OgDTfNNSVUYgl5+ximphpPnXSx21g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="CO3F/Y4S";
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 185B2606A327;
	Sun, 13 Dec 2026 13:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 185B2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CO3F/Y4S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797169276; x=1828705276;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=dAjG1pavZWuxUC3CFjaR6G/OdBnHhkEC6GyPQKged54=;
  b=CO3F/Y4SCZBwocFwbIHDYD554w73rcUwl61tMKphUkV7vWDfHvFbucWd
   Vt8zJn4IK+beEwjikpVgPfoh/uCCG0c8w1KVA65lpURN0dzsV+LHay1iL
   OBDYGDpDW/UgXHE5c7am3snxRBIPswr8+cgWcgKc7kZLg92bLIYgCzzx2
   PJWNnBq8g5ap31x2rGM06dZS9FIGPLjbUaDe4SdlnNr6OB8WIxM9mtl7P
   OSVxDW2dHouA2YgYiVN5G4C4+cAOu7DRrJUeCwwZZDGUfv4vaazeW/P6i
   uxz+17DMQ/n+jZW9M8t4zRKaQPU7PzNlYBgBIta+iVztiGes+yy+aJ02S
   g==;
X-CSE-ConnectionGUID: 3PBk01btTuKBHUFP0DPAdQ==
X-CSE-MsgGUID: aOhqwA2CQ4mrnVpZBVAMBg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6213681"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6213681"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 05:41:15 -0800
X-CSE-ConnectionGUID: BLblHMc+TbipOwv0ElLwIw==
X-CSE-MsgGUID: 9mRgnIZkT7202X90tmLXzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16285358"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.96])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 05:41:12 -0800
Date: Sun, 13 Dec 2026 15:41:10 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: antoniu.miclaus@analog.com, nuno.sa@analog.com,
	Michael.Hennerich@analog.com, jic23@kernel.org,
	dlechner@baylibre.com, andy@kernel.org, linux@analog.com,
	linux-iio@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] iio: filter: admv8818: init lock before clk notifier
 registration
Message-ID: <ax6gdinucohYyNz3@ashevche-desk.local>
References: <20261213-b120-v2-v2-1-b40f351b05fc@stu.pku.edu.cn>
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
In-Reply-To: <20261213-b120-v2-v2-1-b40f351b05fc@stu.pku.edu.cn>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 13, 2026 at 04:21:19PM +0800, Yuanfu Xie wrote:
> clk_notifier_register() can run the rate-change callback before
> mutex_init(&st->lock), and the callback takes that mutex.  Initialize
> the mutex first.

...

> +	mutex_init(&st->lock);

Why not dev_mutex_init()?

-- 
With Best Regards,
Andy Shevchenko


