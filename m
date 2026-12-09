Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828820;
	b=0WoDC324Qx1BAtc9HibD/wqyNrrtv7xEUi6+dhuPj+YOkDlmDPfYj9yH54k2UM1jYrP3
	 bGflI11ZWkUU3nsKK+UTK8lZrwZqUZFEc4qZ2poZewtAIgkGnnyEWhU+Y6TdOdclmOUka
	 9LnUtopQdrUEOnOda8+0oHQt29XqOA+k7EfgHUGiMxSvZF/XzxmnDQRuV0UwMqf9LfgfE
	 EJ6Q4aOxg9Fuf6SkuKjLJveQa7ssV7xCO+cvmBqMZY5P1q/DkIJygDQtO2D8E6pU3YElg
	 TaFt+V933+/orUd+kDnrEN7Irvtm1dYrMqLJ+sR3feUFOJzOKXZluiBfspsxyO8tZhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828820;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=OLxNRmI8721RRSPZN5YeKy/tVA2PMKZ5nd8D7MEs4HQ=;
	b=q1S2BNJeAFr60niNTEFpzVCETqnorMLaAUF/3/9o79UbqJVoPySbC7DO2yInZmb/ZhCH
	 EWg3kZFaIFFEZ3jz+oGrf1ocM0gI8MEUOSvnUQpZWiWvve0UCQ988n+/EXaFW7ehjt6Qc
	 VjIcue7SfVcV4zOcgAZLoxefoG4exZc/E2FyHZWBIj4LVPdvTPlAkCUH4DLfMWMO/Le53
	 u54WxrbHV+9I7jzlPh45M4/tE11PB5qVH8pj+RezAb0Ow5hWtznPU8AUZJNG6693zYBZs
	 GFzlDjvGoj33fpN7XZ9sKD9RfWjgJ7zb6UjSEk8MRzlVz3ValkNf0wXBvcpgdNpecqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FhUKxwP6;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF3C5606A31D;
	Wed,  9 Dec 2026 15:06:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF3C5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FhUKxwP6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796828820; x=1828364820;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=OLxNRmI8721RRSPZN5YeKy/tVA2PMKZ5nd8D7MEs4HQ=;
  b=FhUKxwP6YE3knwFWJPY6oR57Lg4kcFj6OgEVRRi4QSt7Rx7SN6JmqNTs
   YwPuJbNSbgytUOx/x3PEDrYVBIzHFh+S6RTOgJBlfblQzb6HZZ9ogOYFe
   nlQooIN8Vje0uCKpID5I0z959mEgFzTTZWfCzohVlSYVWCc/BheZ5r7uA
   Ts4h/otd0N7Iw/nzFO83G3Q/6nwfgFCuN9cOjpc+e2C0sEirpfWy2VnwJ
   l5gv2jtcorBr+cmaO/QmptuQQoN50PE23zytcjspvRf7zG6Fvj1KKikeD
   z42CnubIMqDArr40l5UbII0Aeu3CBHvxuspCIpKgxTpbh3LOilCtqxsTn
   Q==;
X-CSE-ConnectionGUID: z5Rez24fTgq34QjJ7+rnpg==
X-CSE-MsgGUID: K2dP/KEkTEi3ynboAbo2vQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5824502"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5824502"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 07:07:00 -0800
X-CSE-ConnectionGUID: snJh0MPqRF22wsEY6nsxDQ==
X-CSE-MsgGUID: T5vGQfbOQMKgvCHaxR+oaw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15306795"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.67])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 07:06:56 -0800
Date: Wed, 9 Dec 2026 17:06:54 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Arnav Kapoor <kapoorarnav43@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] iio: proximity: sx9310: use an int array for the
 sampling frequency table
Message-ID: <axlujnubQ2E2jEjp@ashevche-desk.local>
References: <20261209094636.7679-1-kapoorarnav43@gmail.com>
 <20261209094636.7679-2-kapoorarnav43@gmail.com>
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
In-Reply-To: <20261209094636.7679-2-kapoorarnav43@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 09, 2026 at 03:15:35PM +0530, Arnav Kapoor wrote:
> sx9310_samp_freq_table[] is an array of struct { int val; int val2; }
> that read_avail() hands to the IIO core by casting it to int *. That
> relies on the struct having no padding, and the cast drops const.
> Declare it as an array of int[2], as commit ca86ac56df73 ("iio:
> proximity: sx9360: use an int array for the sampling frequency range")
> did for sx9360.
> 
> No functional change.

It's not a tag. Missing blank line.

> Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>

Otherwise LGTM.

-- 
With Best Regards,
Andy Shevchenko


