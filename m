Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682700;
	b=r4MUiXibibCnE0L2vGlo6wgRKODSTOCV6UfYGJGDjzUHghQLI4O3VSfNBTtsprkmRxoX
	 8pITj9xh0DEn7y2rM07AUswars0903ogtqcmbwLWTEuVVaI9lhDLGAwtPG/JwjMT2ys50
	 QVpHbx7svCV/71qZdC1BJUpNsQvOb5OKV6qdN0wh/FD/CRfmwnVnMEWbnzVPM0IyNkEA8
	 fFPLG45uLH43YKWAcTKVP9WS5iTMH1S4vbu7ZNKQxFK7wLtwwSTtwQz9WgexqKT24SvLM
	 NK0mXWn+PE7smEUitVv3/Ie9/Gvb2DSMU6PoAfvvLGWZGzRvftXhD9/05l15Ig80gSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682700;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=9ZnoSJFbSQ/0WEPCYdR05zFnuTR++CXq5+BDznXbjEY=;
	b=xUl103lwQbHSoCx0XpIbAmCyYAZnJ+KdOw1cqv2pNYXyKRK9xPm4jsW5acg9HuNR1VcI
	 E0OMRaQB8mDm5kfjsNW8HGLfeYK3tiRLn/h4MF6H/cS2XsfsNr5j/0ZI/wrnIXAm/xZZ+
	 n5yQebKrEL6u2pldSsSqRlwtG7knBxMgc5SwsREVWk50KSXLccWLqEkrQqJd1cVg+4AIi
	 o8rwz/0wVLLeF94eqGTOypX+M41qIRcBpzegfnX45G2FGlH1w92+UVbfPoRKOOySaZxDs
	 xwd3Noz6y3k2nY342lZAS+eoukMDnCOkmH+yXIcAOPsTp5P7eoXaghCU4q0ZAliffYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Io6VgmMU;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2113A606A687
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 22:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2113A606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Io6VgmMU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796682699; x=1828218699;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=9ZnoSJFbSQ/0WEPCYdR05zFnuTR++CXq5+BDznXbjEY=;
  b=Io6VgmMUfvx4qp74vrRecAcncsyMn9rU1yqpJ+GrQkZNfCCjOkuYMNl/
   Ubbwy4wiTTh9Fs6CSiIWN2rLWUCa5UICfMWbuQoks571/2apJPN51Wcog
   9TdYO6pJwSZnUgktmS91v5ckk8PScteH1+apyNy/MK2LG5f2yWUJCy6SR
   DysVCDHOU34Y+epS6LbFeAtqNWV3e4hix3K2uWM8o10enarm48dWUHpue
   qERirTSNabec+gv+XFnDPDRfgDkA5UeHVWhaFQEVkr80gwY0SL8PA4pmB
   TvYRy143EiKm72Bvy27Xa6NRubS8wQeMy3Np4mBOLCkhB6dB7xKx5l1FS
   w==;
X-CSE-ConnectionGUID: pW0TdbJ7TTO47Y83EZEqjQ==
X-CSE-MsgGUID: lJDD+6KuSzWL4irFnc7MqQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5528216"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5528216"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 14:31:39 -0800
X-CSE-ConnectionGUID: GFyKiiozQHGdX6kTBQkM3A==
X-CSE-MsgGUID: R4/AVevoQqyWkXfZDkMI7g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14677674"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.95])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 14:31:36 -0800
Date: Tue, 8 Dec 2026 00:31:34 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: weidongw@illinois.edu
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	Leonard Crestez <cdleonard@gmail.com>, linux-iio@vger.kernel.org
Subject: Re: [PATCH v2 2/2] iio: pressure: hp206c: Use a fixed name for the
 IIO device
Message-ID: <axczxjoQltDMbW62@ashevche-desk.local>
References: <20261207-kbug-l2432-v2-0-bc28f39879f9@illinois.edu>
 <20261207-kbug-l2432-v2-2-bc28f39879f9@illinois.edu>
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
In-Reply-To: <20261207-kbug-l2432-v2-2-bc28f39879f9@illinois.edu>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 03:15:50PM -0600, Weidong Wang via B4 Relay wrote:
> 
> hp206c_probe() takes the IIO device name from the I2C id table entry
> returned by i2c_client_get_device_id(). The driver supports a single
> chip, so use the fixed name "hp206c" instead and drop the lookup, which
> would return NULL for a client that matches no table entry.

Yep, and if we ever need another one, we want to have chip_info to be present
that provides a name to the IIO core.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


