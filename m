Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049803;
	b=K6XJxHN0Ivg0JVvLF3Zso2ZnZ9u7H16B+JkaJoP/mIeaej4I5rP8k6uLvfchKSA43F6w
	 C1fx22DvRu6GnbctCOjvl+BpiI16OT+eyhxhmJ2EuIPlsJJe6dN/K3H+dexccuusIiKQC
	 BOjX1Bxgo+5MgtnQb3jMDKIiGXl6jz2mnWNklROidrqOslcb0yOh01JhyIdimSdKcjt/r
	 YsTJUe5PeOTeAUBJLHiirT0/rIiefu01ukRyDMBxWtTI1ZqNeZNBtwDI8XHSR7h8B5uhv
	 ze4rmydi3NhjAnUz/1g+4fSpE77rLWGeZ1A41fNeu06LWbuVtW0xB5B1VKAJQIt3IcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049803;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=+pizEyKjCG4c1NJ/CmI/jMxNVpapR2EtOjs+8hEPUSM=;
	b=U9IBjn7SApkq5Vti+AgASPmpcxWezZ0PSIjIfth2O5FYcMN8ZpOiMnXvbp1/ZB8IPkqG
	 awjZjN+8bsPOVI9k7A/4ZRSJdNaB+ht84SZmNMka8eQHtqIHiL7CKMYE5ueZSkVw2ipls
	 2QKd+3HNyi1Es4lN/jY/X32in7O8kv6kd+zwYoPTLxyQ+VpOBu+6/FC/olyviM5mBklLG
	 2PmSwhSE4FOR48HZ0s59dH+IWmogMaUkgR/l4Uu1VWSrelO+wInGsCYrPtl6U3+ht8D9/
	 9DbSWhnijXKIJxhDBjWe8lOt1Ns6Qeh43/VI8JYzAZdHAoIs/yVNwDh937aReYIq/+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P1kJ2pGV;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07287606A335;
	Mon, 30 Nov 2026 14:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07287606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P1kJ2pGV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796049803; x=1827585803;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=+pizEyKjCG4c1NJ/CmI/jMxNVpapR2EtOjs+8hEPUSM=;
  b=P1kJ2pGVJ6uCRv0KDi/i0Kc14MbpA30TfQ8RCHu24inaBKTab5B3MwXX
   20Rmnf3qhktXrqwMd6MX3G+87u6fVhcOxZskenyGSYk+/EtK87j42McWC
   HAvYYwAJKHEsDSqqmP/91bJQ94IHI4xzghbfbwDQtpnhkcSy4WLPAYovh
   j4AMfnN1OMQn+GCNw8D+O6es8147fRwf2yaFmPZeWxRnLHqSkBjAB1/Co
   wdWJl/W4NX2E+dx7euBf9L8n+HyEXEaDHsxqbCmeyb3We4C1cCg8QIDm/
   mxz8aXeXYzoaIrt77SmzQTKKdwrxUwFnlLIxo6SitSv3nmKFB/n4774/P
   A==;
X-CSE-ConnectionGUID: svDv+7G6TUa4QnSa5xNbhw==
X-CSE-MsgGUID: /SmtxtbZRs2vO+V1hLmC1A==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4815654"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4815654"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 06:43:23 -0800
X-CSE-ConnectionGUID: 4QPd+J+4R9qZJyGHn36MAQ==
X-CSE-MsgGUID: wOPHGYSqTUyaAVlfDF+hFA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12748342"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.117])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 06:43:20 -0800
Date: Mon, 30 Nov 2026 16:43:18 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Arnav Kapoor <kapoorarnav43@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/4] iio: proximity: aw96103: fix diff sign, missing
 config, async config lifetime and event values
Message-ID: <aw2LhoyHkIwbU3nO@ashevche-desk.local>
References: <20261128115144.557411-1-kapoorarnav43@gmail.com>
 <20261130003429.56d9f42f@jic23-hlaptop>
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
In-Reply-To: <20261130003429.56d9f42f@jic23-hlaptop>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Nov 30, 2026 at 12:34:29AM +0000, Jonathan Cameron wrote:
> 
> > - 4: kept the explicit range check rather than FIELD_FIT() (Jonathan):
> >   on 32-bit, FIELD_FIT() shifts the value in a 32-bit unsigned long, so
> >   high bits fall off and e.g. 16777216 or INT_MIN pass as fitting the
> >   OUTDEB field and are written as 0 (1020 such int values for
> >   GENMASK(9, 8), 16380 for GENMASK(13, 12)); on 64-bit it is exact.
> 
> Interesting point. I'd never looked at it closely.
> 
> I wonder if their is appetite to fix that?
> Would simply shifting the the mask right instead of the value left when checking
> the fit do the job?  That might end up more expensive if the aim is simply to
> avoid overwriting other fields as the compiler might figure out how to combine
> the guts of FIELD_FIT with other necessary steps.  Perhaps have a play around
> and see if it manages that or not?
> 
> What do others think?

Sounds like a bug in FIELD_FIT() to me that calls to be fixed.

-- 
With Best Regards,
Andy Shevchenko


