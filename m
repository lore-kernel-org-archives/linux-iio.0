Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337181;
	b=ZyzAoo4lLRN3VZG8eUOEiINzt4zC5BDz+pM6+Gj9uLjOGz/rvIt6DcPEopFfRAkr3E6G
	 dMLNyw+WaRK7DZWW+edCnwCuoUFxw5QkLqGUI833r5fgPsSe5rEy3vQkOjVq3+oIEk9Zn
	 uiQxf6dBOdMalz28fvyYCiXqW2N3smbtIGSrqLVEhME+9SZgAlObkPIsQX/OGV2FC6R5Q
	 sihEK390Qy2BWWAdN14oVmYjvbhCZAiqfwP4FViE9Z8LEdYOOWZJhHaxFtoVTsJK3QtQ3
	 CAKV9Le/e53JwEoebeppZgef5mQMRWBpS+MGHN+XHEmoV62SNKqioN8JmxzIlMBZfng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337181;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=wRVleQHHnp7fdZyRYMWtOIYbEi8/tzUNYrOZgMsxzDo=;
	b=G2gBajlUAazQDhmpS7aoYUgoW+arNR2NBGj49NvveJ1iuDeT6YMbO7BGkb9tcpp4Dchl
	 MBeeS9e/7Gi/pfIRtwvjZSwQFtVxsvj1dTDmT5cSNmSN81YSQuDW1tRKvy3+XhIqjA6tn
	 WCvPR5k4CcdbPK+O8tdjydGWpUEzjx62IjedaAPZLEpnE5BJyI7QYcdoXiRWDpq4gRRTw
	 htG6UA13EZ14DS1BCKd47UD2eQSYmUnRqScCse7ig3IwbkcohlsmRHfKIVpmDAdL0kmS5
	 VpOr5QQ49SBsy89F8Muvd65asG7nHjofCPA3OWl/1dCEfS7vr5zuIyry9IGqvwRzMGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jUkjnIU9;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE64606A31D;
	Tue, 15 Dec 2026 12:19:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EE64606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jUkjnIU9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797337181; x=1828873181;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=wRVleQHHnp7fdZyRYMWtOIYbEi8/tzUNYrOZgMsxzDo=;
  b=jUkjnIU91MWyXJ4Gy0C0I3vvPtnWwT4xGmZwCfxDojrg8czVfTP35pzb
   7isUyw05TJQwyhxaqUuNZazrua0cabU3zUnfWzfQoivQCg5hohuRvvZZ+
   uLDXqMJCZwyMqg/srQArA/v20T8xKzxgNp/2HHycRcp+JaEGk5tY8PATK
   0PWkVZGXKD6qXH0c2vVLUifmWnIlPB9ulhF8rQEHtZKNCfkG5Zjzdl+C0
   eHd6q6AtKcjyVrrP0NX6IYRbeYR1eevuDsm9BspjowH5gv72YURnhurdL
   zuqEe4aDvwqXMaDbX3njZ928lMJ+sAnb6vppUCaZHLJIL0uFuoXMCEVFU
   g==;
X-CSE-ConnectionGUID: iqEuk6w4QTahx2OPQCZuFg==
X-CSE-MsgGUID: u53QfZADTOWsU7oKdluxCw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6309555"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6309555"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 04:19:40 -0800
X-CSE-ConnectionGUID: l+kvzXzrS3S/5sgUTA7OFA==
X-CSE-MsgGUID: 7jW2o3dbTtuyZLaqLSiPQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17056926"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 04:19:38 -0800
Date: Tue, 15 Dec 2026 14:19:36 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Matti Vaittinen <mazziesaccount@gmail.com>
Cc: Matti Vaittinen <matti.vaittinen@fi.rohmeurope.com>,
	Matti Vaittinen <matti.vaittinen@linux.dev>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: pressure: rohm-bm1390: Fix temperature reads
Message-ID: <ayEwWK0a8ACwa3zh@ashevche-desk.local>
References: <95d8349bc0f3bfc5c07eaeeb20b16e4b759e9e02.1797318760.git.mazziesaccount@gmail.com>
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
In-Reply-To: <95d8349bc0f3bfc5c07eaeeb20b16e4b759e9e02.1797318760.git.mazziesaccount@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 15, 2026 at 09:15:29AM +0200, Matti Vaittinen wrote:
> 
> The BM1390 data-sheet says that the temperature value is a signed two's
> complement in the two consecutive 8-bit registers. This is also what the
> scan-info in driver shows.
> 
> The single-shot raw-read treats the register value as __be16, which is
> unsigned. This is then byte-swapped to host endianess (if needed), and
> stored to an int. Storing the unsigned __be16 to a signed int does not
> do sign extension because __be16 is unsigned, resulting negative
> temperature values to be returned as large positive values.
> 
> This problem is present only for raw_reads of negative temperatures.
> Buffered reads store data to 16-bit buffer, and correctly mark it
> signed for the user-space to handle. Also, all positive temperatures
> from single-shot reads are correctly returned.
> 
> Fix the raw-reads of negative temperatures by casting the 16-bit
> unsigned data to signed before it gets assigned to int.

...

> -	*temp = be16_to_cpu(temp_raw);
> +	*temp = (s16)be16_to_cpu(temp_raw);

While it works we prefer sign_extend32() from bitops.h to be used.

-- 
With Best Regards,
Andy Shevchenko


