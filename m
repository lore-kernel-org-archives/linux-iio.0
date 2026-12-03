Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307986;
	b=lclbeH6bt4B3Y2DoU3zI9M7JTroinuiHf025e+IGHqxQxf/x3o/IiVhEieHv86wyMjVl
	 bCyRqo+PPpboZMo6LiaxNBp3gxPXLE1fOOI5Ymlz24OgAxRVL9UW9Yu3ciCzLjiJ1aUv9
	 YU9yzkfo6rKtn9SsYYp+MdFNn9fLr/HnOJKItLhSZAXgN6LqDP5BvrNI42xJu96LzizTD
	 UtHdu2ZLKz/sb6S+wKbpJoV2MySFgSI58/au7tpfJ6uD+hu+pVSs2C5J7S9Y+tGUM/vCZ
	 CyPebj54OGeNWVf4IAoFEH5KmzQ/zbAWJxPhGOmG2r1Q8yAgYkTNGFzefbI0c94vNiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307986;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=YN3SIgJ8zPkUhYXSIpRaUBnQcIqQHiMKMCwOcnT7QTQ=;
	b=lIikHv9gJGvkqEg++I3tzbCxKY4clsnu+us1/eyYM58sy7jw1OXUn2HOXOk1OPaeq+xj
	 XyTJn7baEI5v8+R+P/8f0MJhTGiOFS9faIGZmXtbyhRp769myqucNXhxolSa5S9Y+ixhU
	 zwxR6jXw1Su+BmpKH0LL44TWTScI1pdXVf6hlermSmFraUxzbRjmD8HAmOys8LC4N7YhH
	 S7nB/ed5k/gdEYdbmgpaGD8l3csa4vL1kvR79b8Fb2rmyzy2CiZzC754sppk8Klf0quJp
	 fewFQbVnamx4I3+MHJNuTd3L5ZxLUPwCeRvFpRcWIQbISJtUcA9WTLaCb5CxB18lprg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ltaOnQ3k;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E44606A322
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 14:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1E44606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ltaOnQ3k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796307986; x=1827843986;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=YN3SIgJ8zPkUhYXSIpRaUBnQcIqQHiMKMCwOcnT7QTQ=;
  b=ltaOnQ3k/j98/Z9UD1gjvqJe2nxbBPXRMkckWwnJU15g6txkVAe49SUo
   /lnYEXxQaepsW6rnfx6R9GZIwSfXKJmJ8WUqUpT6k0zhqeCEcJHHogWge
   mybvrMs80ZI1Obt/aH8J4HD78TS0cGWFjvnSq57WinfGG8p7T7aBYNq3J
   h3HKfX9WtXM+BZXRJ0ykAZpgML5tnra9hdWHzSyNWXWh9uMwr2Pxumaaq
   f5fT5ClXBKR30eahER5U77jy+nyoKlQiLitsY1j3s92AnahDdHquiPwKk
   EnANBxw9oUYVJypaoWttXxxzpYny9ikKA9yApwVXKiAPAGCDTXQNd4s/+
   g==;
X-CSE-ConnectionGUID: teNiw8gtQ2Oz98sT3lD77A==
X-CSE-MsgGUID: ZGoAUY/vQ4y6ZutR1hO9vA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5175423"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5175423"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:26:26 -0800
X-CSE-ConnectionGUID: HWKhBgDHTW6l/z7O7rBUgA==
X-CSE-MsgGUID: 76+p35vFQue/VbsxMEHZOg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="15795197"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:26:24 -0800
Date: Thu, 3 Dec 2026 16:26:20 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Jochen Henneberg <jh@henneberg-systemdesign.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maoyi Xie <maoyixie.tju@gmail.com>, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: imu: bno555: Fix reset pin operation
Message-ID: <axF8DAZgofjAIUnJ@ashevche-desk.local>
References: <20261203104944.17606-1-jh@henneberg-systemdesign.com>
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
In-Reply-To: <20261203104944.17606-1-jh@henneberg-systemdesign.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 03, 2026 at 11:49:43AM +0100, Jochen Henneberg wrote:
> The reset input is low-active and this is how the dt bindinds example
> configures it. However, the driver code treats it as high-active
> because the gpio functions set the logical state not the physical
> state.

Please, just convert this to use reset-gpio driver and reset APIs.
It will be better and might allow shared signals in the future
(if ever required).

-- 
With Best Regards,
Andy Shevchenko


