Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798540273;
	b=fk8ypDCVgMJlkPdxUmMxZ3cQNCWFS+rzFwPZH/PxTv96+Ubf6U7TRFI0tth1TMPgKDll
	 0crK+Nu2kLvyapTeZXjFIrNQVxnHjw2vWmj/H5UnYeDWuOHsPDrf8r9P9H8nJEM2iEiZ+
	 /xNVNgviRJv9vMEKsKL4mBmyiIV3Lgohnt79oA3zC/hbaQSJpBFHztm/9Fe2Ud8Sfw/Q1
	 EQLaEzvQ9HV5nIbQygZqcPoPCRWU/XhxbMBfe3ug4KTubUB51g1TPi0tYyOzCTrPKMVNe
	 d+RTUsL/DB4tgBqOiqdLi1L0IqSLePBE74OgLyXf7m+h5X+Y67Cy2IVPvHSmWQ1aBIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540273;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=3f5LiXiU38kpSrVEAlHUBxggAazsJ1hiAXHdGsY25zM=;
	b=rDEfrdAZN2g5l/2N1bZ9DV/Skhuhv3nJwTTyzn8guR2hv8NumcPxbaffkYmzsbn4Vx+6
	 0UxDHD2J1BtD/86d8AJEcqw9qi6hdEzpZdDMU2POKHf70AZJ8PZZnTgSL3LEMktaQycKl
	 8ilazlGhst8u8wsZPLDDb8mUS9WU6wEwKZNyCkB2SeVJclHwyPZYVWgl1qEND0NFPWnBh
	 d4fihCiNgLxIT2dQoiGPAxWO4LLH93tw2BMS20H8/c5k6SulYDAiZmSXUWyPajJuL5j82
	 3KWA8rVvfb5UJleO/s1Xd/aKUqjEzb2xNJcZDD33EWd5ox38agObTgNHb2KxEbxvvHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sso1Xfmz;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E399D606A31F;
	Tue, 29 Dec 2026 10:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E399D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sso1Xfmz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798540273; x=1830076273;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=3f5LiXiU38kpSrVEAlHUBxggAazsJ1hiAXHdGsY25zM=;
  b=Sso1XfmzctW7pMu+KLyGbqJD+g5l5/ZlEnGUx0pWRMrHDSNjv/svY6Xt
   HCkVeb/KICNQfVL/G1pa511W4u5ApnXtx4kHz0+u10GxHLBtS6Zt0cjTH
   PvuWpYOmT/gymsC53KHwL/nnIQdTvKXywjOIhmIa+muCm53gXJwMCl5A2
   zolO1wtuj7uHLMDKss49lnPxV90KJvWwPfX12ghHIBulbRKVA1EgqUO2E
   BFK84srveoM0S1zZ3zT/AbNZE4Ui7Sf1FtX9n8tR+I0v0eUiooGA2v5tA
   8WOY1HNCfNMKIWGDbzOYKOKbP3cPH3LJa2oRpZQXIDlXfHRKxgP7ISqhM
   g==;
X-CSE-ConnectionGUID: XHfcbRoTQ1iICSP5LuG5+w==
X-CSE-MsgGUID: bQZZVtV1Sx6rLcHEN4tHgw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7409275"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7409275"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 02:31:13 -0800
X-CSE-ConnectionGUID: XmDqIfskR5e2nR1RL9kfwA==
X-CSE-MsgGUID: LEK0HjHLR36Zjvacn/F+cg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20113764"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.230])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 02:31:09 -0800
Date: Tue, 29 Dec 2026 12:31:06 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Jonathan Santos <jonathan.santos@analog.com>, linux-iio@vger.kernel.org,
	linux@analog.com, devicetree@vger.kernel.org,
	marcelo.schmitt@analog.com, nuno.sa@analog.com,
	Michael.Hennerich@analog.com, dlechner@baylibre.com,
	andy@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org
Subject: Re: [PATCH v2 2/3] iio: adc: ad4000: Use HZ_PER_KHZ and HZ_PER_MHZ
 for sample rates
Message-ID: <azOL6qsGKfMWswIc@ashevche-desk.local>
References: <cover.1797985718.git.Jonathan.Santos@analog.com>
 <ebb3b9c9e8e8854fcd356f42e1a5fc0b3900b3ad.1797985718.git.Jonathan.Santos@analog.com>
 <20261223172956.2760c3b5@jic23-hlaptop>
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
In-Reply-To: <20261223172956.2760c3b5@jic23-hlaptop>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 23, 2026 at 05:29:56PM +0000, Jonathan Cameron wrote:
> On Tue, 22 Dec 2026 22:34:03 -0300
> Jonathan Santos <jonathan.santos@analog.com> wrote:

...

> > -	.max_rate_hz = 1 * MEGA + 333 * KILO + 333,
> > +	.max_rate_hz = 1 * HZ_PER_MHZ + 333 * HZ_PER_KHZ + 333,
> 
> I clearly missed these when reviewing before, but to me this looks very
> odd.  I'm keen on these constants for avoiding counting lots of zeros, but not
> so much as a way to express the 1, 333, 333 in the above vs 1333333 which
> is same number of digits to count.
> 
> Maybe others have a view on this? 

Ah, I missed that.

In my point of view it might be either a plain number here 1333333 or simply
(10 * HZ_PER_MHZ) / 3 with a comment /* 1333333 */.

...

> > -	.max_rate_hz = 1 * MEGA + 333 * KILO + 333,
> > +	.max_rate_hz = 1 * HZ_PER_MHZ + 333 * HZ_PER_KHZ + 333,

Ditto.

...

Note, that the original code also prone to the same issue, so it's not new.
With that being said, I think this patch can be applied as is (as it does
not change that approach), and a followup to fix the unreadability.

-- 
With Best Regards,
Andy Shevchenko


