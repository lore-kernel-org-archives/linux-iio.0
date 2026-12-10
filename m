Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917030;
	b=sHglY+ydPJTM1HfFgsoY6azdkm5RttSv6M2hMlyYEPO1zudw5OLZRJ03Lhulk+ZtxX2R
	 WWydohGJjbZLlNf4G2hTXfvbS7oUfdpxj3RiRd8dvvW4XTjGCtkBJjWEJJEfw9A7+rOpr
	 qTTQOrZ5doo2Cj9QgZKH/hOQwHS45kZtLoIPuGtQ/U3+3AjdJ3GCtTguWh/OL+pq3Ylzl
	 t2P6hHjrkHVzjzWmBBYTTuEmc2BdY2C2VnUOpcsVqxfRlArOuxqsrMnZyX9Ms/FlD9z3Z
	 tKeoqm8xLgMSjBDwTC9QTZ95xeLjSlpkU6fUjhNddvAr8y3r4Bg+nLwcqdCnDfj0QUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917030;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Qub1S1TcWjUuUTMo8vH21v9vU9HzI7eLvpNlADZCsdc=;
	b=EeEbutkXA5ETxlmzrghBwkoTsT3wd08tpEmCBkjXJGUZXXWwKdr00oM3Oka9TpWupVcH
	 PGQgGIR7wykYTorE1O7zqQhqLATXOzTqaaNGXEkbPMvSng5Q55BKXgeBFtEnFq7hYhplA
	 ssgu6YZTURDIsH/kJA3vbWuqyCup6RPBl2GMwH2RAq0YVN7r+JbvVcCv/gF2E7zAOAdnX
	 dp4stfI6ZIcsCQ+O9GOVMbC3KoWcHlP252XvRRHMLZZ2w6UgMVuhUuaANJxxhUeSLquKF
	 SSSYHpKKQYh8lMTlxOekREPrZzWP0/cw1/ElfCpTqVeblLs1uteGYrrNyN0LcO9v3Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q3oDmGnq;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B9A606A31A;
	Thu, 10 Dec 2026 15:37:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4B9A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q3oDmGnq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796917029; x=1828453029;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Qub1S1TcWjUuUTMo8vH21v9vU9HzI7eLvpNlADZCsdc=;
  b=Q3oDmGnqRcbvXjQ7KZu9eE6Rf8D/InsdK/LSXaWLDlaH2xCokDuowPdn
   qKHN9ieE8bo56mLW6ndnLnMFzfwadxWGS28ZSwYCh+b3/TVNtc5W5f5GK
   H5SrKlVinX0oyREITMYP7bMKiUPp6CSiniLoa68+lZMFfAn/xuylZO0RA
   WZYWD48ZsE0vAXvkqQEQiwqTC3JFrZyFw8pKrXS+6Iwljqu0p96RFStx7
   BuibYklj8eu7SU59HAqC0LEVyOI/nfUhIstoCMa15K0NxYHmwji6CrGJX
   AlM3dwQv6nbWIJ/3vEBCQgLKzuB/KC0A0eSRaV/MksN6L3pmKq0Pw9Uhn
   A==;
X-CSE-ConnectionGUID: nHc4D9RaTRm0X81ARMbrAQ==
X-CSE-MsgGUID: vliLZ0G1RwaPRtn8aQc5Ng==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6028245"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="6028245"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:37:08 -0800
X-CSE-ConnectionGUID: F7ejZxMuSU2Kcy0F6Z9A+w==
X-CSE-MsgGUID: n4/GGHDHTNakwAR1m/b/ug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="16023043"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:37:06 -0800
Date: Thu, 10 Dec 2026 17:37:03 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Jaakko Koivisto <jmatko@utu.fi>
Cc: Andreas Klinger <ak@it-klinger.de>, Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/6] iio: chemical: sgp40: Replace manual locking with
 guard()
Message-ID: <axrHH1xpA3EBqo6V@ashevche-desk.local>
References: <20261210133756.1122466-1-jmatko@utu.fi>
 <20261210133756.1122466-4-jmatko@utu.fi>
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
In-Reply-To: <20261210133756.1122466-4-jmatko@utu.fi>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 10, 2026 at 03:37:53PM +0200, Jaakko Koivisto wrote:
> Replace manual mutex_lock() and mutex_unlock() with RAII-style
> guard(mutex)().
> 
> Extend the lock in sgp40_measure_resistance_raw() to cover the I2C send
> and receive cycle, preventing I/O-errors if the device is currently
> running a command, or clobbering the output of a previous command if
> a new command is issued during the sleep-period between i2c_master_send()
> and i2c_master_recv().

...

> +	scoped_guard(mutex, &data->lock) {
> +		x = ((int)resistance_raw - data->res_calibbias) * 106;
> +	}

{} redundant.

...

> +	guard(mutex)(&data->lock);
> +
>  	switch (mask) {

Interestingly in one case you went into each of the switch-cases, here is the
opposite approach. Any justification for inconsistency?

-- 
With Best Regards,
Andy Shevchenko


