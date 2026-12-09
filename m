Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828477;
	b=x23P4bKROc3815NlwZiiiRKvEUgkYcIGE/wFeIGtdiqJ4/mPKH2+LLIj/z/7szE/E2TA
	 C21eezdzqIvQ0ZEGhqDrbAd5e7KN3B5NwLOLgjBiA13m6JL1GvsY49TQRTr/vjdaT9C86
	 ZJH8VmPPXZvbBdOMeX+JJztLFbZbxmPqSyi5PapF4Uq4MIH867X0RqmurWBZBBUQnw0dB
	 A2zebUEeGrOdW2BWH8qLi0+/9EVsF26neqd/ggUiORVx55PJO3EYwgUevKsaMKGPumyUP
	 m5144nEsAqK97AzjEg5BkodW1txdqks0KymwHRMeRVRVggkqPtZdTDZI4hEYiC/IaeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828477;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=syk8sliSRFBptO9M0Cp/IvFML75XWVVXJmBb6w8ooA0=;
	b=uJJKlxvTS5qHcoTELNmH6IEWilmtunwJcOOeyKvuS+aEcXalbRucqyINAzUUPxgBjiIb
	 QaBU59rYE4aFo8gTh7FR4rHIIEOGupZsHeGMds2eMcm6ZFeVfNSp9OyyN0GsOJ2MTIJje
	 yEyhdmva/ZYFuaH7ZARy4Yy7BfzeXCC6XH1zVR+hoIVbO8hPSeXxK5kF0wzsbEiNgHpfh
	 wgu1JsmCmoVr1x4gorRdeoYIATbyQh8rbDWvyUhGOew2MFWhvxwwGj8kF1/R2ziEzcg7U
	 qXkiWocQXnRaa9o2kNnsjUlhUHoXlpyRdiTsT6IwSpDmrxcF8pVh5/eQnER/wQQ2Pog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FXlGvYXK;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC29606A31D
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 15:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FC29606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FXlGvYXK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796828476; x=1828364476;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=syk8sliSRFBptO9M0Cp/IvFML75XWVVXJmBb6w8ooA0=;
  b=FXlGvYXK1oaBnZYei0zeBytN82yyQK2ecVNi4Z/G8X9cdsoF0AD9kFXq
   gn+SaUhAr1MfOPWcqwLbvEuQtPJ+Jau0545NZgJugSh3FJAeNDPH4OCJy
   P8871uYTHN+oBvXKKM/X7vP+81DNdoQlSrmMK9lXJXbePjCc7obnt//tl
   3ysYp/hgeW/Fy5NmyCPAEmMx51yHYv6PYalX/m23tMD7U6+nRCbKkKJy+
   JwZFwRw1dR8ekeoY8WAbzeNvxzD8UmqWQEk0ct1vS3XNTVkLTjns4HZQ1
   4Ggq/WEWQrE2TpOjY9vXVH4lVf+C7poNgCWE1WSUXksw6b3i2mSv/H9BN
   A==;
X-CSE-ConnectionGUID: 7UUIHTIKQfeliZw3yTcMMQ==
X-CSE-MsgGUID: v9flHW3HR56k6u5l/E221w==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5740072"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5740072"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 07:01:16 -0800
X-CSE-ConnectionGUID: ra3PdSS0TcuZWMtIpUonVg==
X-CSE-MsgGUID: /qCHN3uaS123U8ujlvsY4Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15691370"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.67])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 07:01:15 -0800
Date: Wed, 9 Dec 2026 17:01:12 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: hexin@hexin.host
Cc: linux-iio@vger.kernel.org, Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>
Subject: Re: [PATCH v2 0/2] iio: accel: stk8ba50: support mount matrix
Message-ID: <axltOAme6C_tk3ft@ashevche-desk.local>
References: <20261209-stk8ba50-mm-v2-0-15588f022d0b@hexin.host>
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
In-Reply-To: <20261209-stk8ba50-mm-v2-0-15588f022d0b@hexin.host>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 09, 2026 at 06:19:05PM +0800, He Xin via B4 Relay wrote:
> Split out of the 18-driver series at Jonathan's request, so the platform
> that needs it today is not held up by the generic handling of the mount
> matrix in the IIO core.

OK, it's in a good enough shape, we may add more patches later to move to devm
and dev_err_probe() and other cleanups.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


